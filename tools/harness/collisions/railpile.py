#!/usr/bin/env python3
"""Сцены KE137: ограждение у дороги (S11) и куча машин (S12). Не входят в suite.py: свои сцены и свой разбор.

  python railpile.py gen rail > rail.txt      # посадка кузова поперёк ограждения (дорога 471, комната ap_003)
  python railpile.py gen pile > pile.txt      # кучи: кольцо (все едут в центр), сгусток (поставлены в одно место), стопка
  python railpile.py report rail RUN_DIR...   # RUN_DIR - папка прогона run.py (phys.csv, phys_events.csv)
  python railpile.py report pile RUN_DIR...

Строка сцены: имя|секунды|команда phys; строка "!tp|кадры|x y z курс" - телепорт (место сцены rail). Прогон:
tools/harness/run.py со сценарием из этих строк (в начало - вступление меню, как в suite.py)."""
import collections
import csv
import math
import os
import sys

# Ограждение дороги 471: вертикальная односторонняя плоскость в 7.0 м от оси, высота 1.5 м над дорогой (z 20), нормаль к дороге.
# Найдена командами phys railscan / hscan / xsec (журнал harness.log).
RAIL_P0 = (-2925.18, -4135.08)
RAIL_N = (-0.7071, 0.7071)
RAIL_D = (0.7071, 0.7071)
RAIL_Z0 = 20.0
RAIL_TP = "-2944.0 -4144.0 20.0 -45"
PILE_XY = (-3020, -4520)
HL, HW, HH = 2.3, 0.95, 0.55  # полуразмеры кузова игрока (легковая 2.2 т)


def gen_rail():
    out = ["!tp|300|" + RAIL_TP]
    for th in (0, 45, 90, 135):
        for s in (-0.6, 0.0, 0.6):
            for h in (1.2, 2.5):
                for sp in (0, 10):
                    x = RAIL_P0[0] + RAIL_N[0] * s
                    y = RAIL_P0[1] + RAIL_N[1] * s
                    out.append("rail_t%d_s%+.1f_h%.1f_v%d|5|drop,x=%.2f,y=%.2f,z=%.2f,yaw=%d,speed=%d,vlat=0,inside=1,snap=0,hold=0" % (th, s, h, sp, x, y, RAIL_Z0 + h, -45 + th, sp))
    # подъезд к ограждению с дороги (тот же кузов, курс на ограждение): проход через плоскость, а не посадка поперёк
    for yaw in (-135, -105, -165):
        for sp in (5, 10, 20):
            for sh in (-6, 0, 6):
                x = RAIL_P0[0] + RAIL_N[0] * 3.6 + RAIL_D[0] * sh
                y = RAIL_P0[1] + RAIL_N[1] * 3.6 + RAIL_D[1] * sh
                out.append("rail_appr_y%d_v%d_sh%d|5|drop,x=%.2f,y=%.2f,z=%.2f,yaw=%d,speed=%d,vlat=0,inside=1,snap=0,hold=0" % (yaw, sp, sh, x, y, RAIL_Z0 + 0.9, yaw, sp))
    return out


def gen_pile(seeds=6):
    x, y = PILE_XY
    out = []
    for sp in (10, 20, 30):
        for rad in (6, 10):
            for sd in range(1, seeds + 1):
                out.append("ring_s%d_r%d_%d|6|pile,n=7,mode=1,rad=%d,speed=%d,jit=20,seed=%d,x=%d,y=%d" % (sp, rad, sd, rad, sp, sd, x, y))
    for sp in (0, 8):
        for rad in (2, 3.5):
            for sd in range(1, seeds + 1):
                out.append("spawn_s%d_r%.1f_%d|6|pile,n=7,mode=0,rad=%s,speed=%d,seed=%d,x=%d,y=%d" % (sp, rad, sd, rad, sp, sd, x, y))
    for dz in (1.2, 2.0):
        for sd in range(1, seeds + 1):
            out.append("stack_dz%.1f_%d|8|pile,n=7,mode=2,dz=%s,seed=%d,x=%d,y=%d" % (dz, sd, dz, sd, x, y))
    return out


