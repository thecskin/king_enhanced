#include "test/harness/PhysicsProbe.h"

#include "core/GameClock.h"
#include "game/ai/AiNameIndex.h"
#include "game/blocks/BlockContainer.h"
#include "game/blocks/BlockRoom.h"
#include "game/blocks/collision/ColPoint.h"
#include "game/blocks/collision/ShapeParams.h"
#include "game/core/TheGame.h"
#include "game/items/MovingBox.h"
#include "game/items/MovingItem.h"
#include "game/items/TreeBox.h"
#include "game/road/LocalRoadParameters.h"
#include "game/road/Road.h"
#include "game/tasks/TaskManager.h"
#include "game/tasks/viewer/OrbitCamera.h"
#include "game/tasks/viewer/Viewer.h"
#include "game/vehicle/Tractor.h"
#include "game/vehicle/Trailer.h"
#include "game/vehicle/Vehicle.h"
#include "game/vehicle/VehicleGlobals.h"
#include "game/vehicle/VehicleNodes.h"
#include "game/vehicle/tech/TechData.h"
#include "game/vehicle/carv/CarVBase.h"
#include "math/Angles.h"
#include "math/EngineAxes.h"

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <map>
#include <string>
#include <typeinfo>
#include <vector>

namespace physprobe {
namespace {

constexpr float kProbeUp           = 3.0f;
constexpr float kProbeDown         = 60.0f;
constexpr float kDefaultFps        = 62.5f;
constexpr float kDefaultSecs       = 6.0f;
constexpr float kDefaultBodyHeight = 0.9f;
constexpr float kWallProbeLength   = 120.0f;
constexpr float kVerticalWallNz    = 0.15f;
constexpr float kMinWallDist       = 12.0f;
constexpr float kFlatRadius        = 12.0f;
constexpr int kFlatGrid            = 5;
constexpr int kHeadingSteps        = 72;
constexpr int kScanSteps           = 36;
constexpr float kLargeValue        = 1e9f;
constexpr float kHalfLength        = 2.3f;
constexpr float kHalfWidth         = 0.95f;
constexpr float kMinChange         = 1e-4f;
constexpr float kWallContactNz     = 0.7f;

struct Params {
    std::string mName;
    std::map<std::string, float> mValues;
    std::map<std::string, std::string> mText;

    float Get(const char* key, float fallback) const {
        const auto it = mValues.find(key);
        return it == mValues.end() ? fallback : it->second;
    }
    bool Has(const char* key) const { return mValues.find(key) != mValues.end(); }
    std::string GetText(const char* key) const {
        const auto it = mText.find(key);
        return it == mText.end() ? std::string() : it->second;
    }
};

Params Parse(const std::string& arg) {
    Params p;
    size_t pos = 0;
    bool first = true;
    while (pos <= arg.size()) {
        size_t end = arg.find(',', pos);
        if (end == std::string::npos) {
            end = arg.size();
        }
        const std::string item = arg.substr(pos, end - pos);
        if (first) {
            p.mName = item;
            first   = false;
        } else if (const size_t eq = item.find('='); eq != std::string::npos) {
            const std::string key = item.substr(0, eq);
            p.mValues[key]        = static_cast<float>(atof(item.c_str() + eq + 1));
            p.mText[key]          = item.substr(eq + 1);
        }
        pos = end + 1;
    }
    return p;
}

// Запись идёт с момента команды до mUntil
struct Recording {
    bool mOn {};
    uint32 mStart {};
    uint32 mUntil {};
    float mFps {kDefaultFps};
    std::string mScene;
};

// Счётчики одного кадра, обнуляются в Tick
struct FrameCounters {
    int mPairAttempts {};
    int mPairImpulses {};
    int mWallRough {};
    int mWallSmooth {};
    int mWallPlain {};
    int mWheelStops {};
    int mBudget {};
};

// Инварианты шага: те же поля за кадр (пишутся в phys_inv.csv при записи сцены) и за весь прогон (Summary)
struct Inv {
    int mSteps {};      // вызовов MovingItem::RunStep
    int mSubSteps {};   // сумма номеров под-шагов на закрытии шага
    int mNest {};       // вложенных входов на тело, уже стоящее в RunStep
    int mNestMax {};    // наибольшая глубина стека RunStep
    int mRollback {};   // исчерпан бюджет, поза откатилась на прошлый кадр
    int mKeep {};       // исчерпан бюджет, поза принята из точки касания с соседом
    int mContacts {};   // вызовов решателей удара (пара, стена, упор колеса)
    int mCmax {};       // наибольшее число контактов в одном RunStep
    float mInjVz {};    // наибольший прирост вертикальной скорости после удара о боковую (|n.z| < 0.5) поверхность, м/с
    float mInjE {};     // наибольший прирост удельной кинетической энергии (0.5 (v2^2 - v1^2)) тела или пары за один удар, Дж/кг
    float mPen {};      // наибольшая глубина мира внутри кузова игрока, м
    int mPenHits {};
};
Inv gInvFrame;
Inv gInvTot;
std::vector<const MovingItem*> gStepStack;
std::vector<int> gStepContacts;
FILE* gInv {};
// Неисправность для положительных контролей метрик (KING_TEST_FAULT): kick - каждый удар игрока о боковую стену подбрасывает
// его на 3 м/с; freeze - после первого контакта поза игрока каждый кадр возвращается на кадр контакта, а скорость остаётся скоростью кадра контакта
enum class Fault { None, Kick, Freeze };
Fault gFault {Fault::None};
bool gFaultRead;
Matrix gFrozenPose;
Vector3 gFrozenVel;
bool gFrozenSet;

// Скорость, которую тело держит до первого контакта: ИИ трафика иначе тормозит и сходит с линии
struct Hold {
    Vehicle* mVehicle {};
    float mVx {};
    float mVy {};
};

constexpr int kMaxHolds = 3;
Hold gHolds[kMaxHolds];
int gHoldCount;
bool gContactSeen;

// Тяга игрока (drive=a, м/с^2): после контакта и до конца записи к скорости вдоль курса подхода
// добавляется a*dt, пока скорость вдоль курса ниже заданной speed. Модель работающего двигателя,
// который давит машину в стену или склон
struct Drive {
    float mAccel {};
    float mDx {};
    float mDy {};
    float mTarget {};
};
Drive gDrive;

Recording gRec;
FrameCounters gCnt;
FILE* gCsv {};
FILE* gEvents {};
FILE* gHitch {};

// Сцепка (verb hitch): счётчики суб-шагов RunCoupledTrailerPhysics за кадр, фиксированный руль (steer)
struct HitchFrame {
    int mSub {};
    int mFree {};
    int mUntangle {};
    int mLump {};
    float mMaxGap {};
    float mMaxRel {};
    float mMaxSpring {};
};
HitchFrame gHF;
bool gSteerOn;
float gSteerVal;
float gSteerFrom;
Vector3 gHitchLocalT, gHitchLocalS;
uint32 gFrame {};
Vehicle* gA {};
Vehicle* gB {};
Vehicle* gC {};
MovingBox* gItem {};

// Кучи машин (verb pile) и проверка "мир внутри кузова" (inside=1): тела сцены, о которых Tick пишет строки P<i>
constexpr int kMaxPile = 24;
Vehicle* gPile[kMaxPile];
int gPileCount;
bool gPileNanSeen;
bool gInsideCheck;

Vehicle* PlayerVehicle() {
    return gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
}

const char* Tag(const MovingItem* item) {
    if (item == gA) {
        return "A";
    }
    if (item == gB) {
        return "B";
    }
    if (item == gC) {
        return "C";
    }
    if (item == gItem) {
        return "I";
    }
    if (gA && dynamic_cast<const Tractor*>(gA) && item == static_cast<const MovingItem*>(static_cast<const Tractor*>(gA)->mTrailer)) {
        return "TA";
    }
    if (gB && dynamic_cast<const Tractor*>(gB) && item == static_cast<const MovingItem*>(static_cast<const Tractor*>(gB)->mTrailer)) {
        return "TB";
    }
    // чужое тело: класс и номер по порядку появления в журнале
    static std::map<const MovingItem*, std::string> names;
    auto it = names.find(item);
    if (it == names.end()) {
        char buf[48];
        snprintf(buf, sizeof(buf), "x%u_%s", static_cast<uint32>(names.size()), typeid(*item).name());
        it = names.emplace(item, buf).first;
    }
    return it->second.c_str();
}

// В сцене с телами (phys) инварианты считаются только по телам сцены (A, B, C, прицепы, предмет); без сцены (прогон AI) - по всем
bool Counted(const MovingItem* item) {
    return !gA || Tag(item)[0] != 'x';
}

template <class F>
void InvBoth(F f) {
    f(gInvFrame);
    f(gInvTot);
}

void NoteContact() {
    if (!gStepStack.empty() && !Counted(gStepStack.back())) {
        return;
    }
    InvBoth([](Inv& i) { ++i.mContacts; });
    if (!gStepContacts.empty()) {
        ++gStepContacts.back();
    }
}

void NoteInject(const MovingItem* a, const Vector3& v1a, const MovingItem* b, const Vector3& v1b, const Vector3& n) {
    if (!Counted(a) && !(b && Counted(b))) {
        return;
    }
    float dvz = 0.0f;
    if (std::fabs(n.z) < 0.5f) {
        dvz = a->mVelocity.z - v1a.z;
        if (b) {
            dvz = std::max(dvz, b->mVelocity.z - v1b.z);
        }
    }
    float ma = a->mBoxMass, mb = b ? b->mBoxMass : 0.0f;
    float e0 = ma * (v1a.x * v1a.x + v1a.y * v1a.y + v1a.z * v1a.z) + (b ? mb * (v1b.x * v1b.x + v1b.y * v1b.y + v1b.z * v1b.z) : 0.0f);
    float e1 = ma * (a->mVelocity.x * a->mVelocity.x + a->mVelocity.y * a->mVelocity.y + a->mVelocity.z * a->mVelocity.z) +
               (b ? mb * (b->mVelocity.x * b->mVelocity.x + b->mVelocity.y * b->mVelocity.y + b->mVelocity.z * b->mVelocity.z) : 0.0f);
    const float de = ma + mb > 0.0f ? 0.5f * (e1 - e0) / (ma + mb) : 0.0f;
    InvBoth([&](Inv& i) {
        i.mInjVz = std::max(i.mInjVz, dvz);
        i.mInjE  = std::max(i.mInjE, de);
    });
}

const char* TagOfCarData(const void* carData) {
    for (Vehicle* v : {gA, gB, gC}) {
        if (v && v->mCarData == carData) {
            return Tag(v);
        }
    }
    return "x";
}

void OpenFiles(const std::string& outDir) {
    if (gCsv) {
        return;
    }
    gCsv    = fopen((outDir + "/phys.csv").c_str(), "w");
    gEvents = fopen((outDir + "/phys_events.csv").c_str(), "w");
    gHitch  = fopen((outDir + "/hitch.csv").c_str(), "w");
    if (gHitch) {
        fprintf(gHitch, "scene,frame,t,gap,gx,gy,gz,dvx,dvy,dvz,hTx,hTy,hTz,vTx,vTy,vTz,vSx,vSy,vSz,sub,free,untangle,lump,maxgap,maxrel,maxspring,art,yawT,yawS,speed,steer,state\n");
    }
    gInv = fopen((outDir + "/phys_inv.csv").c_str(), "w");
    if (gInv) {
        fprintf(gInv, "scene,frame,t,dtms,nsub,steps,substeps,nest,nestmax,rollback,keep,contacts,cmax,injvz,inje,pen,penhits\n");
    }
    if (gCsv) {
        fprintf(gCsv, "scene,frame,t,body,px,py,pz,vx,vy,vz,wx,wy,wz,ux,uy,uz,fx,fy,fz,airAll,airAny,subStep\n");
    }
    if (gEvents) {
        fprintf(gEvents, "scene,frame,kind,a,b,px,py,pz,nx,ny,nz,v1,v2\n");
    }
}

void Event(const char* kind, const char* a, const char* b, const Vector3& p, const Vector3& n, float v1, float v2) {
    if (gRec.mOn && gEvents) {
        fprintf(gEvents, "%s,%u,%s,%s,%s,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.4f,%.4f\n", gRec.mScene.c_str(), gFrame, kind, a, b, p.x, p.y, p.z, n.x, n.y, n.z, v1, v2);
    }
}

MovingBox* FindItem(int pick) {
    int n = 0;
    for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
        MovingBox* b = dynamic_cast<MovingBox*>(t);
        if (b && !dynamic_cast<TreeBox*>(b) && b->mBoxKind != MovingBox::kBoxKindVehicle && b->mMass > 0.0f) {
            if (n++ == pick) {
                return b;
            }
        }
    }
    return nullptr;
}

bool Probe(Vehicle* v, BlockBase* room, const Vector3& from, const Vector3& to, ColPoint* q) {
    return (ProbeSegmentOrSweep(room, v, 0.0f, &from, &to, q) & 1) != 0;
}

float GroundZ(Vehicle* v, BlockBase* room, float x, float y, float refZ, float fallback) {
    ColPoint q;
    const Vector3 top = {x, y, refZ + kProbeUp};
    const Vector3 bot = {x, y, refZ - kProbeDown};
    return Probe(v, room, top, bot, &q) ? q.mHitPoint.z : fallback;
}

// Параметр поверхности под точкой (ShapeParams::mParam: 1 и 5 - асфальт для режима BMW M5), -1 - нет
int SurfaceParam(Vehicle* v, BlockBase* room, float x, float y, float refZ) {
    ColPoint q;
    const Vector3 top = {x, y, refZ + kProbeUp};
    const Vector3 bot = {x, y, refZ - kProbeDown};
    if (!Probe(v, room, top, bot, &q)) {
        return -1;
    }
    return q.mHitShapeParams ? q.mHitShapeParams->mParam : -2;
}

// Разброс высоты земли в квадрате вокруг (x, y): ровная площадка - до нескольких см
void LogFlatness(Vehicle* v, BlockBase* room, float x, float y, float refZ) {
    float lo = kLargeValue;
    float hi = -kLargeValue;
    for (int i = 0; i < kFlatGrid; ++i) {
        for (int j = 0; j < kFlatGrid; ++j) {
            const float gx = x + (i - kFlatGrid / 2) * kFlatRadius / (kFlatGrid / 2);
            const float gy = y + (j - kFlatGrid / 2) * kFlatRadius / (kFlatGrid / 2);
            const float z  = GroundZ(v, room, gx, gy, refZ, kLargeValue);
            if (z < kLargeValue) {
                lo = std::min(lo, z);
                hi = std::max(hi, z);
            }
        }
    }
    Event("flat", "-", "-", {x, y, refZ}, gZeroVector, lo, hi - lo);
}

// Поставить машину в позу; комната находится от текущей
// snap: PlaceAtPose прижимает машину к земле под ней (до 28 м вниз) и выравнивает по её нормали;
// без snap поза берётся как есть - для падений с высоты
void Place(Vehicle* v, BlockBase* room, const Vector3& pos, float yaw, float pitch, float roll, const Vector3& vel, const Vector3& omega, bool snap = true) {
    const Matrix pose  = Matrix::FromPosAndAngles(pos, yaw, pitch, roll);
    const Vector3 top  = {pos.x, pos.y, pos.z + 5.0f};
    BlockBase* const r = static_cast<BlockBase*>(ResolveRoomForBoxSegment(static_cast<BlockContainer*>(room), &top, &pos));
    Vector3 vv         = vel;
    Vector3 ww         = omega;
    v->SetVelocity(&vv);
    v->SetAngularVelocity(&ww);
    v->RestoreAllWear(1.0f);
    if (snap) {
        v->PlaceAtPose(r ? r : room, &pose, 0);
    } else {
        v->DistributePoseNoCarData(r ? r : room, &pose);
        if (v->mCarData) {
            v->mCarData->setNeutralGearBox();
        }
    }
    v->SetVelocity(&vv);
    v->SetAngularVelocity(&ww);
}

// Остальные машины мира (трафик, прицепы у стоянки) уезжают далеко от сцены: иначе они
// стоят на площадке и попадают под удар. keep1, keep2 - машины сцены
constexpr float kEvacuateDistance = 110.0f;
constexpr float kEvacuateStep     = 12.0f;

void EvacuateOthers(Vehicle* player, BlockBase* room, float x, float y, float refZ, const Vehicle* keep1, const Vehicle* keep2) {
    int slot = 0;
    for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
        Vehicle* const c = dynamic_cast<Vehicle*>(t);
        if (!c || c == player || c == keep1 || c == keep2) {
            continue;
        }
        const float px = x - kEvacuateDistance + kEvacuateStep * (slot++ % 18);
        const float py = y + kEvacuateDistance;
        const float gz = GroundZ(c, room, px, py, refZ, kLargeValue);
        if (gz >= kLargeValue) {
            continue;
        }
        Place(c, room, {px, py, gz + kDefaultBodyHeight}, 0.0f, 0.0f, 0.0f, gZeroVector, gZeroVector);
    }
}

