"""Пороги клеверной развязки по нескольким зёрнам: сводка и PASS/FAIL по строкам C1-C6.

  python tools/harness/ai/gate.py --runs-dir RUNS --build main --build ai ...

Прогоны: RUNS/<build>_cl_s<зерно> (ai_run.py с --seed-shift <зерно> на сцене cloverleaf). Пороги заданы
скоростью на 100 машин, а не счётом: счёт на одном зерне хаотичен, любое возмущение меняет, какие машины застрянут.
"""

import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import analyze  # noqa: E402

SEEDS = (0, 9, 18, 27, 36, 45)
# ключ: (порог на 100 машин, описание)
PER_100 = {
    'verge_stuck': (1.0, 'C1 застряла за полем дороги (3 с и дольше, дальше 1 м)'),
    'offroad': (1.5, 'C2 вылет за поля дороги'),
    'unexplained_stops': (1.5, 'C4 простой без причины'),
    'ai_overlap_old': (1.5, 'C5 наложение кузовов'),
    'wrong_way': (1.0, 'C6 против хода'),
}
MAX_STUCK_PER_SEED = 2
MAX_LONG_WAITS_PER_SEED = 1.0 / 6.0
MAX_WAIT = 60.0


def gate(runs_dir, build, seeds=SEEDS):
    tot = {}
    per_seed = []
    wmax = 0.0
    n = 0
    for s in seeds:
        run = os.path.join(runs_dir, '%s_cl_s%d' % (build, s))
        if not os.path.exists(os.path.join(run, 'ai.csv')):
            continue
        m = analyze.analyze(run)
        n += 1
        for k in ('cars', 'long_waits') + tuple(PER_100):
            tot[k] = tot.get(k, 0) + m.get(k, 0)
        per_seed.append(m.get('verge_stuck', 0))
        wmax = max(wmax, m.get('wait_max', 0))
    if n == 0:
        return None
    cars = max(tot['cars'], 1)
    rows = []
    for k, (limit, text) in PER_100.items():
        rate = 100.0 * tot[k] / cars
        ok = rate <= limit and (k != 'verge_stuck' or max(per_seed) <= MAX_STUCK_PER_SEED)
        rows.append((text, '%d (%.2f на 100 машин, порог %.1f)' % (tot[k], rate, limit), ok))
    ok = tot['long_waits'] <= n * MAX_LONG_WAITS_PER_SEED and wmax <= MAX_WAIT
    rows.append(('C3 простой от 15 с', '%d на %d зёрен, максимум %.0f с (порог 1 на 6 зёрен и 60 с)' % (tot['long_waits'], n, wmax), ok))
    return n, cars, per_seed, rows


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--runs-dir', required=True)
    p.add_argument('--build', action='append', required=True)
    args = p.parse_args()
    for b in args.build:
        g = gate(args.runs_dir, b)
        if g is None:
            print(b, ': нет прогонов')
            continue
        n, cars, per_seed, rows = g
        print('%s: зёрен %d, машин %d, застрявших по зёрнам %s' % (b, n, cars, per_seed))
        for text, val, ok in rows:
            print('  %-4s %s: %s' % ('PASS' if ok else 'FAIL', text, val))


if __name__ == '__main__':
    main()
