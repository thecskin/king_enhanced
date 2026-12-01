#include "core/FrameLog.h"

#include "core/DisplaySettings.h"
#include "core/GameClock.h"
#include "game/blocks/BlockAnmObj.h"
#include "game/blocks/BlockSpace.h"
#include "game/core/GameBase.h"
#include "game/core/PoseInterpolation.h"
#include "game/core/SimulationSettings.h"
#include "game/core/SimulationTuning.h"
#include "game/tasks/viewer/Viewer.h"
#include "game/vehicle/Tractor.h"
#include "game/vehicle/Trailer.h"
#include "game/world/Room.h"
#include "graphics/rhi/FrameCounters.h"
#include "platform/Platform.h"

#include <cmath>
#include <csignal>
#include <cstdio>
#include <cstdlib>
#include <cstring>

#ifndef KING_BUILD_SHA
#define KING_BUILD_SHA "unknown"
#endif

namespace framelog {
namespace {

constexpr double kHitchSeconds = 0.050;
// Пустых полей между временем и текстом события: столбцы строки кадра минус тип, кадр, время и текст
constexpr int kEventPad    = 32;
constexpr double kRadToDeg = 57.29577951308232;

FILE* sFile {};
int sState {-1}; // -1 не проверено, 0 выключено, 1 включено
double sLastFlush {};
double sLastFrame {};
double sFrameStart {};
double sLastPresent {};
double sPresentDt {};
uint32 sFrameNo {};
char sPlayerRoom[40] {};
char sCameraRoom[40] {};

void Flush() {
    if (sFile) {
        std::fflush(sFile);
    }
}

void OnSignal(int sig) {
    Flush();
    std::signal(sig, SIG_DFL);
    std::raise(sig);
}

void Stamp(char* out, size_t size) {
    const platform::LocalTime t = platform::GetLocalTime();
    std::snprintf(out, size, "%04u-%02u-%02u %02u:%02u:%02u.%03u", t.year, t.month, t.day, t.hour, t.minute, t.second, t.milliseconds);
}

bool Open() {
    if (sState >= 0) {
        return sState == 1;
    }
    const char* const env = std::getenv("KING_FRAMELOG");
    sState                = env && env[0] == '1' ? 1 : 0;
    if (sState == 0) {
        return false;
    }
    sFile = std::fopen("framelog.csv", "w");
    if (!sFile) {
        sState = 0;
        return false;
    }
    std::setvbuf(sFile, nullptr, _IOFBF, 1 << 16);
    std::atexit(Flush);
    std::signal(SIGSEGV, OnSignal);
    std::signal(SIGABRT, OnSignal);
    std::signal(SIGFPE, OnSignal);
    std::signal(SIGILL, OnSignal);
    char stamp[40];
    Stamp(stamp, sizeof(stamp));
    std::fprintf(sFile, "# framelog sha=%s built=%s %s started=%s fixedStep=%d stepSeconds=%.6f vsync=%d fpsLimit=%d\n", KING_BUILD_SHA, __DATE__, __TIME__, stamp, gSimulationSettings.fixedStep ? 1 : 0, gSimulationTuning.StepSeconds(), gDisplaySettings.vsync ? 1 : 0, static_cast<int>(gDisplaySettings.fpsLimit));
    std::fputs("type,frame,time,dt,passes,alpha,frameLen,renderTime,elapsed,"
               "prevX,prevY,prevZ,curX,curY,curZ,drawX,drawY,drawZ,drawYaw,paired,"
               "camX,camY,camZ,camMode,playerRoom,cameraRoom,shViews,shDraws,shReused,headlight,hitch,trailer,trX,trY,trZ,presentDt,workMs,text\n",
        sFile);
    return true;
}

// Тело машины игрока: пара поз последнего прохода и поза кадра
struct PlayerPose {
    bool valid {};
    bool paired {};
    Matrix prev;
    Matrix cur;
    Matrix drawn;
};

PlayerPose ReadPlayer(Vehicle* veh) {
    PlayerPose pose;
    MovingBox* const task = veh->GetTask();
    if (!task->mAttachBlock) {
        return pose;
    }
    BlockSpace* const space = static_cast<BlockAnmObj*>(task->mAttachBlock)->mSpace;
    pose.valid              = true;
    pose.drawn              = veh->GetDrawnPose();
    pose.prev               = pose.drawn;
    pose.cur                = task->mPosMatrixA;
    Matrix prevSpace;
    Matrix curSpace;
    if (gPoseInterpolation.GetPair(space, &prevSpace, &curSpace)) {
        pose.paired = true;
        pose.prev   = task->mBodyMatrix * prevSpace;
        pose.cur    = task->mBodyMatrix * curSpace;
    }
    return pose;
}

void Row(const char* type, GameBase* game, double dt, int32 passes, double alpha, double elapsed, const char* text) {
    char stamp[40];
    Stamp(stamp, sizeof(stamp));
    Vehicle* const veh = gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
    PlayerPose pose;
    if (veh) {
        pose = ReadPlayer(veh);
    }
    const Vector3& cam            = gCameraMatrix.pos;
    const char* camRoom           = sCameraRoom;
    const rhi::ShadowCounters& sh = rhi::gFrameCounters.mShadows;
    std::fprintf(sFile, "%s,%u,%s,%.5f,%d,%.4f,%.5f,%.5f,%.5f,", type, sFrameNo, stamp, dt, passes, alpha, game ? game->mFrameLen : 0.0, game ? game->mRenderTime : 0.0, elapsed);
    if (pose.valid) {
        std::fprintf(sFile, "%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.3f,%.2f,%d,", pose.prev.pos.x, pose.prev.pos.y, pose.prev.pos.z, pose.cur.pos.x, pose.cur.pos.y, pose.cur.pos.z, pose.drawn.pos.x, pose.drawn.pos.y, pose.drawn.pos.z, std::atan2(pose.drawn.front.x, pose.drawn.front.y) * kRadToDeg, pose.paired ? 1 : 0);
    } else {
        std::fputs(",,,,,,,,,,,", sFile);
    }
    std::fprintf(sFile, "%.3f,%.3f,%.3f,%d,%s,%s,%u,%u,%u,%d,%d,", cam.x, cam.y, cam.z, gViewerInstance ? gViewerInstance->mCameraMode : -1, sPlayerRoom, camRoom, sh.mViews, sh.mDraws, sh.mReused, veh ? veh->mHeadlightMode : -1, dt > kHitchSeconds ? 1 : 0);
    Trailer* trailer = nullptr;
    if (veh && veh->GetTowRole() == Vehicle::kTowTractor) {
        trailer = static_cast<Tractor*>(veh)->mTrailer;
    }
    if (trailer) {
        const Matrix tp = trailer->GetDrawnPose();
        std::fprintf(sFile, "1,%.3f,%.3f,%.3f,", tp.pos.x, tp.pos.y, tp.pos.z);
    } else {
        std::fputs("0,,,,", sFile);
    }
    std::fprintf(sFile, "%.5f,%.2f,%s\n", sPresentDt, sFrameStart > 0.0 ? (GameTimeMs() * 0.001 - sFrameStart) * 1000.0 : 0.0, text);
}

void Common(GameBase* game, int32 passes, double alpha, double elapsed) {
    const double now = GameTimeMs() * 0.001;
    const double dt  = sLastFrame > 0.0 ? now - sLastFrame : 0.0;
    sLastFrame       = now;
    ++sFrameNo;

    Vehicle* const veh = gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
    const char* player = veh ? veh->mHistoryRoomNames[0] : "";
    Room* const room   = game->mCurrentRoom;
    const char* camera = room && room->GetRoom() ? room->GetRoomName() : "";
    if (std::strncmp(player, sPlayerRoom, sizeof(sPlayerRoom) - 1) != 0 || std::strncmp(camera, sCameraRoom, sizeof(sCameraRoom) - 1) != 0) {
        char text[96];
        std::snprintf(text, sizeof(text), "player %s->%s camera %s->%s", sPlayerRoom, player, sCameraRoom, camera);
        std::snprintf(sPlayerRoom, sizeof(sPlayerRoom), "%s", player);
        std::snprintf(sCameraRoom, sizeof(sCameraRoom), "%s", camera);
        Row("room", game, dt, passes, alpha, elapsed, text);
    }
    if (dt > kHitchSeconds) {
        char text[48];
        std::snprintf(text, sizeof(text), "dt=%.0fms", dt * 1000.0);
        Row("hitch", game, dt, passes, alpha, elapsed, text);
    }
    Row("frame", game, dt, passes, alpha, elapsed, "");
    if (now - sLastFlush > 1.0) {
        sLastFlush = now;
        Flush();
    }
}

} // namespace

bool Enabled() {
    return Open();
}

void FrameStart() {
    sFrameStart = GameTimeMs() * 0.001;
}

void Presented() {
    const double now = GameTimeMs() * 0.001;
    sPresentDt       = sLastPresent > 0.0 ? now - sLastPresent : 0.0;
    sLastPresent     = now;
}

void FixedFrame(GameBase* game, int32 passes, double alpha, double elapsed) {
    if (Open()) {
        Common(game, passes, alpha, elapsed);
    }
}

void PlainFrame(GameBase* game) {
    if (Open()) {
        Common(game, -1, 0.0, 0.0);
    }
}

void Event(const char* type, const char* text) {
    if (!Open()) {
        return;
    }
    char stamp[40];
    Stamp(stamp, sizeof(stamp));
    std::fprintf(sFile, "%s,%u,%s", type, sFrameNo, stamp);
    for (int i = 0; i < kEventPad; ++i) {
        std::fputc(',', sFile);
    }
    std::fprintf(sFile, ",%s\n", text);
    Flush();
}

} // namespace framelog
