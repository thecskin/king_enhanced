#!/usr/bin/env python3
"""Матрица проверки столкновений: сцена x шаг кадра -> метрики и PASS/FAIL (KE155). Одна команда - одна таблица.

  python3 matrix.py run   --exe E --tag main --game-dir G [--settings S --api gl --wrap W] [--dts 7 16 33 100] [--sets ...]
  python3 matrix.py controls --exe E --tag main ...      # положительные контроли метрик (неисправности харнесса и сцены найденных дефектов)
  python3 matrix.py table --tag main [--out FILE]        # таблица из готовых прогонов; метрика гейтит, только если её контроль сработал
  python3 matrix.py all   (run + controls + table)

Каждый набор сцен (scenes.set_build) идёт на каждом шаге кадра 7, 16, 33 и 100 мс; сцена берётся с вариантами 0, 1, 2
(хаотические сцены судятся долей провалов, а не одним прогоном). Пороги - metrics.THRESHOLDS, зафиксированы до первого
прогона основной ветки; их менять после снятия "до" нельзя без записи в RESULT.txt. Прогон ИИ (36 зёрен клеверной развязки) -
ai/gate.py, в эту таблицу не входит: matrix.py table --ai FILE дописывает его вывод.
"""
import argparse
import json
import os
import shlex
import statistics
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SUITE = os.path.join(HERE, "suite.py")
sys.path.insert(0, HERE)
import scenes  # noqa: E402

DTS = (7, 16, 33, 100)
# Заголовочная метрика группы и допуск разброса по шагу кадра (абсолютный, по медианам вариантов на каждом шаге)
HEAD = {"pair": ("vzmax_A", 1.0), "wall": ("climb", 0.5), "slide": ("slide_decel_mean", 3.0), "slidewall": ("climb", 0.5),
        "roll": ("min_up_A", 0.5), "land": ("min_up_A", 0.5), "trailer": ("art_peak", 15.0), "rail": ("inv_pen_rest", 0.3),
        "pile": ("inv_pen_max", 0.5), "item": ("item_speed_max", 5.0)}
# Какая метрика какой контролем проверена: метрика гейтит, только если контроль сработал (controls.json)
CONTROL_OF = {"nest": "nest", "rollback": "rollback", "budget": "rollback", "pen_rest": "pen", "pen_max": "pen", "inj_vz": "kick", "inj_e": "kick",
              "stall_A": "freeze", "stall_B": "freeze", "stall_C": "freeze", "hitch_gap": "hitch", "hitch_stretch": "hitch", "hitch_swing": "swing",
              "hitch_fold": "fold", "dt_spread": "swing"}
# Найденные дефекты -> сцены и метрика (README; полный список с источниками - KE155/RESULT.txt)
FINDINGS = [
    ("застрявшая машина ИИ (стоит при скорости)", "stall_*, ИИ: stuck (ai/gate.py), pair: wedge_*, queue_3_rest"),
    ("ИИ у обочины вне дороги", "ИИ: offroad (ai/gate.py, клеверная развязка)"),
    ("подбросы после удара боком/крышей", "inj_vz, inj_e, vz_A (pair, wall, slide, roll)"),
    ("перевёрнутая машина скользит как на льду / замерзает / проваливается", "slide_ice, stall_A, rollback, G5 sink (slide_*)"),
    ("раскрутка при лобовом ударе и ударе о стену", "yaw_A, yaw_B (head_*, wall_*)"),
    ("лёгкая машина не опрокидывается при 65 градусах", "min_up_A (tip_r65_m1, tip_r80)"),
    ("грузовик лезет на стену и взлетает", "climb, ball_excess, late_climb (набор truck)"),
    ("посадка на ограждение: тело сквозь одностороннюю плоскость", "pen_rest, pen_max (набор rail)"),
    ("сцепка: зазор, стягивание, потолок сгиба, растяжение при ударе, раскачка в повороте", "hitch_gap, hitch_fold, hitch_stretch, hitch_swing (набор trailer)"),
    ("вложенный RunStep (KE139, зерно 45)", "nest (pair-сцены; ИИ: physinv total в harness.log)"),
    ("откат бюджета под-шагов (KE138)", "rollback, budget (slide_*, hitch_wall)"),
    ("зависимость от частоты кадров", "разброс заголовочной метрики по шагам 7/16/33/100 (колонка dt)"),
    ("не воспроизведены: BMW переворот, тяжёлая не опрокидывается, pile-up FATAL", "наборы bmw, pile (попытка; провалов нет - не воспроизведено)"),
]


