#!/usr/bin/env python3
"""Набор сцен столкновений: прогон, метрики, отчёт, сравнение двух exe.

  python tools/harness/collisions/suite.py run --exe build-harness/king_harness --tag base
  python tools/harness/collisions/suite.py run --exe other/king_harness --tag new --jobs 2
  python tools/harness/collisions/suite.py report --tags base new          # таблица, пороги
  python tools/harness/collisions/suite.py list                            # сцены набора

Прогон: сцены группируются по --per-batch в сценарии (одна загрузка игры на пачку), пачки идут
через tools/harness/run.py. --wrap "<команда>" оборачивает вызов run.py (например запуск на
Xvfb); внутри команды вызов подставляется на место "{cmd}" или дописывается в конец.
Результаты - в <runs-dir>/<tag>_b<N>/ (phys.csv, phys_events.csv, harness.log) и
<runs-dir>/<tag>.json (метрики и нарушения по сценам)."""
import argparse
import concurrent.futures
import json
import os
import shlex
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import metrics  # noqa: E402
import scenes  # noqa: E402

RUN_PY = os.path.join(HERE, "..", "run.py")
FPS = 62.5  # по --step пересчитывается в main()
# вступление сценария: меню до начала игры (как в tools/harness/scenarios)
PRELUDE = ["%d key Escape" % f for f in range(20, 161, 20)] + ["200 key Return", "260 click 400 140"]
START = 30
TRAVEL_HOPS = 90
TRAVEL_STEP = 12
GAP = 40


def write_script(path, batch):
    lines = list(PRELUDE)
    g = START
    if batch[0].get("place") in scenes.PLACES:
        # переезд к месту по дорожной сети: одна остановка за вызов, около 60 вызовов
        x, y, z, yaw = scenes.PLACES[batch[0]["place"]]
        for i in range(TRAVEL_HOPS):
            lines.append("g%d goto %s %s %s %s" % (g, x, y, z, yaw))
            g += TRAVEL_STEP
        g += TRAVEL_STEP
    for n, sc in enumerate(batch):
        if n and sc.get("place") in ("road", "curve"):
            # сцена на дороге: предыдущая могла кончиться за обочиной, вне загруженных проб земли - назад на место
            x, y, z, yaw = scenes.PLACES[sc["place"]]
            lines.append("g%d teleport %s %s %s %s" % (g, x, y, z, yaw))
            g += 12
        cmd = sc["cmd"].replace(",x=", ",x=") + ",id=%s,secs=%s,fps=%s" % (sc["name"], sc["secs"], FPS)
        # id=... разбирается в команде как текст; фильтры maxm/minm уже в cmd
        lines.append("g%d phys %s" % (g, cmd))
        for dt, verb, key in sc.get("keys", ()):
            lines.append("g%d %s %s" % (g + int(dt * FPS), verb, key))
        g += int(sc["secs"] * FPS) + GAP
    lines.append("g%d quit" % g)
    open(path, "w").write("\n".join(lines) + "\n")
    return g


def run_batch(args, tag, idx, batch):
    runs = os.path.abspath(args.runs_dir)
    os.makedirs(runs, exist_ok=True)
    name = "%s_b%d" % (tag, idx)
    script = os.path.join(runs, name + ".txt")
    write_script(script, batch)
    cmd = [sys.executable, RUN_PY, "--name", name, "--script", script, "--api", args.api, "--step", str(args.step), "--scale", "0.5",
           "--exe", os.path.abspath(args.exe), "--game-dir", args.game_dir, "--runs-dir", runs, "--timeout", str(args.timeout)]
    if args.settings:
        cmd += ["--settings", args.settings]
    car = args.car or scenes.SET_CAR.get(getattr(args, "set", None) or "")
    if car:
        cmd += ["--car", car]
    if args.dev:
        cmd += ["--dev", os.path.abspath(args.dev)]
    text = " ".join(shlex.quote(c) for c in cmd)
    if args.wrap:
        text = args.wrap.replace("{cmd}", text) if "{cmd}" in args.wrap else args.wrap + " " + text
    t = time.time()
    env = dict(os.environ)
    env.update(scenes.SET_ENV.get(getattr(args, "set", None) or "", {}))
    for kv in getattr(args, "env", None) or []:
        k, v = kv.split("=", 1)
        env[k] = v
    # пути вывода проб, которые не лежат рядом с phys.csv (hitch.csv и t144.csv пишутся в KING_T144_DIR)
    env["KING_T144_DIR"] = os.path.join(runs, name)
    os.makedirs(os.path.join(runs, name), exist_ok=True)
    p = subprocess.run(text, shell=True, capture_output=True, text=True, env=env)
    ok = os.path.exists(os.path.join(runs, name, "phys.csv"))
    print("batch %s: %s %.0fs" % (name, "ok" if ok else "FAILED\n" + p.stdout[-600:] + p.stderr[-400:], time.time() - t), flush=True)
    return name, ok