// Предметы прошлых сцен уезжают на стоянку: иначе новый предмет ставится в кучу старых
constexpr int kMaxUsedItems = 8;
MovingBox* gUsedItems[kMaxUsedItems];
int gUsedItemCount;

void ParkItems(Vehicle* v, BlockBase* room, float x, float y, float refZ) {
    for (int i = 0; i < gUsedItemCount; ++i) {
        const float px     = x - kEvacuateDistance + kEvacuateStep * i;
        const float py     = y + kEvacuateDistance - kEvacuateStep;
        const float gz     = GroundZ(v, room, px, py, refZ, kLargeValue);
        MovingBox* const b = gUsedItems[i];
        if (gz >= kLargeValue) {
            continue;
        }
        Matrix pm          = Matrix::FromPosAndAngles({px, py, gz + 1.0f}, 0.0f, 0.0f, 0.0f);
        const Vector3 top  = {px, py, gz + 6.0f};
        const Vector3 pos  = {px, py, gz + 1.0f};
        BlockBase* const r = static_cast<BlockBase*>(ResolveRoomForBoxSegment(static_cast<BlockContainer*>(room), &top, &pos));
        Vector3 zero       = gZeroVector;
        b->SetPoseSafe(r ? r : room, &pm);
        b->SetV(&zero, nullptr);
        b->SetIW(&zero, nullptr);
    }
}

void AddHold(Vehicle* v, const Vector3& vel) {
    if (v && gHoldCount < kMaxHolds) {
        gHolds[gHoldCount++] = {v, vel.x, vel.y};
    }
}

void ApplyHolds() {
    if (gContactSeen) {
        if (gDrive.mAccel > 0.0f && gA) {
            const float dt    = static_cast<float>(gFixedStepMs) / 1000.0f;
            const float along = gA->mVelocity.x * gDrive.mDx + gA->mVelocity.y * gDrive.mDy;
            if (along < gDrive.mTarget) {
                const float add = std::min(gDrive.mAccel * dt, gDrive.mTarget - along);
                Vector3 vel     = {gA->mVelocity.x + gDrive.mDx * add, gA->mVelocity.y + gDrive.mDy * add, gA->mVelocity.z};
                gA->SetVelocity(&vel);
            }
        }
        return;
    }
    for (int i = 0; i < gHoldCount; ++i) {
        Vehicle* const v = gHolds[i].mVehicle;
        Vector3 vel      = {gHolds[i].mVx, gHolds[i].mVy, v->mVelocity.z};
        v->SetVelocity(&vel);
    }
}

// Прицеп встаёт за тягачом в прежнем взаимном положении
void PlaceTrailerAfter(Tractor* t, const Matrix& oldTractor, BlockBase* room, const Vector3& vel) {
    if (!t || !t->mTrailer) {
        return;
    }
    const Matrix rel      = static_cast<Vehicle*>(t->mTrailer)->mPosMatrixA * oldTractor.GetInverse();
    const Matrix newTrail = rel * t->mPosMatrixA;
    Vector3 vv            = vel;
    Vector3 ww            = gZeroVector;
    Vehicle* const tr     = t->mTrailer;
    tr->SetVelocity(&vv);
    tr->SetAngularVelocity(&ww);
    tr->PlaceAtPose(room, &newTrail, 0);
    tr->SetVelocity(&vv);
    tr->SetAngularVelocity(&ww);
}

void LogBody(const char* tag, const MovingItem* it) {
    if (gEvents && it) {
        fprintf(gEvents, "%s,%u,body,%s,-,0,0,0,%.4f,%.4f,%.4f,%.1f,%.1f\n", gRec.mScene.c_str(), gFrame, tag, it->mBoxInertia.x, it->mBoxInertia.y, it->mBoxInertia.z, it->mBoxMass, dynamic_cast<const Vehicle*>(it) ? 1.0f : 0.0f);
        // режим поверхности (2 - BMW M5) и признак машины игрока: от них зависят сцепление и притяжение колёс
        const Vehicle* const veh = dynamic_cast<const Vehicle*>(it);
        if (veh && veh->mCarData) {
            fprintf(gEvents, "%s,%u,carmode,%s,-,0,0,0,0,0,0,%d,%d\n", gRec.mScene.c_str(), gFrame, tag, veh->mCarData->mCabState.mSurfaceMode, veh->mCarData->mCabState.mIsPlayerDriven);
        }
    }
}

