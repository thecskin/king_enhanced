"""Гейты физики KE127: симптом -> сцены -> жёсткое правило; сцена берётся с вариантами (скорость, сдвиг,
угол, место) и шагами кадра, гейт сборки = худший прогон. Результаты suite.py run --gate.

python3 gates.py report --runs-dir D --tags main:T1,T2 ke106:T3,T4   (имя сборки: список тегов прогонов)
"""
import argparse
import json
import os
import sys

G = 9.81
SHOOT_DROP_VZ = (2 * G * 0.3) ** 0.5   # подскок 0.3 м после падения/скольжения: 2.4 м/с
SINK = 0.35                            # центр не ниже своей конечной высоты больше чем на это, м
LATE_CLIMB = 0.3                       # подъём центра между contact+2 с и концом записи, м
BALL_EXCESS = 0.5                      # подъём сверх v^2/2g скорости контакта, м
ROLL_REL = 0.15                        # переворот не слабее главной ветки: min_up не выше min_up(main)+0.15
GRIP_REL = 0.25                        # торможение бокового скольжения не ниже 0.75 от main

SCEN_PAIR = ("head_", "rear_", "tbone_", "glance_", "wedge_", "push_", "queue_", "trailer_")
SCEN_WALL = ("wall_", "climb_", "rock_", "spider_")
SCEN_DROPLIKE = ("slide_", "roll_drop_", "trip_", "land_")
SPIDER_SC = ("climb_", "rock_", "spider_", "wall_90deg_40")
ROLL_END_SC = ("roll_drop_135_15", "roll_drop_180_12")
SINK_SC = ("slide_", "roll_drop_", "land_", "trailer_")


def base(name):
    return name.split("~")[0].split("@")[0]


def has(name, prefixes):
    return any(base(name).startswith(p) for p in prefixes)


def names(bad, prefixes):
    return [(b[0], b[1], b[2]) for b in bad if any(b[0].startswith(p) for p in prefixes)]


def gate_fails(gate, name, m, bad):
    """Список (метрика, значение, предел) нарушений гейта в одном прогоне; None - сцена гейту не подлежит"""
    if "error" in m:
        probe = dict(m)
        probe.pop("error")
        probe["group"] = m.get("group", "")
        r = gate_fails(gate, name, {"contact": True}, [])
        return None if r is None else [("error", m["error"], "")]
    b = base(name)
    if gate == "G1 shoot-up":
        if has(name, SCEN_PAIR + SCEN_WALL) and not base(name).startswith("spider_"):
            return names(bad, ("vz_", "hop_"))
        if has(name, SCEN_DROPLIKE):
            v = m.get("vzmax_A")
            return [("vz_A", round(v, 2), round(SHOOT_DROP_VZ, 2))] if v is not None and v > SHOOT_DROP_VZ else []
        return None
    if gate == "G2 yaw/energy":
        if has(name, SCEN_PAIR + SCEN_WALL) and not base(name).startswith("spider_"):
            return names(bad, ("yaw_", "energy"))
        return None
    if gate == "G3 wall climb":
        if not has(name, SPIDER_SC):
            return None
        # wall_hang не берётся: у сцен с тягой машина по построению стоит у стены
        out = names(bad, ("climb",) if base(name).startswith("spider_") else ("climb", "wall_hang"))
        if m.get("late_climb_A", 0.0) > LATE_CLIMB:
            out.append(("late_climb", round(m["late_climb_A"], 2), LATE_CLIMB))
        if m.get("ball_excess_A", -9.0) > BALL_EXCESS:
            out.append(("ball_excess", round(m["ball_excess_A"], 2), BALL_EXCESS))
        return out
    if gate == "G4 stays overturned":
        if base(name) not in ROLL_END_SC:
            return None
        out = []
        if m.get("end_up", 1.0) > 0.3:
            out.append(("end_up", round(m.get("end_up", 1.0), 2), 0.3))
        return out
    if gate == "G5 sink/ground":
        if not has(name, SINK_SC):
            return None
        out = []
        for t in ("A", "TA"):
            if m.get("sink_dip_" + t, 0.0) > SINK:
                out.append(("sink_" + t, round(m["sink_dip_" + t], 2), SINK))
        return out
    if gate == "G6 budget/rest":
        out = names(bad, ("budget",))
        return out
    return None


GATES = ("G1 shoot-up", "G2 yaw/energy", "G3 wall climb", "G4 stays overturned", "G5 sink/ground", "G6 budget/rest")
REL = ("G7 can roll (vs main)", "G8 side grip (vs main)")
ROLL_SC = ("tip_r50", "tip_r65", "tip_r80", "trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10", "tbone_truck_40", "roll_drop_100_20", "roll_drop_90_15")
GRIP_SC = ("trip_vlat_8", "trip_vlat_12", "trip_vlat_16")


def load(runs, tags):
    res = {}
    for t in tags:
        p = os.path.join(runs, t + ".json")
        if os.path.exists(p):
            d = json.load(open(p))
            sfx = "@" + t.rsplit("_s", 1)[1] if "_s33" in t or "_s100" in t else ""
            res.update({k + sfx: v for k, v in d.items()})
    return res


def rel_values(res, scs, key):
    out = {}
    for n, r in res.items():
        if base(n) in scs and key in r["metrics"]:
            out[n] = r["metrics"][key]
    return out


