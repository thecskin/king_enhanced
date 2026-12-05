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
# 36 зёрен для хаотических счётов (KE154): 18 с шагом 9 от 0 и 18 с шагом 9 от 4
SEEDS36 = tuple(range(0, 162, 9)) + tuple(range(4, 158, 9))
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


WEDGE_WIN = 10.0     # окно, с
WEDGE_V = 1.5        # средняя скорость по журналу выше, м/с
WEDGE_FRAC = 0.2     # смещение меньше этой доли от скорость * окно: машина "стоит" при скорости (заклинило)


def wedged(run):
    """Число машин, стоящих на месте при скорости по журналу выше WEDGE_V дольше окна (KE133/139: пара борт к борту)"""
    import csv
    import collections
    cars = collections.defaultdict(list)
    with open(os.path.join(run, 'ai.csv'), newline='') as f:
        for r in csv.DictReader(f):
            cars[int(r['id'])].append((float(r['t']), float(r['speed']), float(r['x']), float(r['y'])))
    bad = 0
    for rows in cars.values():
        i = 0
        hit = False
        for j in range(len(rows)):
            while rows[j][0] - rows[i][0] > WEDGE_WIN:
                i += 1
            if rows[j][0] - rows[i][0] >= WEDGE_WIN - 0.5:
                v = sum(r[1] for r in rows[i:j + 1]) / (j - i + 1)
                d = ((rows[j][2] - rows[i][2]) ** 2 + (rows[j][3] - rows[i][3]) ** 2) ** 0.5
                if v > WEDGE_V and d < WEDGE_FRAC * v * WEDGE_WIN:
                    hit = True
                    break
        bad += hit
    return bad


def physinv(run):
    """Сводка инвариантов физики из harness.log: вложенные входы RunStep и откаты бюджета за прогон"""
    import re
    try:
        text = open(os.path.join(run, 'harness.log')).read()
    except OSError:
        return {}
    m = re.search(r'physinv total steps (\d+) nest (\d+) nestmax (\d+) rollback (\d+) keep (\d+)', text)
    return dict(zip(('steps', 'nest', 'nestmax', 'rollback', 'keep'), map(int, m.groups()))) if m else {}


def totals(runs_dir, build, seeds=SEEDS, tag='cl'):
    """Суммы по зёрнам: (n зёрен, словарь счётов, застрявших по зёрнам, максимум простоя) или None без прогонов"""
    tot = {}
    per_seed = []
    wmax = 0.0
    n = 0
    for s in seeds:
        run = os.path.join(runs_dir, '%s_%s_s%d' % (build, tag, s))
        if not os.path.exists(os.path.join(run, 'ai.csv')):
            continue
        m = analyze.analyze(run)
        m['wedged'] = wedged(run)
        for k, v in physinv(run).items():
            m['inv_' + k] = v
        n += 1
        for k in ('cars', 'long_waits', 'wedged', 'inv_nest', 'inv_rollback') + tuple(PER_100):
            tot[k] = tot.get(k, 0) + m.get(k, 0)
        per_seed.append(m.get('verge_stuck', 0))
        wmax = max(wmax, m.get('wait_max', 0))
    if n == 0:
        return None
    return n, tot, per_seed, wmax


def gate(runs_dir, build, seeds=SEEDS, tag='cl'):
    t = totals(runs_dir, build, seeds, tag)
    if t is None:
        return None
    n, tot, per_seed, wmax = t
    cars = max(tot['cars'], 1)
    rows = []
    for k, (limit, text) in PER_100.items():
        rate = 100.0 * tot[k] / cars
        ok = rate <= limit and (k != 'verge_stuck' or max(per_seed) <= MAX_STUCK_PER_SEED)
        rows.append((text, '%d (%.2f на 100 машин, порог %.1f)' % (tot[k], rate, limit), ok))
    ok = tot['long_waits'] <= n * MAX_LONG_WAITS_PER_SEED and wmax <= MAX_WAIT
    rows.append(('C7 заклинило (стоит при скорости, 10 с)', '%d (%.2f на 100 машин, порог 0)' % (tot['wedged'], 100.0 * tot['wedged'] / cars), tot['wedged'] == 0))
    rows.append(('C8 вложенных входов RunStep', '%d, откатов бюджета %d (справочно; порог 0 вложенных)' % (tot['inv_nest'], tot['inv_rollback']), tot['inv_nest'] == 0))
    rows.append(('C3 простой от 15 с', '%d на %d зёрен, максимум %.0f с (порог 1 на 6 зёрен и 60 с)' % (tot['long_waits'], n, wmax), ok))
    return n, cars, per_seed, rows