def select(args):
    if getattr(args, "set", None):
        sc = scenes.set_build(args.set, tuple(args.variants))
        if args.only:
            sc = [s for s in sc if any(o in s["name"] for o in args.only)]
        return sc
    if getattr(args, "cars", False) or getattr(args, "walls", False):
        sc = scenes.car_build(tuple(args.variants), args.walls)
    else:
        sc = scenes.gate_build(tuple(args.variants), args.modes) if args.gate else scenes.build()
    if args.only:
        sc = [s for s in sc if any(o in s["name"] for o in args.only)]
    return sc


def cmd_run(args):
    sc = select(args)
    bs = scenes.batches(sc, args.per_batch)
    with concurrent.futures.ThreadPoolExecutor(args.jobs) as ex:
        futs = [ex.submit(run_batch, args, args.tag, i, b) for i, b in enumerate(bs)]
        done = [f.result() for f in futs]
    result = {}
    runs = os.path.abspath(args.runs_dir)
    for (name, ok), batch in zip(done, bs):
        if not ok:
            for s in batch:
                result[s["name"]] = {"metrics": {"scene": s["name"], "group": s["group"], "error": "прогон не удался"}, "bad": [("run", "failed", "")]}
            continue
        rows, ev = metrics.load(os.path.join(runs, name))
        for s in batch:
            m = metrics.analyse(s, rows.get(s["name"], {}), ev.get(s["name"], []))
            result[s["name"]] = {"metrics": m, "bad": metrics.verdict(s, m)}
    json.dump(result, open(os.path.join(runs, args.tag + ".json"), "w"), indent=1, default=str)
    print("saved", args.tag + ".json", "scenes", len(result), "fail", sum(1 for v in result.values() if v["bad"]))


def cmd_reanalyse(args):
    """Метрики и проверки заново по готовым phys.csv прогона (после правки порогов или метрик)"""
    runs = os.path.abspath(args.runs_dir)
    byname = {s["name"]: s for s in scenes.gate_build((0, 1, 2), True) + scenes.build()}
    result = {}
    for d in sorted(os.listdir(runs)):
        if d.startswith(args.tag + "_b") and os.path.exists(os.path.join(runs, d, "phys.csv")):
            rows, ev = metrics.load(os.path.join(runs, d))
            for name in rows:
                if name in byname:
                    m = metrics.analyse(byname[name], rows[name], ev.get(name, []))
                    result[name] = {"metrics": m, "bad": metrics.verdict(byname[name], m)}
    for name, s in byname.items():
        if name not in result:
            result[name] = {"metrics": {"scene": name, "group": s["group"], "error": "нет данных"}, "bad": [("run", "no data", "")]}
    json.dump(result, open(os.path.join(runs, args.tag + ".json"), "w"), indent=1, default=str)
    print("saved", args.tag + ".json", "scenes", len(result), "fail", sum(1 for v in result.values() if v["bad"]))


FIELDS = [("t_c", "contact_t", "%.2f"), ("vcl", "vclose", "%.1f"), ("yawA", "yaw_A", "%.2f"), ("yawB", "yaw_B", "%.2f"), ("vzA", "vzmax_A", "%.2f"),
          ("hopA", "hop_A", "%.2f"), ("Er", "energy_ratio", "%.2f"), ("rest", "rest_time", "%.1f"), ("clmb", "climb", "%.2f"),
          ("decl", "slide_decel", "%.1f"), ("rbnd", "rebound", "%.2f"), ("bud", "budget", "%d"), ("dmgA", "dmg_A", "%.0f"), ("dmgB", "dmg_B", "%.0f")]


def fmt(m, key, f):
    v = m.get(key)
    return "-" if v is None else (f % v)