def cmd_report(a):
    builds = {}
    for spec in a.builds:
        n, tags = spec.split(":")
        builds[n] = load(a.runs_dir, tags.split(","))
    
    ref = builds.get(a.ref)
    lines = []
    hdr = "%-26s" % "gate" + "".join("%-22s" % b for b in builds)
    lines.append(hdr)
    detail = []
    for g in GATES:
        row = "%-26s" % g
        for b, res in builds.items():
            n = f = 0
            worst = {}
            for name, r in res.items():
                x = gate_fails(g, name, r["metrics"], r["bad"])
                if x is None:
                    continue
                n += 1
                if x:
                    f += 1
                    detail.append((g, b, name, x))
                    for k, v, lim in x:
                        worst[k] = (v, lim)
            w = ";".join("%s %s/%s" % (k, v, lim) for k, (v, lim) in list(worst.items())[:2])
            row += "%-22s" % (("PASS %d" % n) if f == 0 else ("FAIL %d/%d %s" % (f, n, w))[:21])
        lines.append(row)
    for g, key, scs, sign in (("G7 can roll (vs main)", "min_up_A", ROLL_SC, 1), ("G8 side grip (vs main)", "decel1_A", GRIP_SC, -1)):
        row = "%-26s" % g
        refv = rel_values(ref, scs, key) if ref else {}
        for b, res in builds.items():
            v = rel_values(res, scs, key)
            f = n = 0
            for name, x in v.items():
                if name not in refv:
                    continue
                n += 1
                if sign > 0 and x > refv[name] + ROLL_REL:
                    f += 1
                    detail.append((g, b, name, [(key, round(x, 2), round(refv[name] + ROLL_REL, 2))]))
                if sign < 0 and x < refv[name] * (1 - GRIP_REL):
                    f += 1
                    detail.append((g, b, name, [(key, round(x, 2), round(refv[name] * (1 - GRIP_REL), 2))]))
            row += "%-22s" % (("PASS %d" % n) if f == 0 else "FAIL %d/%d" % (f, n))
        lines.append(row)
    # G10: лёгкая машина (_m1) и BMW (_m2) против той же сцены тяжёлой машины (_m0 = сцена без суффикса) той же сборки
    for g in ("G10a light/BMW can roll", "G10b light/BMW no climb", "G10c BMW grip ~ light"):
        row = "%-26s" % g
        for b, res in builds.items():
            f = n = 0
            for name, r in res.items():
                m = r["metrics"]
                bn, _, var = name.partition("~")
                var = ("~" + var) if var else ""
                if "_m" not in bn:
                    continue
                stem, mode = bn.rsplit("_m", 1)
                if g.startswith("G10a") and stem in ("tip_r65", "trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10", "roll_drop_100_20") and "min_up_A" in m:
                    rm = ref.get(name) if ref else None
                    if rm and "min_up_A" in rm["metrics"] and b != a.ref:
                        n += 1
                        if m["min_up_A"] > rm["metrics"]["min_up_A"] + ROLL_REL:
                            f += 1
                            detail.append((g, b, name, [("min_up vs main", round(m["min_up_A"], 2), round(rm["metrics"]["min_up_A"] + ROLL_REL, 2))]))
                    r0 = res.get(stem + var)
                    if r0 and "min_up_A" in r0["metrics"]:
                        n += 1
                        if m["min_up_A"] > r0["metrics"]["min_up_A"] + ROLL_REL:
                            f += 1
                            detail.append((g, b, name, [("min_up", round(m["min_up_A"], 2), round(r0["metrics"]["min_up_A"] + ROLL_REL, 2))]))
                if g.startswith("G10b") and stem in ("spider_rock_30", "spider_tunnel_30", "climb_pitch30_72"):
                    x = gate_fails("G3 wall climb", stem + ("" if stem.startswith("climb") is False else ""), m, r["bad"])
                    x = gate_fails("G3 wall climb", name.replace("_m" + mode, ""), m, r["bad"])
                    if x is not None:
                        n += 1
                        if x:
                            f += 1
                            detail.append((g, b, name, x))
                if g.startswith("G10c") and mode == "2" and stem in ("trip_vlat_12", "trip_vlat_16", "trip_vlat_12_r10"):
                    r1 = res.get("%s_m1%s" % (stem, var))
                    if r1 and "decel1_A" in m and "decel1_A" in r1["metrics"]:
                        n += 1
                        ratio = m["decel1_A"] / max(r1["metrics"]["decel1_A"], 0.01)
                        if not 0.75 <= ratio <= 1.25:
                            f += 1
                            detail.append((g, b, name, [("decel_ratio_bmw/light", round(ratio, 2), "0.75..1.25")]))
            row += "%-22s" % (("PASS %d" % n) if f == 0 and n else ("FAIL %d/%d" % (f, n)) if n else "n/a")
        lines.append(row)
    print("\n".join(lines))
    # перемены относительно ref: нарушения, появившиеся (new) и пропавшие (fixed), по базовым сценам (худший из вариантов)
    if ref is not None:
        def fs(b):
            return {(g, base(n)) for g, bb, n, x in detail if bb == b}
        rs = fs(a.ref)
        for b in builds:
            if b == a.ref:
                continue
            cur = fs(b)
            print("vs %s: %-10s new %s" % (a.ref, b, sorted("%s:%s" % (g[:3], n) for g, n in cur - rs)))
            print("%-18s fixed %s" % ("", sorted("%s:%s" % (g[:3], n) for g, n in rs - cur)))
    if a.detail:
        with open(a.detail, "w") as fh:
            for g, b, name, x in detail:
                fh.write("%s\t%s\t%s\t%s\n" % (g, b, name, x))


def main():
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    r = sub.add_parser("report")
    r.add_argument("--runs-dir", required=True)
    r.add_argument("--ref", default="main")
    r.add_argument("--detail")
    r.add_argument("builds", nargs="+")
    a = ap.parse_args()
    cmd_report(a)


if __name__ == "__main__":
    main()