void WriteRow(const char* tag, const MovingItem* it, const CarVBase* cd) {
    if (!it || !gCsv) {
        return;
    }
    const Matrix& m = it->mPosMatrixA;
    fprintf(gCsv, "%s,%u,%.4f,%s,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%d,%d,%d\n", gRec.mScene.c_str(), gFrame, (gFrame - gRec.mStart) / gRec.mFps, tag, m.pos.x, m.pos.y, m.pos.z, it->mVelocity.x, it->mVelocity.y, it->mVelocity.z, it->mAngularVelocity.x, it->mAngularVelocity.y, it->mAngularVelocity.z, m.up.x, m.up.y, m.up.z, m.front.x, m.front.y, m.front.z, cd ? cd->mCurrentAllWheelsAirborne : -1, cd ? cd->mCurrentAnyWheelAirborne : -1, static_cast<int>(it->mSubStepIndex));
}

Vehicle* NearestOther(Vehicle* self, const Params& p, const Vehicle* skip1, const Vehicle* skip2, bool trailerOnly, FILE* log) {
    Vehicle* best    = nullptr;
    float bestD2     = 1e12f;
    const Matrix cur = self->GetTaskPosMatrix();
    for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
        Vehicle* c = dynamic_cast<Vehicle*>(t);
        if (!c || c == self || c == skip1 || c == skip2 || (dynamic_cast<Trailer*>(c) != nullptr) != trailerOnly || dynamic_cast<Tractor*>(c)) {
            continue;
        }
        const float mass = c->mCarData ? c->mCarData->m_fMass : -1.0f;
        if (mass > p.Get("maxm", 1e9f) || mass < p.Get("minm", 0.0f)) {
            continue;
        }
        const Matrix cm = c->GetTaskPosMatrix();
        const float d2  = (cm.pos.x - cur.pos.x) * (cm.pos.x - cur.pos.x) + (cm.pos.y - cur.pos.y) * (cm.pos.y - cur.pos.y);
        if (d2 < bestD2) {
            bestD2 = d2;
            best   = c;
        }
    }
    (void)log;
    return best;
}

void RunScan(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float h = p.Get("h", 1.0f);
    for (int i = 0; i < kScanSteps; ++i) {
        const float a   = i * 10.0f * kDegToRad;
        const Vector3 f = {cur.pos.x, cur.pos.y, cur.pos.z + h};
        const Vector3 t = {f.x - std::sin(a) * 80.0f, f.y + std::cos(a) * 80.0f, f.z};
        ColPoint q;
        if (Probe(v, room, f, t, &q)) {
            fprintf(log, "scan g%u dir %d hit %.2f %.2f %.2f n %.3f %.3f %.3f\n", game, i * 10, q.mHitPoint.x, q.mHitPoint.y, q.mHitPoint.z, q.mHitNormal.x, q.mHitNormal.y, q.mHitNormal.z);
        }
    }
}

// Высота земли на сетке вокруг (x, y): r - радиус, step - шаг сетки. Строки "flatmap" в журнал:
// где площадка ровная
void RunFlatMap(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float x    = p.Get("x", cur.pos.x);
    const float y    = p.Get("y", cur.pos.y);
    const float r    = p.Get("r", 60.0f);
    const float step = p.Get("step", 10.0f);
    for (float gy = y + r; gy >= y - r; gy -= step) {
        fprintf(log, "flatmap g%u y %.0f:", game, gy);
        for (float gx = x - r; gx <= x + r; gx += step) {
            const float z = GroundZ(v, room, gx, gy, cur.pos.z, kLargeValue);
            fprintf(log, " %6.1f", z < kLargeValue ? z : -999.0f);
        }
        fprintf(log, "\n");
    }
}

// Дороги вокруг машины: на сетке r/step точка дороги ближе всего к узлу сетки - дорога, сегмент, курс касательной,
// ширина, комната, параметр поверхности под осью. Строки "roadscan" в журнал; кривизну и прямые ищет roadscan.py
void RunRoadScan(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float r    = p.Get("r", 200.0f);
    const float step = p.Get("step", 10.0f);
    for (float gy = cur.pos.y - r; gy <= cur.pos.y + r; gy += step) {
        for (float gx = cur.pos.x - r; gx <= cur.pos.x + r; gx += step) {
            PositionId pos = GetPositionIdFromVecF({gx, gy, cur.pos.z});
            if (!pos.IsRoadIdValid()) {
                continue;
            }
            LocalRoadParameters rp;
            GetRoadParameters(pos, &rp);
            const Vector3 c     = GetCoordinatesByPosId(pos);
            const Vector3 t     = GetRoadTangent(pos);
            BlockBase* const rm = rp.mRoomName ? BlockContainer::FindBlockByName(nullptr, rp.mRoomName) : nullptr;
            const int surf      = SurfaceParam(v, rm ? rm : room, c.x, c.y, c.z);
            fprintf(log, "roadscan g%u road %d seg %d vec %d t %.3f x %.2f y %.2f z %.2f hdg %.1f width %.1f room %s surf %d\n", game, pos.mRoadId, pos.mSegmentId, pos.mVectorId, pos.mT, c.x, c.y, c.z, std::atan2(-static_cast<double>(t.x), static_cast<double>(t.y)) / kDegToRad, rp.mRoadWidth, rp.mRoomName ? rp.mRoomName : "?", surf);
        }
    }
}

// Все машины мира: класс, масса, расстояние до игрока, есть ли прицеп
void RunVehicles(Vehicle* v, const Matrix& cur, FILE* log, uint32 game) {
    for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
        Vehicle* const c = dynamic_cast<Vehicle*>(t);
        if (!c || c == v) {
            continue;
        }
        const Matrix m    = c->GetTaskPosMatrix();
        const Tractor* tr = dynamic_cast<Tractor*>(c);
        fprintf(log, "vehicles g%u %s mass %.0f dist %.0f trailer %d trailerClass %d\n", game, typeid(*c).name(), c->mCarData ? c->mCarData->m_fMass : -1.0f, std::sqrt((m.pos.x - cur.pos.x) * (m.pos.x - cur.pos.x) + (m.pos.y - cur.pos.y) * (m.pos.y - cur.pos.y)), tr && tr->mTrailer ? 1 : 0, dynamic_cast<Trailer*>(c) ? 1 : 0);
    }
}

// Машина падает или едет по ровной земле: h - высота центра над землёй, крен, тангаж, скорость
void RunDrop(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float x     = p.Get("x", cur.pos.x);
    const float y     = p.Get("y", cur.pos.y);
    const float yaw   = p.Get("yaw", 0.0f) * kDegToRad;
    const float speed = p.Get("speed", 0.0f);
    const float vlat  = p.Get("vlat", 0.0f);
    const float gz    = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z);
    const Vector3 dir = {-std::sin(yaw), std::cos(yaw), 0.0f};
    const Vector3 vel = {dir.x * speed + std::cos(yaw) * vlat, dir.y * speed + std::sin(yaw) * vlat, p.Get("vz", 0.0f)};
    const Vector3 om  = {p.Get("wx", 0.0f), p.Get("wy", 0.0f), p.Get("spin", 0.0f)};
    Vector3 pos       = {x, y, gz + p.Get("h", 1.0f)};
    if (p.Has("z")) {
        pos.z = p.Get("z", 0.0f);
    }
    EvacuateOthers(v, room, x, y, cur.pos.z, nullptr, nullptr);
    LogFlatness(v, room, x, y, cur.pos.z);
    Event("surf", "-", "-", {x, y, gz}, gZeroVector, static_cast<float>(SurfaceParam(v, room, x, y, cur.pos.z)), 0.0f);
    Place(v, room, pos, yaw, p.Get("pitch", 0.0f) * kDegToRad, p.Get("roll", 0.0f) * kDegToRad, vel, om, p.Get("snap", 0.0f) > 0.5f);
    fprintf(log, "phys g%u %s placed %.2f %.2f %.2f ground %.2f\n", game, gRec.mScene.c_str(), pos.x, pos.y, pos.z, gz);
}

// Расцепить пару (сцепка каждой сцены строится заново: PlaceAtPose прицепа разрывает её)
void ReleasePair(Tractor* t) {
    if (t && t->mTrailer) {
        Trailer* const old = t->mTrailer;
        old->ReleaseTractor();
        t->ReleaseTrailer();
    }
}

// Сцепить тягач с подходящим полуприцепом мира: прицеп ставится так, что его верхнее седло совпадает с нижним седлом тягача
// при общем курсе, затем CoupleSemiTrailer. Остальные машины мира уходят от сцены
Trailer* CoupleBehind(Vehicle* v, Tractor* t, BlockBase* room, const Matrix& m, const Vector3& vel, FILE* log, uint32 game, float yawOverride = 1e9f) {
    // Курс - по скорости сцены (матрица задачи сразу после Place ещё может нести старую ориентацию)
    const float vh  = std::sqrt(vel.x * vel.x + vel.y * vel.y);
    const float yaw = yawOverride < 1e8f ? yawOverride : (vh > 1.0f ? std::atan2(-vel.x, vel.y) : std::atan2(-m.front.x, m.front.y));
    std::vector<Trailer*> cands;
    for (DoubleLinkedNode* n = gTheGame->mTaskManager.mOwnedTasks; n; n = n->mNext) {
        if (Trailer* const c = dynamic_cast<Trailer*>(n); c && c->mCarData) {
            cands.push_back(c);
        }
    }
    Trailer* tr = nullptr;
    int32 r     = -1;
    for (Trailer* const c : cands) {
        const TechData& techT0 = gTechData[t->mTechId];
        const TechData& techS0 = gTechData[c->mTechId];
        const Vector3 lT       = v->GetTask()->mBodyMatrixInv.TransformPoint(techT0.mLowSaddle);
        const Vector3 lS       = c->GetTask()->mBodyMatrixInv.TransformPoint(gWorldFront * techT0.mShiftSaddle + techS0.mTopSaddle);
        const float cx = std::cos(yaw), sx = std::sin(yaw);
        const float dx = lT.x - lS.x, dy = lT.y - lS.y, dz = lT.z - lS.z;
        const Vector3 tp = {m.pos.x + cx * dx - sx * dy, m.pos.y + sx * dx + cx * dy, m.pos.z + dz};
        Place(c, room, tp, yaw, 0.0f, 0.0f, vel, gZeroVector, true);
        const int32 fit = Tractor::CheckCouplingFit(v, c);
        fprintf(log, "phys g%u %s hitchcand tech %s mass %.0f fit %d\n", game, gRec.mScene.c_str(), gVehicleNodes[c->mTechId].mCarNode ? gVehicleNodes[c->mTechId].mCarNode->mName : "?", c->mCarData->m_fMass, fit);
        if (fit == 0) {
            r  = 1 - Tractor::CoupleSemiTrailer(v, c, 1);
            tr = c;
            break;
        }
    }
    fprintf(log, "phys g%u %s hitch attach result %d\n", game, gRec.mScene.c_str(), r);
    if (!tr || !t->mTrailer) {
        return nullptr;
    }
    EvacuateOthers(v, room, m.pos.x, m.pos.y, m.pos.z, tr, nullptr);
    Vector3 vv = vel;
    Vector3 ww = gZeroVector;
    tr->SetVelocity(&vv);
    tr->SetAngularVelocity(&ww);
    v->SetVelocity(&vv);
    v->SetAngularVelocity(&ww);
    MovingBox* const taskT = v->GetTask();
    MovingBox* const taskS = tr->GetTask();
    const TechData& techT  = gTechData[t->mTechId];
    const TechData& techS  = gTechData[tr->mTechId];
    gHitchLocalT           = taskT->mBodyMatrixInv.TransformPoint(techT.mLowSaddle);
    gHitchLocalS           = taskS->mBodyMatrixInv.TransformPoint(gWorldFront * techT.mShiftSaddle + techS.mTopSaddle);
    fprintf(log, "phys g%u %s hitchgeom massT %.0f massS %.0f saddleT %.3f %.3f %.3f saddleS %.3f %.3f %.3f\n", game, gRec.mScene.c_str(), taskT->mBoxMass, taskS->mBoxMass, gHitchLocalT.x, gHitchLocalT.y, gHitchLocalT.z, gHitchLocalS.x, gHitchLocalS.y, gHitchLocalS.z);
    for (int k = 0; k < 2; ++k) {
        const TechData& te  = k ? techS : techT;
        MovingBox* const tk = k ? taskS : taskT;
        fprintf(log, "phys g%u %s hitchwheels %s n %d", game, gRec.mScene.c_str(), k ? "S" : "T", te.mNumWheels);
        for (int i = 0; i < te.mNumWheels && i < 8; ++i) {
            const Vector3 w = tk->mBodyMatrixInv.TransformPoint(te.mRs[i]);
            fprintf(log, " %.3f,%.3f,%.3f", w.x, w.y, w.z);
        }
        fprintf(log, "\n");
    }
    return tr;
}

