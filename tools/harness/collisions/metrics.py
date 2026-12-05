"""Метрики одной сцены по phys.csv и phys_events.csv и проверки с порогами.

Пороги - в THRESHOLDS, у каждого комментарий, откуда число. Все метрики считаются после
первого контакта t0 (для падений и скольжения - с начала сцены)."""
import csv
import math
import os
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
    # KE155: инварианты шага (phys_inv.csv). Пороги заданы до первого прогона основной ветки
    # Глубина мира внутри кузова игрока (InsideDepth: отрезки центр -> 12 точек кузова). Машина на боку на ровной земле даёт
    # до 0.15 м (поверхность на уровне борта); 0.4 - вдвое больше. В покое (медиана последней секунды) и пиково
    "pen_rest": 0.4,
    "pen_max": 0.8,
    # Вложенный вход RunStep на тело, уже стоящее в RunSubSteps (повторный вход затирает индекс и бюджет под-шагов): ни одного
    "nest": 0,
    # Кадры, в которых бюджет под-шагов исчерпан и поза откатилась на прошлый кадр (без касания соседа)
    "rollback_frames": 3,
    # Удар не добавляет энергии: прирост вертикальной скорости после удара о боковую поверхность (|n.z| < 0.5) не больше
    # 1.5 м/с (подвеска и клевок), прирост удельной кинетической энергии за удар не больше 0.5 Дж/кг (около 1 м/с лишней
    # вертикальной скорости на скорости 10 м/с)
    "inj_vz": 1.5,
    "inj_e": 0.5,
    # Тело "стоит" при скорости: окно 0.5 с, средняя скорость выше 2 м/с, а смещение меньше 20% от скорость * окно.
    # Допустимо не больше 0.5 с суммарно
    "stall_v": 2.0,
    "stall_frac": 0.2,
    "stall_win": 0.5,
    "stall_s": 0.5,
    # Скольжение на боку или крыше не "на льду": среднее торможение за скольжение не меньше 0.25 g (трение кузова об асфальт 0.4-1.0)
    "slide_mean_min": 0.25 * G,
    # Сцена недействительна, если центр кузова провалился сквозь землю: конец ниже начала больше чем на 6 м
    "fell": 6.0,
    # Сцены стены у тяжёлой машины: подъём центра над точкой касания (бросок "Spider-Man"), м
    "throw": 3.0,
    # KE155, сцепка (KE142/144): зазор точек седла в свободной езде, м, медиана за сцену (KE142: среднее 3-5 см; на кочке
    # при 15 м/с пик до 24-39 см, поэтому не максимум); 0.08 - пружина-демпфер без сгибов); при ударе о стену сцепка не должна растягиваться больше 0.3 м (KE142: 0.5-2.3 м);
    # торможение в повороте не раскачивает прицеп больше 25 градусов (KE144: 45-57 при N=1, 6-10 при N>=3); в тесном
    # повороте сгиб должен достигать 50 градусов (кинематика кингпина 52-59, KE142: потолок 40)
    "hitch_gap_cruise": 0.08,
    "hitch_gap_wall": 0.3,
    "hitch_swing": 25.0,
    "hitch_fold": 50.0,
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
    hit = run_dir + "/hitch.csv"
    if os.path.exists(hit):
        with open(hit, newline="") as f:
            for r in csv.DictReader(f):
                r["kind"] = "hitch"
                ev[r["scene"]].append(r)
    inv = run_dir + "/phys_inv.csv"
    if os.path.exists(inv):
        with open(inv, newline="") as f:
            for r in csv.DictReader(f):
                r["kind"] = "inv"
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

    drop_like = scene["group"] in ("land", "roll", "slide", "rail", "pile", "trailer")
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
    inv_metrics(m, bodies, events, frames[0], t0)
    hitch_metrics(m, events, t0)
    if scene["group"] == "rail":
        m["clean_start"] = rail_clean_start(a[0])
    return m


