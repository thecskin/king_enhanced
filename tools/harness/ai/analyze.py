"""Метрики поведения AI по журналу прогона (ai.csv, ai_events.csv).

Считает по машинам с полной физикой (near=1); участки после переноса игрока (событие TELEPORT)
выкидываются на SETTLE_TP секунд: перенос выводит в ближний режим и сносит сразу много машин.
  unexplained_stops  простой дольше STOP_MIN с, скорость < STOP_SPEED, впереди нет препятствия в OBST_RANGE
                     (геометрия зонда, не мнение игры), причина не узел-стоп и не удержание харнессом
  stops_by_reason    те же простои по логу причины; stopnode_* - простои у узла-стопа отдельно
  slot_causes        простои по правилу занятой полосы (SLOT*): кто занял слоты и как далеко
  crawl              едет медленнее CRAWL_FRAC скорости дороги CRAWL_MIN с без препятствия в CRAWL_OBST
  follow_slow        то же, но причина FOLLOW: едет за лидером, которого зонд не видит
  long_waits         простои дольше WAIT_LONG с
  junction_*         время простоя у узла (<R м) и затор: две и больше машин стоят вместе дольше DEADLOCK_MIN с
  ai_overlap_old     наложение двух AI-кузовов, не новых; ai_overlap_young - при появлении (первую секунду)
  player_ram         наложение с машиной игрока при относительной скорости > RAM_SPEED
  wrong_way          едет против хода своей записи (dirdot < -0.3) при скорости > 2 дольше WRONG_MIN с
  offroad            вылет за полосу + поля дороги дольше OFFROAD_MIN с
  verge_stuck        число разных машин, стоящих (скорость < 1) дольше VERGE_MIN с дальше VERGE_LAT м за полем дороги (застряла на откосе)
                     lat и dirdot меряются по записи на полкузова впереди: на узле запись переходит на следующую дорогу и
                     знак у обоих меняется в один семпл. У узла с разворотом (дорога идёт обратно) kAiStateTurn - ожидаемый
                     разворот, но его повтор у одного узла (Turn <-> Drive десятки секунд) остаётся ошибкой
despawn_view/popin_view  снос / появление в поле зрения ближе VIEW_NEAR м
Показатели охвата (engaged_*) говорят, что сцена вообще сработала: без них PASS ничего не значит.
Скрипт читает только CSV: ни игры, ни сцены для него не нужно.
"""

import csv
import json
import os
import sys
from collections import defaultdict

STOP_SPEED = 1.0
STOP_MIN = 3.0
OBST_RANGE = 30.0
CRAWL_FRAC = 0.35
CRAWL_MIN = 4.0
CRAWL_ROAD_MIN = 8.0
CRAWL_OBST = 40.0
# Лидер следования дальше этого от оси своей машины - из соседней полосы
ADJACENT_LAT = 2.5
FALSE_LEADER_MIN = 2.0
FOLLOW_OBST = 60.0
WAIT_LONG = 15.0
DEADLOCK_MIN = 20.0
RAM_SPEED = 3.0
WRONG_MIN = 2.0
OFFROAD_MIN = 2.0
# Застряла у обочины: стоит дольше VERGE_MIN с дальше VERGE_LAT м за полем дороги, пока игрок рядом
VERGE_MIN = 3.0
VERGE_LAT = 1.0
VIEW_NEAR = 120.0
SETTLE = 3.0
SETTLE_TP = 8.0
# Машины дальше этого от игрока не считаются: удержанные записи (стоянки, дилеры) гоняют Run при любой дальности
MAX_PLAYER_DIST = 250.0
# Наложения дальше этого от игрока - дальние тела без столкновений, их убирает снос вне видимости; в пороги не входят
OVERLAP_NEAR = 130.0
# Стоянка по замыслу игры: узел-стоп, удержание харнессом, флаг остановки на время (копы после погони ждут 120 с у обочины)
EXPLAINED = ('STOPNODE', 'HELD', 'STATESTOP')
SLOT = ('SLOTLOCK', 'SLOTFOLLOW', 'SLOTALL')
CUL = {0: 'none', 1: 'car', 2: 'oncoming', 3: 'player'}


