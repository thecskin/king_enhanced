"""Один прогон сцены поведения AI: сцена -> сценарий харнесса + скрипт AI -> run.py -> ai.csv.

Сцена - текстовый файл tools/harness/ai/scenes/<имя>.txt. Строки:
  #@ frames N          длина прогона в кадрах игры (33 мс)
  #@ tod H             час суток (по умолчанию 12), #@ weather W - wtarget (по умолчанию 1 - ясно)
  scn <строка>         строка сценария харнесса (ввод игрока: "g100 keydown Up")
  g<кадр> <команда>    команда зонда AI (см. AiProbe.cpp): density, goto, teleport, place, spawn,
                       hold, clear, log, dumpmap, mark
Параметры #@ ... и строки сцены подставляются как есть, поэтому сцена повторяема.
"""

import argparse
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
HARNESS = os.path.normpath(os.path.join(HERE, '..'))
RUN_PY = os.path.join(HARNESS, 'run.py')

# Выход из меню в игру: меню по кадрам от запуска, затем кадры игры
BOOT = ['20 key Escape', '40 key Escape', '60 key Escape', '80 key Escape', '100 key Escape', '120 key Escape',
        '140 key Escape', '160 key Escape', '200 key Return', '260 click 400 140']


def parse_scene(path):
    meta = {'frames': 3000, 'tod': 12, 'weather': 1}
    scn, ai = [], []
    with open(path, encoding='utf-8') as f:
        for raw in f:
            line = raw.strip()
            if not line:
                continue
            if line.startswith('#@'):
                key, _, value = line[2:].strip().partition(' ')
                meta[key] = int(value) if value.lstrip('-').isdigit() else value
            elif line.startswith('#'):
                continue
            elif line.startswith('scn '):
                scn.append(line[4:])
            else:
                ai.append(line)
    return meta, scn, ai


def write_files(scene, out_dir, shift=0):
    meta, scn, ai = parse_scene(scene)
    os.makedirs(out_dir, exist_ok=True)
    boot = list(BOOT)
    if shift:
        # другой кадр запуска игры - другое зерно трафика
        boot[-1] = '%d click 400 140' % (260 + shift)
    main = boot + ['g5 tod %s' % meta['tod'], 'g5 wtarget %s' % meta['weather']] + scn
    main.append('g%d quit' % meta['frames'])
    main_path = os.path.join(out_dir, 'scenario.txt')
    ai_path = os.path.join(out_dir, 'ai_script.txt')
    with open(main_path, 'w') as f:
        f.write('\n'.join(main) + '\n')
    with open(ai_path, 'w') as f:
        f.write('\n'.join(ai) + '\n')
    return main_path, ai_path, meta


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--scene', required=True, help='файл сцены')
    p.add_argument('--name', required=True, help='папка прогона в --runs-dir')
    p.add_argument('--exe', required=True)
    p.add_argument('--runs-dir', required=True)
    p.add_argument('--game-dir')
    p.add_argument('--settings', help='settings.json прогона (по умолчанию зафиксированный)')
    p.add_argument('--api', default='gl')
    p.add_argument('--dev', help='папка с config/dev/*.json (настройки разработки)')
    p.add_argument('--timeout', type=int, default=7200)
    p.add_argument('--seed-shift', type=int, default=0, help='сдвиг начала сценария в кадрах: другое зерно трафика')
    args, extra = p.parse_known_args()
    out = os.path.abspath(os.path.join(args.runs_dir, args.name))
    os.makedirs(out, exist_ok=True)
    main_path, ai_path, meta = write_files(args.scene, os.path.join(out, 'in'), args.seed_shift)
    cmd = [sys.executable, RUN_PY, '--name', args.name, '--script', main_path, '--api', args.api, '--exe', args.exe,
           '--runs-dir', args.runs_dir, '--timeout', str(args.timeout),
           '--env', 'KING_AI_SCRIPT=' + ai_path, '--env', 'KING_AI_OUT=' + out]
    if args.game_dir:
        cmd += ['--game-dir', args.game_dir]
    if args.settings:
        cmd += ['--settings', args.settings]
    if args.dev:
        cmd += ['--dev', args.dev]
    return subprocess.call(cmd + extra)


if __name__ == '__main__':
    sys.exit(main())