def cmd_report(args):
    runs = os.path.abspath(args.runs_dir)
    data = {t: json.load(open(os.path.join(runs, t + ".json"))) for t in args.tags}
    names = []
    for t in args.tags:
        for n in data[t]:
            if n not in names:
                names.append(n)
    out = []
    for t in args.tags:
        out.append("== %s ==" % t)
        out.append("%-24s %-5s " % ("scene", "res") + " ".join("%6s" % f[0] for f in FIELDS) + "  fails")
        for n in names:
            e = data[t].get(n)
            if not e:
                continue
            m = e["metrics"]
            res = "PASS" if not e["bad"] else "FAIL"
            out.append("%-24s %-5s " % (n, res) + " ".join("%6s" % fmt(m, k, f) for _, k, f in FIELDS) + "  " + ", ".join("%s=%s(>%s)" % tuple(b) for b in e["bad"]))
        out.append("pass %d / %d" % (sum(1 for n in names if n in data[t] and not data[t][n]["bad"]), len([n for n in names if n in data[t]])))
        out.append("")
    if len(args.tags) >= 2:
        out.append("== compare: " + " vs ".join(args.tags) + " ==")
        for n in names:
            rs = ["PASS" if n in data[t] and not data[t][n]["bad"] else ("FAIL" if n in data[t] else "-") for t in args.tags]
            if len(set(rs)) > 1:
                out.append("%-24s " % n + " ".join("%-5s" % r for r in rs))
    text = "\n".join(out)
    print(text)
    if args.out:
        open(args.out, "w").write(text + "\n")


def cmd_list(args):
    for s in select(args):
        print("%-24s %-9s %s" % (s["name"], s["group"], s["cmd"]))


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="verb", required=True)
    r = sub.add_parser("run")
    r.add_argument("--exe", required=True)
    r.add_argument("--tag", required=True)
    r.add_argument("--runs-dir", default="build-harness/runs/collisions")
    r.add_argument("--game-dir", default=os.environ.get("KING_GAME_DIR", ""))
    r.add_argument("--settings")
    r.add_argument("--car", help="машина игрока (KING_HARNESS_CAR): имя записи evehicles.sch или узла техники, например BmwM5")
    r.add_argument("--dev", help="папка с config/dev/*.json для прогона (параметры физики)")
    r.add_argument("--api", default="d3d11", choices=("d3d11", "gl"))
    r.add_argument("--step", type=int, default=16, help="шаг кадра харнесса, мс (16 - 62.5 кадра/с)")
    r.add_argument("--jobs", type=int, default=2)
    r.add_argument("--per-batch", type=int, default=8)
    r.add_argument("--timeout", type=int, default=3000)
    r.add_argument("--wrap")
    r.add_argument("--only", nargs="*")
    r.add_argument("--gate", action="store_true", help="сцены гейтов KE127 (scenes.GATE_SCENES) с вариантами --variants")
    r.add_argument("--modes", action="store_true", help="сцены режимов поверхности (лёгкая машина, BMW) вместо основного набора")
    r.add_argument("--cars", action="store_true", help="сцены для настоящей машины игрока (scenes.CAR_SCENES): ровная земля и асфальт")
    r.add_argument("--walls", action="store_true", help="стены и склоны для тяжёлой машины (scenes.WALL_SCENES)")
    r.add_argument("--variants", nargs="+", type=int, default=[0, 1, 2])
    r.add_argument("--set", choices=scenes.SET_NAMES, help="KE155: набор сцен матрицы (scenes.set_build), машина и окружение набора берутся из SET_CAR / SET_ENV")
    r.add_argument("--env", nargs="*", help="KEY=VALUE для процесса игры (KING_HARNESS_FAULT=kick и др.)")
    r.set_defaults(fn=cmd_run)
    q = sub.add_parser("report")
    q.add_argument("--tags", nargs="+", required=True)
    q.add_argument("--runs-dir", default="build-harness/runs/collisions")
    q.add_argument("--out")
    q.set_defaults(fn=cmd_report)
    ra = sub.add_parser("reanalyse")
    ra.add_argument("--tag", required=True)
    ra.add_argument("--runs-dir", default="build-harness/runs/collisions")
    ra.add_argument("--step", type=int, default=16)
    ra.set_defaults(fn=cmd_reanalyse)
    l = sub.add_parser("list")
    l.add_argument("--only", nargs="*")
    l.set_defaults(fn=cmd_list)
    a = p.parse_args()
    global FPS
    FPS = metrics.FPS = 1000.0 / getattr(a, "step", 16)
    a.fn(a)


if __name__ == "__main__":
    main()
