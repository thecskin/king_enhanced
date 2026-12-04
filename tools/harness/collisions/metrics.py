"""Метрики одной сцены по phys.csv и phys_events.csv и проверки с порогами.

Пороги - в THRESHOLDS, у каждого комментарий, откуда число. Все метрики считаются после
первого контакта t0 (для падений и скольжения - с начала сцены)."""
import csv
import math
from collections import defaultdict

G = 9.81

# Кадров в секунду прогона (шаг кадра харнесса); suite.py выставляет по --step
FPS = 62.5

# Перевёрнутая машина: up.z ниже порога (тот же 0.3, что у гейта G4); контакт с землёй - вертикальное
# ускорение отличается от свободного падения больше чем на допуск, м/с^2; встала - горизонтальная скорость, м/с
OVERTURN_UP = 0.3
FREEFALL_TOL = 3.0
STOP_V = 0.3
# Скольжение считается, если горизонтальная скорость при первой посадке не ниже этой, м/с (как раньше: v > 3)
MIN_SLIDE_V = 3.0
# Наименьшее окно торможения, с (если машина встала раньше, окно продлевается, пока она остаётся перевёрнутой)
MIN_WINDOW = 0.5

# Пороги проверок. Единицы: м, м/с, рад/с, доли.
THRESHOLDS = {
    # Подскок после горизонтального удара на ровной земле: подвеска и клевок кузова дают до
    # ~0.2 м; больше - машину подбросило импульсом
    "hop": 0.3,
    # Вертикальная скорость после горизонтального удара: доля скорости сближения плюс запас на
    # отскок подвески. Горизонтальный удар по плоскому борту вертикальной скорости не даёт
    "vz_per_vclose": 0.12,
    "vz_base": 0.6,
    # Угловая скорость рыскания после удара: внецентренный удар на скорости сближения v даёт
    # порядка v / плечо(~2.5 м) * доля; берётся 0.08 рад/с на м/с плюс запас. Скользящий - вдвое
    "yaw_per_vclose": 0.08,
    "yaw_base": 0.3,
    "yaw_glance_factor": 2.0,
    # Энергия (кинетическая + потенциальная всех тел) после удара не выше энергии до: упругий
    # удар её сохраняет; запас 5% на подвеску
    "energy_gain": 1.05,
    # Всплеск стены: подъём машины вдоль почти вертикальной стены (|n.z| < 0.5). Бампер,
    # налезающий на кромку, даёт до ~0.3 м; выше - машина лезет на стену
    "climb": 0.5,
    "wall_nz": 0.5,
    # Нормаль контакта выше этого по модулю - земля, а не стена или тело
    "wall_ground_nz": 0.7,
    # Кадры с исчерпанным бюджетом под-шагов: единицы допустимы при тесном контакте
    "budget_frames": 3,
    # Скольжение на боку или крыше: среднее торможение за 0.5 с не больше трения 1.0 * g с запасом;
    # быстрее - машина "вкопана" (требует силы больше трения о землю)
    "slide_decel": 1.2 * G,
    # Посадка: подъём центра над положением покоя после первого касания и число подскоков
    "rebound": 0.25,
    "bounces": 2,
    # Машина в покое: скорость и угловая скорость ниже, держится 1 с
    "rest_v": 0.3,
    "rest_w": 0.3,
    "rest_hold": 1.0,
    # Повисание у стены: кадры в покое, в которых каждый кадр есть контакт со стеной у
    # опрокинутой или стоящей машины (прилипание)
    "hang_frames": 60,
    # Ровная площадка: разброс высоты земли в зоне сцены, м
    "flat": 0.15,
    # Предмет после удара машиной: скорость не больше 1.6 * скорость машины (лёгкий ящик
    # при упругом ударе уходит до 2 v; с запасом на подвеску)
    "item_speed": 1.7,
}


