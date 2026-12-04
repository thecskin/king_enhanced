#!/usr/bin/env python3
"""roadscan.py <harness.log> [min_frame]: прямые и повороты дорог по строкам "roadscan" команды phys roadscan
(сетка вокруг машины: дорога, сегмент, курс касательной, ширина, комната, параметр поверхности под осью).
Для каждой дороги с асфальтом (surf 1 или 5): самый длинный прямой участок (курс меняется не более чем на 1.5 градуса)
и поворот на 40..90 градусов на 40..120 м; печатается x y z курс - это координаты мест сцен в scenes.py (ROAD_*)."""
import collections
import math
import re
import sys

PAT = re.compile(r"roadscan g(\d+) road (-?\d+) seg (-?\d+) vec (-?\d+) t ([-\d.]+) x ([-\d.]+) y ([-\d.]+) z ([-\d.]+) hdg ([-\d.]+) width ([-\d.]+) room (\S+) surf (-?\d+)")


def dh(a, b):
    return (b - a + 180.0) % 360.0 - 180.0


def main():
    roads = collections.defaultdict(set)
    first = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for line in open(sys.argv[1], errors="replace"):
        m = PAT.match(line)
        if m and int(m[1]) >= first:
            roads[int(m[2])].add((int(m[3]), int(m[4]), float(m[5]), float(m[6]), float(m[7]), float(m[8]), float(m[9]), float(m[10]), m[11], int(m[12])))
    for rid, pts in sorted(roads.items()):
        p = sorted(pts)
        if len(p) < 25 or not {q[9] for q in p} & {1, 5}:
            continue
        xy = [(q[3], q[4], q[5], q[6]) for q in p]
        length = [0.0]
        for a, b in zip(xy, xy[1:]):
            length.append(length[-1] + math.hypot(b[0] - a[0], b[1] - a[1]))
        best, lo = (0.0, 0, 0), 0
        for hi in range(len(xy)):
            while max(abs(dh(xy[lo][3], xy[k][3])) for k in range(lo, hi + 1)) > 1.5:
                lo += 1
            if length[hi] - length[lo] > best[0]:
                best = (length[hi] - length[lo], lo, hi)
        curve = None
        for i in range(len(xy)):
            for j in range(i + 1, len(xy)):
                d = length[j] - length[i]
                if d > 120:
                    break
                t = abs(dh(xy[i][3], xy[j][3]))
                if d >= 40 and 40 <= t <= 90 and (curve is None or abs(t - 60) < abs(curve[2] - 60)):
                    curve = (i, j, t, d)
        s = xy[best[1]]
        print("road %d room %s width %.1f surf %s: straight %.0f m from %.1f %.1f %.1f hdg %.0f" % (rid, p[0][8], p[0][7], sorted({q[9] for q in p}), best[0], s[0], s[1], s[2], s[3]), end="")
        if curve:
            c = xy[curve[0]]
            print("; curve from %.1f %.1f %.1f hdg %.0f turn %.0f over %.0f m" % (c[0], c[1], c[2], c[3], curve[2], curve[3]))
        else:
            print()


main()