def tagname(tag, st, dt):
    return "%s_%s_dt%d" % (tag, st, dt)


def suite_cmd(args, st, dt, tag, extra=()):
    cmd = [sys.executable, SUITE, "run", "--set", st, "--step", str(dt), "--tag", tag, "--exe", args.exe, "--runs-dir", args.runs_dir,
           "--game-dir", args.game_dir, "--api", args.api, "--jobs", str(args.jobs), "--per-batch", str(args.per_batch),
           "--variants"] + [str(v) for v in args.variants]
    if args.settings:
        cmd += ["--settings", args.settings]
    if args.wrap:
        cmd += ["--wrap", args.wrap]
    return cmd + list(extra)


def cmd_run(args):
    os.makedirs(args.runs_dir, exist_ok=True)
    for dt in args.dts:
        for st in args.sets:
            tag = tagname(args.tag, st, dt)
            if os.path.exists(os.path.join(args.runs_dir, tag + ".json")) and not args.force:
                print("skip", tag, flush=True)
                continue
            print("run", tag, flush=True)
            subprocess.run(suite_cmd(args, st, dt, tag), check=False)


# Положительные контроли. kick/freeze - неисправности харнесса (KING_TEST_FAULT, только в харнесс-сборке); остальные -
# реальные сцены найденных дефектов из основного прогона (набор player/rail/trailer на main)
FAULT_RUNS = (("kick", "player", ["wall_90deg_40", "head_car_40"], "kick", ("inj_vz", "inj_e")),
              ("freeze", "player", ["glance_40", "wall_ang20_72"], "freeze", ("stall_A",)))


def cmd_controls(args):
    for name, st, only, fault, _ in FAULT_RUNS:
        for dt in (16,):
            for arm, env in (("fault", ["KING_TEST_FAULT=" + fault]), ("clean", [])):
                tag = "%s_ctl_%s_%s_dt%d" % (args.tag, name, arm, dt)
                if os.path.exists(os.path.join(args.runs_dir, tag + ".json")) and not args.force:
                    continue
                cmd = suite_cmd(args, st, dt, tag, ["--only"] + only + ["--env"] + env)
                cmd[cmd.index("--variants") + 1:cmd.index("--variants") + 1 + len(args.variants)] = ["0"]
                subprocess.run(cmd, check=False)


def load_set(runs, tag, st):
    out = {}
    for dt in DTS:
        p = os.path.join(runs, tagname(tag, st, dt) + ".json")
        if os.path.exists(p):
            out[dt] = json.load(open(p))
    return out


def base(n):
    return n.split("~")[0]


