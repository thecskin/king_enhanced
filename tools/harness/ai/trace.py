"""Журнал одной машины: python trace.py <прогон> <id> [t0 t1 [шаг]] - ключевые столбцы ai.csv."""
import csv
import sys

run, car = sys.argv[1], sys.argv[2]
t0 = float(sys.argv[3]) if len(sys.argv) > 3 else 0.0
t1 = float(sys.argv[4]) if len(sys.argv) > 4 else 1e9
step = int(sys.argv[5]) if len(sys.argv) > 5 else 1
cols = ['t', 'speed', 'free', 'desired', 'reason', 'limiter', 'stopdist', 'laneflags', 'state', 'mask', 'lat', 'slot', 'lane', 'ahead_gap', 'ahead_id', 'ahead_speed', 'player_dist']
print(' '.join('%-8s' % c[:8] for c in cols))
n = 0
with open(run + '/ai.csv', newline='') as f:
    for r in csv.DictReader(f):
        if r['id'] != car or not (t0 <= float(r['t']) <= t1):
            continue
        n += 1
        if n % step == 0:
            print(' '.join('%-8s' % r[c][:8] for c in cols))