def hitch_metrics(m, events, t0):
    """Зазор и сгиб сцепки по hitch.csv (yawT, yawS пересчитываются в сгиб: колонка art врёт у +-180 градусов)"""
    hs = [e for e in events if e["kind"] == "hitch"]
    if not hs:
        return
    gaps = [float(e["gap"]) for e in hs if float(e["t"]) > 0.4]
    m["hitch_gap_mean"] = sum(gaps) / len(gaps) if gaps else 0.0
    m["hitch_gap_max"] = max(gaps, default=0.0)
    m["hitch_gap_med"] = sorted(gaps)[len(gaps) // 2] if gaps else 0.0
    arts = []
    for e in hs:
        d = math.degrees(float(e["yawS"]) - float(e["yawT"]))
        d = (d + 180.0) % 360.0 - 180.0
        arts.append(d)
    m["art_peak"] = max((abs(a) for a in arts), default=0.0)
    m["art_end"] = arts[-1] if arts else 0.0


def rail_clean_margin(px, py, pz, fx, fy):
    """Запас (м) самого низкого угла кузова над склоном за ограждением; <= 0.05 - старт внутри склона. Дорога на z 20, склон от ограждения: 1.5 м + 0.613 на метр"""
    rx, ry = fy, -fx
    worst = 99.0
    for sf in (-1, 1):
        for sr in (-1, 1):
            for dz in (-0.9, 0.6):
                cx = px + fx * sf * 2.3 + rx * sr * 0.95
                cy = py + fy * sf * 2.3 + ry * sr * 0.95
                d = -((cx - -2925.18) * -0.7071 + (cy - -4135.08) * 0.7071)
                if d >= 1.0:
                    worst = min(worst, (pz + dz - 20.0) - (1.5 + 0.613 * (d - 1.0)))
    return worst


def rail_clean_start(first):
    """Все углы кузова в начале сцены над дорогой и над склоном за ограждением (KE137 clean_start): иначе старт внутри склона, сцена недействительна.
    Первый кадр журнала - через t = шаг кадра после сброса; поза сброса восстанавливается обратным сдвигом по скорости (при шаге 100 мс сцена
    с движением к ограждению иначе уезжает на 0.6 м и выглядит стартовавшей внутри склона)"""
    t = float(first.get("t", 0.0))
    px = float(first["px"]) - float(first["vx"]) * t
    py = float(first["py"]) - float(first["vy"]) * t
    pz = float(first["pz"]) - float(first["vz"]) * t
    return rail_clean_margin(px, py, pz, float(first["fx"]), float(first["fy"])) > 0.05


def stall_seconds(rows):
    """Секунды, когда тело "стоит" при скорости: в окне stall_win средняя скорость выше stall_v, а смещение мало"""
    th = THRESHOLDS
    n = max(2, int(th["stall_win"] * FPS))
    if len(rows) <= n:
        return 0.0
    sp = [speed(r) for r in rows]
    pos = [vec(r, "px", "py", "pz") for r in rows]
    bad = 0
    for i in range(len(rows) - n):
        v = sum(sp[i:i + n]) / n
        if v > th["stall_v"]:
            d = norm(tuple(a - b for a, b in zip(pos[i + n], pos[i])))
            if d < th["stall_frac"] * v * th["stall_win"]:
                bad += 1
    return bad / FPS


def inv_metrics(m, bodies, events, f0, t0):
    """Инварианты шага из phys_inv.csv и показатели по phys.csv: stall, провал сквозь землю, шаг кадра"""
    th = THRESHOLDS
    inv = [e for e in events if e["kind"] == "inv"]
    for t in ("A", "B", "C"):
        if len(bodies.get(t, [])) > 3:
            m["stall_" + t] = stall_seconds(bodies[t])
    a = bodies["A"]
    m["fell"] = fl(a[0], "pz") - fl(a[-1], "pz") > th["fell"]
    if not inv:
        return
    rows = [e for e in inv if int(e["frame"]) >= t0] or inv

    def col(k, f=float, rr=None):
        return [f(e[k]) for e in (rr if rr is not None else rows)]
    m["inv_frames"] = len(rows)
    m["inv_nest"] = sum(col("nest", int))
    m["inv_nestmax"] = max(col("nestmax", int))
    m["inv_rollback"] = sum(1 for v in col("rollback", int) if v > 0)
    m["inv_keep"] = sum(1 for v in col("keep", int) if v > 0)
    m["inv_cmax"] = max(col("cmax", int))
    m["inv_contacts"] = sum(col("contacts", int))
    m["inv_injvz"] = max(col("injvz"))
    m["inv_inje"] = max(col("inje"))
    m["inv_pen_max"] = max(col("pen"))
    tail = [e for e in inv][-max(1, int(1.0 * FPS)):]
    pens = sorted(col("pen", float, tail))
    m["inv_pen_rest"] = pens[len(pens) // 2]
    m["dt_ms"] = sum(col("dtms", float, inv)) / len(inv)
    ns = col("nsub", int, inv)
    m["nsub_A"] = max(set(ns), key=ns.count)
    m["substeps_per_step"] = sum(col("substeps", int)) / max(1, sum(col("steps", int)))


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


def inv_verdict(m):
    """Инварианты шага KE155: вложенный вход, откаты, глубина проникновения, прирост энергии после удара, стояние на скорости"""
    th = THRESHOLDS
    bad = []
    if "inv_nest" in m:
        if m["inv_nest"] > th["nest"]:
            bad.append(("nest", m["inv_nest"], th["nest"]))
        if m["inv_rollback"] > th["rollback_frames"]:
            bad.append(("rollback", m["inv_rollback"], th["rollback_frames"]))
        if m["inv_pen_rest"] > th["pen_rest"]:
            bad.append(("pen_rest", round(m["inv_pen_rest"], 2), th["pen_rest"]))
        if m["inv_pen_max"] > th["pen_max"]:
            bad.append(("pen_max", round(m["inv_pen_max"], 2), th["pen_max"]))
        if m["inv_injvz"] > th["inj_vz"]:
            bad.append(("inj_vz", round(m["inv_injvz"], 2), th["inj_vz"]))
        if m["inv_inje"] > th["inj_e"]:
            bad.append(("inj_e", round(m["inv_inje"], 2), th["inj_e"]))
    for t in ("A", "B", "C"):
        if m.get("stall_" + t, 0.0) > th["stall_s"]:
            bad.append(("stall_" + t, round(m["stall_" + t], 2), th["stall_s"]))
    return bad


def trailer_verdict(scene, m):
    """Сцены сцепки: зазор, растяжение при ударе, раскачка при торможении, сгиб в тесном повороте + инварианты"""
    th = THRESHOLDS
    n = scene["name"].split("~")[0]
    bad = []
    if n.startswith(("hitch_str", "hitch_kerb", "hitch_circ")) and m.get("hitch_gap_med", 0.0) > th["hitch_gap_cruise"]:
        bad.append(("hitch_gap", round(m["hitch_gap_med"], 3), th["hitch_gap_cruise"]))
    if n.startswith("hitch_wall") and m.get("hitch_gap_max", 0.0) > th["hitch_gap_wall"]:
        bad.append(("hitch_stretch", round(m["hitch_gap_max"], 2), th["hitch_gap_wall"]))
    if n.startswith("hitch_cbrk") and m.get("art_peak", 0.0) > th["hitch_swing"]:
        bad.append(("hitch_swing", round(m["art_peak"], 1), th["hitch_swing"]))
    if n.startswith("hitch_tight") and m.get("art_peak", 0.0) < th["hitch_fold"]:
        bad.append(("hitch_fold", round(m.get("art_peak", 0.0), 1), th["hitch_fold"]))
    if "hitch_gap_max" not in m:
        bad.append(("no_hitch", 0, 1))
    return bad + inv_verdict(m)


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
    if m.get("fell"):
        return [("invalid_fell", 1, 0)]
    if g == "rail" and not m.get("clean_start", True):
        return [("invalid_start", 0, 1)]
    if g == "trailer":
        return trailer_verdict(scene, m)
    if g in ("rail", "pile"):
        return inv_verdict(m)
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
    if g in ("slide",) and m.get("slide_overturned") and not m.get("slide_rerighted") and m.get("slide_decel_mean") is not None:
        if m["slide_decel_mean"] < th["slide_mean_min"]:
            bad.append(("slide_ice", round(m["slide_decel_mean"], 1), round(th["slide_mean_min"], 1)))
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
    if m.get("fell"):
        return [("invalid_fell", 1, 0)]
    bad += inv_verdict(m)
    if m.get("hang_frames", 0) > th["hang_frames"]:
        bad.append(("wall_hang", m["hang_frames"], th["hang_frames"]))
    return bad
