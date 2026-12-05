"""Матрица сцен проверки столкновений. Сцена - команда "phys" для test harness и группа,
по которой metrics.py выбирает проверки.

Скорости в км/ч, команда получает м/с. Всё на ровной земле у точки появления игрока;
место с рельефом (горка) помечено terrain=True. Машина B, C - ближайшие машины трафика
нужной массы: их ставит команда pair."""

KMH = 1.0 / 3.6
X0 = -3020.0
Y0 = -4520.0
# Тоннель dr у стадиона: вертикальные стены по обе стороны, дорога ровная; машина игрока
# приходит туда командой goto (x, y, z, курс)
TUNNEL = (-3139.7, -2635.0, 8.6, -161)
# Каньон ac_037: крутая скальная стена сбоку от дороги (KE66 places W2)
CANYON = (15.8, -2366.6, 189.6, 135)
# Асфальт KE134: прямая и поворот дороги (x, y, z, курс), найдены roadscan.py по журналу команды phys roadscan
ROAD_STR = (-2853.5, -4588.0, 20.0, 0)    # прямая с отступом 9 м от её начала (край плитки дороги даёт ступеньку), 3.5 м левее оси (комната ap_018), курс на +y
ROAD_CURVE = (-2863.6, -4463.5, 20.0, 29)  # середина поворота, 3 м левее оси (комната ap_019), курс дороги 29 градусов
ROAD = (-2850.0, -4545.0, 20.0, 0)
# curve: поворот в 80 м от ROAD; сцена, сброшенная туда из ROAD, падает сквозь ещё не загруженную землю (проба земли есть только рядом с машиной)
PLACES = {"tunnel": TUNNEL, "canyon": CANYON, "road": ROAD, "curve": ROAD_CURVE}
X1 = TUNNEL[0]
Y1 = TUNNEL[1]

# массы: легковая игрока около 2200 кг, грузовик трафика - от 4000 кг
TRUCK_MASS = 4000


def ms(kmh):
    return round(kmh * KMH, 2)


def pair(name, group, kind, va, vb, gap=None, extra="", secs=8, maxm=None, **kw):
    """Две машины. va, vb в км/ч; gap по умолчанию - 1.5 с сближения плюс запас"""
    if gap is None:
        gap = max(10.0, round((ms(va) + ms(vb)) * 0.8 + 6.5, 1))
    if ("minm" in extra or "trailer" in extra) and gap:
        gap += 6.0  # грузовик и прицеп длиннее легковой
    if maxm:
        extra += ",maxm=%d" % maxm
    cmd = "pair,kind=%d,sa=%s,sb=%s,gap=%s,rot=90,x=%s,y=%s%s" % (kind, ms(va), ms(vb), gap, X0, Y0, extra)
    return dict(name=name, group=group, cmd=cmd, secs=secs, va=ms(va), vb=ms(vb), **kw)