def load(run):
    rows = []
    with open(os.path.join(run, 'ai.csv'), newline='') as f:
        for r in csv.DictReader(f):
            if r['near'] == '1' and float(r['player_dist']) <= MAX_PLAYER_DIST:
                rows.append({k: (float(v) if k != 'reason' else v) for k, v in r.items()})
    events = []
    path = os.path.join(run, 'ai_events.csv')
    if os.path.exists(path):
        with open(path, newline='') as f:
            for r in csv.DictReader(f):
                r['t'] = float(r['t'])
                r['dist'] = float(r['dist'])
                r['inview'] = int(r['inview'])
                events.append(r)
    return rows, events


def episodes(series, cond, min_len):
    """Непрерывные отрезки, где cond истинно, длиной >= min_len с: [(t0, t1, rows)]."""
    out, cur = [], []
    for r in series:
        if cond(r):
            cur.append(r)
        else:
            if cur and cur[-1]['t'] - cur[0]['t'] >= min_len:
                out.append((cur[0]['t'], cur[-1]['t'], cur))
            cur = []
    if cur and cur[-1]['t'] - cur[0]['t'] >= min_len:
        out.append((cur[0]['t'], cur[-1]['t'], cur))
    return out


def in_settle(t, teleports):
    return any(tp <= t < tp + SETTLE_TP for tp in teleports)