def evaluate_controls(runs, tag):
    """controls.json: какие метрики показали себя на заведомо плохих сценах (и молчали на чистых). Проверка по прогонам main и прогонам с неисправностью"""
    res = {}

    def bad_names(t, scene_prefix=None):
        p = os.path.join(runs, t + ".json")
        if not os.path.exists(p):
            return None
        d = json.load(open(p))
        return {k: [b[0] for b in v["bad"]] for k, v in d.items() if scene_prefix is None or base(k).startswith(scene_prefix)}

    for name, st, only, fault, metrics in FAULT_RUNS:
        f = bad_names("%s_ctl_%s_fault_dt16" % (tag, name))
        c = bad_names("%s_ctl_%s_clean_dt16" % (tag, name))
        if f is None or c is None:
            res[name] = {"fired": None, "note": "нет прогона"}
            continue
        fired = any(m in b for b in f.values() for m in metrics)
        quiet = not any(m in b for b in c.values() for m in metrics)
        res[name] = {"fired": fired and quiet, "fault_hits": sorted({m for b in f.values() for m in b if m in metrics}), "clean_hits": sorted({m for b in c.values() for m in b if m in metrics})}

    def positive(st, scene_prefixes, metric, negative_prefixes=()):
        hit, neg_hit, n = 0, 0, 0
        for dt in DTS:
            p = os.path.join(runs, tagname(tag, st, dt) + ".json")
            if not os.path.exists(p):
                continue
            for k, v in json.load(open(p)).items():
                b = [x[0] for x in v["bad"]]
                if any(base(k).startswith(pp) for pp in scene_prefixes):
                    n += 1
                    hit += metric in b
                if any(base(k).startswith(pp) for pp in negative_prefixes):
                    neg_hit += metric in b
        return {"fired": n > 0 and hit > 0 and neg_hit == 0, "pos_runs": n, "pos_hits": hit, "neg_hits": neg_hit}
    res["nest"] = positive("player", ("head_car", "head_truck", "rear_", "tbone_"), "nest", ("tip_", "land_"))
    # tip_r65/r80 откатывают шаги и на main (машина на пороге опрокидывания) - это находка, а не чистая сцена; чистые: сцены без контакта-переворота
    res["rollback"] = positive("player", ("slide_side", "roll_drop_180"), "rollback", ("trip_vlat", "land_h4", "roll_drop_90", "tip_r50", "head_car", "wall_90deg"))
    res["pen"] = positive("rail", ("rail_",), "pen_rest", ())
    res["hitch"] = positive("trailer", ("hitch_wall",), "hitch_stretch", ("hitch_str_",))
    res["swing"] = positive("trailer", ("hitch_cbrk",), "hitch_swing", ("hitch_str_",))
    res["fold"] = positive("trailer", ("hitch_tight",), "hitch_fold", ())
    json.dump(res, open(os.path.join(runs, tag + "_controls.json"), "w"), indent=1)
    return res


def cell(entries):
    n = len(entries)
    inval = sum(1 for e in entries if any(b[0].startswith("invalid") for b in e["bad"]))
    fails = sum(1 for e in entries if e["bad"] and not any(b[0].startswith("invalid") for b in e["bad"]))
    if n == inval:
        return "inval"
    return ("ok" if not fails else "F%d/%d" % (fails, n - inval)) + (" i%d" % inval if inval else "")