def build():
    sc = []
    for v in (10, 20, 40):
        sc.append(pair("head_car_%d" % v, "pair", 1, v, v, maxm=2600))
        sc.append(pair("head_truck_%d" % v, "pair", 1, v, v // 2, extra=",minm=%d" % TRUCK_MASS))
        sc.append(pair("rear_car_%d" % v, "pair", 2, v, v // 4, maxm=2600))
        sc.append(pair("rear_truck_%d" % v, "pair", 2, v, 0, extra=",minm=%d" % TRUCK_MASS))
        sc.append(pair("tbone_car_%d" % v, "pair", 3, v, v, maxm=2600, extra=",Y=%d" % max(10, int(ms(v) * 1.6)), gap=0))
        sc.append(pair("tbone_truck_%d" % v, "pair", 3, v, v // 2, extra=",minm=%d,Y=%d" % (TRUCK_MASS, max(10, int(ms(v) * 1.6))), gap=0))
        sc.append(pair("glance_%d" % v, "pair", 4, v, v, maxm=2600, extra=",ang=-8,off=1.6", gap=0))
        sc.append(pair("trailer_rear_%d" % v, "pair", 2, v, 0, extra=",trailer=1"))
        sc.append(pair("trailer_head_%d" % v, "pair", 1, v, v // 2, extra=",trailer=1"))
    sc.append(pair("push_stopped_car", "pair", 5, 10, 0, extra=",maxm=2600", secs=10))
    sc.append(pair("push_stopped_truck", "pair", 5, 10, 0, extra=",minm=%d" % TRUCK_MASS, secs=10))
    # три стоящие впритык машины: скорости и позы не должны уходить (очередь трафика)
    sc.append(dict(name="queue_3_rest", group="pair", cmd="pair,kind=6,sa=0,sb=0,sc=0,gap=4.55,gapc=4.55,hold=0,maxm=2600,rot=90,x=%s,y=%s" % (X0, Y0), secs=30, va=0.0, vb=0.0))
    sc.append(pair("wedge_20", "pair", 6, 20, 0, extra=",sc=%s,gapc=14,gap=10" % ms(20), maxm=2600, secs=8))
    sc.append(pair("wedge_40", "pair", 6, 20, 0, extra=",sc=%s,gapc=24,gap=10" % ms(40), maxm=2600, secs=8))

    # стена: ang - угол подхода от нормали (0 = в лоб, 75 = скользящий)
    for v in (20, 40, 72):
        for impact, ang in ((90, 0), (45, 45), (15, 75)):
            sc.append(dict(name="wall_%ddeg_%d" % (impact, v), group="wall",
                           cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=%d" % (X1, Y1, ms(v), ang),
                           secs=8, va=ms(v), place="tunnel"))
    # стена под малым углом от нормали (20 и 10 градусов) и задним ходом: удар на оси не должен гасить разворот
    for v in (40, 72):
        for name, ang, extra in (("ang20", 20, ""), ("ang10", 10, ""), ("rear", 0, ",rev=1")):
            sc.append(dict(name="wall_%s_%d" % (name, v), group="wall",
                           cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=%d%s" % (X1, Y1, ms(v), ang, extra),
                           secs=8, va=ms(v), place="tunnel"))
    # попытки взобраться: нос вверх, крен, скорость
    for name, extra, v in (("climb_pitch15_40", ",pitch=15", 40), ("climb_pitch30_72", ",pitch=30", 72), ("climb_lift_40", ",lift=0.8", 40), ("climb_roll20_72", ",roll=20", 72)):
        sc.append(dict(name=name, group="wall", cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=0%s" % (X1, Y1, ms(v), extra), secs=8, va=ms(v), place="tunnel"))

    # переворот: падение на ровное с креном
    for roll, speed in ((90, 15), (135, 15), (180, 12), (100, 20)):
        sc.append(dict(name="roll_drop_%d_%d" % (roll, speed), group="roll",
                       cmd="drop,x=%s,y=%s,yaw=0,h=1.2,vz=-2,speed=%d,roll=%d" % (X0, Y0, speed, roll), secs=10, va=speed))
    # посадки
    for h, speed, pitch, roll in ((1.0, 0, 0, 0), (2.0, 0, 0, 0), (4.0, 0, 0, 0), (2.0, 15, 12, 0), (2.0, 15, 0, 10)):
        sc.append(dict(name="land_h%s_s%d_p%d_r%d" % (h, speed, pitch, roll), group="land",
                       cmd="drop,x=%s,y=%s,yaw=0,h=%s,speed=%d,pitch=%d,roll=%d" % (X0, Y0, h, speed, pitch, roll), secs=7, va=speed))
    # на боку и на крыше: скольжение по ровной земле и в стену
    for name, roll, speed in (("slide_side_25", 90, 25 * 1.0), ("slide_side_40", 90, 40.0), ("slide_side_60", 90, 60.0), ("slide_side_80", 90, 80.0), ("slide_roof_25", 180, 25.0), ("slide_roof_40", 180, 40.0), ("slide_roof_60", 180, 60.0), ("slide_roof_80", 180, 80.0)):
        sc.append(dict(name=name, group="slide", cmd="drop,x=%s,y=%s,yaw=0,h=0.9,speed=%s,roll=%d" % (X0, Y0, ms(speed), roll), secs=10, va=ms(speed)))
    # Дорога в каньоне ac_037 идёт по скату: две машины едут по ней в противоположные стороны
    cx, cy = CANYON[0], CANYON[1]
    for name, roll, h, yaw in (("slope_side_60_a", 90, 0.9, 135), ("slope_side_60_b", 90, 0.9, -45), ("slope_roofh_60_a", 180, 1.3, 135), ("slope_roofh_60_b", 180, 1.3, -45)):
        sc.append(dict(name=name, group="slide", cmd="drop,x=%s,y=%s,yaw=%d,h=%s,speed=%s,roll=%d" % (cx, cy, yaw, h, ms(60.0), roll), secs=10, va=ms(60.0), place="canyon", terrain=True))
    for name, speed in (("slide_roofh_40", 40.0), ("slide_roofh_60", 60.0), ("slide_roofh_80", 80.0)):
        sc.append(dict(name=name, group="slide", cmd="drop,x=%s,y=%s,yaw=0,h=1.3,speed=%s,roll=180" % (X0, Y0, ms(speed)), secs=10, va=ms(speed)))
    for name, roll, ang in (("slidewall_side_90", 90, 0), ("slidewall_roof_90", 180, 0), ("slidewall_side_45", 90, 45)):
        sc.append(dict(name=name, group="slidewall", cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=%d,roll=%d,lift=0.2" % (X1, Y1, ms(40), ang, roll), secs=10, va=ms(40), place="tunnel"))

    # крутой склон: попытки взобраться на скальную стену каньона (нормаль |n.z| < 0.5)
    for v in (40, 72):
        for name, extra in (("", ""), ("_pitch20", ",pitch=20")):
            sc.append(dict(name="rock_%d%s" % (v, name), group="wall",
                           cmd="wall,x=%s,y=%s,vert=1,maxnz=0.5,mind=2,dist=1.0,speed=%s,ang=0%s" % (CANYON[0], CANYON[1], ms(v), extra),
                           secs=8, va=ms(v), place="canyon"))

    # предметы: игрок едет в предмет, предмет летит в стену
    for pick in range(6):
        sc.append(dict(name="item%d_hit_40" % pick, group="item",
                       cmd="item,pick=%d,x=%s,y=%s,h=0.6,sa=%s,gap=14,yaw=0" % (pick, X0, Y0, ms(40)), secs=6, va=ms(40)))
    # KE127: гейты - сцены с тягой и боковым скольжением
    for v in (8, 12, 16):
        for rn, roll in (("", 0), ("_r10", 10)):
            if v == 8 and roll:
                continue
            sc.append(dict(name="trip_vlat_%d%s" % (v, rn), group="roll",
                           cmd="drop,x=%s,y=%s,yaw=0,h=0.55,speed=0,vlat=%d,roll=%d" % (X0, Y0, v, roll), secs=8, va=v))
    # тяга drive=4 м/с^2 давит машину в склон до конца записи (двигатель, который не отпускают)
    sc.append(dict(name="spider_rock_30", group="wall", cmd="wall,x=%s,y=%s,vert=1,maxnz=0.5,mind=2,dist=1.0,speed=%s,ang=0,drive=4" % (CANYON[0], CANYON[1], ms(30)), secs=10, va=ms(30), place="canyon"))
    sc.append(dict(name="spider_slope_30", group="wall", cmd="wall,x=%s,y=%s,vert=1,maxnz=0.8,mind=2,dist=1.0,speed=%s,ang=0,drive=4" % (CANYON[0], CANYON[1], ms(30)), secs=10, va=ms(30), place="canyon"))
    sc.append(dict(name="spider_tunnel_30", group="wall", cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=0,drive=4" % (X1, Y1, ms(30)), secs=10, va=ms(30), place="tunnel"))
    sc.append(dict(name="spider_tunnel_pitch_30", group="wall", cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=1.0,speed=%s,ang=0,pitch=15,drive=4" % (X1, Y1, ms(30)), secs=10, va=ms(30), place="tunnel"))
    # KE132: боковое скольжение на скорости (прижим скоростью и поворот на скорости)
    for sp, v in ((30, 8), (50, 8), (50, 12)):
        sc.append(dict(name="fast_s%d_v%d" % (sp, v), group="roll",
                       cmd="drop,x=%s,y=%s,yaw=0,h=0.55,speed=%d,vlat=%d,roll=0" % (X0, Y0, sp, v), secs=8, va=v))
    # KE134: боковое скольжение на настоящем асфальте (дорога шириной 14 м в модуле ap, ShapeParams::mParam 1): прямая 90 м
    # вдоль +y и за ней левый поворот на 58 градусов (roadscan.py по журналу команды phys roadscan). Курс сцены - курс дороги
    # (fixyaw: варианты сдвигают место, курс не меняют). Положительный vlat - вправо, на внешнюю сторону поворота
    for name, x, y, yaw, sp, v in (("str_vlat_8", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 0, 8), ("str_vlat_12", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 0, 12),
                                   ("str_vlat_16", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 0, 16), ("str_s30_v8", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 30, 8),
                                   ("str_s50_v8", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 50, 8), ("str_s50_v12", ROAD_STR[0], ROAD_STR[1], ROAD_STR[3], 50, 12),
                                   ("cur_vlat_12", ROAD_CURVE[0], ROAD_CURVE[1], ROAD_CURVE[3], 0, 12), ("cur_s20_v8", ROAD_CURVE[0], ROAD_CURVE[1], ROAD_CURVE[3], 20, 8),
                                   ("cur_s30_v8", ROAD_CURVE[0], ROAD_CURVE[1], ROAD_CURVE[3], 30, 8), ("cur_s30_v12", ROAD_CURVE[0], ROAD_CURVE[1], ROAD_CURVE[3], 30, 12)):
        sc.append(dict(name="asph_" + name, group="roll", place="curve" if name.startswith("cur_") else "road", fixyaw=True,
                       cmd="drop,x=%s,y=%s,yaw=%s,h=0.55,speed=%d,vlat=%d,roll=0" % (x, y, yaw, sp, v), secs=6, va=v))
    # KE134: поворот руля на скорости (настоящий ввод: keydown/keyup Left из сценария): прямая, потом поворот налево; руль
    # влево с 0.3 с на 1.7 с, без газа (катится) и с газом (Up)
    for sp in (20, 30, 40):
        for tn, thr in (("", False), ("_up", True)):
            keys = [(0.0, "keydown", "Up")] if thr else []
            keys += [(0.3, "keydown", "Left"), (2.0, "keyup", "Left")]
            if thr:
                keys += [(2.5, "keyup", "Up")]
            sc.append(dict(name="asph_turn_s%d%s" % (sp, tn), group="roll", place="road", fixyaw=True, keys=keys,
                           cmd="drop,x=%s,y=%s,yaw=%s,h=0.55,speed=%d,vlat=0,roll=0" % (ROAD_STR[0] + 3.5, ROAD_STR[1], ROAD_STR[3], sp), secs=3, va=sp))
    # опрокидывание: машина падает на землю с креном R без вращения; на каком крене она ещё встаёт на колёса, а на каком валится на бок
    for r in (50, 65, 80):
        sc.append(dict(name="tip_r%d" % r, group="roll", cmd="drop,x=%s,y=%s,yaw=0,h=0.9,speed=0,roll=%d" % (X0, Y0, r), secs=8, va=0.0))
    # лёгкая машина (mode=1) и BMW (mode=2): проба меняет режим поверхности игрока, сцены те же
    for nm in ("trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10", "roll_drop_100_20", "spider_rock_30", "spider_tunnel_30", "climb_pitch30_72", "tip_r65"):
        base = [x for x in sc if x["name"] == nm][0]
        for mode in (1, 2):
            c = dict(base)
            c["name"] = "%s_m%d" % (nm, mode)
            c["cmd"] = base["cmd"] + ",mode=%d" % mode
            sc.append(c)
    return sc


# Гейты KE127: сцены, которые берёт gates.py (имена как в build())
GATE_SCENES = (
    "head_car_40", "head_truck_20", "rear_truck_40", "tbone_car_40", "tbone_truck_40", "glance_40", "wedge_40",
    "push_stopped_truck", "queue_3_rest", "trailer_rear_20", "trailer_head_20",
    "wall_90deg_72", "wall_90deg_40", "wall_ang20_72", "wall_rear_72",
    "climb_pitch15_40", "climb_pitch30_72", "climb_lift_40", "rock_40", "rock_72",
    "spider_rock_30", "spider_slope_30", "spider_tunnel_30", "spider_tunnel_pitch_30",
    "slide_side_60", "slide_roofh_60",
    "roll_drop_90_15", "roll_drop_135_15", "roll_drop_180_12", "roll_drop_100_20",
    "trip_vlat_8", "trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10",
    "land_h4.0_s0_p0_r0", "land_h2.0_s15_p12_r0", "tip_r50", "tip_r65", "tip_r80")
MODE_SCENES = tuple("%s_m%d" % (n, m) for n in ("trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10", "roll_drop_100_20", "spider_rock_30", "spider_tunnel_30", "climb_pitch30_72", "tip_r65") for m in (1, 2))
# KE134: набор для проверки настоящей машины игрока (--cars): сцены KE132 на ровной земле, те же на асфальте, стены
CAR_SCENES = ("trip_vlat_8", "trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10", "fast_s30_v8", "fast_s50_v8", "fast_s50_v12",
              "asph_str_vlat_8", "asph_str_vlat_12", "asph_str_vlat_16", "asph_str_s30_v8", "asph_str_s50_v8", "asph_str_s50_v12",
              "asph_turn_s20", "asph_turn_s30", "asph_turn_s40", "asph_turn_s20_up", "asph_turn_s30_up", "asph_turn_s40_up",
              "asph_cur_vlat_12", "asph_cur_s20_v8", "asph_cur_s30_v8", "asph_cur_s30_v12")
WALL_SCENES = ("spider_rock_30", "spider_slope_30", "spider_tunnel_30", "spider_tunnel_pitch_30", "climb_pitch30_72", "climb_lift_40", "wall_90deg_40")
# Отклонения варианта k (k=1, 2): множитель скорости, сдвиг, поворот в градусах, сдвиг места в м
VARIANTS = {1: (0.9, 0.6, 3, (3.0, 2.0)), 2: (1.1, -0.6, -3, (-3.0, -2.0))}


def vary(sc, k):
    """Копия сцены с вариантом k: скорость, боковой сдвиг у стены, угол, место на земле"""
    if k == 0:
        return sc
    mult, shift, dang, (dx, dy) = VARIANTS[k]
    out = dict(sc)
    out["name"] = "%s~%d" % (sc["name"], k)
    parts = sc["cmd"].split(",")
    verb = parts[0]
    kv = dict(p.split("=", 1) for p in parts[1:])
    if verb == "pair":
        for key in ("sa", "sb", "sc"):
            if key in kv:
                kv[key] = str(round(float(kv[key]) * mult, 2))
    elif verb == "wall":
        kv["speed"] = str(round(float(kv["speed"]) * mult, 2))
        kv["shift"] = str(shift)
        kv["ang"] = str(int(float(kv.get("ang", 0))) + dang)
    elif verb == "hitch":
        kv["speed"] = str(round(float(kv["speed"]) * mult, 2))
        if not sc.get("fixyaw"):
            kv["x"] = str(round(float(kv["x"]) + dx, 1))
            kv["y"] = str(round(float(kv["y"]) + dy, 1))
    elif verb == "drop":
        kv["x"] = str(round(float(kv["x"]) + dx, 1))
        kv["y"] = str(round(float(kv["y"]) + dy, 1))
        if not sc.get("fixyaw"):
            kv["yaw"] = str(float(kv.get("yaw", 0)) + 5 * dang)
        for key in ("speed", "vlat"):
            if key in kv:
                kv[key] = str(round(float(kv[key]) * mult, 2))
    out["cmd"] = ",".join([verb] + ["%s=%s" % (a, b) for a, b in kv.items()])
    for key in ("va", "vb"):
        if key in out and isinstance(out[key], (int, float)):
            out[key] = round(out[key] * mult, 2)
    return out


def car_build(variants=(0, 1, 2), walls=False):
    """Сцены проверки машины игрока (CAR_SCENES, с walls - WALL_SCENES) с вариантами"""
    base = {s["name"]: s for s in build()}
    return [vary(base[n], k) for n in (WALL_SCENES if walls else CAR_SCENES) for k in variants]


def gate_build(variants=(0, 1, 2), modes=False):
    """Сцены гейтов с вариантами; порядок один и тот же для всех сборок (состав пачек одинаков)"""
    base = {s["name"]: s for s in build()}
    return [vary(base[n], k) for n in (MODE_SCENES if modes else GATE_SCENES) for k in variants]


def batches(scenes, per_batch=8):
    """Пачки по месту: одна загрузка игры и один переезд на пачку"""
    out = []
    for place in ("depot", "tunnel", "canyon", "road", "curve", "rail"):
        group = [s for s in scenes if s.get("place", "depot") == place]
        out += [group[i:i + per_batch] for i in range(0, len(group), per_batch)]
    return out

# ---- KE155: наборы сцен матрицы (matrix.py): сцена x шаг кадра ----

# Каждая сцена набора - один найденный дефект (см. FINDINGS в matrix.py); машина и переменные окружения набора
SET_CAR = {"truck": "MACK_TRACTOR1", "bmw": "BmwM5", "trailer": "URAGAN_TRACTOR1"}
SET_ENV = {"truck": {"KING_T147_NOTRAILER": "1"}}
# Дорога 471 с ограждением (KE137): место для сцен посадки на ограждение
PLACES["rail"] = (-2944.0, -4144.0, 20.0, -45)
RAIL_P0 = (-2925.18, -4135.08)
RAIL_N = (-0.7071, 0.7071)
RAIL_Z0 = 20.0
# запас над склоном при сбросе (м): сцены с движением (m1) сдвигаются до первого кадра журнала, при запасе 0.05 первый кадр уже внутри склона
RAIL_START_MARGIN = 0.5
TRUCK_SCENES = WALL_SCENES + ("tip_r65", "trip_vlat_12", "roll_drop_100_20", "slide_roofh_60")
# Попытка воспроизвести "BMW переворачивается в быстром повороте" (KE132/134/147): машина BmwM5, асфальт и поворот
BMW_SCENES = ("asph_turn_s30_up", "asph_turn_s40_up", "asph_cur_s30_v12", "asph_cur_vlat_12", "asph_str_s50_v12", "trip_vlat_16", "fast_s50_v12")


def rail_build():
    """Посадка кузова на одностороннюю плоскость ограждения сверху (KE137, S11): 24 сцены. Высота сброса - наименьшая из 3.0, 3.3, ...,
    при которой все углы кузова над склоном за ограждением (metrics.rail_clean_margin): при сдвиге 0 задние углы при 3.0 м уже внутри склона,
    а это не сцена; метрика недействительности (invalid_start) остаётся для сцен, у которых и с запасом высоты старт внутри."""
    import math
    import metrics
    out = []
    for th in (45, 90, 135, 270):
        for sh in (0.0, 0.6, 1.2):
            for mo in (0, 1):
                yaw = -45 + th
                a = math.radians(yaw)
                f = (-math.sin(a), math.cos(a))
                r = (math.cos(a), math.sin(a))
                sp = vl = 0.0
                vz = 0
                if mo:
                    sp = round(-6 * (f[0] * RAIL_N[0] + f[1] * RAIL_N[1]), 2)
                    vl = round(-6 * (r[0] * RAIL_N[0] + r[1] * RAIL_N[1]), 2)
                    vz = -3
                x = RAIL_P0[0] + RAIL_N[0] * sh
                y = RAIL_P0[1] + RAIL_N[1] * sh
                h = 3.0
                while h < 6.0 and metrics.rail_clean_margin(x, y, RAIL_Z0 + h, f[0], f[1]) <= RAIL_START_MARGIN:
                    h = round(h + 0.3, 1)
                out.append(dict(name="rail_t%d_s%.1f_m%d" % (th, sh, mo), group="rail", place="rail", fixyaw=True, secs=5, va=0.0,
                                cmd="drop,x=%.2f,y=%.2f,z=%.2f,yaw=%d,speed=%s,vlat=%s,vz=%d,snap=0,hold=0" % (x, y, RAIL_Z0 + h, yaw, sp, vl, vz)))
    return out


def pile_build():
    """Куча машин (KE137, S12 "pile-up FATAL"): попытка воспроизвести; признак - NaN, провал, выход игры"""
    out = []
    for sd in (1, 2, 3):
        out.append(dict(name="pile_ring_%d" % sd, group="pile", secs=6, va=20.0,
                        cmd="pile,n=7,mode=1,rad=6,speed=20,jit=20,seed=%d,x=%s,y=%s" % (sd, X0, Y0)))
    return out


def trailer_build():
    """Тягач с полуприцепом (KE142/144): сцены сцепки; id вида hitch_*"""
    def h(x, y, yaw, v, extra=""):
        return "hitch,x=%s,y=%s,yaw=%s,speed=%s%s" % (x, y, yaw, v, extra)
    R = ROAD_STR
    up = [(0.0, "keydown", "Up")]
    sc = []
    for v in (8, 15):
        sc.append(dict(name="hitch_str_v%d" % v, group="trailer", place="road", fixyaw=True, secs=6, va=v, keys=up, cmd=h(R[0], R[1], 0, v)))
    sc.append(dict(name="hitch_strbrk_v15", group="trailer", place="road", fixyaw=True, secs=7, va=15, keys=[(0.0, "keydown", "Up"), (1.0, "keyup", "Up"), (1.0, "keydown", "Down")], cmd=h(R[0], R[1], 0, 15)))
    sc.append(dict(name="hitch_kerb_v15", group="trailer", place="road", fixyaw=True, secs=5, va=15, keys=up, cmd=h(R[0], -4606.0, 0, 15)))
    sc.append(dict(name="hitch_circ_s0.25_v13", group="trailer", secs=14, va=13, cmd=h(X0, Y0, 0, 13, ",steer=0.25")))
    # тесный поворот: сцепка должна дать сгиб 52-59 градусов (кинематика поворота у кингпина), KE142
    sc.append(dict(name="hitch_tight_s1_v7", group="trailer", secs=14, va=7, cmd=h(X0, Y0, 0, 7, ",steer=1.0")))
    sc.append(dict(name="hitch_tight_s0.6_v4", group="trailer", secs=14, va=4, cmd=h(X0, Y0, 0, 4, ",steer=0.6")))
    for st, v in ((0.25, 12), (0.17, 16), (0.25, 16)):
        sc.append(dict(name="hitch_cbrk_s%g_v%d" % (st, v), group="trailer", secs=9, va=v, cmd=h(X0, Y0, 0, v, ",steer=%s" % st),
                       keys=[(0.0, "keydown", "Up"), (3.0, "keyup", "Up"), (3.0, "keydown", "Down")]))
    for v in (8, 14):
        sc.append(dict(name="hitch_wall_v%d" % v, group="trailer", secs=8, va=v, keys=up,
                       cmd="wall,x=%s,y=%s,vert=1,mind=2,dist=8.0,speed=%s,ang=0,hold=0" % (X0, Y0, v)))
    return sc


SET_NAMES = ("player", "truck", "bmw", "rail", "pile", "trailer")


def set_build(name, variants=(0, 1, 2)):
    """Сцены набора name с вариантами; порядок один и тот же для всех сборок"""
    base = {s["name"]: s for s in build()}
    if name == "player":
        return [vary(base[n], k) for n in GATE_SCENES for k in variants]
    if name == "truck":
        return [vary(base[n], k) for n in TRUCK_SCENES for k in variants]
    if name == "bmw":
        return [vary(base[n], k) for n in BMW_SCENES for k in variants if k < 2]
    if name == "rail":
        return rail_build()
    if name == "pile":
        return pile_build()
    if name == "trailer":
        return [vary(s, k) for s in trailer_build() for k in variants]
    raise KeyError(name)