def load(run_dir):
    rows = defaultdict(lambda: defaultdict(list))
    with open(run_dir + "/phys.csv", newline="") as f:
        for r in csv.DictReader(f):
            rows[r["scene"]][r["body"]].append(r)
    ev = defaultdict(list)
    with open(run_dir + "/phys_events.csv", newline="") as f:
        for r in csv.DictReader(f):
            ev[r["scene"]].append(r)
    return rows, ev


def fl(r, k):
    return float(r[k])


def vec(r, a, b, c):
    return (float(r[a]), float(r[b]), float(r[c]))


def norm(v):
    return math.sqrt(sum(x * x for x in v))


def speed(r):
    return norm(vec(r, "vx", "vy", "vz"))


def omega(r):
    return norm(vec(r, "wx", "wy", "wz"))


CONTACT_KINDS = ("pair", "wallrough", "wallsmooth", "wallplain")


def overturn_decel(a):
    """Торможение перевёрнутой машины по строкам тела A (phys.csv). Окно - от первой посадки
    перевёрнутого кузова (up.z < OVERTURN_UP и вертикальное ускорение не равно свободному падению
    больше чем на FREEFALL_TOL, то есть есть контакт) до остановки (< STOP_V), но не короче MIN_WINDOW, или до момента,
    когда машина встала на колёса (up.z >= OVERTURN_UP), или до конца записи. Время - по колонке t, поэтому
    частота кадров не влияет. Торможение считается за всё окно по часам, с подскоками внутри: удары
    о землю - часть реального торможения, а не отдельная причина.
    Поля: slide_overturned (False - кузов ни разу не касался земли перевёрнутым; тогда остальных нет), slide_v0 (скорость при посадке; ниже MIN_SLIDE_V торможения нет),
    slide_decel_mean (среднее по окну), slide_decel (пик среднего за 0.5 с внутри окна; имя прежнее для
    гейтов; если окно короче 0.5 с - среднее по окну), slide_t0/slide_t1/slide_len, slide_rerighted
    (окно кончилось тем, что машина встала на колёса, - отдельный факт), slide_ends_upright (конец записи
    на колёсах)."""
    n = len(a)
    r = {"slide_overturned": False}
    if n < 3:
        return r
    t = [fl(x, "t") for x in a]
    up = [fl(x, "uz") for x in a]
    hv = [math.hypot(fl(x, "vx"), fl(x, "vy")) for x in a]
    vz = [fl(x, "vz") for x in a]
    r["slide_ends_upright"] = up[-1] >= OVERTURN_UP

    def contact(i):
        dt = t[i + 1] - t[i]
        return dt > 0 and abs((vz[i + 1] - vz[i]) / dt + G) > FREEFALL_TOL

    s0 = next((i for i in range(n - 1) if up[i] < OVERTURN_UP and contact(i)), None)
    if s0 is None:
        return r
    # конец окна: встала на колёса, остановилась или конец записи; но не короче 0.5 с, чтобы
    # погашенная ударом скорость делилась на реальное время, а не на один кадр
    e = s0
    while e + 1 < n and up[e + 1] < OVERTURN_UP and hv[e + 1] >= STOP_V:
        e += 1
    rerighted = e + 1 < n and up[e + 1] >= OVERTURN_UP
    while not rerighted and e + 1 < n and t[e] - t[s0] < MIN_WINDOW and up[e + 1] < OVERTURN_UP:
        e += 1
    rerighted = e + 1 < n and up[e + 1] >= OVERTURN_UP
    if t[e] <= t[s0]:
        return r
    r["slide_overturned"] = True
    r["slide_v0"] = hv[s0]
    if hv[s0] < MIN_SLIDE_V:
        return r  # скорость погашена до посадки: торможения нет, считать нечего
    r["slide_decel_mean"] = (hv[s0] - hv[e]) / (t[e] - t[s0])
    r["slide_t0"] = t[s0]
    r["slide_t1"] = t[e]
    r["slide_len"] = t[e] - t[s0]
    r["slide_rerighted"] = rerighted
    peak = None
    for p in range(s0, e):
        q = next((q for q in range(p + 1, e + 1) if t[q] - t[p] >= 0.5), None)
        if q is not None:
            d = (hv[p] - hv[q]) / (t[q] - t[p])
            peak = d if peak is None else max(peak, d)
    r["slide_decel"] = r["slide_decel_mean"] if peak is None else peak
    return r