def load(d):
    rows = collections.defaultdict(lambda: collections.defaultdict(list))
    for r in csv.DictReader(open(os.path.join(d, "phys.csv"))):
        rows[r["scene"]][r["body"]].append(r)
    ev = collections.defaultdict(list)
    for r in csv.DictReader(open(os.path.join(d, "phys_events.csv"))):
        ev[r["scene"]].append(r)
    return rows, ev


def report_rail(d):
    """Кузов в покое с ограждением внутри: плоскость ограждения пересекает основание кузова (pen > 0.1 м) и нижняя точка кузова ниже верха ограждения"""
    rows, ev = load(d)
    n = bad = 0
    for sc, bodies in rows.items():
        L = bodies.get("A")
        if not sc.startswith("rail") or not L:
            continue
        f = L[-1]
        px, py, pz = float(f["px"]), float(f["py"]), float(f["pz"])
        fx, fy, fz = float(f["fx"]), float(f["fy"]), float(f["fz"])
        ux, uy, uz = float(f["ux"]), float(f["uy"]), float(f["uz"])
        rx, ry, rz = fy * uz - fz * uy, fz * ux - fx * uz, fx * uy - fy * ux
        v = math.sqrt(sum(float(f[k]) ** 2 for k in ("vx", "vy", "vz")))
        u = (px - RAIL_P0[0]) * RAIL_N[0] + (py - RAIL_P0[1]) * RAIL_N[1]
        ext = abs(fx * RAIL_N[0] + fy * RAIL_N[1]) * HL + abs(rx * RAIL_N[0] + ry * RAIL_N[1]) * HW + abs(ux * RAIL_N[0] + uy * RAIL_N[1]) * HH
        low = pz - RAIL_Z0 - (abs(fz) * HL + abs(rz) * HW + abs(uz) * HH)
        late = [r for r in L if float(r["t"]) >= float(f["t"]) - 1.5]
        moved = max(math.hypot(float(r["px"]) - px, float(r["py"]) - py) for r in late)
        rest = v < 0.5 and moved < 0.3
        pen = ext - abs(u)
        inside = [e for e in ev[sc] if e["kind"] == "inside"]
        n += 1
        flag = rest and pen > 0.1 and low < 1.4
        bad += flag
        print("%-26s rest %d pen %5.2f low %5.2f u %+5.2f upz %5.2f inside_frames %3d %s" % (sc, rest, pen, low, u, uz, len(inside), "STRADDLE" if flag else ""))
    print("RUN %s scenes %d straddle %d" % (d, n, bad))


def report_pile(d):
    """Кучи: макс. скорость и угловая скорость, NaN в позе/скорости, событие nan, выход игры (файл FAILED, w, warn.log)"""
    for name in ("FAILED", "w", "warn.log"):
        p = os.path.join(d, name)
        if os.path.exists(p):
            print("file %s: %s" % (name, open(p, errors="replace").read().strip().replace("\n", " | ")[:300]))
    rows, ev = load(d)
    bad = 0
    for sc, bodies in rows.items():
        vmax = wmax = 0.0
        nan = 0
        for L in bodies.values():
            for r in L:
                try:
                    v = [float(r[k]) for k in ("vx", "vy", "vz")]
                    w = [float(r[k]) for k in ("wx", "wy", "wz")]
                except ValueError:
                    nan += 1
                    continue
                if any(math.isnan(a) or math.isinf(a) for a in v + w):
                    nan += 1
                    continue
                vmax = max(vmax, math.sqrt(sum(a * a for a in v)))
                wmax = max(wmax, math.sqrt(sum(a * a for a in w)))
        nanev = sum(1 for e in ev[sc] if e["kind"] == "nan")
        flag = nan or nanev or vmax > 100
        bad += bool(flag)
        print("%-24s bodies %d vmax %6.1f wmax %6.1f nan %d nanev %d %s" % (sc, len(bodies), vmax, wmax, nan, nanev, "BAD" if flag else ""))
    print("RUN %s scenes %d bad %d" % (d, len(rows), bad))


if __name__ == "__main__":
    if len(sys.argv) >= 3 and sys.argv[1] == "gen":
        print("\n".join(gen_rail() if sys.argv[2] == "rail" else gen_pile()))
    elif len(sys.argv) >= 4 and sys.argv[1] == "report":
        for d in sys.argv[3:]:
            (report_rail if sys.argv[2] == "rail" else report_pile)(d)
    else:
        print(__doc__)
