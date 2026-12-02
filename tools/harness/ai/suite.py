"""Набор сцен поведения AI: прогон на одном или нескольких exe, таблица метрик с порогами.

  python tools/harness/ai/suite.py --exe main=build/king_harness --exe branch=other/king_harness \
      --runs-dir runs --game-dir GAME [--scenes a b c] [--jobs 2] [--report report.txt]

Прогон каждой сцены: ai_run.py. Метрики - analyze.py. Пороги RULES ниже: машина трафика
не должна стоять без причины, ползти, налезать на другие кузова, ехать против хода и
появляться или исчезать на виду; игрока как препятствие она объезжает или ждёт, не въезжая в него.
Статус PASS/FAIL по каждой строке; итог по сцене - FAIL, если упало любое правило.
"""

import argparse
import json
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import ai_run  # noqa: E402
import analyze  # noqa: E402

# метрика: (максимум, почему так)
RULES = {
    'unexplained_stops': (0, 'простой от 3 с без препятствия впереди в 30 м и без узла-стопа - всегда ошибка: так игрок видит "встала ни с того ни с сего"'),
    'crawl': (0, 'ползёт медленнее трети скорости дороги 4 с без препятствия в 40 м'),
    'follow_slow': (0, 'едет за лидером, которого не видно ни по геометрии, ни в 60 м, медленнее трети скорости дороги 4 с'),
    'follow_false_leader': (0, 'тормозит до скорости лидера перед встречной или машиной соседней полосы, не мешающей её пути'),
    'junction_deadlock': (0, 'две и больше машин стоят у узла вместе дольше 20 с'),
    'ai_overlap_old': (0, 'два AI-кузова пересекаются: физика растаскивает их и они взбираются друг на друга'),
    'ai_overlap_young': (0, 'то же, но с первой секунды жизни: наложение при появлении'),
    'player_ram': (0, 'машина AI въехала в игрока на скорости сближения больше 3 м/с'),
    'wrong_way': (0, 'едет против хода своей записи дольше 2 с'),
    'verge_stuck': (0, 'машина стоит 3 с и дольше за полем дороги дальше 1 м (застряла на откосе): так игрок видит машину трафика на склоне'),
    'offroad': (0, 'вылет за поля дороги больше 1 м дольше 2 с'),
    'despawn_view': (0, 'машина исчезла в поле зрения ближе 120 м'),
    'popin_view': (0, 'машина возникла в поле зрения ближе 120 м'),
    'long_waits': (0, 'простой от 15 с: на перекрёстке это затор, на дороге - застрявшая очередь'),
}
# сцены, где простой за стоящей машиной или игроком задан самой сценой
SCENE_RULES = {
    'stopped_view': {'long_waits': None},
    'stopped_hidden': {'long_waits': None},
    'player_lane_toward': {'long_waits': None},
    'player_lane_behind': {'long_waits': None},
    'player_crossways': {'long_waits': None},
}
# за стоящей на пути машиной ожидание не должно быть вечным: объезд или ожидание не дольше
MAX_WAIT_BEHIND_PLAYER = 25.0
# у перекрёстка за окно сцены должно побывать не меньше стольких разных машин
MIN_NODE_CARS = 3

SCENES_DIR = os.path.join(HERE, 'scenes')
ALL = ['free_straight', 'stopped_view', 'stopped_hidden', 'follow_release', 'player_lane_toward', 'player_lane_behind',
       'player_crossways', 'player_shoulder', 'oncoming_narrow', 'tunnel', 'dense', 'spawn_near',
       'j904', 'j795', 'j168', 'j68', 'j807', 'j867']