def table(args):
    runs = args.runs_dir
    ctl = evaluate_controls(runs, args.tag)
    out = []
    out.append("МАТРИЦА %s: сцена x шаг кадра (мс)  [ok - все варианты прошли; Fk/n - k из n вариантов провалились; iN - недействительных]" % args.tag)
    out.append("Контроли метрик: " + ", ".join("%s=%s" % (k, "FIRED" if v.get("fired") else ("нет прогона" if v.get("fired") is None else "NOT FIRED")) for k, v in ctl.items()))
    out.append("")
    gate_runs = {}   # метрика -> {dt: [прогонов провалено]}
    totals = {}
    for st in scenes.SET_NAMES:
        data = load_set(runs, args.tag, st)
        if not data:
            continue
        names = []
        for dt in DTS:
            for k in data.get(dt, {}):
                if base(k) not in names:
                    names.append(base(k))
        out.append("== набор %s (%d сцен) ==" % (st, len(names)))
        out.append("%-26s" % "сцена" + "".join("%9s" % ("%dms" % d) for d in DTS) + "  %-18s %s" % ("метрика", "по шагам (медиана вариантов)  разброс") + "  провалы")
        npass = 0
        for n in names:
            row = "%-26s" % n
            medians = []
            names_bad = {}
            group = None
            failed_any = False
            for dt in DTS:
                es = [v for k, v in data.get(dt, {}).items() if base(k) == n]
                if not es:
                    row += "%9s" % "-"
                    medians.append(None)
                    continue
                group = es[0]["metrics"].get("group", group)
                row += "%9s" % cell(es)
                for e in es:
                    inval = any(b[0].startswith("invalid") for b in e["bad"])
                    if e["metrics"].get("fell"):
                        # провал сквозь землю не скрывается недействительностью: считается отдельной строкой (S05)
                        gate_runs.setdefault("fell_through", {}).setdefault(dt, 0)
                        gate_runs["fell_through"][dt] += 1
                    for b in e["bad"]:
                        if not b[0].startswith("invalid"):
                            names_bad[b[0]] = names_bad.get(b[0], 0) + 1
                            gate_runs.setdefault(b[0], {}).setdefault(dt, 0)
                            gate_runs[b[0]][dt] += 1
                    failed_any = failed_any or (bool(e["bad"]) and not inval)
                key = HEAD.get(group, ("vzmax_A", 1.0))[0]
                vals = [e["metrics"].get(key) for e in es if isinstance(e["metrics"].get(key), (int, float)) and not any(b[0].startswith("invalid") for b in e["bad"])]
                medians.append(statistics.median(vals) if vals else None)
            key, tol = HEAD.get(group, ("vzmax_A", 1.0))
            have = [m for m in medians if m is not None]
            spread = (max(have) - min(have)) if len(have) > 1 else 0.0
            dtflag = spread > tol
            if dtflag:
                gate_runs.setdefault("dt_spread", {}).setdefault(0, 0)
                gate_runs["dt_spread"][0] += 1
            if not failed_any and not dtflag:
                npass += 1
            row += "  %-18s %s  %.2f%s" % (key, " ".join("%7s" % ("-" if m is None else "%.2f" % m) for m in medians), spread, " DT" if dtflag else "")
            row += "  " + ",".join("%s:%d" % kv for kv in sorted(names_bad.items(), key=lambda kv: -kv[1]))
            out.append(row)
        out.append("набор %s: чисто %d / %d сцен (без провалов на всех шагах и без разброса по шагу)" % (st, npass, len(names)))
        totals[st] = (npass, len(names))
        out.append("")
    out.append("== провалы по метрикам: прогонов с нарушением на каждом шаге (7/16/33/100), гейт только при сработавшем контроле ==")
    for g in sorted(gate_runs, key=lambda x: -sum(gate_runs[x].values())):
        c = CONTROL_OF.get(g)
        status = "GATE" if c is None or ctl.get(c, {}).get("fired") else "INFO (контроль не сработал)"
        if g == "dt_spread":
            out.append("%-16s сцен с разбросом по шагу выше допуска: %d   %s" % (g, gate_runs[g].get(0, 0), "GATE" if ctl.get("swing", {}).get("fired") else "INFO"))
        else:
            out.append("%-16s %s   %s" % (g, "  ".join("%dms:%d" % (d, gate_runs[g].get(d, 0)) for d in DTS), status))
    out.append("")
    out.append("ИТОГ по наборам: " + "; ".join("%s %d/%d" % (k, v[0], v[1]) for k, v in totals.items()))
    if args.ai and os.path.exists(args.ai):
        out.append("")
        out.append("== ИИ (36 зёрен клеверной развязки, ai/gate.py) ==")
        out.append(open(args.ai).read().rstrip())
    text = "\n".join(out)
    print(text)
    if args.out:
        open(args.out, "w").write(text + "\n")


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    for name in ("run", "controls", "table", "all"):
        p = sub.add_parser(name)
        p.add_argument("--tag", required=True)
        p.add_argument("--runs-dir", default="build-harness/runs/collisions")
        p.add_argument("--exe")
        p.add_argument("--game-dir", default=os.environ.get("KING_GAME_DIR", ""))
        p.add_argument("--settings")
        p.add_argument("--api", default="gl")
        p.add_argument("--wrap")
        p.add_argument("--jobs", type=int, default=2)
        p.add_argument("--per-batch", type=int, default=8)
        p.add_argument("--dts", nargs="+", type=int, default=list(DTS))
        p.add_argument("--sets", nargs="+", default=list(scenes.SET_NAMES))
        p.add_argument("--variants", nargs="+", type=int, default=[0, 1, 2])
        p.add_argument("--force", action="store_true")
        p.add_argument("--out")
        p.add_argument("--ai", help="файл с выводом ai/gate.py, дописывается в таблицу")
    a = ap.parse_args()
    a.runs_dir = os.path.abspath(a.runs_dir)
    if a.cmd in ("run", "all"):
        cmd_run(a)
    if a.cmd in ("controls", "all"):
        cmd_controls(a)
    if a.cmd in ("table", "all"):
        table(a)


if __name__ == "__main__":
    main()