def analyse(scene, bodies, events):
    """bodies: {тег: [строки]}, events: [строки]. Возвращает словарь метрик."""
    th = THRESHOLDS
    m = {"scene": scene["name"], "group": scene["group"]}
    a = bodies.get("A", [])
    if len(a) < 3:
        m["error"] = "нет данных"
        return m
    frames = [int(r["frame"]) for r in a]
    tpos = {fr: i for i, fr in enumerate(frames)}
    bodyinfo = {e["a"]: e for e in events if e["kind"] == "body"}
    mass = {t: float(e["v1"]) for t, e in bodyinfo.items()}
    # контакт - удар о другое тело или о стену; нормаль выше 0.7 - земля под колёсами, не в счёт
    ev = [e for e in events if e["kind"] == "pair" or (e["kind"] in CONTACT_KINDS and abs(float(e["nz"])) < th["wall_ground_nz"])]
    flat = [e for e in events if e["kind"] == "flat"]
    m["flat_spread"] = max([float(e["v2"]) for e in flat], default=0.0)
    m["budget"] = sum(int(float(e["v1"])) for e in events if e["kind"] == "budget")
    m["pair_events"] = sum(1 for e in events if e["kind"] == "pair")
    m["wall_events"] = sum(1 for e in events if e["kind"].startswith("wall") and e["kind"] != "wallplan")
    m["wheelstops"] = sum(1 for e in events if e["kind"] == "wheelstop")
    # урон кузову: тяжесть ударов (severity), дошедших до ApplyCollisionDamage, по машинам
    for tag in ("A", "B", "C"):
        dm = [float(e["v2"]) for e in events if e["kind"] == "damage" and e["a"] == tag]
        m["dmg_" + tag] = sum(dm)
        m["dmgn_" + tag] = len(dm)

    drop_like = scene["group"] in ("land", "roll", "slide")
    t0 = frames[0]
    tracked = ("A", "B", "C", "I", "TA", "TB")
    contact_frames = [int(e["frame"]) for e in ev if e["a"] in tracked or e["b"] in tracked]
    if not drop_like and contact_frames:
        t0 = min(contact_frames)
    m["contact_t"] = (t0 - frames[0]) / FPS if (drop_like or contact_frames) else None
    m["contact"] = bool(contact_frames) or drop_like
    i0 = max(0, tpos.get(t0, 0) - 1)

    def after(tag):
        return bodies.get(tag, [])[i0:]

    # скорость сближения до контакта
    pre = a[i0]
    vclose = speed(pre)
    b = bodies.get("B", [])
    if b and i0 < len(b):
        vb = vec(b[i0], "vx", "vy", "vz")
        va = vec(pre, "vx", "vy", "vz")
        vclose = norm(tuple(x - y for x, y in zip(va, vb)))
    m["vclose"] = vclose

    allbodies = [t for t in ("A", "B", "C", "I", "TA", "TB") if bodies.get(t)]
    for t in ("A", "B", "C", "I"):
        rr = after(t)
        if not rr:
            continue
        m["yaw_" + t] = max(abs(fl(r, "wz")) for r in rr)
        m["tilt_" + t] = max(math.hypot(fl(r, "wx"), fl(r, "wy")) for r in rr)
        m["vzmax_" + t] = max(fl(r, "vz") for r in rr)
        z0 = fl(rr[0], "pz")
        m["hop_" + t] = max(fl(r, "pz") for r in rr) - z0
        m["rest_up_" + t] = fl(rr[-1], "uz")
    # движение за сценой: NaN
    for t in allbodies:
        for r in bodies[t]:
            if any(math.isnan(float(r[k])) or abs(float(r[k])) > 1e6 for k in ("px", "py", "pz", "vx", "vy", "vz")):
                m["error"] = "NaN/inf у %s" % t
                break

    # энергия: сумма по телам (кинетическая поступательная + потенциальная); до и через 1 с
    def energy(idx):
        e = 0.0
        for t in allbodies:
            rr = bodies[t]
            if idx >= len(rr):
                idx2 = len(rr) - 1
            else:
                idx2 = idx
            r = rr[idx2]
            mm = mass.get(t, 1500.0)
            e += 0.5 * mm * speed(r) ** 2 + mm * G * fl(r, "pz")
        return e

    if m["contact"]:
        e0 = energy(i0)
        idx1 = min(len(a) - 1, i0 + int(1.0 * FPS))
        e1 = energy(idx1)
        # энергия относительно уровня покоя: пот. часть сравнивать с общим нулём
        ref = sum(mass.get(t, 1500.0) * G * fl(bodies[t][-1], "pz") for t in allbodies)
        m["E_pre"] = e0 - ref
        m["E_post"] = e1 - ref
        m["energy_ratio"] = (e1 - ref) / (e0 - ref) if (e0 - ref) > 1.0 else None

    # покой: все тела с малыми скоростями, держится rest_hold
    th = THRESHOLDS
    need = int(th["rest_hold"] * FPS)
    n = min(len(bodies[t]) for t in allbodies)
    run = 0
    rest_i = None
    # покой ищется после первого заметного движения: падение стартует с нулевой скоростью
    start = i0
    for i in range(i0, n):
        if any(speed(bodies[t][i]) > 1.0 for t in allbodies):
            start = i
            break
    for i in range(start, n):
        calm = all(speed(bodies[t][i]) < th["rest_v"] and omega(bodies[t][i]) < th["rest_w"] for t in allbodies)
        run = run + 1 if calm else 0
        if run >= need:
            rest_i = i - need + 1
            break
    m["rest_time"] = (rest_i - i0) / FPS if rest_i is not None else None

    # подъём по стене
    wall = [e for e in events if e["kind"].startswith("wall") and e["kind"] != "wallplan" and e["a"] == "A" and abs(float(e["nz"])) < th["wall_nz"]]
    if wall:
        f1 = int(wall[0]["frame"])
        j = tpos.get(f1, i0)
        zc = fl(a[j], "pz")
        m["climb"] = max(fl(r, "pz") for r in a[j:]) - zc
        m["wall_n"] = (float(wall[0]["nx"]), float(wall[0]["ny"]), float(wall[0]["nz"]))
    else:
        m["climb"] = 0.0

    # прилипание к стене: кадры в покое с контактом со стеной
    wallframes = set(int(e["frame"]) for e in events if e["kind"].startswith("wall") and e["kind"] != "wallplan" and e["a"] == "A" and abs(float(e["nz"])) < 0.7)
    hang = 0
    for r in a[i0:]:
        if int(r["frame"]) in wallframes and speed(r) < 0.1 and omega(r) < 0.1:
            hang += 1
    m["hang_frames"] = hang

    # конец: ориентация
    m["end_up"] = fl(a[-1], "uz")
    m["end_speed"] = speed(a[-1])
    m["end_xy"] = (fl(a[-1], "px"), fl(a[-1], "py"))
    m["path"] = math.hypot(fl(a[-1], "px") - fl(a[i0], "px"), fl(a[-1], "py") - fl(a[i0], "py"))

    # скольжение: торможение только пока кузов перевёрнут и скользит (см. overturn_decel)
    if scene["group"] in ("slide", "roll", "slidewall"):
        m.update(overturn_decel(a))
        m["end_dist"] = m["path"]

    # посадка: подскоки после первого касания
    if scene["group"] in ("land", "roll"):
        zs = [fl(r, "pz") for r in a]
        zrest = sorted(zs[-int(1.0 * FPS):])[len(zs[-int(1.0 * FPS):]) // 2]
        vzs = [fl(r, "vz") for r in a]
        td = next((i for i in range(1, len(a)) if vzs[i - 1] < -0.5 and vzs[i] > vzs[i - 1] + 0.5), None)
        if td is None:
            td = next((i for i in range(len(a)) if zs[i] - zrest < 0.3), 0)
        apex = []
        for i in range(td + 1, len(a) - 1):
            if zs[i] > zs[i - 1] and zs[i] >= zs[i + 1] and zs[i] - zrest > 0.05:
                apex.append(zs[i] - zrest)
        m["rebound"] = max(apex[1:] if len(apex) > 1 else apex, default=0.0) if False else max(apex, default=0.0)
        # первый пик - сама посадка с пружиной; считаем подскоки выше нормального отскока
        m["bounces"] = len([x for x in apex if x > th["rebound"] * 0.5])
        m["zrest"] = zrest
        m["touch_i"] = td
        m["peak_vz_after"] = max(vzs[td:], default=0.0)

    # предмет
    if bodies.get("I"):
        rr = after("I")
        m["item_speed_max"] = max(speed(r) for r in rr) if rr else 0.0
        m["item_vz_max"] = max(fl(r, "vz") for r in rr) if rr else 0.0
    cm = next((e for e in events if e["kind"] == "carmode" and e["a"] == "A"), None)
    if cm:
        m["surface_mode"] = int(float(cm["v1"]))
        m["player_driven"] = int(float(cm["v2"]))
    gate_extras(m, bodies, frames[0], t0)
    return m


def gate_extras(m, bodies, f0, t0):
    """Показатели для гейтов KE127 (gates.py): переворот, подъём, провал, подъём после баллистики.
    min_up - наименьший up.z (1 - на колёсах, 0 - на боку, -1 - на крыше); zgain - подъём центра
    после первого контакта; ball_excess - подъём сверх v^2/2g скорости при контакте (должен быть <= запас);
    late_climb - подъём центра между contact+2 с и концом записи; sink_dip - насколько центр ниже
    своей конечной высоты"""
    for tag in ("A", "B", "TA"):
        rr = bodies.get(tag, [])
        if len(rr) < 3:
            continue
        z = [fl(r, "pz") for r in rr]
        up = [fl(r, "uz") for r in rr]
        fr = [int(r["frame"]) for r in rr]
        m["min_up_" + tag] = min(up)
        end = sorted(z[-max(3, len(z) // 10):])[len(z[-max(3, len(z) // 10):]) // 2]
        m["sink_dip_" + tag] = max(0.0, end - min(z))
        if tag != "A":
            continue
        ic = next((i for i, f in enumerate(fr) if f >= t0), 0)
        vc = norm(vec(rr[ic], "vx", "vy", "vz"))
        post = z[ic:]
        m["zgain_A"] = max(post) - z[ic]
        m["ball_excess_A"] = m["zgain_A"] - vc * vc / (2 * G)
        # торможение горизонтальной скорости за 1 с после t0 (м/с^2): грип шин при боковом скольжении
        i1 = next((i for i, f in enumerate(fr) if f >= t0 + 1.0 * FPS), None)
        if i1 is not None:
            h0 = math.hypot(fl(rr[ic], "vx"), fl(rr[ic], "vy"))
            h1 = math.hypot(fl(rr[i1], "vx"), fl(rr[i1], "vy"))
            m["decel1_A"] = (h0 - h1) / ((fr[i1] - fr[ic]) / FPS) if fr[i1] > fr[ic] else 0.0
        il = next((i for i, f in enumerate(fr) if f >= t0 + 2.0 * FPS), None)
        m["late_climb_A"] = (max(z[il:]) - z[il]) if il is not None and il < len(z) - 1 else 0.0


def verdict(scene, m):
    """Список нарушений: [(метрика, значение, порог)]. Пустой - сцена прошла."""
    th = THRESHOLDS
    bad = []
    if "error" in m:
        return [("error", m["error"], "")]
    if m.get("flat_spread", 0.0) > th["flat"]:
        bad.append(("terrain", round(m["flat_spread"], 2), th["flat"]))
    if not m.get("contact"):
        bad.append(("no_contact", 0, 1))
        return bad
    g = scene["group"]
    vc = m.get("vclose", 0.0)
    if g in ("pair",):
        for t in ("A", "B", "C"):
            if "hop_" + t in m and m["hop_" + t] > th["hop"]:
                bad.append(("hop_" + t, round(m["hop_" + t], 2), th["hop"]))
            lim_vz = th["vz_per_vclose"] * vc + th["vz_base"]
            if "vzmax_" + t in m and m["vzmax_" + t] > lim_vz:
                bad.append(("vz_" + t, round(m["vzmax_" + t], 2), round(lim_vz, 2)))
            f = th["yaw_glance_factor"] if scene["name"].startswith("glance") else 1.0
            lim_yaw = (th["yaw_per_vclose"] * vc + th["yaw_base"]) * f
            if "yaw_" + t in m and m["yaw_" + t] > lim_yaw:
                bad.append(("yaw_" + t, round(m["yaw_" + t], 2), round(lim_yaw, 2)))
    if g in ("wall",):
        lim_vz = th["vz_per_vclose"] * scene.get("va", 0.0) + th["vz_base"]
        if m.get("vzmax_A", 0.0) > lim_vz:
            bad.append(("vz_A", round(m["vzmax_A"], 2), round(lim_vz, 2)))
        lim_yaw = th["yaw_per_vclose"] * scene.get("va", 0.0) * 1.5 + th["yaw_base"]
        if m.get("yaw_A", 0.0) > lim_yaw:
            bad.append(("yaw_A", round(m["yaw_A"], 2), round(lim_yaw, 2)))
        if m.get("climb", 0.0) > th["climb"]:
            bad.append(("climb", round(m["climb"], 2), th["climb"]))
    if g in ("slide", "slidewall"):
        if m.get("slide_decel", 0.0) > th["slide_decel"]:
            bad.append(("slide_decel", round(m["slide_decel"], 1), round(th["slide_decel"], 1)))
    if g in ("slidewall",):
        if m.get("climb", 0.0) > th["climb"]:
            bad.append(("climb", round(m["climb"], 2), th["climb"]))
    if g in ("land",):
        if m.get("rebound", 0.0) > th["rebound"] and m.get("bounces", 0) > th["bounces"]:
            bad.append(("bounce", "%.2f m x%d" % (m["rebound"], m["bounces"]), "%.2f m x%d" % (th["rebound"], th["bounces"])))
        if m.get("end_up", 1.0) < 0.7:
            bad.append(("overturned_end", round(m["end_up"], 2), 0.7))
    if g in ("item",):
        lim = th["item_speed"] * scene.get("va", 0.0)
        if m.get("item_speed_max", 0.0) > lim:
            bad.append(("item_speed", round(m["item_speed_max"], 1), round(lim, 1)))
    if g in ("pair", "wall", "slidewall", "item", "itemfree"):
        er = m.get("energy_ratio")
        if er is not None and er > th["energy_gain"]:
            bad.append(("energy", round(er, 2), th["energy_gain"]))
    if m["budget"] > th["budget_frames"]:
        bad.append(("budget", m["budget"], th["budget_frames"]))
    if m.get("hang_frames", 0) > th["hang_frames"]:
        bad.append(("wall_hang", m["hang_frames"], th["hang_frames"]))
    return bad
