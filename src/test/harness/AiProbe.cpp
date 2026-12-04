#include "test/harness/AiProbe.h"

#include "core/GameClock.h"
#include "game/ai/AiNameIndex.h"
#include "game/ai/Player.h"
#include "game/blocks/BlockBase.h"
#include "game/blocks/BlockContainer.h"
#include "game/blocks/BlockRoom.h"
#include "game/config/GameCnfLoad.h"
#include "game/core/TheGame.h"
#include "game/ai/EVehicle.h"
#include "game/economy/AiTown.h"
#include "game/economy/VehicleOrders.h"
#include "game/economy/PeriodicJob.h"
#include "game/items/MovingBox.h"
#include "game/road/LocalRoadParameters.h"
#include "game/road/Road.h"
#include "game/road/RoadGlobals.h"
#include "game/road/WayModule.h"
#include "game/tasks/viewer/OrbitCamera.h"
#include "game/tasks/viewer/Viewer.h"
#include "game/vehicle/Vehicle.h"
#include "game/vehicle/VehicleGlobals.h"
#include "game/vehicle/carv/Car_V.h"
#include "game/vehicle/tech/TechData.h"
#include "game/vrstate/ModuleRegistry.h"
#include "game/vrstate/VrStateObj.h"
#include "math/Angles.h"
#include "math/EngineAxes.h"

#include <algorithm>
#include <cfloat>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <map>
#include <queue>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>

// Спавн госта на позиции: определён в Player.cpp без заголовка
void SpawnGhostPlayer(PositionId start);