// Тягач игрока с полуприцепом на ровной земле или дороге: как drop, прицеп садится на седло. Ключи: x, y, yaw, h, speed, vlat;
// steer - фиксированный руль [-1, 1] с момента steert (с)
bool RunHitch(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    Tractor* const t = dynamic_cast<Tractor*>(v);
    if (!t) {
        fprintf(log, "phys g%u %s hitch: player is not a tractor\n", game, gRec.mScene.c_str());
        return false;
    }
    ReleasePair(t);
    const float x     = p.Get("x", cur.pos.x);
    const float y     = p.Get("y", cur.pos.y);
    const float yaw   = p.Get("yaw", 0.0f) * kDegToRad;
    const float speed = p.Get("speed", 0.0f);
    const float vlat  = p.Get("vlat", 0.0f);
    const float gz    = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z);
    const Vector3 dir = {-std::sin(yaw), std::cos(yaw), 0.0f};
    const Vector3 vel = {dir.x * speed + std::cos(yaw) * vlat, dir.y * speed + std::sin(yaw) * vlat, 0.0f};
    const Vector3 pos = {x, y, gz + p.Get("h", 1.2f)};
    EvacuateOthers(v, room, x, y, cur.pos.z, nullptr, nullptr);
    LogFlatness(v, room, x, y, cur.pos.z);
    Place(v, room, pos, yaw, 0.0f, 0.0f, vel, gZeroVector, true);
    if (!CoupleBehind(v, t, room, v->GetTask()->GetPosMatrix(), vel, log, game, yaw)) {
        return false;
    }
    gSteerOn   = p.Has("steer");
    gSteerVal  = p.Get("steer", 0.0f);
    gSteerFrom = game + p.Get("steert", 0.0f) * gRec.mFps;
    return true;
}

// Стена: ближайшая стена по горизонтальной пробе от (x, y) в направлении dir (или вертикальная
// стена шире 16 м при vert=1). Машина ставится в dist от стены, угол подхода ang от нормали,
// скорость speed вдоль курса
bool RunWall(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float x       = p.Get("x", cur.pos.x);
    const float y       = p.Get("y", cur.pos.y);
    const float a       = p.Get("dir", 0.0f) * kDegToRad;
    const float hh      = p.Get("h", kDefaultBodyHeight);
    const float maxNz   = p.Get("maxnz", kVerticalWallNz);
    const float minDist = p.Get("mind", kMinWallDist);
    const float cz      = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z - hh) + hh;
    const Vector3 f     = {x, y, cz};
    const Vector3 t     = {f.x - std::sin(a) * kWallProbeLength, f.y + std::cos(a) * kWallProbeLength, f.z};
    ColPoint q;
    bool found = Probe(v, room, f, t, &q);
    if (p.Get("vert", 0.0f) > 0.5f) {
        found      = false;
        float best = kLargeValue;
        for (int i = 0; i < kHeadingSteps; ++i) {
            const float aa   = i * 5.0f * kDegToRad;
            const Vector3 tt = {f.x - std::sin(aa) * 100.0f, f.y + std::cos(aa) * 100.0f, f.z};
            ColPoint c;
            if (!Probe(v, room, f, tt, &c) || std::fabs(c.mHitNormal.z) > maxNz) {
                continue;
            }
            const float d2 = (c.mHitPoint.x - f.x) * (c.mHitPoint.x - f.x) + (c.mHitPoint.y - f.y) * (c.mHitPoint.y - f.y);
            if (d2 > minDist * minDist && d2 < best) {
                best  = d2;
                q     = c;
                found = true;
            }
        }
    }
    if (!found) {
        fprintf(log, "phys g%u %s: no wall within %.0f m\n", game, gRec.mScene.c_str(), kWallProbeLength);
        return false;
    }
    float nx       = q.mHitNormal.x;
    float ny       = q.mHitNormal.y;
    const float nl = std::sqrt(nx * nx + ny * ny);
    if (nl > 1e-3f) {
        nx /= nl;
        ny /= nl;
    }
    const float ang = p.Get("ang", 0.0f) * kDegToRad;
    const float hx  = -nx * std::cos(ang) + ny * std::sin(ang);
    const float hy  = -ny * std::cos(ang) - nx * std::sin(ang);
    // rev=1: машина идёт к стене кормой (задним ходом)
    const float yaw = -std::atan2(hx, hy) + (p.Get("rev", 0.0f) > 0.5f ? 3.14159265f : 0.0f);
    // dist - зазор от ближайшего угла кузова до стены; центр - на этом зазоре плюс вынос кузова
    // по нормали стены при данном угле подхода
    const float dist   = p.Get("dist", 1.0f);
    const float shift  = p.Get("shift", 0.0f);
    const float offset = dist + kHalfLength * std::cos(ang) + kHalfWidth * std::sin(ang);
    const Vector3 pos  = {q.mHitPoint.x + nx * offset - ny * shift, q.mHitPoint.y + ny * offset + nx * shift, q.mHitPoint.z};
    const float gz     = GroundZ(v, room, pos.x, pos.y, q.mHitPoint.z, q.mHitPoint.z - hh);
    const float speed  = p.Get("speed", 20.0f);
    const Vector3 vel  = {hx * speed, hy * speed, 0.0f};
    gDrive             = {p.Get("drive", 0.0f), hx, hy, speed};
    const Vector3 om   = {0.0f, 0.0f, p.Get("spin", 0.0f)};
    const Vector3 pp   = {pos.x, pos.y, gz + hh + p.Get("lift", 0.0f)};
    Place(v, room, pp, yaw, p.Get("pitch", 0.0f) * kDegToRad, p.Get("roll", 0.0f) * kDegToRad, vel, om);
    if (p.Get("hold", 1.0f) > 0.5f) {
        AddHold(v, vel);
    }
    Event("wallplan", "A", "-", q.mHitPoint, q.mHitNormal, ang / kDegToRad, dist);
    fprintf(log, "phys g%u %s wall hit %.2f %.2f %.2f n %.3f %.3f %.3f placed %.2f %.2f %.2f\n", game, gRec.mScene.c_str(), q.mHitPoint.x, q.mHitPoint.y, q.mHitPoint.z, q.mHitNormal.x, q.mHitNormal.y, q.mHitNormal.z, pp.x, pp.y, pp.z);
    return true;
}

// Предмет из мира (pick-й не-машина, не дерево) рядом с игроком: свободно (x, y, h, speed, yaw)
// или в стену (wall=1: dir, dist, speed)
void RunItem(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    ParkItems(v, room, p.Get("x", cur.pos.x), p.Get("y", cur.pos.y), cur.pos.z);
    MovingBox* const it = FindItem(static_cast<int>(p.Get("pick", 0.0f)));
    if (it && gUsedItemCount < kMaxUsedItems) {
        gUsedItems[gUsedItemCount++] = it;
    }
    if (!it) {
        fprintf(log, "phys g%u item: no candidate\n", game);
        gRec.mOn = false;
        return;
    }
    gItem           = it;
    const float x   = p.Get("x", cur.pos.x);
    const float y   = p.Get("y", cur.pos.y);
    const float yaw = p.Get("yaw", 0.0f) * kDegToRad;
    const float gz  = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z);
    Vector3 pos     = {x, y, gz + p.Get("h", 1.0f)};
    Vector3 vel     = {-std::sin(yaw) * p.Get("speed", 0.0f), std::cos(yaw) * p.Get("speed", 0.0f), p.Get("vz", 0.0f)};
    if (p.Get("wall", 0.0f) > 0.5f) {
        const float a   = p.Get("dir", 0.0f) * kDegToRad;
        const Vector3 f = {x, y, gz + 0.8f};
        const Vector3 t = {f.x - std::sin(a) * kWallProbeLength, f.y + std::cos(a) * kWallProbeLength, f.z};
        ColPoint w;
        if (!Probe(v, room, f, t, &w)) {
            fprintf(log, "phys g%u item: no wall\n", game);
            gRec.mOn = false;
            return;
        }
        float nx       = w.mHitNormal.x;
        float ny       = w.mHitNormal.y;
        const float nl = std::sqrt(nx * nx + ny * ny);
        nx /= nl;
        ny /= nl;
        pos            = {w.mHitPoint.x + nx * p.Get("dist", 5.0f), w.mHitPoint.y + ny * p.Get("dist", 5.0f), gz + p.Get("h", 0.8f)};
        const float sp = p.Get("speed", 8.0f);
        vel            = {-nx * sp, -ny * sp, p.Get("vz", 0.0f)};
    }
    EvacuateOthers(v, room, x, y, cur.pos.z, nullptr, nullptr);
    LogFlatness(v, room, pos.x, pos.y, cur.pos.z);
    Matrix pm          = Matrix::FromPosAndAngles(pos, yaw, p.Get("pitch", 0.0f) * kDegToRad, p.Get("roll", 0.0f) * kDegToRad);
    const Vector3 topP = {pos.x, pos.y, pos.z + 5.0f};
    BlockBase* const r = static_cast<BlockBase*>(ResolveRoomForBoxSegment(static_cast<BlockContainer*>(room), &topP, &pos));
    it->SetPoseSafe(r ? r : room, &pm);
    Vector3 om = {p.Get("wx", 0.0f), p.Get("wy", 0.0f), p.Get("spin", 0.0f)};
    it->SetV(&vel, nullptr);
    it->SetIW(&om, nullptr);
    it->Activate(0);
    if (p.Has("sa")) {
        // игрок разгоняется на предмет: стоит позади на gap, курс yaw
        const float sa   = p.Get("sa", 0.0f);
        const float gap  = p.Get("gap", 14.0f);
        const Vector3 pa = {pos.x + std::sin(yaw) * gap, pos.y - std::cos(yaw) * gap, gz + kDefaultBodyHeight};
        const Vector3 va = {-std::sin(yaw) * sa, std::cos(yaw) * sa, 0.0f};
        Place(v, room, pa, yaw, 0.0f, 0.0f, va, gZeroVector);
        if (p.Get("hold", 1.0f) > 0.5f) {
            AddHold(v, va);
        }
    }
    fprintf(log, "phys g%u %s item placed %.2f %.2f %.2f mass %.1f kind %d\n", game, gRec.mScene.c_str(), pos.x, pos.y, pos.z, it->mMass, static_cast<int>(it->mBoxKind));
}

