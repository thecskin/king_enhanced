"""Прогон сцены ИИ по нескольким зёрнам (по умолчанию 36 зёрен клеверной развязки): ai_run.py на каждое зерно, до --jobs одновременно.

  python tools/harness/ai/run36.py --exe E --build main --runs-dir R --game-dir G [--scene cloverleaf] [--tag cl] [--step 33] [--wrap W]
  python tools/harness/ai/gate.py --runs-dir R --build main --seeds36

Шаг кадра сцены ИИ - 33 мс (кадры сцены считаются по 33 мс, KING_HARNESS_STEP по умолчанию); --step меняет его, номера кадров сцены при этом
остаются кадрами игры, поэтому длина прогона в секундах меняется.
"""
import argparse
import concurrent.futures
import os
import shlex
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gate  # noqa: E402


def one(args, seed):
    name = '%s_%s_s%d' % (args.build, args.tag, seed)
    out = os.path.join(args.runs_dir, name)
    if os.path.exists(os.path.join(out, 'ai.csv')) and not args.force:
        return name, 'skip'
    cmd = [sys.executable, os.path.join(HERE, 'ai_run.py'), '--scene', os.path.join(HERE, 'scenes', args.scene + '.txt'), '--name', name,
           '--exe', os.path.abspath(args.exe), '--runs-dir', args.runs_dir, '--game-dir', args.game_dir, '--seed-shift', str(seed)]
    if args.settings:
        cmd += ['--settings', args.settings]
    if args.step:
        cmd += ['--step', str(args.step)]
    text = ' '.join(shlex.quote(c) for c in cmd)
    if args.wrap:
        text = args.wrap + ' ' + text
    env = dict(os.environ)
    for kv in args.env or []:
        k, v = kv.split('=', 1)
        env[k] = v
    p = subprocess.run(text, shell=True, capture_output=True, text=True, env=env)
    open(out + '.out', 'w').write(p.stdout + p.stderr)
    return name, 'ok' if os.path.exists(os.path.join(out, 'ai.csv')) else 'FAILED'


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--exe', required=True)
    p.add_argument('--build', required=True)
    p.add_argument('--runs-dir', required=True)
    p.add_argument('--game-dir', required=True)
    p.add_argument('--settings')
    p.add_argument('--scene', default='cloverleaf')
    p.add_argument('--tag', default='cl')
    p.add_argument('--step', type=int)
    p.add_argument('--wrap')
    p.add_argument('--jobs', type=int, default=2)
    p.add_argument('--seeds', nargs='+', type=int)
    p.add_argument('--env', nargs='*')
    p.add_argument('--force', action='store_true')
    args = p.parse_args()
    args.runs_dir = os.path.abspath(args.runs_dir)
    os.makedirs(args.runs_dir, exist_ok=True)
    seeds = args.seeds or list(gate.SEEDS36)
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as ex:
        for name, st in ex.map(lambda s: one(args, s), seeds):
            print(name, st, flush=True)


if __name__ == '__main__':
    main()