def analyze(run, t0=None, t1=1e9, node=None):
    """node - (x, y, R): метрики узла (простой у перекрёстка, затор)."""
    rows, events = load(run)
    if t0 is None:
        marks = [e['t'] for e in events if e['kind'] == 'MARK']
        t0 = marks[0] + SETTLE if marks else 0.0
    teleports = [e['t'] for e in events if e['kind'] == 'TELEPORT']
    rows = [r for r in rows if t0 <= r['t'] <= t1 and not in_settle(r['t'], teleports)]
    events = [e for e in events if t0 <= e['t'] <= t1 and not in_settle(e['t'], teleports)]
    by_car = defaultdict(list)
    for r in rows:
        by_car[int(r['id'])].append(r)
    m = {'car_samples': len(rows), 'cars': len(by_car), 'window': [round(t0, 1), round(min(t1, rows[-1]['t']) if rows else 0, 1)]}

    stops, unexpl, stops_by = [], [], defaultdict(int)
    slot_causes = defaultdict(int)
    for cid, s in by_car.items():
        for a, b, ep in episodes(s, lambda r: r['speed'] < STOP_SPEED, STOP_MIN):
            share = sum(1 for r in ep if 0 <= r['ahead_gap'] <= OBST_RANGE) / len(ep)
            reasons = defaultdict(int)
            for r in ep:
                reasons[r['reason']] += 1
            main = max(reasons, key=reasons.get)
            item = {'id': cid, 't0': round(a, 1), 'dur': round(b - a, 1), 'reason': main, 'obstacle_share': round(share, 2),
                    'x': round(ep[0]['x']), 'y': round(ep[0]['y']), 'road': int(ep[0]['road']), 'pdist': round(ep[0]['player_dist']),
                    'inview': int(any(r['inview'] for r in ep))}
            if main in SLOT:
                kinds = defaultdict(int)
                for r in ep:
                    kinds[(CUL[int(r['cul_kind'])], int(r['cul_road']), 'near' if 0 <= r['cul_dist'] <= OBST_RANGE else 'far')] += 1
                k = max(kinds, key=kinds.get)
                item['culprit'] = '%s,same_road=%d,%s' % k
                slot_causes['%s %s' % (main, item['culprit'])] += 1
            stops.append(item)
            stops_by[main] += 1
            if share < 0.5 and main not in EXPLAINED:
                unexpl.append(item)
    m['stops'] = len(stops)
    m['unexplained_stops'] = len(unexpl)
    m['unexplained_time'] = round(sum(i['dur'] for i in unexpl), 1)
    m['stops_by_reason'] = dict(stops_by)
    m['slot_causes'] = dict(slot_causes)
    m['unexplained_list'] = unexpl[:40]
    sn = [i for i in stops if i['reason'] == 'STOPNODE']
    m['stopnode_stops'] = len(sn)
    m['stopnode_max'] = max([i['dur'] for i in sn] or [0])
    m['stopnode_list'] = sn[:10]

    def crawl_cond(reasons):
        return lambda r: (STOP_SPEED <= r['speed'] < CRAWL_FRAC * r['roadspd'] and r['roadspd'] > CRAWL_ROAD_MIN and not (0 <= r['ahead_gap'] <= CRAWL_OBST)
                          and r['reason'] in reasons)
    crawl, follow_slow = [], []
    for cid, s in by_car.items():
        for a, b, ep in episodes(s, crawl_cond(('FREE', 'CURVE', 'ZERODESIRED')), CRAWL_MIN):
            crawl.append({'id': cid, 't0': round(a, 1), 'dur': round(b - a, 1), 'reason': ep[0]['reason'], 'x': round(ep[0]['x']), 'y': round(ep[0]['y'])})
        for a, b, ep in episodes(s, lambda r: (STOP_SPEED <= r['speed'] < CRAWL_FRAC * r['roadspd'] and r['roadspd'] > CRAWL_ROAD_MIN
                                               and not (0 <= r['ahead_gap'] <= FOLLOW_OBST) and r['reason'] == 'FOLLOW'), CRAWL_MIN):
            follow_slow.append({'id': cid, 't0': round(a, 1), 'dur': round(b - a, 1), 'x': round(ep[0]['x']), 'y': round(ep[0]['y'])})
    # лидер следования, который скан назвал из чужой полосы или встречным: машина тормозит перед тем, кто ей не мешает
    false_leader = []
    for cid, s in by_car.items():
        for a, b, ep in episodes(s, lambda r: r['reason'] == 'FOLLOW' and r['roadspd'] > CRAWL_ROAD_MIN and r['limiter'] < 0.6 * r['roadspd']
                                 and (r['fol_kind'] == 2 or abs(r['fol_lat']) > ADJACENT_LAT) and r['fol_kind'] != 0, FALSE_LEADER_MIN):
            false_leader.append({'id': cid, 't0': round(a, 1), 'dur': round(b - a, 1), 'kind': int(ep[0]['fol_kind']), 'lat': round(ep[0]['fol_lat'], 1), 'dist': ep[0]['fol_dist'], 'limiter': ep[0]['limiter']})
    m['follow_false_leader'] = len(false_leader)
    m['follow_false_leader_list'] = false_leader[:20]
    m['crawl'] = len(crawl)
    m['crawl_list'] = crawl[:20]
    m['follow_slow'] = len(follow_slow)
    m['follow_slow_list'] = follow_slow[:20]
    waits = [i for i in stops if i['dur'] >= WAIT_LONG and i['reason'] not in ('HELD',)]
    m['long_waits'] = len(waits)
    m['wait_max'] = max([i['dur'] for i in stops if i['reason'] != 'HELD'] or [0])
    m['wait_total'] = round(sum(i['dur'] for i in stops if i['reason'] != 'HELD'), 1)

    if node:
        nx, ny, nr = node
        near = [r for r in rows if ((r['x'] - nx) ** 2 + (r['y'] - ny) ** 2) ** 0.5 <= nr]
        m['junction_cars'] = len({int(r['id']) for r in near})
        step = 0.0990
        stopped = [r for r in near if r['speed'] < STOP_SPEED and r['reason'] != 'HELD']
        m['junction_wait_total'] = round(len(stopped) * step, 1)
        per = defaultdict(float)
        for r in stopped:
            per[int(r['id'])] += step
        m['junction_wait_max_car'] = round(max(per.values() or [0]), 1)
        by_t = defaultdict(set)
        for r in stopped:
            by_t[round(r['t'], 2)].add(int(r['id']))
        run_len, best, prev = 0.0, 0.0, None
        for t in sorted(by_t):
            if len(by_t[t]) >= 2 and (prev is None or t - prev < 0.25):
                run_len += step
            elif len(by_t[t]) >= 2:
                run_len = step
            else:
                run_len = 0.0
            best = max(best, run_len)
            prev = t if len(by_t[t]) >= 2 else None
        m['junction_deadlock_s'] = round(best, 1)
        m['junction_deadlock'] = 1 if best >= DEADLOCK_MIN else 0

    ai_old = ai_young = ai_far = ram = 0
    for e in events:
        if e['kind'] == 'OVERLAP':
            d = e['detail']
            if 'player' in d:
                if float(d.split('relspeed')[1]) > RAM_SPEED:
                    ram += 1
            elif e['dist'] > OVERLAP_NEAR:
                ai_far += 1
            elif 'young' in d:
                ai_young += 1
            else:
                ai_old += 1
    m['ai_overlap_old'] = ai_old
    m['ai_overlap_young'] = ai_young
    m['ai_overlap_far'] = ai_far
    m['player_ram'] = ram
    ww = off = 0
    for cid, s in by_car.items():
        ww += len(episodes(s, lambda r: r['dirdot'] < -0.3 and r['speed'] > 2.0, WRONG_MIN))
        off += len(episodes(s, lambda r: r['roadhalf'] > 0 and abs(r['lat']) > r['roadhalf'] + 1.0 and r['speed'] > 1.0, OFFROAD_MIN))
    m['wrong_way'] = ww
    m['offroad'] = off
    m['verge_stuck'] = sum(1 for s in by_car.values() if episodes(s, lambda r: r['roadhalf'] > 0 and abs(r['lat']) > r['roadhalf'] + VERGE_LAT and r['speed'] < 1.0, VERGE_MIN))
    m['despawn_view'] = sum(1 for e in events if e['kind'] == 'DESPAWN' and e['inview'] and e['dist'] < VIEW_NEAR)
    m['popin_view'] = sum(1 for e in events if e['kind'] == 'SPAWN' and e['inview'] and e['dist'] < VIEW_NEAR)
    m['spawns'] = sum(1 for e in events if e['kind'] == 'SPAWN')
    m['lane_changes'] = sum(1 for e in events if e['kind'] == 'LANE')

    # реакция на игрока: простои за ним и самый малый зазор у едущей машины
    behind = []
    for cid, s in by_car.items():
        for a, b, ep in episodes(s, lambda r: r['ahead_player'] == 1 and r['speed'] < STOP_SPEED, 1.0):
            behind.append({'id': cid, 't0': round(a, 1), 'dur': round(b - a, 1), 'gap': round(min(r['ahead_gap'] for r in ep), 1)})
    m['wait_behind_player'] = behind[:10]
    m['wait_behind_player_max'] = max([i['dur'] for i in behind] or [0])
    gaps = [r['ahead_gap'] for r in rows if r['ahead_player'] == 1 and r['ahead_gap'] >= 0 and r['speed'] > 2.0]
    m['min_gap_to_player_moving'] = round(min(gaps), 1) if gaps else None
    free = [r['speed'] for r in rows if r['reason'] == 'FREE' and r['free'] > 8]
    m['free_speed_avg'] = round(sum(free) / len(free), 1) if free else None

    # по дорогам: сколько времени машины провели на каждой (с направлением записи), вылеты, простои, развороты
    by_road = defaultdict(lambda: {'s': 0.0, 'offroad_s': 0.0, 'stopped_s': 0.0, 'turn_s': 0.0, 'cars': set(), 'dirs': set()})
    for r in rows:
        e = by_road[int(r['road'])]
        e['s'] += 0.099
        e['cars'].add(int(r['id']))
        e['dirs'].add(int(r['dir']))
        if r['roadhalf'] > 0 and abs(r['lat']) > r['roadhalf'] + 1.0:
            e['offroad_s'] += 0.099
        if r['speed'] < STOP_SPEED and r['reason'] not in EXPLAINED:
            e['stopped_s'] += 0.099
        if r['reason'] in ('TURN', 'REVERSE'):
            e['turn_s'] += 0.099
    m['by_road'] = {str(k): {'s': round(v['s'], 1), 'offroad_s': round(v['offroad_s'], 1), 'stopped_s': round(v['stopped_s'], 1), 'turn_s': round(v['turn_s'], 1), 'cars': len(v['cars']), 'dirs': sorted(v['dirs'])}
                    for k, v in sorted(by_road.items())}
    # охват сцены
    m['engaged_player'] = sum(1 for r in rows if r['ahead_player'] == 1 and 0 <= r['ahead_gap'] <= 60)
    m['engaged_queue'] = sum(1 for r in rows if r['ahead_speed'] < 1.0 and r['ahead_id'] > 0 and 0 <= r['ahead_gap'] <= 30 and r['reason'] != 'HELD')
    m['engaged_stopped_events'] = sum(1 for e in events if e['kind'] == 'STOPPED')
    return m