// Две или три машины. kind: 1 лоб, 2 в зад, 3 в бок (Y - путь до перекрёстка), 4 по касательной
// (ang, off), 5 толчок стоящей, 6 клин: B стоит впереди, C догоняет сзади со скоростью sc.
// Тягачи (Tractor) не берутся: они сцеплены с прицепом через седло, и телепорт одного рвёт сцепку.
// rot - поворот всей сцены вокруг игрока. trailer=1 - B прицеп (отцепленный, стоит у стоянки)
bool RunPair(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    Vehicle* const o = NearestOther(v, p, nullptr, nullptr, p.Get("trailer", 0.0f) > 0.5f, log);
    if (!o) {
        fprintf(log, "phys g%u pair: no vehicle\n", game);
        return false;
    }
    Vehicle* o2    = nullptr;
    const int kind = static_cast<int>(p.Get("kind", 1.0f));
    if (kind == 6) {
        o2 = NearestOther(v, p, o, nullptr, false, log);
        if (!o2) {
            fprintf(log, "phys g%u pair: no third vehicle\n", game);
            return false;
        }
    }
    const float x             = p.Get("x", cur.pos.x);
    const float y             = p.Get("y", cur.pos.y);
    const float sa            = p.Get("sa", 10.0f);
    const float sb            = p.Get("sb", 10.0f);
    const float gz            = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z);
    const float h             = p.Get("h", kDefaultBodyHeight);
    const float gap           = p.Get("gap", 12.0f);
    constexpr float kLeadTime = 1.5f;
    EvacuateOthers(v, room, x, y, cur.pos.z, o, o2);
    Vector3 posA = {x, y, gz + h};
    Vector3 posB = posA;
    Vector3 posC = posA;
    float yawA   = 0.0f;
    float yawB   = 0.0f;
    float yawC   = 0.0f;
    float speedC = 0.0f;
    float speedB = sb;
    if (kind == 1) {
        posB = {x, y + gap, posA.z};
        yawB = 180.0f;
    } else if (kind == 2 || kind == 5) {
        posB = {x, y + gap, posA.z};
    } else if (kind == 3) {
        const float Y = p.Get("Y", 20.0f);
        posB          = {x + sb * Y / std::max(sa, 0.1f), y + Y, posA.z};
        yawB          = 90.0f;
    } else if (kind == 6) {
        posB   = {x, y + gap, posA.z};
        speedB = 0.0f;
        speedC = p.Get("sc", 10.0f);
        posC   = {x, y - p.Get("gapc", gap), posA.z};
    } else {
        yawA            = p.Get("ang", -30.0f);
        const float s30 = std::sin(yawA * kDegToRad);
        const float c30 = std::cos(yawA * kDegToRad);
        posB            = {x - s30 * sa * kLeadTime + p.Get("off", 1.4f), y + c30 * sa * kLeadTime + sb * kLeadTime, posA.z};
        yawB            = 180.0f;
    }
    const float rotDeg = p.Get("rot", 90.0f);
    const float rot    = rotDeg * kDegToRad;
    auto rotate        = [&](Vector3& pt) {
        const float ox = pt.x - posA.x;
        const float oy = pt.y - posA.y;
        pt.x           = posA.x + ox * std::cos(rot) - oy * std::sin(rot);
        pt.y           = posA.y + ox * std::sin(rot) + oy * std::cos(rot);
    };
    rotate(posB);
    rotate(posC);
    yawA += rotDeg;
    yawB += rotDeg;
    yawC += rotDeg;
    posB.z = GroundZ(v, room, posB.x, posB.y, posA.z, posA.z - h) + h;
    posC.z = GroundZ(v, room, posC.x, posC.y, posA.z, posA.z - h) + h;
    LogFlatness(v, room, posA.x, posA.y, cur.pos.z);
    LogFlatness(v, room, posB.x, posB.y, cur.pos.z);
    const float ra    = yawA * kDegToRad;
    const float rb    = yawB * kDegToRad;
    const float rc    = yawC * kDegToRad;
    const Vector3 va  = {-std::sin(ra) * sa, std::cos(ra) * sa, 0.0f};
    const Vector3 vb  = {-std::sin(rb) * speedB, std::cos(rb) * speedB, 0.0f};
    const Vector3 vc  = {-std::sin(rc) * speedC, std::cos(rc) * speedC, 0.0f};
    const Matrix oldB = o->mPosMatrixA;
    Place(o, room, posB, rb, 0.0f, 0.0f, vb, gZeroVector);
    if (Tractor* const tr = dynamic_cast<Tractor*>(o)) {
        PlaceTrailerAfter(tr, oldB, room, vb);
    }
    if (o2) {
        Place(o2, room, posC, rc, 0.0f, 0.0f, vc, gZeroVector);
    }
    Place(v, room, posA, ra, p.Get("pitch", 0.0f) * kDegToRad, p.Get("roll", 0.0f) * kDegToRad, va, gZeroVector);
    gB = o;
    gC = o2;
    if (p.Get("hold", 1.0f) > 0.5f) {
        AddHold(v, va);
        AddHold(o, vb);
        AddHold(o2, vc);
    }
    fprintf(log, "phys g%u %s pair placed A %.2f %.2f %.2f B %.2f %.2f %.2f massA %.0f massB %.0f\n", game, gRec.mScene.c_str(), posA.x, posA.y, posA.z, posB.x, posB.y, posB.z, v->mCarData ? v->mCarData->m_fMass : 0.0f, o->mCarData ? o->mCarData->m_fMass : 0.0f);
    return true;
}

// Тонкие преграды у дорог: на каждом узле дороги (сетка r/step, как у roadscan) из оси в обе стороны горизонтальные пробы на
// высотах 0.3 и 0.8 м; для попадания с почти вертикальной нормалью - обратная проба из точки за ним: толщина = расстояние между
// первым и обратным попаданием (-1 - обратной стороны нет). Строки "railscan" в журнал
void RunRailScan(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float r     = p.Get("r", 200.0f);
    const float step  = p.Get("step", 10.0f);
    const float reach = p.Get("reach", 14.0f);
    for (float gy = cur.pos.y - r; gy <= cur.pos.y + r; gy += step) {
        for (float gx = cur.pos.x - r; gx <= cur.pos.x + r; gx += step) {
            PositionId pos = GetPositionIdFromVecF({gx, gy, cur.pos.z});
            if (!pos.IsRoadIdValid()) {
                continue;
            }
            LocalRoadParameters rp;
            GetRoadParameters(pos, &rp);
            const Vector3 c = GetCoordinatesByPosId(pos);
            const Vector3 t = GetRoadTangent(pos);
            const float tl  = std::sqrt(t.x * t.x + t.y * t.y);
            if (tl < 1e-3f) {
                continue;
            }
            const float lx      = -t.y / tl;
            const float ly      = t.x / tl;
            BlockBase* const rm = rp.mRoomName ? BlockContainer::FindBlockByName(nullptr, rp.mRoomName) : nullptr;
            for (int side = -1; side <= 1; side += 2) {
                for (const float h : {0.3f, 0.8f, 1.6f}) {
                    const Vector3 f  = {c.x, c.y, c.z + h};
                    const Vector3 to = {f.x + lx * side * reach, f.y + ly * side * reach, f.z};
                    ColPoint q;
                    if (!Probe(v, rm ? rm : room, f, to, &q)) {
                        continue;
                    }
                    const float d   = std::sqrt((q.mHitPoint.x - f.x) * (q.mHitPoint.x - f.x) + (q.mHitPoint.y - f.y) * (q.mHitPoint.y - f.y));
                    float thick     = -1.0f;
                    const Vector3 b = {q.mHitPoint.x + lx * side * 1.5f, q.mHitPoint.y + ly * side * 1.5f, f.z};
                    ColPoint q2;
                    if (Probe(v, rm ? rm : room, b, f, &q2)) {
                        thick = std::sqrt((q2.mHitPoint.x - q.mHitPoint.x) * (q2.mHitPoint.x - q.mHitPoint.x) + (q2.mHitPoint.y - q.mHitPoint.y) * (q2.mHitPoint.y - q.mHitPoint.y));
                    }
                    fprintf(log, "railscan g%u road %d seg %d x %.2f y %.2f z %.2f hdg %.1f width %.1f side %d h %.1f dist %.2f nz %.3f hz %.2f thick %.2f room %s\n", game, pos.mRoadId, pos.mSegmentId, c.x, c.y, c.z, std::atan2(-static_cast<double>(t.x), static_cast<double>(t.y)) / kDegToRad, rp.mRoadWidth, side, h, d, q.mHitNormal.z, q.mHitPoint.z, thick, rp.mRoomName ? rp.mRoomName : "?");
                }
            }
        }
    }
}

