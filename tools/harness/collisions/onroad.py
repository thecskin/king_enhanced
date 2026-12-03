#!/usr/bin/env python3
"""onroad.py <tag> [<tag>...]: сцены asph_* прогона (runs/<tag>_b*/phys.csv): на асфальте ли машина. Дорога - ломаная оси
дороги 472 + 471 модуля ap (из roadscan, ширина 14 м, полуширина 7 м). Для каждой сцены: min up.z до первого выхода за кромку
(on), min up.z за всю запись (all), время выхода с дороги, скорость и положение в этот момент. Худший вариант по сцене."""
import csv, glob, math, os, sys
R = os.path.join(os.path.dirname(os.path.abspath(__file__)), "runs")
HALF = 7.0
LINE = [(-2850.0, -4596.8), (-2850.0, -4576.8), (-2850.0, -4556.8), (-2850.0, -4536.8), (-2850.0, -4516.8), (-2850.2, -4495.4), (-2850.5, -4492.1), (-2852.4, -4482.1), (-2853.5, -4478.3), (-2856.2, -4470.9), (-2858.3, -4466.4), (-2860.8, -4461.6), (-2862.8, -4458.2), (-2865.6, -4453.7), (-2867.6, -4450.8), (-2870.9, -4446.4), (-2872.6, -4444.3), (-2876.3, -4439.8), (-2878.0, -4437.9), (-2884.7, -4430.9), (-2885.0, -4430.6), (-2892.1, -4424.0), (-2894.4, -4422.0), (-2900.4, -4417.0), (-2904.8, -4413.7), (-2909.5, -4410.2), (-2916.1, -4405.6), (-2920.7, -4402.7), (-2926.5, -4399.1), (-2929.6, -4397.1), (-2932.9, -4395.0), (-2937.9, -4391.7), (-2942.6, -4388.3)]


def dist(px, py):
    best = 1e9
    for (ax, ay), (bx, by) in zip(LINE, LINE[1:]):
        dx, dy = bx - ax, by - ay
        t = max(0.0, min(1.0, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
        best = min(best, math.hypot(px - ax - t * dx, py - ay - t * dy))
    return best


def scenes(tag):
    out = {}
    for d in sorted(glob.glob(os.path.join(R, tag + "_b*", "phys.csv"))):
        for r in csv.DictReader(open(d)):
            if r["body"] == "A" and r["scene"].startswith("asph_"):
                out.setdefault(r["scene"], []).append(r)
    return out


def analyse(rows):
    on, allu, off = 1.0, 1.0, None
    for r in rows:
        up = float(r["uz"])
        allu = min(allu, up)
        if off is None:
            if dist(float(r["px"]), float(r["py"])) > HALF:
                off = float(r["t"])
            else:
                on = min(on, up)
    return on, allu, off


def main():
    tags = sys.argv[1:]
    data = {t: scenes(t) for t in tags}
    names = []
    for t in tags:
        for n in data[t]:
            b = n.split("~")[0]
            if b not in names:
                names.append(b)
    print("%-20s" % "scene (worst variant)", *["%-30s" % t for t in tags])
    for b in names:
        row = []
        for t in tags:
            res = [analyse(v) for n, v in data[t].items() if n.split("~")[0] == b]
            if not res:
                row.append("%-30s" % "-")
                continue
            on = min(r[0] for r in res)
            al = min(r[1] for r in res)
            offs = [r[2] for r in res if r[2] is not None]
            row.append("%-30s" % ("on %.2f all %.2f off %s" % (on, al, ("%.1fs" % min(offs)) if offs else "-")))
        print("%-20s" % b, *row)


main()