def analyze_soak(run):
    """Длинный прогон: по участку на каждую метку stopN - от метки плюс SETTLE до следующего переноса."""
    rows, events = load(run)
    marks = sorted((e['t'], e['detail']) for e in events if e['kind'] == 'MARK')
    teleports = sorted(e['t'] for e in events if e['kind'] == 'TELEPORT')
    end = rows[-1]['t'] if rows else 0.0
    total = {'segments': 0, 'seconds': 0.0}
    segs = []
    sums = defaultdict(float)
    for t, name in marks:
        nxt = [tp for tp in teleports if tp > t]
        t1 = nxt[0] if nxt else end
        if t1 - t < SETTLE + 5.0:
            continue
        m = analyze(run, t + SETTLE, t1)
        # окно уже отрезано, но analyze дополнительно выкидывает SETTLE_TP после переносов: здесь их нет внутри
        total['segments'] += 1
        total['seconds'] += t1 - t - SETTLE
        for k in ('car_samples', 'stops', 'unexplained_stops', 'unexplained_time', 'crawl', 'follow_slow', 'long_waits', 'ai_overlap_old', 'ai_overlap_young',
                  'player_ram', 'wrong_way', 'offroad', 'despawn_view', 'popin_view', 'stopnode_stops'):
            sums[k] += m[k]
        segs.append({'mark': name, 'seconds': round(t1 - t - SETTLE), 'cars': m['cars'], 'unexplained_stops': m['unexplained_stops'], 'stops_by_reason': m['stops_by_reason'],
                     'unexplained': m['unexplained_list'][:6], 'slot_causes': m['slot_causes']})
    total.update({k: round(v, 1) for k, v in sums.items()})
    total['seconds'] = round(total['seconds'])
    total['per_segment'] = segs
    return total


def main():
    args = sys.argv[1:]
    if args and args[0] == '--soak':
        json.dump(analyze_soak(args[1]), sys.stdout, indent=1)
        print()
        return
    run = args[0]
    t0 = float(args[1]) if len(args) > 1 else None
    t1 = float(args[2]) if len(args) > 2 else 1e9
    json.dump(analyze(run, t0, t1), sys.stdout, indent=1)
    print()


if __name__ == '__main__':
    main()