// Сечение преграды: вдоль направления dir (градусы, курс как у wall) от точки (x, y) шаг du на длину len: на каждой точке
// вертикальная проба сверху вниз (поверхность, на которую можно встать) и горизонтальные пробы поперёк (по нормали к dir)
// на высотах z0 + k*dh. Строки "xsec" в журнал
void RunXsec(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float x   = p.Get("x", cur.pos.x);
    const float y   = p.Get("y", cur.pos.y);
    const float a   = p.Get("dir", 0.0f) * kDegToRad;
    const float len = p.Get("len", 8.0f);
    const float du  = p.Get("du", 0.25f);
    const float z0  = p.Get("z", cur.pos.z);
    const float top = p.Get("top", 4.0f);
    const float dx  = -std::sin(a);
    const float dy  = std::cos(a);
    for (float u = -len; u <= len + 1e-3f; u += du) {
        const float px = x + dx * u;
        const float py = y + dy * u;
        ColPoint q;
        const Vector3 f = {px, py, z0 + top};
        const Vector3 t = {px, py, z0 - 6.0f};
        if (Probe(v, room, f, t, &q)) {
            fprintf(log, "xsec g%u u %.2f down z %.3f nz %.3f\n", game, u, q.mHitPoint.z - z0, q.mHitNormal.z);
        } else {
            fprintf(log, "xsec g%u u %.2f down none\n", game, u);
        }
    }
}

// Горизонтальные пробы на высотах от z до z + hmax шагом dh: из точки (x, y) в направлении dir, длина len
void RunHScan(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const float x   = p.Get("x", cur.pos.x);
    const float y   = p.Get("y", cur.pos.y);
    const float a   = p.Get("dir", 0.0f) * kDegToRad;
    const float len = p.Get("len", 12.0f);
    const float z0  = p.Get("z", cur.pos.z);
    for (float h = p.Get("h0", 0.1f); h <= p.Get("hmax", 3.0f) + 1e-3f; h += p.Get("dh", 0.2f)) {
        const Vector3 f = {x, y, z0 + h};
        const Vector3 t = {x - std::sin(a) * len, y + std::cos(a) * len, z0 + h};
        ColPoint q;
        if (Probe(v, room, f, t, &q)) {
            const float d = std::sqrt((q.mHitPoint.x - x) * (q.mHitPoint.x - x) + (q.mHitPoint.y - y) * (q.mHitPoint.y - y));
            ColPoint q2;
            const float nx  = q.mHitNormal.x;
            const float ny  = q.mHitNormal.y;
            const Vector3 b = {q.mHitPoint.x - std::sin(a) * 1.0f, q.mHitPoint.y + std::cos(a) * 1.0f, f.z};
            float thick     = -1.0f;
            if (Probe(v, room, b, f, &q2)) {
                thick = std::sqrt((q2.mHitPoint.x - q.mHitPoint.x) * (q2.mHitPoint.x - q.mHitPoint.x) + (q2.mHitPoint.y - q.mHitPoint.y) * (q2.mHitPoint.y - q.mHitPoint.y));
            }
            fprintf(log, "hscan g%u h %.2f dist %.3f n %.3f %.3f %.3f thick %.3f\n", game, h, d, nx, ny, q.mHitNormal.z, thick);
        } else {
            fprintf(log, "hscan g%u h %.2f none\n", game, h);
        }
    }
}

// Все ли числа тела конечны
bool BodyFinite(const MovingItem* it) {
    const Vector3& a = it->mPosMatrixA.pos;
    const Vector3& b = it->mVelocity;
    const Vector3& w = it->mAngularVelocity;
    return std::isfinite(a.x) && std::isfinite(a.y) && std::isfinite(a.z) && std::isfinite(b.x) && std::isfinite(b.y) && std::isfinite(b.z) && std::isfinite(w.x) && std::isfinite(w.y) && std::isfinite(w.z);
}

// Куча машин: n тел (игрок и ближайшие машины трафика без тягачей и прицепов), seed - генератор.
// mode 0: все в одном месте (круг rad, случайные курс и скорость до speed, поставлены без учёта соседей);
// mode 1: кольцо радиуса rad, все едут к центру со скоростью speed (разброс курса jit градусов);
// mode 2: стопка - тела друг над другом с шагом dz по высоте, курс случайный, скорость 0.
// Тела держат заданную скорость до первого контакта только с hold=1 (по умолчанию ИИ трафика свободен).
bool RunPile(Vehicle* v, BlockBase* room, const Matrix& cur, const Params& p, FILE* log, uint32 game) {
    const int n       = std::min(kMaxPile, static_cast<int>(p.Get("n", 6.0f)));
    const int mode    = static_cast<int>(p.Get("mode", 0.0f));
    const float x     = p.Get("x", cur.pos.x);
    const float y     = p.Get("y", cur.pos.y);
    const float rad   = p.Get("rad", 4.0f);
    const float speed = p.Get("speed", 8.0f);
    const float jit   = p.Get("jit", 20.0f);
    const float dz    = p.Get("dz", 1.6f);
    uint32 rng        = static_cast<uint32>(p.Get("seed", 1.0f)) * 2654435761u + 12345u;
    auto rnd          = [&]() {
        rng = rng * 1664525u + 1013904223u;
        return static_cast<float>((rng >> 8) & 0xFFFF) / 65535.0f;
    };
    gPileCount          = 0;
    gPile[gPileCount++] = v;
    // ближайшие машины трафика
    while (gPileCount < n) {
        Vehicle* best = nullptr;
        float bestD2  = 1e12f;
        for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
            Vehicle* const c = dynamic_cast<Vehicle*>(t);
            if (!c || dynamic_cast<Tractor*>(c) || dynamic_cast<Trailer*>(c)) {
                continue;
            }
            bool used = false;
            for (int i = 0; i < gPileCount; ++i) {
                used = used || gPile[i] == c;
            }
            const float mass = c->mCarData ? c->mCarData->m_fMass : -1.0f;
            if (used || mass > p.Get("maxm", 1e9f) || mass < p.Get("minm", 0.0f)) {
                continue;
            }
            const Matrix cm = c->GetTaskPosMatrix();
            const float d2  = (cm.pos.x - cur.pos.x) * (cm.pos.x - cur.pos.x) + (cm.pos.y - cur.pos.y) * (cm.pos.y - cur.pos.y);
            if (d2 < bestD2) {
                bestD2 = d2;
                best   = c;
            }
        }
        if (!best) {
            break;
        }
        gPile[gPileCount++] = best;
    }
    // остальные машины мира - на стоянку
    int slot = 0;
    for (DoubleLinkedNode* t = gTheGame->mTaskManager.mOwnedTasks; t; t = t->mNext) {
        Vehicle* const c = dynamic_cast<Vehicle*>(t);
        bool inPile      = false;
        for (int i = 0; i < gPileCount; ++i) {
            inPile = inPile || gPile[i] == c;
        }
        if (!c || inPile) {
            continue;
        }
        const float px = x - kEvacuateDistance + kEvacuateStep * (slot++ % 18);
        const float py = y + kEvacuateDistance;
        const float gz = GroundZ(c, room, px, py, cur.pos.z, kLargeValue);
        if (gz < kLargeValue) {
            Place(c, room, {px, py, gz + kDefaultBodyHeight}, 0.0f, 0.0f, 0.0f, gZeroVector, gZeroVector);
        }
    }
    LogFlatness(v, room, x, y, cur.pos.z);
    const float gz0 = GroundZ(v, room, x, y, cur.pos.z, cur.pos.z);
    for (int i = 0; i < gPileCount; ++i) {
        float px   = x;
        float py   = y;
        float yaw  = rnd() * 360.0f;
        float sp   = 0.0f;
        float head = 0.0f;
        if (mode == 0) {
            const float a = rnd() * 6.2831853f;
            const float d = std::sqrt(rnd()) * rad;
            px            = x + std::cos(a) * d;
            py            = y + std::sin(a) * d;
            head          = rnd() * 360.0f;
            sp            = rnd() * speed;
        } else if (mode == 1) {
            const float a = (i + rnd() * 0.3f) * 6.2831853f / gPileCount;
            px            = x + std::cos(a) * rad;
            py            = y + std::sin(a) * rad;
            // курс к центру: направление (-sin yaw, cos yaw)
            head = std::atan2(px - x, y - py) / kDegToRad + (rnd() - 0.5f) * 2.0f * jit;
            sp   = speed * (0.7f + 0.6f * rnd());
        } else {
            px   = x + (rnd() - 0.5f) * 0.6f;
            py   = y + (rnd() - 0.5f) * 0.6f;
            head = rnd() * 360.0f;
        }
        yaw               = head;
        const float gz    = mode == 2 ? gz0 : GroundZ(gPile[i], room, px, py, cur.pos.z, gz0);
        const float pz    = gz + kDefaultBodyHeight + (mode == 2 ? dz * i : 0.0f);
        const float ra    = yaw * kDegToRad;
        const Vector3 vel = {-std::sin(ra) * sp, std::cos(ra) * sp, 0.0f};
        Place(gPile[i], room, {px, py, pz}, ra, 0.0f, 0.0f, vel, gZeroVector, mode != 2);
        if (p.Get("hold", 0.0f) > 0.5f) {
            AddHold(gPile[i], vel);
        }
        fprintf(log, "phys g%u %s pile body %d mass %.0f at %.2f %.2f %.2f yaw %.0f speed %.1f\n", game, gRec.mScene.c_str(), i, gPile[i]->mCarData ? gPile[i]->mCarData->m_fMass : -1.0f, px, py, pz, yaw, sp);
    }
    gPileNanSeen = false;
    gB           = gPileCount > 1 ? gPile[1] : nullptr;
    gC           = gPileCount > 2 ? gPile[2] : nullptr;
    return gPileCount > 1;
}

// Мир внутри кузова: пробы из центра к 8 углам и 4 серединам рёбер объёма кузова; попадание = поверхность мира между
// центром и точкой на границе кузова, глубина - расстояние от попадания до границы
// Глубина мира внутри кузова: отрезки от центра к 12 точкам кузова (нормальные размеры легковой), самая длинная часть отрезка
// за поверхностью. Тело, стоящее на колёсах, даёт 0 (поверхность под кузовом); ограждение или склон внутри - до метров
float InsideDepth(Vehicle* v, int* hitsOut, Vector3* atOut, Vector3* nrmOut) {
    BlockBase* const room  = v->GetTaskBlock();
    const Matrix m         = v->GetTaskPosMatrix();
    const float hl         = kHalfLength;
    const float hw         = kHalfWidth;
    const float hh         = 0.55f;
    const float pts[12][3] = {{hl, hw, hh}, {hl, -hw, hh}, {-hl, hw, hh}, {-hl, -hw, hh}, {hl, hw, -hh * 0.3f}, {hl, -hw, -hh * 0.3f}, {-hl, hw, -hh * 0.3f}, {-hl, -hw, -hh * 0.3f}, {hl, 0, 0}, {-hl, 0, 0}, {0, hw, 0}, {0, -hw, 0}};
    int hits               = 0;
    float depth            = 0.0f;
    Vector3 at             = m.pos;
    Vector3 nrm            = gZeroVector;
    for (const auto& q : pts) {
        const Vector3 to = {m.pos.x + m.front.x * q[0] + m.right.x * q[1] + m.up.x * q[2], m.pos.y + m.front.y * q[0] + m.right.y * q[1] + m.up.y * q[2], m.pos.z + m.front.z * q[0] + m.right.z * q[1] + m.up.z * q[2]};
        ColPoint c;
        if (Probe(v, room, m.pos, to, &c)) {
            const float d = std::sqrt((to.x - c.mHitPoint.x) * (to.x - c.mHitPoint.x) + (to.y - c.mHitPoint.y) * (to.y - c.mHitPoint.y) + (to.z - c.mHitPoint.z) * (to.z - c.mHitPoint.z));
            ++hits;
            if (d > depth) {
                depth = d;
                at    = c.mHitPoint;
                nrm   = c.mHitNormal;
            }
        }
    }
    *hitsOut = hits;
    *atOut   = at;
    *nrmOut  = nrm;
    return depth;
}