def run_one(args, exe_name, exe, scene):
    name = '%s_%s' % (exe_name, scene)
    cmd = [sys.executable, os.path.join(HERE, 'ai_run.py'), '--scene', os.path.join(SCENES_DIR, scene + '.txt'), '--name', name,
           '--exe', exe, '--runs-dir', args.runs_dir]
    if args.game_dir:
        cmd += ['--game-dir', args.game_dir]
    if args.settings:
        cmd += ['--settings', args.settings]
    if args.dev:
        cmd += ['--dev', args.dev]
    if not args.no_run:
        subprocess.run(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    run = os.path.join(args.runs_dir, name)
    if not os.path.exists(os.path.join(run, 'ai.csv')) or os.path.exists(os.path.join(run, 'FAILED')):
        return {'error': 'no ai.csv or run failed'}
    meta = ai_run.parse_scene(os.path.join(SCENES_DIR, scene + '.txt'))[0]
    node = tuple(float(v) for v in meta['node'].split()) if 'node' in meta else None
    return analyze.analyze(run, node=node)


def engaged(scene, m):
    """Сцена вообще сработала? Иначе PASS ничего не значит. Возврат - причина или None."""
    if m['cars'] == 0:
        return 'нет ни одной машины с полной физикой'
    if scene.startswith('player_') and scene != 'player_shoulder' and m['engaged_player'] == 0:
        return 'ни одна машина не подошла к игроку ближе 60 м по своему пути'
    if scene in ('stopped_view', 'stopped_hidden', 'follow_release') and (m['engaged_stopped_events'] == 0 or m['engaged_queue'] == 0):
        return 'ни одна машина не подъехала к стоящей ближе 30 м'
    if scene.startswith('j') and m.get('junction_cars', 0) < MIN_NODE_CARS:
        return 'у узла меньше %d машин' % MIN_NODE_CARS
    return None


def verdict(scene, m):
    fails = []
    rules = dict(RULES)
    rules.update(SCENE_RULES.get(scene, {}))
    for key, rule in rules.items():
        if rule is None:
            continue
        if m.get(key, 0) > rule[0]:
            fails.append('%s=%s' % (key, m[key]))
    if m.get('wait_behind_player_max', 0) > MAX_WAIT_BEHIND_PLAYER and scene.startswith('player_'):
        fails.append('wait_behind_player_max=%s' % m['wait_behind_player_max'])
    return fails


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--exe', action='append', required=True, help='имя=путь к king_harness')
    p.add_argument('--runs-dir', required=True)
    p.add_argument('--game-dir')
    p.add_argument('--settings')
    p.add_argument('--dev')
    p.add_argument('--scenes', nargs='*', default=ALL)
    p.add_argument('--jobs', type=int, default=2)
    p.add_argument('--no-run', action='store_true', help='только разобрать готовые прогоны')
    p.add_argument('--report')
    args = p.parse_args()
    exes = [e.split('=', 1) for e in args.exe]
    jobs = [(n, x, s) for s in args.scenes for n, x in exes]
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = list(pool.map(lambda j: (j, run_one(args, *j)), jobs))
    table = {}
    for (n, x, s), m in results:
        table.setdefault(s, {})[n] = m
    keys = ['unexplained_stops', 'crawl', 'follow_slow', 'follow_false_leader', 'long_waits', 'junction_deadlock', 'ai_overlap_old', 'ai_overlap_young', 'player_ram', 'wrong_way', 'offroad', 'verge_stuck', 'despawn_view', 'popin_view']
    out = []
    names = [n for n, _ in exes]
    out.append('scene,exe,cars,' + ','.join(keys) + ',wait_max,min_gap_player,status')
    for s in args.scenes:
        for n in names:
            m = table[s][n]
            if 'error' in m:
                out.append('%s,%s,ERROR %s' % (s, n, m['error']))
                continue
            f = verdict(s, m)
            bad = engaged(s, m)
            status = 'INVALID ' + bad if bad else 'PASS' if not f else 'FAIL ' + ' '.join(f)
            out.append('%s,%s,%s,%s,%s,%s,%s' % (s, n, m['cars'], ','.join(str(m.get(k, '-')) for k in keys), m['wait_max'], m['min_gap_to_player_moving'], status))
    text = '\n'.join(out)
    print(text)
    if args.report:
        with open(args.report, 'w') as f:
            f.write(text + '\n\nПороги:\n')
            for k, (v, why) in RULES.items():
                f.write('  %s <= %s: %s\n' % (k, v, why))
        with open(args.report + '.json', 'w') as f:
            json.dump(table, f, indent=1)


if __name__ == '__main__':
    main()