namespace aiprobe {

namespace {

// Шаг кадра игры, с (фиксированный шаг харнесса 33 мс)
constexpr double kFrameSeconds = 0.033;
// Период пошагового журнала, кадров
constexpr uint32 kDefaultPeriod = 3;
// Дальняя запись (без физики) попадает в журнал реже и только до этой дальности, м
constexpr double kFarLogRange = 400.0;
constexpr uint32 kFarLogEvery = 30;
// Дальность поиска препятствия впереди для журнала, м (зазор между кузовами)
constexpr double kAheadRange = 60.0;
// Допуск полосы препятствия сверх полуширин двух кузовов, м
constexpr double kPathBandMargin = 0.7;
// Машина в поле зрения: ближе и в таком угле от оси камеры (половина), градусы
constexpr double kViewRange        = 250.0;
constexpr double kViewHalfAngleDeg = 50.0;
// Усадка кузова при проверке наложения, м; размеры кузова в данных техники - полные, не половинные
constexpr double kOverlapShrink = 0.1;
// Попыток создать запись с нужным ходом
constexpr int kSpawnAttempts = 40;
constexpr int kHeavyAttempts = 400;
// Масса записи трафика по её технике (кг): тягач и грузовик трафика начинаются с 4000
double OrderMass(const AI_Player* ai) {
    if (!ai->mTractorOrders || ai->mTractorOrders->mId.mId < 0 || ai->mTractorOrders->mId.mId >= static_cast<int>(gEVehicles.size())) {
        return 0.0;
    }
    const EVehicle* const rec = gEVehicles[static_cast<size_t>(ai->mTractorOrders->mId.mId)];
    return rec && rec->mTechIndex >= 0 ? gTechData[rec->mTechIndex].mMass : 0.0;
}
double gSpawnMinMass = 0.0;
// Повтор команды перехода по сети дорог, кадров
constexpr uint32 kGotoRepeat = 10;
// Телепорт к цели, комната которой ещё не загружена: пробы назад к машине через столько метров
constexpr float kTeleportHopStep = 100.0f;

struct ScanHit {
    const Vehicle* other {};
    int lo {};
    int hi {};
    double dist {};
};

struct Trace {
    uint32 frame {};
    bool begun {};
    bool terminalSet {};
    Reason terminal {Reason::Free};
    bool laneNoted {};
    double limiter {-1.0};
    double lateral {};
    double dirDot {1.0};
    double halfLane {};
    double sideMargin {};
    bool slotCommit {};
    Reason slotExit {Reason::SlotAll};
    int lane {};
    double roadSpeed {};
    std::vector<ScanHit> hits;
    const Vehicle* followBy {};
    double followDist {-1.0};
    double nodeStop {-1.0};
    bool desiredNoted {};
    double speedLimitIn {30.0};
    double freeSpeed {};
    double desired {};
};

struct Command {
    uint32 frame {};
    bool afterArrival {};
    int gotoSeq {}; // сколько команд перехода стоит в скрипте до этой
    std::string name;
    std::vector<std::string> args;
    bool done {};
};

struct Tracked {
    int id {};
    uint32 firstFrame {};
    uint32 lastFrame {};
    Vector3 lastPos {};
    double lastSpeed {};
    int lastLane {-100};
    bool seen {};
    bool alive {};
};

struct Body {
    AI_Player* ai {};
    Vehicle* veh {};
    Car_V* car {};
    bool human {};
    int id {};
    Vector3 pos;
    Vector3 front;
    Vector3 right;
    double speed {};
    double halfLen {};
    double halfWid {};
};

struct State {
    bool inited {};
    bool enabled {};
    std::vector<Command> commands;
    FILE* csv {};
    FILE* events {};
    std::string outDir;
    bool logging {true};
    uint32 period {kDefaultPeriod};
    std::unordered_map<const Car_V*, Trace> traces;
    std::unordered_map<const Vehicle*, int> vehicleIds;
    std::map<uint64, Tracked> tracked;
    std::map<uint64, uint32> overlapStart;
    int nextId {1};
    uint32 frame {};
    // Идущий переход по сети дорог: цель и следующий кадр попытки
    bool gotoActive {};
    float gotoX {}, gotoY {}, gotoZ {}, gotoYaw {};
    int gotoNumbers {};
    uint32 gotoNext {};
    uint32 arrivedFrame {};
    int arrivedCount {};
    int gotoCycle {};
    int lastSpawnKey {};
    const AI_Player* lastSpawned {};
    // Записи, созданные командой spawn: ключ и кадр создания
    std::vector<std::pair<uint64, uint32>> spawnedKeys;
    // Запланированное снятие остановки: ключ записи и кадр
    std::vector<std::pair<uint64, uint32>> releases;
    // Остановка по приближению: запись встаёт, подойдя к игроку ближе дистанции
    struct StopTrigger {
        uint64 key {};
        double dist {};
        double releaseSeconds {};
    };
    std::vector<StopTrigger> stopTriggers;
};

State sState;

uint64 RecordKey(const AI_Player* ai) {
    uint64 time = 0;
    std::memcpy(&time, &ai->mCreateTime, sizeof(time));
    return (reinterpret_cast<uint64>(ai) * 1000003ull) ^ time;
}

double ArgNum(const Command& cmd, size_t index, double fallback) {
    return index < cmd.args.size() ? atof(cmd.args[index].c_str()) : fallback;
}

size_t PoolSize() {
    size_t count = 0;
    for (AI_Player& ai : gPlayersPool) {
        (void)ai;
        ++count;
    }
    return count;
}

Vehicle* PlayerVehicle() {
    return gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
}

double Len2(const Vector3& v) {
    return std::sqrt(static_cast<double>(v.x) * v.x + static_cast<double>(v.y) * v.y);
}

Vector3 Flat(const Vector3& v) {
    const double len = Len2(v);
    return len > 1e-6 ? Vector3 {static_cast<float>(v.x / len), static_cast<float>(v.y / len), 0.0f} : Vector3 {0.0f, 1.0f, 0.0f};
}

Vehicle* SpawnedVehicle(const AI_Player& ai) {
    if (ai.mVrId == -1 || !AiVrSlotSpawned(ai.mVrId)) {
        return nullptr;
    }
    VrStateObj* const rec = gTheGame->mModuleRegistry.GetById(ai.mVrId);
    return rec ? static_cast<Vehicle*>(rec->mSpawned) : nullptr;
}

void Event(const char* kind, int id, double distance, int inView, const char* detail) {
    if (!sState.events) {
        return;
    }
    fprintf(sState.events, "%.3f,%s,%d,%.1f,%d,%s\n", sState.frame * kFrameSeconds, kind, id, distance, inView, detail);
}

bool InView(const Vector3& pos) {
    const Vector3 rel = pos - gCameraMatrix.pos;
    const double dist = std::sqrt(static_cast<double>(rel.x) * rel.x + static_cast<double>(rel.y) * rel.y + static_cast<double>(rel.z) * rel.z);
    if (dist > kViewRange || dist < 1e-3) {
        return dist < 1e-3;
    }
    const Vector3 look  = gCameraMatrix.front;
    const double cosAng = (static_cast<double>(rel.x) * look.x + static_cast<double>(rel.y) * look.y + static_cast<double>(rel.z) * look.z) / dist;
    return cosAng > std::cos(kViewHalfAngleDeg * 3.14159265358979 / 180.0);
}

// Пересечение двух кузовов на плоскости (ось-разделитель), кузовы чуть усажены
bool BodiesOverlap(const Body& a, const Body& b) {
    if (std::fabs(a.pos.z - b.pos.z) > 2.5f) {
        return false;
    }
    const Vector3 d       = b.pos - a.pos;
    const Vector3 axes[4] = {a.front, a.right, b.front, b.right};
    const double ea[2]    = {a.halfLen - kOverlapShrink, a.halfWid - kOverlapShrink};
    const double eb[2]    = {b.halfLen - kOverlapShrink, b.halfWid - kOverlapShrink};
    for (const Vector3& axis : axes) {
        auto proj            = [&axis](const Vector3& v) { return static_cast<double>(v.x) * axis.x + static_cast<double>(v.y) * axis.y; };
        const double radiusA = ea[0] * std::fabs(proj(a.front)) + ea[1] * std::fabs(proj(a.right));
        const double radiusB = eb[0] * std::fabs(proj(b.front)) + eb[1] * std::fabs(proj(b.right));
        if (std::fabs(proj(d)) > radiusA + radiusB) {
            return false;
        }
    }
    return true;
}

void CollectBodies(std::vector<Body>& out) {
    Vehicle* const playerVeh = PlayerVehicle();
    for (AI_Player& ai : gPlayersPool) {
        Vehicle* const veh = SpawnedVehicle(ai);
        if (!veh || !veh->mCarData) {
            continue;
        }
        Body body;
        body.ai           = &ai;
        body.veh          = veh;
        body.car          = static_cast<Car_V*>(veh->mCarData);
        body.human        = veh == playerVeh;
        const Matrix pose = veh->GetTaskPosMatrix();
        body.pos          = pose.pos;
        body.front        = Flat(pose.front);
        body.right        = Flat(pose.right);
        body.speed        = Len2(veh->mWorldVelocity);
        body.halfLen      = gTechData[veh->mTechId].mBodyHalfLength * 0.5;
        body.halfWid      = gTechData[veh->mTechId].mBodyHalfWidth * 0.5;
        out.push_back(body);
    }
    // Машина игрока может быть без записи в пуле с VR-слотом: добавляем отдельно
    if (playerVeh && std::none_of(out.begin(), out.end(), [playerVeh](const Body& b) { return b.veh == playerVeh; })) {
        Body body;
        body.veh          = playerVeh;
        body.human        = true;
        const Matrix pose = playerVeh->GetTaskPosMatrix();
        body.pos          = pose.pos;
        body.front        = Flat(pose.front);
        body.right        = Flat(pose.right);
        body.speed        = Len2(playerVeh->mWorldVelocity);
        body.halfLen      = gTechData[playerVeh->mTechId].mBodyHalfLength * 0.5;
        body.halfWid      = gTechData[playerVeh->mTechId].mBodyHalfWidth * 0.5;
        out.push_back(body);
    }
}

// Ближайшее препятствие на пути машины: чужой кузов в полосе пути впереди. Полоса пути - по
// геометрии (боковой допуск) и для машин своей полосы той же дороги; от зонда не зависит от того, что
// считает сама игра
struct Ahead {
    double gap {1e9};
    int id {0};
    double speed {0.0};
    bool player {};
};

Ahead FindAhead(const Body& me, const std::vector<Body>& all) {
    Ahead best;
    for (const Body& other : all) {
        if (&other == &me) {
            continue;
        }
        const Vector3 rel  = other.pos - me.pos;
        const double along = static_cast<double>(rel.x) * me.front.x + static_cast<double>(rel.y) * me.front.y;
        const double lat   = static_cast<double>(rel.x) * me.right.x + static_cast<double>(rel.y) * me.right.y;
        // Зазор между кузовами вдоль пути (кузов другой машины может стоять под углом)
        const double reach = other.halfLen * std::fabs(static_cast<double>(other.front.x) * me.front.x + static_cast<double>(other.front.y) * me.front.y) +
                             other.halfWid * std::fabs(static_cast<double>(other.right.x) * me.front.x + static_cast<double>(other.right.y) * me.front.y);
        const double gap = along - me.halfLen - reach;
        if (gap < -2.0 || gap > kAheadRange || std::fabs(rel.z) > 4.0f) {
            continue;
        }
        const double latReach = other.halfWid * std::fabs(static_cast<double>(other.front.x) * me.right.x + static_cast<double>(other.front.y) * me.right.y) +
                                other.halfLen * std::fabs(static_cast<double>(other.right.x) * me.right.x + static_cast<double>(other.right.y) * me.right.y);
        const bool geometric = std::fabs(lat) < me.halfWid + latReach + kPathBandMargin;
        const bool sameLane  = me.ai && other.ai && me.ai->mLaneSlot == other.ai->mLaneSlot && me.ai->mPosition.mRoadId >= 0 && me.ai->mPosition.mRoadId == other.ai->mPosition.mRoadId &&
                              ((me.ai->mPosition.mDirFlags ^ other.ai->mPosition.mDirFlags) & kPositionReversed) == 0 && along > 0.0;
        if ((geometric || sameLane) && gap < best.gap) {
            best.gap    = std::max(gap, 0.0);
            best.id     = other.id;
            best.speed  = other.speed;
            best.player = other.human;
        }
    }
    return best;
}

Reason Classify(const Car_V* car, const Trace& t) {
    if (t.terminalSet) {
        return t.terminal;
    }
    if (!t.desiredNoted) {
        return Reason::ZeroDesired;
    }
    if (t.desired < 0.1) {
        if (t.slotCommit) {
            return t.slotExit;
        }
        return t.nodeStop > 0.0 ? Reason::StopNode : Reason::ZeroDesired;
    }
    if (t.desired < t.freeSpeed - 0.05) {
        return t.slotCommit ? t.slotExit : Reason::StopNode;
    }
    if (t.speedLimitIn < 30.0 - 1e-9 && t.freeSpeed <= t.speedLimitIn + 0.05) {
        return Reason::Follow;
    }
    if (t.freeSpeed < std::min(t.speedLimitIn, 20.0) - 0.5) {
        return Reason::Curve;
    }
    (void)car;
    return Reason::Free;
}

// ---- сеть дорог: переходы и снимок карты (порт переходов харнесса к проезжим местам) ----

bool Teleport(float x, float y, float z, float yawDeg, int numbers, FILE* log) {
    const uint32 game      = sState.frame;
    Vehicle* const vehicle = PlayerVehicle();
    if (!vehicle || numbers < 2) {
        if (log) {
            fprintf(log, "aiprobe teleport g%u failed: %s\n", game, vehicle ? "no x y" : "no vehicle");
        }
        return false;
    }
    const Vector3 from = vehicle->GetTaskPosMatrix().pos;
    const float dx     = x - from.x;
    const float dy     = y - from.y;
    const int32 hops   = static_cast<int32>(std::sqrt(dx * dx + dy * dy) / kTeleportHopStep) + 1;
    for (int32 hop = hops; hop > 0; --hop) {
        const float t            = static_cast<float>(hop) / static_cast<float>(hops);
        const bool arrived       = hop == hops;
        const bool exact         = arrived && numbers >= 3;
        const Vector3 probe      = {from.x + dx * t, from.y + dy * t, exact ? z : from.z};
        const PositionId roadPos = GetPositionIdFromVecF(probe);
        LocalRoadParameters rp;
        GetRoadParameters(roadPos, &rp);
        BlockBase* room = BlockContainer::FindBlockByName(nullptr, rp.mRoomName);
        if (!room) {
            continue;
        }
        Vector3 pos       = GetCoordinatesByPosId(roadPos);
        const Vector3 dir = GetRoadTangent(roadPos).Normalized();
        float yaw         = static_cast<float>(-std::atan2(static_cast<double>(dir.x), static_cast<double>(dir.y)));
        if (exact) {
            room = ResolveRoomForBoxSegment(static_cast<BlockContainer*>(room), &pos, &probe);
            pos  = probe;
        }
        if (arrived && numbers >= 4) {
            yaw = yawDeg * kDegToRad;
        }
        const Matrix pose = Matrix::FromPosAndAngles(pos, yaw, 0.0f, 0.0f);
        vehicle->SetVelocity(&gZeroVector);
        vehicle->SetAngularVelocity(&gZeroVector);
        vehicle->PlaceAtPose(room, &pose, 0);
        gOrbitCamera.Reset();
        Event("TELEPORT", 0, 0.0, 0, "");
        if (log) {
            fprintf(log, "aiprobe teleport g%u %s room %s pos %.1f %.1f %.1f yaw %.0f\n", game, arrived ? "arrived" : "partial", room->mName, pos.x, pos.y, pos.z, yaw / kDegToRad);
        }
        return arrived;
    }
    if (log) {
        fprintf(log, "aiprobe teleport g%u failed: no loaded room toward %.1f %.1f\n", game, x, y);
    }
    return false;
}

// Путь по дорожной сети к (x, y): машина встаёт на самую дальнюю точку пути, до которой загружены
// все комнаты; метки подгрузки модулей срабатывают у машины, поэтому команду повторяют, пока не
// будет arrived. На последнем шаге - обычный телепорт в цель
bool Goto(float x, float y, float z, float yawDeg, int numbers, FILE* log) {
    Vehicle* const vehicle = PlayerVehicle();
    if (!vehicle || numbers < 2 || gNodes.empty()) {
        return Teleport(x, y, z, yawDeg, numbers, log);
    }
    const Vector3 from = vehicle->GetTaskPosMatrix().pos;
    auto nearest       = [](float px, float py) {
        size_t best = 0;
        double bd   = 1e30;
        for (size_t i = 0; i < gNodes.size(); ++i) {
            const double dx = gNodes[i]->mPos.x - px, dy = gNodes[i]->mPos.y - py;
            const double d = dx * dx + dy * dy;
            if (d < bd) {
                bd   = d;
                best = i;
            }
        }
        return best;
    };
    // Дейкстра от узла у цели: путь от любого узла к цели идёт по prev
    const size_t dst = nearest(x, y);
    std::unordered_map<const dNode*, size_t> index;
    for (size_t i = 0; i < gNodes.size(); ++i) {
        index[gNodes[i]] = i;
    }
    std::vector<double> dist(gNodes.size(), 1e30);
    std::vector<std::pair<size_t, dRoad*>> prev(gNodes.size(), {SIZE_MAX, nullptr});
    std::priority_queue<std::pair<double, size_t>, std::vector<std::pair<double, size_t>>, std::greater<>> queue;
    dist[dst] = 0.0;
    queue.push({0.0, dst});
    while (!queue.empty()) {
        const auto [d, n] = queue.top();
        queue.pop();
        if (d > dist[n]) {
            continue;
        }
        auto relax = [&](dRoad* road, dNode* other) {
            const auto it = other ? index.find(other) : index.end();
            if (it != index.end() && d + road->mLength < dist[it->second]) {
                dist[it->second] = d + road->mLength;
                prev[it->second] = {n, road};
                queue.push({dist[it->second], it->second});
            }
        };
        for (dRoad* road : gNodes[n]->mList14) {
            relax(road, road->mEndNode);
        }
        for (dRoad* road : gNodes[n]->mList20) {
            relax(road, road->mStartNode);
        }
    }
    // Узел у машины, из которого цель достижима
    size_t src = dst;
    double bd  = 1e30;
    for (size_t i = 0; i < gNodes.size(); ++i) {
        const double dx = gNodes[i]->mPos.x - from.x, dy = gNodes[i]->mPos.y - from.y;
        if (dist[i] < 1e29 && dx * dx + dy * dy < bd) {
            bd  = dx * dx + dy * dy;
            src = i;
        }
    }
    if (src == dst) {
        return Teleport(x, y, z, yawDeg, numbers, log);
    }
    std::vector<std::pair<size_t, dRoad*>> steps; // (узел назначения, дорога) от машины к цели
    for (size_t n = src; n != dst; n = prev[n].first) {
        steps.push_back({prev[n].first, prev[n].second});
    }
    struct Sample {
        Vector3 pos;
        const char* room;
    };
    std::vector<Sample> samples;
    for (auto it = steps.begin(); it != steps.end(); ++it) {
        dRoad* const road = it->second;
        std::vector<Sample> part;
        for (dRoadSegmentBase* seg : road->mSegments) {
            const int32 count = seg->VectorCount();
            const char* room  = seg->mRoom && !seg->mRoom->mName.empty() ? seg->mRoom->mName.data() : "";
            for (int32 id = 0; id < count; ++id) {
                const dVector3 p = seg->GetPointAt(0.0, id);
                part.push_back({{static_cast<float>(p.x), static_cast<float>(p.y), static_cast<float>(p.z)}, room});
            }
            const dVector3 p = seg->GetPointAt(1.0, count - 1);
            part.push_back({{static_cast<float>(p.x), static_cast<float>(p.y), static_cast<float>(p.z)}, room});
        }
        if (road->mEndNode == gNodes[it->first]) {
            samples.insert(samples.end(), part.begin(), part.end());
        } else {
            samples.insert(samples.end(), part.rbegin(), part.rend());
        }
    }
    size_t last     = 0;
    BlockBase* room = nullptr;
    for (size_t i = 0; i < samples.size(); ++i) {
        BlockBase* const block = BlockContainer::FindBlockByName(nullptr, samples[i].room);
        if (!block) {
            break;
        }
        last = i;
        room = block;
    }
    if (!room || last + 1 >= samples.size()) {
        return Teleport(x, y, z, yawDeg, numbers, log);
    }
    // Метка подгрузки срабатывает, когда камера в её объёме: на повторах машина обходит
    // последние точки загруженного пути, а не стоит на краю
    last -= std::min<size_t>(static_cast<size_t>(sState.gotoCycle++ % 6), last);
    BlockBase* const lastRoom = BlockContainer::FindBlockByName(nullptr, samples[last].room);
    room                      = lastRoom ? lastRoom : room;
    const Sample& at          = samples[last];
    const Sample& next        = samples[last + 1];
    const Sample& back        = samples[last > 0 ? last - 1 : 0];
    const Vector3 dir         = last > 0 ? at.pos - back.pos : next.pos - at.pos;
    const float yaw           = static_cast<float>(-std::atan2(static_cast<double>(dir.x), static_cast<double>(dir.y)));
    Vector3 pos               = at.pos;
    const Vector3 probe       = {pos.x, pos.y, pos.z + 0.5f};
    room                      = ResolveRoomForBoxSegment(static_cast<BlockContainer*>(room), &pos, &probe);
    const Matrix pose         = Matrix::FromPosAndAngles(probe, yaw, 0.0f, 0.0f);
    vehicle->SetVelocity(&gZeroVector);
    vehicle->SetAngularVelocity(&gZeroVector);
    vehicle->PlaceAtPose(room, &pose, 0);
    gOrbitCamera.Reset();
    Event("TELEPORT", 0, 0.0, 0, "");
    if (log) {
        fprintf(log, "aiprobe goto g%u partial room %s pos %.1f %.1f %.1f sample %u of %u\n", sState.frame, room->mName, probe.x, probe.y, probe.z, static_cast<uint32>(last), static_cast<uint32>(samples.size()));
    }
    return false;
}

// Вся дорожная сеть в map.txt: узлы и сегменты, чтобы искать места для сцен
void DumpMap(FILE* log) {
    FILE* f = fopen((sState.outDir + "/map.txt").c_str(), "w");
    if (!f) {
        return;
    }
    for (dNode* node : gNodes) {
        fprintf(f, "node %d %s flags %x pos %.1f %.1f %.1f roads %u %u\n", node->mId, node->mName.empty() ? "" : node->mName.data(), node->mFlags, node->mPos.x, node->mPos.y, node->mPos.z, static_cast<uint32>(node->mList14.size()), static_cast<uint32>(node->mList20.size()));
    }
    for (dRoad* road : gRoads) {
        for (dRoadSegmentBase* seg : road->mSegments) {
            const int32 count = seg->VectorCount();
            if (count <= 0) {
                continue;
            }
            const dVector3 a = seg->GetPointAt(0.0, 0);
            const dVector3 m = seg->GetPointAt(0.5, count / 2);
            const dVector3 b = seg->GetPointAt(1.0, count - 1);
            const double w   = seg->mWidthRange.empty() ? 0.0 : seg->mWidthRange.front();
            fprintf(f, "seg road %d seg %d room %s module %s flags %x class %d width %.1f len %.1f a %.1f %.1f %.1f m %.1f %.1f %.1f b %.1f %.1f %.1f\n", seg->mRoadIdx, seg->mSegIdx, seg->mRoom && !seg->mRoom->mName.empty() ? seg->mRoom->mName.data() : "-", seg->mModule && !seg->mModule->mName.empty() ? seg->mModule->mName.data() : "-", seg->mFlags, seg->mTrafficClass, w, seg->TotalLength(), a.x, a.y, a.z, m.x, m.y, m.z, b.x, b.y, b.z);
        }
    }
    fclose(f);
    if (log) {
        fprintf(log, "aiprobe dumpmap roads %u nodes %u\n", static_cast<uint32>(gRoads.size()), static_cast<uint32>(gNodes.size()));
    }
}

// Города (ключ, отображаемое имя, флаги, координаты опорного узла и узла-метки) в towns.txt
void DumpTowns() {
    FILE* f = fopen((sState.outDir + "/towns.txt").c_str(), "w");
    if (!f) {
        return;
    }
    auto nodePos = [](int32 id, float* out) {
        if (id >= 0 && static_cast<size_t>(id) < gNodes.size()) {
            out[0] = static_cast<float>(gNodes[static_cast<size_t>(id)]->mPos.x);
            out[1] = static_cast<float>(gNodes[static_cast<size_t>(id)]->mPos.y);
            out[2] = static_cast<float>(gNodes[static_cast<size_t>(id)]->mPos.z);
        }
    };
    for (const AI_Town* town : gTowns) {
        float route[3] = {}, center[3] = {};
        nodePos(town->GetRouteNodeId(), route);
        nodePos(town->mCenterNodeId, center);
        fprintf(f, "town %s | %s | id %d flags %d route %.1f %.1f %.1f center %.1f %.1f %.1f\n", town->mName.empty() ? "" : town->mName.data(), town->mDisplayName.empty() ? "" : town->mDisplayName.data(), town->mTownId, town->mFlags, route[0], route[1], route[2], center[0], center[1], center[2]);
    }
    fclose(f);
}

// ---- команды ----

// Машина игрока в точку относительно её позы: вперёд, вправо (м) и поворот курса (градусы)
void PlacePlayer(double forward, double lateral, double yawDeg, FILE* log) {
    Vehicle* const vehicle = PlayerVehicle();
    if (!vehicle) {
        return;
    }
    const Matrix pose = vehicle->GetTaskPosMatrix();
    const Vector3 f   = Flat(pose.front);
    const Vector3 r   = Flat(pose.right);
    const float yaw   = static_cast<float>(-std::atan2(static_cast<double>(f.x), static_cast<double>(f.y)));
    const Vector3 pos = pose.pos + f * static_cast<float>(forward) + r * static_cast<float>(lateral);
    Teleport(pos.x, pos.y, pos.z + 0.3f, (yaw / kDegToRad) + static_cast<float>(yawDeg), 4, log);
}

// Новая запись трафика (гост) на дороге в точке at; want - в какую сторону она должна ехать
void SpawnToward(const Vector3& at, const Vector3& want, double holdSeconds, double stopAt, double releaseSeconds, FILE* log) {
    PositionId spot = GetPositionIdFromVecF(at);
    // Касательная дороги без учёта бита направления позиции
    spot.mDirFlags &= ~kPositionReversed;
    const Vector3 tan = Flat(GetRoadTangent(spot));
    const bool along  = static_cast<double>(tan.x) * want.x + static_cast<double>(tan.y) * want.y > 0.0;
    // Направление записи выбирает случайный маршрут госта, а не бит позиции: повторяем спавн, пока
    // запись не пойдёт нужным ходом; отвергнутые уходят в снос
    AI_Player* last = nullptr;
    int attempts    = 0;
    const int maxAttempts = gSpawnMinMass > 0.0 ? kHeavyAttempts : kSpawnAttempts;
    for (; attempts < maxAttempts; ++attempts) {
        const size_t before = PoolSize();
        SpawnGhostPlayer(spot);
        if (PoolSize() <= before) {
            break;
        }
        PlayerId lastId = gPlayersPool.end();
        for (PlayerId pid = gPlayersPool.begin(); pid != gPlayersPool.end(); ++pid) {
            lastId = pid;
        }
        last                    = &*lastId;
        const bool reversed     = (last->mPosition.mDirFlags & kPositionReversed) != 0;
        const bool travelsAlong = along != reversed;
        if (travelsAlong && (last->mFlags & AI_Player::kFlagDoomed) == 0 && OrderMass(last) >= gSpawnMinMass) {
            break;
        }
        MarkPlayerForRemoval(lastId);
        last = nullptr;
    }
    if (last) {
        sState.lastSpawned = last;
        sState.spawnedKeys.push_back({RecordKey(last), sState.frame});
        if (stopAt > 0.0) {
            sState.stopTriggers.push_back({RecordKey(last), stopAt, releaseSeconds});
        }
        if (holdSeconds != 0.0) {
            // Поломка в полосе: запись удержана (флаг 4), машина стоит в своей полосе с полным тормозом
            last->mFlags |= AI_Player::kFlagHeld;
            last->mHoldUntilTime = DBL_MAX;
            if (holdSeconds > 0.0) {
                sState.releases.push_back({RecordKey(last), sState.frame + static_cast<uint32>(holdSeconds / kFrameSeconds)});
            }
        }
    }
    if (log) {
        fprintf(log, "aiprobe spawn g%u at %.0f %.0f road %d along %d attempts %d mass %.0f %s\n", sState.frame, at.x, at.y, spot.mRoadId, along ? 1 : 0, attempts + 1, last ? OrderMass(last) : 0.0, last ? "ok" : "FAILED");
    }
}

// Запись на дороге в (ahead, lateral) от игрока: попутно (по ходу игрока) или встречно
void SpawnAhead(double ahead, double lateral, bool opposite, double holdSeconds, double stopAt, double releaseSeconds, FILE* log) {
    Vehicle* const vehicle = PlayerVehicle();
    if (!vehicle) {
        return;
    }
    const Matrix pose = vehicle->GetTaskPosMatrix();
    const Vector3 f   = Flat(pose.front);
    const Vector3 r   = Flat(pose.right);
    const Vector3 at  = pose.pos + f * static_cast<float>(ahead) + r * static_cast<float>(lateral);
    SpawnToward(at, opposite ? f * -1.0f : f, holdSeconds, stopAt, releaseSeconds, log);
}

// Все гости (кроме удерживаемых) помечены на снос: чистая сцена
void ClearGhosts(double radius) {
    PlayerId main = GetMainPlayer();
    if (main == gPlayersPool.end()) {
        return;
    }
    const dVector3 mainPos = GetPlayerPos(main);
    for (PlayerId p = gPlayersPool.begin(); p != gPlayersPool.end(); ++p) {
        if (p->mRole == kRoleGhost && (radius <= 0.0 || Distance(GetPlayerPos(p), mainPos) < radius)) {
            MarkPlayerForRemoval(p);
        }
    }
}

// Ближайшая впереди игрока запись трафика: held on/off
void HoldNearest(bool on, FILE* log) {
    Vehicle* const vehicle = PlayerVehicle();
    if (!vehicle) {
        return;
    }
    const Matrix pose = vehicle->GetTaskPosMatrix();
    const Vector3 f   = Flat(pose.front);
    AI_Player* best   = nullptr;
    double bestDist   = 1e9;
    for (AI_Player& ai : gPlayersPool) {
        Vehicle* const veh = SpawnedVehicle(ai);
        if (!veh || veh == vehicle || ai.mRole != kRoleGhost) {
            continue;
        }
        const Vector3 rel  = veh->GetTaskPosMatrix().pos - pose.pos;
        const double along = static_cast<double>(rel.x) * f.x + static_cast<double>(rel.y) * f.y;
        const double dist  = Len2(rel);
        if (along > 0.0 && dist < bestDist) {
            bestDist = dist;
            best     = &ai;
        }
    }
    if (!best) {
        return;
    }
    if (on) {
        best->mFlags |= AI_Player::kFlagHeld;
        best->mHoldUntilTime = DBL_MAX;
    } else {
        best->mFlags &= ~AI_Player::kFlagHeld;
    }
    if (log) {
        fprintf(log, "aiprobe hold g%u %s dist %.1f\n", sState.frame, on ? "on" : "off", bestDist);
    }
}

void RunCommand(Command& cmd, FILE* log) {
    const std::string& name = cmd.name;
    if (name == "density") {
        if (gAiTypeCounts.size() > static_cast<size_t>(kRoleGhost)) {
            gAiTypeCounts[kRoleGhost] = static_cast<int32>(ArgNum(cmd, 0, 50));
        }
        gGhostsEnabled = 1;
    } else if (name == "ghosts") {
        gGhostsEnabled = static_cast<uint8>(ArgNum(cmd, 0, 1));
    } else if (name == "log") {
        sState.logging = ArgNum(cmd, 0, 1) != 0.0;
        if (cmd.args.size() > 1) {
            sState.period = static_cast<uint32>(std::max(1.0, ArgNum(cmd, 1, kDefaultPeriod)));
        }
    } else if (name == "goto" || name == "teleport") {
        sState.arrivedFrame = 0;
        sState.gotoX        = static_cast<float>(ArgNum(cmd, 0, 0));
        sState.gotoY        = static_cast<float>(ArgNum(cmd, 1, 0));
        sState.gotoZ        = static_cast<float>(ArgNum(cmd, 2, 0));
        sState.gotoYaw      = static_cast<float>(ArgNum(cmd, 3, 0));
        sState.gotoNumbers  = static_cast<int>(std::min<size_t>(cmd.args.size(), 4));
        sState.gotoNext     = sState.frame;
        sState.gotoCycle    = 0;
        sState.gotoActive   = true;
        if (name == "teleport") {
            sState.gotoCycle = -1; // обычный телепорт без обхода по сети
        }
    } else if (name == "place") {
        PlacePlayer(ArgNum(cmd, 0, 0), ArgNum(cmd, 1, 0), ArgNum(cmd, 2, 0), log);
    } else if (name == "spawn") {
        // spawn <впереди м> <вбок м> <same|opp> [hold <с, -1 навсегда>] [stopat <м> [release <с>]]
        const bool opposite = cmd.args.size() > 2 && cmd.args[2] == "opp";
        double hold = 0.0, stopAt = 0.0, release = 0.0;
        for (size_t i = 3; i + 1 < cmd.args.size(); i += 2) {
            const double value = atof(cmd.args[i + 1].c_str());
            if (cmd.args[i] == "hold") {
                hold = value;
            } else if (cmd.args[i] == "stopat") {
                stopAt = value;
            } else if (cmd.args[i] == "release") {
                release = value;
            }
        }
        SpawnAhead(ArgNum(cmd, 0, 160), ArgNum(cmd, 1, 0), opposite, hold, stopAt, release, log);
    } else if (name == "minmass") {
        // minmass <кг>: следующие spawn/spawnat берут запись с техникой не легче (0 - любую); тяжёлый трафик
        gSpawnMinMass = ArgNum(cmd, 0, 0);
    } else if (name == "spawnat") {
        // spawnat <x> <y> <к x> <к y> [z]: запись на дороге в точке, едущая в сторону второй точки
        const Vector3 at   = {static_cast<float>(ArgNum(cmd, 0, 0)), static_cast<float>(ArgNum(cmd, 1, 0)), static_cast<float>(ArgNum(cmd, 4, 0))};
        const Vector3 want = Flat({static_cast<float>(ArgNum(cmd, 2, 0)) - at.x, static_cast<float>(ArgNum(cmd, 3, 0)) - at.y, 0.0f});
        SpawnToward(at, want, 0.0, 0.0, 0.0, log);
    } else if (name == "clear") {
        ClearGhosts(ArgNum(cmd, 0, 0));
    } else if (name == "hold") {
        HoldNearest(cmd.args.empty() || cmd.args[0] != "off", log);
    } else if (name == "dumptowns") {
        DumpTowns();
    } else if (name == "dumpmap") {
        DumpMap(log);
    } else if (name == "mark") {
        Event("MARK", 0, 0.0, 0, cmd.args.empty() ? "" : cmd.args[0].c_str());
    } else if (log) {
        fprintf(log, "aiprobe unknown command %s\n", name.c_str());
    }
    cmd.done = true;
}

void Init() {
    sState.inited            = true;
    const char* const script = getenv("KING_AI_SCRIPT");
    if (!script) {
        return;
    }
    const char* const out = getenv("KING_AI_OUT") ? getenv("KING_AI_OUT") : getenv("KING_HARNESS_OUT");
    sState.outDir         = out ? out : ".";
    FILE* const file      = fopen(script, "r");
    if (!file) {
        return;
    }
    sState.enabled = true;
    int gotoCount  = 0;
    char line[512];
    while (fgets(line, sizeof(line), file)) {
        if (line[0] == '#' || line[0] == '\n' || line[0] == '\r') {
            continue;
        }
        std::istringstream in(line);
        std::string frameText;
        Command cmd;
        in >> frameText >> cmd.name;
        if (frameText.empty() || cmd.name.empty()) {
            continue;
        }
        // gN - кадр от начала игры, aN - кадров после прибытия последней команды goto
        cmd.afterArrival = frameText[0] == 'a';
        cmd.frame        = static_cast<uint32>(atoi(frameText.c_str() + (frameText[0] == 'g' || frameText[0] == 'a' ? 1 : 0)));
        std::string arg;
        while (in >> arg) {
            cmd.args.push_back(arg);
        }
        cmd.gotoSeq = gotoCount;
        if (cmd.name == "goto" || cmd.name == "teleport") {
            ++gotoCount;
        }
        sState.commands.push_back(cmd);
    }
    fclose(file);
    sState.csv    = fopen((sState.outDir + "/ai.csv").c_str(), "w");
    sState.events = fopen((sState.outDir + "/ai_events.csv").c_str(), "w");
    if (sState.csv) {
        fprintf(sState.csv, "t,frame,id,near,role,road,dir,lane,slot,x,y,z,speed,free,desired,reason,limiter,stopdist,laneflags,state,mask,lanein,lat,roadhalf,dirdot,"
                            "ahead_gap,ahead_id,ahead_speed,ahead_player,player_dist,inview,roadspd,cul_kind,cul_dist,cul_id,cul_road,fol_kind,fol_dist,fol_lat,fol_speed,mass\n");
    }
    if (sState.events) {
        fprintf(sState.events, "t,kind,id,dist,inview,detail\n");
    }
}

// Кто занял собственную пару слотов машины (lane+4, lane+5): ближайшая из машин, попавших в скан
struct Culprit {
    int kind {0}; // 0 нет, 1 машина попутно, 2 встречная, 3 машина игрока
    int id {0};
    double dist {-1.0};
    int sameRoad {0};
};

Culprit FindCulprit(const Body& me, const Trace& trace, const std::vector<Body>& all) {
    Culprit best;
    for (const ScanHit& hit : trace.hits) {
        if (hit.lo > trace.lane + 5 || hit.hi < trace.lane + 4 || (best.dist >= 0.0 && hit.dist >= best.dist)) {
            continue;
        }
        for (const Body& other : all) {
            if (other.veh != hit.other) {
                continue;
            }
            const double facing = static_cast<double>(me.front.x) * other.front.x + static_cast<double>(me.front.y) * other.front.y;
            best.kind           = other.human ? 3 : facing < -0.5 ? 2
                                                                  : 1;
            best.id             = other.id;
            best.dist           = hit.dist;
            best.sameRoad       = me.ai && other.ai && me.ai->mPosition.mRoadId == other.ai->mPosition.mRoadId ? 1 : 0;
        }
    }
    return best;
}

// Лидер следования, который назвал скан (причина FOLLOW): вид, расстояние, боковое смещение в системе своей машины и скорость
struct FollowInfo {
    int kind {0};
    double dist {-1.0};
    double lat {0.0};
    double speed {0.0};
};

FollowInfo FindFollower(const Body& me, const Trace& trace, const std::vector<Body>& all) {
    FollowInfo info;
    for (const Body& other : all) {
        if (other.veh != trace.followBy) {
            continue;
        }
        const Vector3 rel   = other.pos - me.pos;
        const double facing = static_cast<double>(me.front.x) * other.front.x + static_cast<double>(me.front.y) * other.front.y;
        info.kind           = other.human ? 3 : facing < -0.5 ? 2
                                                              : 1;
        info.dist           = trace.followDist;
        info.lat            = static_cast<double>(rel.x) * me.right.x + static_cast<double>(rel.y) * me.right.y;
        info.speed          = other.speed;
    }
    return info;
}

void LogBody(const Body& body, const std::vector<Body>& all, const Vector3& playerPos) {
    const Trace* trace = nullptr;
    if (const auto it = sState.traces.find(body.car); it != sState.traces.end() && it->second.frame + 2 >= sState.frame) {
        trace = &it->second;
    }
    // Запись удержана (поломка, команда харнесса) - стоянка не поведение AI
    const bool commanded = body.ai && (body.ai->mFlags & AI_Player::kFlagHeld) != 0;
    // Без свежего следа машина идёт без полной физики
    const Reason reason       = commanded ? Reason::Held : trace ? Classify(body.car, *trace)
                                                                 : Reason::Free;
    const Ahead ahead         = FindAhead(body, all);
    const Culprit culprit     = trace ? FindCulprit(body, *trace, all) : Culprit {};
    const FollowInfo follower = trace ? FindFollower(body, *trace, all) : FollowInfo {};
    const Vector3 rel         = body.pos - playerPos;
    fprintf(sState.csv, "%.3f,%u,%d,%d,%d,%d,%d,%d,%d,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%s,%.2f,%.1f,%d,%d,%d,%d,%.2f,%.2f,%.2f,%.1f,%d,%.2f,%d,%.1f,%d,%.2f,%d,%.1f,%d,%d,%d,%.1f,%.1f,%.1f,%.0f\n", sState.frame * kFrameSeconds, sState.frame, body.id, trace ? 1 : 0, body.ai ? body.ai->mRole : 0, body.ai ? body.ai->mPosition.mRoadId : -1, body.ai ? (body.ai->mPosition.mDirFlags & kPositionReversed) : 0, body.ai ? body.ai->mLaneSlot : -1, body.car->mAiLaneSlot, body.pos.x, body.pos.y, body.pos.z, body.speed, trace ? trace->freeSpeed : 0.0, trace ? trace->desired : 0.0, ReasonName(reason), trace ? trace->limiter : -1.0, body.car->mAiStopDistance, body.car->mAiLaneFlags, body.car->mAiState, body.car->mAiTrafficMask, trace ? trace->lane : -1, trace ? trace->lateral : 0.0, trace ? trace->halfLane + trace->sideMargin : 0.0, trace ? trace->dirDot : 1.0, ahead.gap > 1e8 ? -1.0 : ahead.gap, ahead.id, ahead.speed, ahead.player ? 1 : 0, Len2(rel), InView(body.pos) ? 1 : 0, trace ? trace->roadSpeed : 0.0, culprit.kind, culprit.dist, culprit.id, culprit.sameRoad, follower.kind, follower.dist, follower.lat, follower.speed, body.car ? static_cast<double>(body.car->m_fMass) : 0.0);
}

void Sample(FILE* log) {
    std::vector<Body> bodies;
    CollectBodies(bodies);
    for (Body& body : bodies) {
        const uint64 key = body.ai ? RecordKey(body.ai) : 1;
        Tracked& t       = sState.tracked[key];
        if (!t.seen) {
            t.id         = sState.nextId++;
            t.seen       = true;
            t.firstFrame = sState.frame;
        }
        body.id                     = t.id;
        sState.vehicleIds[body.veh] = t.id;
    }
    const Vehicle* const playerVeh = PlayerVehicle();
    const Vector3 playerPos        = playerVeh ? const_cast<Vehicle*>(playerVeh)->GetTaskPosMatrix().pos : Vector3 {};
    std::map<uint64, bool> present;
    for (const Body& body : bodies) {
        const uint64 key = body.ai ? RecordKey(body.ai) : 1;
        present[key]     = true;
        Tracked& t       = sState.tracked[key];
        if (!t.alive && !body.human) {
            char detail[64];
            snprintf(detail, sizeof(detail), "speed %.1f", body.speed);
            Event("SPAWN", body.id, Len2(body.pos - playerPos), InView(body.pos) ? 1 : 0, detail);
        }
        t.alive        = true;
        const int lane = body.car ? body.car->mAiLaneSlot : -1;
        if (!body.human && t.lastLane != -100 && lane != t.lastLane) {
            char detail[64];
            snprintf(detail, sizeof(detail), "%d->%d", t.lastLane, lane);
            Event("LANE", body.id, 0.0, 0, detail);
        }
        t.lastLane  = lane;
        t.lastFrame = sState.frame;
        t.lastPos   = body.pos;
        t.lastSpeed = body.speed;
        if (sState.csv && !body.human && body.car) {
            LogBody(body, bodies, playerPos);
        }
    }
    // Исчезнувшие: снос или уход в далёкое тело
    for (auto& [key, t] : sState.tracked) {
        if (t.alive && !present.count(key)) {
            char detail[64];
            snprintf(detail, sizeof(detail), "speed %.1f", t.lastSpeed);
            Event("DESPAWN", t.id, Len2(t.lastPos - playerPos), InView(t.lastPos) ? 1 : 0, detail);
            t.alive = false;
        }
    }
    // Наложения кузовов: начало и конец пары
    std::map<uint64, bool> now;
    for (size_t i = 0; i < bodies.size(); ++i) {
        for (size_t j = i + 1; j < bodies.size(); ++j) {
            if (BodiesOverlap(bodies[i], bodies[j])) {
                const uint64 key = (static_cast<uint64>(bodies[i].id) << 32) | static_cast<uint64>(bodies[j].id);
                now[key]         = true;
                if (!sState.overlapStart.count(key)) {
                    sState.overlapStart[key] = sState.frame;
                    const bool human         = bodies[i].human || bodies[j].human;
                    const Body& a            = bodies[i];
                    const Body& b            = bodies[j];
                    const double rel         = std::fabs(a.speed - b.speed);
                    const bool young         = sState.frame - sState.tracked[a.ai ? RecordKey(a.ai) : 1].firstFrame < 30 || sState.frame - sState.tracked[b.ai ? RecordKey(b.ai) : 1].firstFrame < 30;
                    char detail[96];
                    snprintf(detail, sizeof(detail), "%d-%d %s%s relspeed %.1f", a.id, b.id, human ? "player " : "ai-ai ", young ? "young" : "old", rel);
                    Event("OVERLAP", a.id, Len2(a.pos - playerPos), InView(a.pos) ? 1 : 0, detail);
                }
            }
        }
    }
    for (auto it = sState.overlapStart.begin(); it != sState.overlapStart.end();) {
        if (!now.count(it->first)) {
            char detail[64];
            snprintf(detail, sizeof(detail), "%d-%d frames %u", static_cast<int>(it->first >> 32), static_cast<int>(it->first & 0xFFFFFFFFu), sState.frame - it->second);
            Event("OVERLAP_END", static_cast<int>(it->first >> 32), 0.0, 0, detail);
            it = sState.overlapStart.erase(it);
        } else {
            ++it;
        }
    }
    // Судьба записей, созданных командой spawn: расстояние, VR-слот, флаги
    if (log && sState.frame % 30 == 0) {
        for (const auto& [key, born] : sState.spawnedKeys) {
            bool found = false;
            for (PlayerId pid = gPlayersPool.begin(); pid != gPlayersPool.end(); ++pid) {
                if (RecordKey(&*pid) != key) {
                    continue;
                }
                found              = true;
                const dVector3 pos = GetPlayerPos(pid);
                fprintf(log, "aiprobe rec g%u born %u key %llx dist %.1f vr %d spawned %d flags %x speed %.2f lane %d dir %d hops %d\n", sState.frame, born, static_cast<unsigned long long>(key & 0xFFFFFF), Len2({static_cast<float>(pos.x) - playerPos.x, static_cast<float>(pos.y) - playerPos.y, 0.0f}), pid->mVrId, pid->mVrId != -1 && AiVrSlotSpawned(pid->mVrId) ? 1 : 0, pid->mFlags, pid->mSpeed, pid->mLaneSlot, pid->mPosition.mDirFlags, static_cast<int>(pid->mHops.size()));
            }
            if (!found && sState.frame - born < 600) {
                fprintf(log, "aiprobe rec g%u born %u key %llx GONE\n", sState.frame, born, static_cast<unsigned long long>(key & 0xFFFFFF));
            }
        }
    }
    // Далёкие записи без физики
    if (sState.csv && sState.frame % kFarLogEvery == 0) {
        for (PlayerId pid = gPlayersPool.begin(); pid != gPlayersPool.end(); ++pid) {
            AI_Player& ai = *pid;
            if (ai.mRole != kRoleGhost || SpawnedVehicle(ai)) {
                continue;
            }
            const dVector3 pos = GetPlayerPos(pid);
            const double dx = pos.x - playerPos.x, dy = pos.y - playerPos.y;
            const double dist = std::sqrt(dx * dx + dy * dy);
            if (dist > kFarLogRange) {
                continue;
            }
            fprintf(sState.csv, "%.3f,%u,%d,0,%d,%d,%d,%d,0,%.2f,%.2f,%.2f,%.2f,0,0,FAR,-1,-1,0,0,0,0,0,0,1,-1,0,0,0,%.1f,0,0,0,-1,0,0,0,-1,0,0\n", sState.frame * kFrameSeconds, sState.frame, 100000 + static_cast<int>(reinterpret_cast<uint64>(&ai) >> 4 & 0xFFFF), ai.mRole, ai.mPosition.mRoadId, ai.mPosition.mDirFlags & kPositionReversed, ai.mLaneSlot, pos.x, pos.y, pos.z, ai.mSpeed, dist);
        }
    }
    if (sState.csv) {
        fflush(sState.csv);
    }
    if (sState.events) {
        fflush(sState.events);
    }
    (void)log;
}

} // namespace

const char* ReasonName(Reason reason) {
    static const char* const kNames[] = {"FREE", "FOLLOW", "CURVE", "SLOTLOCK", "SLOTFOLLOW", "SLOTALL", "STOPNODE", "STATESTOP", "REVERSE", "TURN", "PROBETOUCH", "AVOID", "HELD", "ZERODESIRED"};
    static_assert(sizeof(kNames) / sizeof(kNames[0]) == static_cast<size_t>(Reason::Count), "имена причин по числу значений");
    return kNames[static_cast<size_t>(reason)];
}

bool IsActive() {
    if (!sState.inited) {
        Init();
    }
    return sState.enabled;
}

void OnFrame(uint32 gameFrame, FILE* log) {
    if (!IsActive()) {
        return;
    }
    sState.frame = gameFrame;
    if (sState.gotoActive && gameFrame >= sState.gotoNext) {
        bool arrived;
        if (sState.gotoCycle < 0) {
            arrived = Teleport(sState.gotoX, sState.gotoY, sState.gotoZ, sState.gotoYaw, sState.gotoNumbers, log);
        } else {
            arrived = Goto(sState.gotoX, sState.gotoY, sState.gotoZ, sState.gotoYaw, sState.gotoNumbers, log);
        }
        sState.gotoNext = gameFrame + kGotoRepeat;
        if (arrived) {
            sState.gotoActive   = false;
            sState.arrivedFrame = gameFrame;
            ++sState.arrivedCount;
            if (log) {
                fprintf(log, "aiprobe goto arrived g%u\n", gameFrame);
            }
        }
    }
    {
        Vehicle* const playerVeh = PlayerVehicle();
        const Vector3 ppos       = playerVeh ? playerVeh->GetTaskPosMatrix().pos : Vector3 {};
        for (auto it = sState.stopTriggers.begin(); it != sState.stopTriggers.end();) {
            bool fired = false, gone = true;
            for (PlayerId pid = gPlayersPool.begin(); pid != gPlayersPool.end(); ++pid) {
                if (RecordKey(&*pid) != it->key) {
                    continue;
                }
                gone               = false;
                const dVector3 pos = GetPlayerPos(pid);
                const double dx = pos.x - ppos.x, dy = pos.y - ppos.y;
                if (std::sqrt(dx * dx + dy * dy) < it->dist) {
                    pid->mFlags |= AI_Player::kFlagHeld;
                    pid->mHoldUntilTime = DBL_MAX;
                    if (it->releaseSeconds > 0.0) {
                        sState.releases.push_back({it->key, gameFrame + static_cast<uint32>(it->releaseSeconds / kFrameSeconds)});
                    }
                    fired = true;
                    Event("STOPPED", 0, std::sqrt(dx * dx + dy * dy), 0, "stopat");
                }
            }
            it = (fired || gone) ? sState.stopTriggers.erase(it) : it + 1;
        }
    }
    for (auto it = sState.releases.begin(); it != sState.releases.end();) {
        if (gameFrame < it->second) {
            ++it;
            continue;
        }
        for (AI_Player& ai : gPlayersPool) {
            if (RecordKey(&ai) == it->first) {
                ai.mFlags &= ~AI_Player::kFlagHeld;
            }
        }
        it = sState.releases.erase(it);
    }
    for (Command& cmd : sState.commands) {
        const bool due = cmd.afterArrival ? sState.arrivedCount == cmd.gotoSeq && sState.arrivedFrame != 0 && sState.arrivedFrame + cmd.frame == gameFrame : cmd.frame == gameFrame;
        if (!cmd.done && due) {
            RunCommand(cmd, log);
        }
    }
    if (sState.logging && gameFrame % sState.period == 0) {
        Sample(log);
    }
}

// ---- точки Car_V::Run ----

void NoteRunBegin(const Car_V* car) {
    if (!IsActive()) {
        return;
    }
    Trace& t = sState.traces[car];
    t        = Trace {};
    t.frame  = sState.frame;
}

void NoteLane(const Car_V* car, double limiter, double lateral, double halfLane, double sideMargin, int lane) {
    if (!IsActive()) {
        return;
    }
    Trace& t     = sState.traces[car];
    t.laneNoted  = true;
    t.limiter    = limiter;
    t.lateral    = lateral;
    t.halfLane   = halfLane;
    t.sideMargin = sideMargin;
    t.lane       = lane;
}

void NoteScanHit(const Vehicle* me, const Vehicle* other, int lo, int hi, double dist) {
    if (!IsActive() || !me->mCarData) {
        return;
    }
    sState.traces[static_cast<const Car_V*>(me->mCarData)].hits.push_back({other, lo, hi, dist});
}

void NoteFollowLeader(const Vehicle* me, const Vehicle* other, double dist) {
    if (!IsActive() || !me->mCarData) {
        return;
    }
    Trace& t     = sState.traces[static_cast<const Car_V*>(me->mCarData)];
    t.followBy   = other;
    t.followDist = dist;
}

void NoteLaneExit(const Vehicle* me, Reason reason) {
    if (!IsActive() || !me->mCarData) {
        return;
    }
    sState.traces[static_cast<const Car_V*>(me->mCarData)].slotExit = reason;
}

void NoteHeading(const Car_V* car, double dirDot) {
    if (!IsActive()) {
        return;
    }
    sState.traces[car].dirDot = dirDot;
}

void NoteState(const Car_V* car, Reason reason) {
    if (!IsActive()) {
        return;
    }
    Trace& t      = sState.traces[car];
    t.terminalSet = true;
    t.terminal    = reason;
}

void NoteSlotCommit(const Car_V* car, double nodeStopDistance) {
    if (!IsActive()) {
        return;
    }
    Trace& t     = sState.traces[car];
    t.slotCommit = true;
    t.nodeStop   = nodeStopDistance;
}

void NoteDesired(const Car_V* car, double speedLimit, double freeSpeed, double roadSpeed, double desired) {
    if (!IsActive()) {
        return;
    }
    Trace& t       = sState.traces[car];
    t.desiredNoted = true;
    t.speedLimitIn = speedLimit;
    t.freeSpeed    = freeSpeed;
    t.roadSpeed    = roadSpeed;
    t.desired      = desired;
    if (!t.slotCommit) {
        t.nodeStop = car->mAiStopDistance;
    }
}

} // namespace aiprobe