void InsideCheck(Vehicle* v, const char* tag) {
    int hits    = 0;
    Vector3 at  = gZeroVector;
    Vector3 nrm = gZeroVector;
    const float depth = InsideDepth(v, &hits, &at, &nrm);
    if (hits) {
        Event("inside", tag, "-", at, nrm, depth, static_cast<float>(hits));
    }
}

} // namespace

void Command(const std::string& arg, FILE* log, uint32 frame, const std::string& outDir) {
    OpenFiles(outDir);
    gFrame           = frame;
    Vehicle* const v = PlayerVehicle();
    if (!v || !log) {
        return;
    }
    const Params p        = Parse(arg);
    BlockBase* const room = v->GetTaskBlock();
    const Matrix cur      = v->GetTaskPosMatrix();
    gRec.mScene           = p.GetText("id").empty() ? p.mName : p.GetText("id");
    gRec.mStart           = frame;
    gRec.mFps             = p.Get("fps", kDefaultFps);
    gRec.mUntil           = frame + static_cast<uint32>(p.Get("secs", kDefaultSecs) * gRec.mFps);
    gRec.mOn              = true;
    gA                    = v;
    gB                    = nullptr;
    gC                    = nullptr;
    gItem                 = nullptr;
    gCnt                  = FrameCounters();
    gHoldCount            = 0;
    gDrive                = Drive();
    gContactSeen          = false;
    gFrozenSet            = false;
    if (!gFaultRead) {
        gFaultRead              = true;
        const char* const fault = std::getenv("KING_TEST_FAULT");
        gFault                  = !fault ? Fault::None : std::string(fault) == "kick" ? Fault::Kick : std::string(fault) == "freeze" ? Fault::Freeze : Fault::None;
    }
    gInvFrame = Inv();
    gPileCount            = 0;
    gInsideCheck          = p.Get("inside", 0.0f) > 0.5f;

    if (v->mCarData) {
        const CarVBase* const cd = v->mCarData;
        fprintf(log, "car g%u mass %.0f tech %s mode %d\n", frame, cd->m_fMass, gVehicleNodes[v->mTechId].mCarNode ? gVehicleNodes[v->mTechId].mCarNode->mName : "?", cd->mCabState.mSurfaceMode);
    }
    bool ok = true;
    if (p.mName == "scan") {
        RunScan(v, room, cur, p, log, frame);
        gRec.mOn = false;
        return;
    }
    if (p.mName == "roadscan") {
        RunRoadScan(v, room, cur, p, log, frame);
        gRec.mOn = false;
        return;
    }
    if (p.mName == "xsec" || p.mName == "hscan") {
        if (p.mName == "xsec") {
            RunXsec(v, room, cur, p, log, frame);
        } else {
            RunHScan(v, room, cur, p, log, frame);
        }
        gRec.mOn = false;
        return;
    }
    if (p.mName == "railscan") {
        RunRailScan(v, room, cur, p, log, frame);
        gRec.mOn = false;
        return;
    }
    if (p.mName == "vehicles") {
        RunVehicles(v, cur, log, frame);
        gRec.mOn = false;
        return;
    }
    if (p.mName == "flatmap") {
        RunFlatMap(v, room, cur, p, log, frame);
        gRec.mOn = false;
        return;
    }
    // mode=N: режим поверхности машины игрока (0 тяжёлая, 1 лёгкая, 2 BMW M5) - у лёгких и BMW включены притяжение колёс и свой грип;
    // без mode возвращается исходный режим (сцены в пачке не наследуют друг от друга)
    if (v->mCarData) {
        static int sOrigMode = -1;
        if (sOrigMode < 0) {
            sOrigMode = v->mCarData->mCabState.mSurfaceMode;
        }
        v->mCarData->mCabState.mSurfaceMode = static_cast<int>(p.Get("mode", static_cast<float>(sOrigMode)));
    }
    if (p.mName == "drop") {
        RunDrop(v, room, cur, p, log, frame);
    } else if (p.mName == "wall") {
        Tractor* const tw = dynamic_cast<Tractor*>(v);
        ReleasePair(tw);
        ok = RunWall(v, room, cur, p, log, frame);
        // KE147: KING_T147_NOTRAILER - тягач без полуприцепа (сцепка не находит прицеп и обрывала сцену)
        if (ok && tw && !std::getenv("KING_T147_NOTRAILER")) {
            ok = CoupleBehind(v, tw, v->GetTaskBlock(), v->GetTask()->GetPosMatrix(), v->mVelocity, log, frame) != nullptr;
        }
    } else if (p.mName == "item") {
        RunItem(v, room, cur, p, log, frame);
        ok = gItem != nullptr;
    } else if (p.mName == "pair") {
        ok = RunPair(v, room, cur, p, log, frame);
    } else if (p.mName == "hitch") {
        ok = RunHitch(v, room, cur, p, log, frame);
    } else if (p.mName == "pile") {
        ok = RunPile(v, room, cur, p, log, frame);
    } else {
        fprintf(log, "phys g%u unknown %s\n", frame, arg.c_str());
        ok = false;
    }
    if (!ok) {
        gRec.mOn = false;
        return;
    }
    gOrbitCamera.Reset();
    const std::string scene = gRec.mScene;
    Event("scene", "A", "-", cur.pos, gZeroVector, p.Get("secs", kDefaultSecs), 0.0f);
    LogBody("A", v);
    LogBody("B", gB);
    LogBody("C", gC);
    LogBody("I", gItem);
    if (Tractor* const t = dynamic_cast<Tractor*>(gB); t && t->mTrailer) {
        LogBody("TB", t->mTrailer);
    }
}

void Tick(FILE* log, uint32 frame) {
    gFrame = frame + 1;
    if (!gRec.mOn || !log) {
        return;
    }
    Vehicle* const v = PlayerVehicle();
    if (!v) {
        return;
    }
    gFrame = frame;
    ApplyHolds();
    static Vector3 lastFree;
    if (!gContactSeen) {
        lastFree = v->mVelocity;
    }
    if (gFault == Fault::Freeze && gContactSeen) {
        if (!gFrozenSet) {
            gFrozenPose = v->GetTaskPosMatrix();
            gFrozenVel  = lastFree;
            gFrozenSet  = true;
        } else {
            v->DistributePoseNoCarData(v->GetTaskBlock(), &gFrozenPose);
            Vector3 keep = gFrozenVel;
            v->SetVelocity(&keep);
        }
    }
    {
        int penHits = 0;
        Vector3 at  = gZeroVector;
        Vector3 nrm = gZeroVector;
        const float pen = InsideDepth(v, &penHits, &at, &nrm);
        InvBoth([&](Inv& i) {
            i.mPen = std::max(i.mPen, pen);
            i.mPenHits = std::max(i.mPenHits, penHits);
        });
    }
    WriteRow("A", v, v->mCarData);
    WriteRow("B", gB, gB ? gB->mCarData : nullptr);
    WriteRow("C", gC, gC ? gC->mCarData : nullptr);
    WriteRow("I", gItem, nullptr);
    for (int i = 3; i < gPileCount; ++i) {
        char tag[8];
        snprintf(tag, sizeof(tag), "P%d", i);
        WriteRow(tag, gPile[i], gPile[i]->mCarData);
    }
    for (int i = 0; i < gPileCount && !gPileNanSeen; ++i) {
        if (!BodyFinite(gPile[i])) {
            gPileNanSeen = true;
            Event("nan", Tag(gPile[i]), "-", gPile[i]->mPosMatrixA.pos, gZeroVector, static_cast<float>(i), 0.0f);
            fprintf(log, "phys g%u %s NAN in body %d\n", frame, gRec.mScene.c_str(), i);
        }
    }
    if (gInsideCheck) {
        InsideCheck(v, "A");
    }
    if (Tractor* const t = dynamic_cast<Tractor*>(gA); t && t->mTrailer && gHitch) {
        MovingBox* const taskT = t->GetTask();
        MovingBox* const taskS = t->mTrailer->GetTask();
        const Matrix mT        = taskT->GetPosMatrix();
        const Matrix mS        = taskS->GetPosMatrix();
        const Vector3 armT     = mT.TransformDir(gHitchLocalT);
        const Vector3 armS     = mS.TransformDir(gHitchLocalS);
        const Vector3 hT       = armT + mT.pos;
        const Vector3 hS       = armS + mS.pos;
        const Vector3 g        = hT - hS;
        const Vector3 vT       = taskT->mVelocity + taskT->mAngularVelocity.Cross(armT);
        const Vector3 vS       = taskS->mVelocity + taskS->mAngularVelocity.Cross(armS);
        const Vector3 dv       = vT - vS;
        const float yawT       = std::atan2(-mT.front.x, mT.front.y);
        const float yawS       = std::atan2(-mS.front.x, mS.front.y);
        float art              = yawS - yawT;
        while (art > 3.14159265f) {
            art -= 6.2831853f;
        }
        while (art < -3.14159265f) {
            art += 6.2831853f;
        }
        const float spd = std::sqrt(taskT->mVelocity.x * taskT->mVelocity.x + taskT->mVelocity.y * taskT->mVelocity.y);
        fprintf(gHitch, "%s,%u,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.4f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%d,%d,%d,%d,%.4f,%.3f,%.0f,%.4f,%.4f,%.4f,%.3f,%.3f,%d\n", gRec.mScene.c_str(), frame, (frame - gRec.mStart) / gRec.mFps, g.Length(), g.x, g.y, g.z, dv.x, dv.y, dv.z, hT.x, hT.y, hT.z, vT.x, vT.y, vT.z, vS.x, vS.y, vS.z, gHF.mSub, gHF.mFree, gHF.mUntangle, gHF.mLump, gHF.mMaxGap, gHF.mMaxRel, gHF.mMaxSpring, art, yawT, yawS, spd, t->mCarData ? t->mCarData->mSteerInput : 0.0f, static_cast<int>(t->mHitchState));
    }
    gHF = HitchFrame();
    for (Vehicle* o : {gA, gB}) {
        if (Tractor* const t = dynamic_cast<Tractor*>(o); t && t->mTrailer) {
            WriteRow(o == gA ? "TA" : "TB", t->mTrailer, t->mTrailer->mCarData);
        }
    }
    if (gEvents) {
        fprintf(gEvents, "%s,%u,frame,-,-,0,0,0,0,0,0,%d,%d\n", gRec.mScene.c_str(), frame, gCnt.mPairAttempts * 100 + gCnt.mPairImpulses, gCnt.mWallRough * 1000000 + gCnt.mWallSmooth * 10000 + gCnt.mWallPlain * 100 + gCnt.mWheelStops);
        fprintf(gEvents, "%s,%u,budget,-,-,0,0,0,0,0,0,%d,0\n", gRec.mScene.c_str(), frame, gCnt.mBudget);
    }
    gCnt = FrameCounters();
    if (gInv) {
        const Inv& i = gInvFrame;
        const Vehicle* const pv = PlayerVehicle();
        const int nsub          = pv && pv->mCarData ? static_cast<int>(pv->mCarData->mSolverState.mSubstepCount) : -1;
        fprintf(gInv, "%s,%u,%.4f,%.1f,%d,%d,%d,%d,%d,%d,%d,%d,%d,%.3f,%.3f,%.3f,%d\n", gRec.mScene.c_str(), frame, (frame - gRec.mStart) / gRec.mFps, GetClampedFrameDt() * 1000.0, nsub, i.mSteps, i.mSubSteps, i.mNest, i.mNestMax, i.mRollback, i.mKeep, i.mContacts, i.mCmax, i.mInjVz, i.mInjE, i.mPen, i.mPenHits);
    }
    gInvFrame = Inv();
    if (frame >= gRec.mUntil) {
        gRec.mOn = false;
        fflush(gCsv);
        fflush(gEvents);
        if (gInv) {
            fflush(gInv);
        }
        if (gHitch) {
            fflush(gHitch);
        }
        gSteerOn = false;
    }
    gFrame = frame + 1;
}