# Сравнение с базой: счёт на 100 машин не должен быть выше базы больше чем на NOISE_SIGMA пуассоновых отклонений базы
# (счёт хаотичен: возмущение меняет, какие машины застрянут). Абсолютные пороги C1-C7 основная ветка не проходит
# (KE155/AI36.txt), поэтому гейт этапа - "не хуже базы"; ниже базы - улучшение.
NOISE_SIGMA = 2.0
COMPARE_KEYS = (('verge_stuck', 'C1 застряла за полем дороги'), ('offroad', 'C2 вылет за поля дороги'), ('unexplained_stops', 'C4 простой без причины'),
                ('ai_overlap_old', 'C5 наложение кузовов'), ('wrong_way', 'C6 против хода'), ('wedged', 'C7 заклинило'), ('long_waits', 'C3 простой от 15 с'))


def compare(runs_dir, build, base_dir, base_build, seeds, tag='cl'):
    """Строки (текст, значение, не хуже базы) по тем же зёрнам: кандидат против базы. None - нет прогонов у одной из сторон"""
    c = totals(runs_dir, build, seeds, tag)
    b = totals(base_dir, base_build, seeds, tag)
    if c is None or b is None:
        return None
    (nc, tc, _, wc), (nb, tb, _, wb) = c, b
    rows = []
    for k, text in COMPARE_KEYS:
        rc = 100.0 * tc.get(k, 0) / max(tc['cars'], 1)
        rb = 100.0 * tb.get(k, 0) / max(tb['cars'], 1)
        lim = rb + NOISE_SIGMA * 100.0 * (max(tb.get(k, 0), 1) ** 0.5) / max(tb['cars'], 1)
        rows.append((text, '%d (%.2f на 100 машин) против базы %d (%.2f), допуск до %.2f' % (tc.get(k, 0), rc, tb.get(k, 0), rb, lim), rc <= lim))
    rows.append(('максимум простоя', '%.0f с против базы %.0f с' % (wc, wb), wc <= max(wb, MAX_WAIT)))
    return nc, nb, tc['cars'], tb['cars'], rows


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--runs-dir', required=True)
    p.add_argument('--build', action='append', required=True)
    p.add_argument('--seeds36', action='store_true', help='36 зёрен вместо 6')
    p.add_argument('--tag', default='cl', help='имя сцены в именах прогонов <build>_<tag>_s<зерно>')
    p.add_argument('--base-runs-dir', help='режим сравнения: папка прогонов базы (гейт этапа "не хуже базы")')
    p.add_argument('--base-build', default='main', help='имя базы в --base-runs-dir')
    args = p.parse_args()
    if args.base_runs_dir:
        for b in args.build:
            g = compare(args.runs_dir, b, args.base_runs_dir, args.base_build, SEEDS36 if args.seeds36 else SEEDS, args.tag)
            if g is None:
                print(b, ': нет прогонов у кандидата или базы')
                continue
            nc, nb, cc, cb, rows = g
            print('%s против %s: зёрен %d/%d, машин %d/%d (база - пока число машин не совпадает, сравнение осторожное)' % (b, args.base_build, nc, nb, cc, cb))
            for text, val, ok in rows:
                print('  %-4s %s: %s' % ('PASS' if ok else 'FAIL', text, val))
        return
    for b in args.build:
        g = gate(args.runs_dir, b, SEEDS36 if args.seeds36 else SEEDS, args.tag)
        if g is None:
            print(b, ': нет прогонов')
            continue
        n, cars, per_seed, rows = g
        print('%s: зёрен %d, машин %d, застрявших по зёрнам %s' % (b, n, cars, per_seed))
        for text, val, ok in rows:
            print('  %-4s %s: %s' % ('PASS' if ok else 'FAIL', text, val))


if __name__ == '__main__':
    main()