PairScope::PairScope(const MovingItem* item, const MovingItem* other, const Vector3& point, const Vector3& normal)
    : mItem(item), mOther(other), mPoint(point), mNormal(normal), mV1(item->mVelocity), mV2(other->mVelocity), mW1(item->mAngularVelocity), mW2(other->mAngularVelocity) {
    ++gCnt.mPairAttempts;
    NoteContact();
}

PairScope::~PairScope() {
    NoteInject(mItem, mV1, mOther, mV2, mNormal);
    const Vector3 d1 = mItem->mVelocity - mV1;
    const Vector3 d2 = mOther->mVelocity - mV2;
    const Vector3 e1 = mItem->mAngularVelocity - mW1;
    const Vector3 e2 = mOther->mAngularVelocity - mW2;
    // нет изменения скорости - решатель не сработал
    if (d1.Length() + d2.Length() + e1.Length() + e2.Length() < kMinChange) {
        return;
    }
    ++gCnt.mPairImpulses;
    gContactSeen = true;
    // v1, v2 - приращения скорости центров по нормали; в строке "pairw" - приращения угловых скоростей
    Event("pair", Tag(mItem), Tag(mOther), mPoint, mNormal, static_cast<float>(d1.Dot(mNormal)), static_cast<float>(d2.Dot(mNormal)));
    Event("pairw", Tag(mItem), Tag(mOther), mPoint, mNormal, static_cast<float>(e1.Length()), static_cast<float>(e2.Length()));
}

WallScope::WallScope(const MovingItem* item, int kind, const Vector3& point, const Vector3& normal)
    : mItem(item), mKind(kind), mPoint(point), mNormal(normal), mV(item->mVelocity), mW(item->mAngularVelocity) {
    NoteContact();
    if (kind == 0) {
        ++gCnt.mWallRough;
    } else if (kind == 1) {
        ++gCnt.mWallSmooth;
    } else {
        ++gCnt.mWallPlain;
    }
}

WallScope::~WallScope() {
    if (gFault == Fault::Kick && mItem == gA && std::fabs(mNormal.z) < 0.5f) {
        const_cast<MovingItem*>(mItem)->mVelocity.z += 3.0f;
    }
    NoteInject(mItem, mV, nullptr, gZeroVector, mNormal);
    const Vector3 d = mItem->mVelocity - mV;
    if (std::fabs(mNormal.z) < kWallContactNz) {
        gContactSeen = true;
    }
    Event(mKind == 0 ? "wallrough" : (mKind == 1 ? "wallsmooth" : "wallplain"), Tag(mItem), "-", mPoint, mNormal, static_cast<float>(mV.Dot(mNormal)), static_cast<float>(d.Dot(mNormal)));
}

void HitchSubstep(float gap, float rel, float spring, int mode) {
    ++gHF.mSub;
    gHF.mFree += mode;
    gHF.mMaxGap    = std::max(gHF.mMaxGap, gap);
    gHF.mMaxRel    = std::max(gHF.mMaxRel, rel);
    gHF.mMaxSpring = std::max(gHF.mMaxSpring, spring);
}

void HitchEvent(int kind) {
    (kind == 1 ? gHF.mUntangle : gHF.mLump)++;
}

void SteerOverride(const void* carData, float& steer) {
    if (gSteerOn && gA && gA->mCarData == carData && gFrame >= gSteerFrom) {
        steer = gSteerVal;
    }
}

void WheelStop(const void* carData, int wheel, const Vector3& point, const Vector3& normal, const Vector3& velBefore, const Vector3& velAfter) {
    ++gCnt.mWheelStops;
    NoteContact();
    char w[8];
    snprintf(w, sizeof(w), "w%d", wheel);
    Event("wheelstop", TagOfCarData(carData), w, point, normal, static_cast<float>(velBefore.Dot(normal)), static_cast<float>((velAfter - velBefore).Dot(normal)));
}

void SmoothSolve(int kind, const Vector3& point, const Vector3& normal, float v1, float v2) {
    static const char* const names[] = {"smooth0", "smooth_arm0", "smooth_d0", "smooth_k", "smooth_e"};
    Event(names[kind], "-", "-", point, normal, v1, v2);
}

FILE* gT144 {};

void CarPhase(const CarVBase* c, int phase) {
    if (!gHitch) {
        return;
    }
    const Tractor* const t = dynamic_cast<const Tractor*>(gA);
    if (!t || !t->mTrailer) {
        return;
    }
    const char* who = c == t->mCarData ? "T" : (c == t->mTrailer->mCarData ? "S" : nullptr);
    if (!who) {
        return;
    }
    if (!gT144) {
        const char* dir = std::getenv("KING_T144_DIR");
        gT144           = fopen(((dir ? std::string(dir) : std::string(".")) + "/t144.csv").c_str(), "w");
        if (!gT144) {
            return;
        }
        fprintf(gT144, "scene,frame,body,phase,iter,nsub,dt,brake,brakeOn,planar,fwd,wz,tracx,tracy,tractz,sidex,sidey,nsliding,nslipflag,cgF,sinSlip,wheels\n");
    }
    Vector3 side = gZeroVector;
    int sliding = 0, slipFlag = 0;
    for (int i = 0; i < c->mWheelsCount; ++i) {
        side += c->mWheelSideForce[i];
        sliding += c->mWheelSliding[i];
        slipFlag += c->mWheelSlipFlag[i];
    }
    const Vector3 trL = c->mInvMatrix.TransformDir(c->mTractionForceAccum);
    const Vector3 siL = c->mInvMatrix.TransformDir(side);
    fprintf(gT144, "%s,%u,%s,%d,%d,%d,%.5f,%.3f,%d,%.3f,%.3f,%.4f,%.0f,%.0f,%.0f,%.0f,%.0f,%d,%d,%.3f,%.4f,", gRec.mScene.c_str(), gFrame, who, phase, c->mSolverState.mIterCounter, c->mSolverState.mSubstepCount, c->mSolverState.mSubstepDtLin, c->mBrake, c->mIsBrakeApplied, c->mPlanarSpeed, c->mForwardSpeed, c->mAngVelocityLocal.z, trL.x, trL.y, c->mTractionTorqueAccum.z, siL.x, siL.y, sliding, slipFlag, c->mCgSpeedFromFront, c->mSinBodySlip);
    for (int i = 0; i < c->mWheelsCount; ++i) {
        fprintf(gT144, "%s%.3f/%.0f/%.0f", i ? ";" : "", c->mWheelSlipAngle[i], c->mWheelLoad[i], c->mWheelSideForce[i].Length());
    }
    fprintf(gT144, "\n");
}

void StepDone(int subSteps) {
    if (!gStepStack.empty() && !Counted(gStepStack.back())) {
        return;
    }
    InvBoth([&](Inv& i) { i.mSubSteps += subSteps; });
}

void BudgetExhausted(const MovingItem* item, bool keptContactPose) {
    if (!Counted(item)) {
        return;
    }
    ++gCnt.mBudget;
    InvBoth([&](Inv& i) { keptContactPose ? ++i.mKeep : ++i.mRollback; });
}

StepScope::StepScope(const MovingItem* item) : mItem(item) {
    const bool nested = std::find(gStepStack.begin(), gStepStack.end(), item) != gStepStack.end();
    gStepStack.push_back(item);
    gStepContacts.push_back(0);
    const int depth = static_cast<int>(gStepStack.size());
    if (!Counted(item)) {
        return;
    }
    InvBoth([&](Inv& i) {
        ++i.mSteps;
        i.mNest += nested ? 1 : 0;
        i.mNestMax = std::max(i.mNestMax, depth);
    });
}

StepScope::~StepScope() {
    const int c = gStepContacts.empty() ? 0 : gStepContacts.back();
    if (Counted(mItem)) {
        InvBoth([&](Inv& i) { i.mCmax = std::max(i.mCmax, c); });
    }
    if (!gStepStack.empty()) {
        gStepStack.pop_back();
        gStepContacts.pop_back();
    }
}

void Summary(FILE* log) {
    if (!log) {
        return;
    }
    const Inv& i = gInvTot;
    fprintf(log, "physinv total steps %d nest %d nestmax %d rollback %d keep %d contacts %d cmax %d injvz %.2f inje %.2f pen %.2f\n", i.mSteps, i.mNest, i.mNestMax, i.mRollback, i.mKeep, i.mContacts, i.mCmax, i.mInjVz, i.mInjE, i.mPen);
}

void Damage(const MovingItem* item, float hit, float severity) {
    Event("damage", Tag(item), "-", item->mCollisionPose.pos, gZeroVector, hit, severity);
}

} // namespace physprobe
