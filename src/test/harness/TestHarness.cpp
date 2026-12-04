#include "test/harness/TestHarness.h"

#include "core/GameClock.h"
#include "core/KingRand.h"
#include "game/ai/AiNameIndex.h"
#include "game/ai/Player.h"
#include "game/blocks/BlockBase.h"
#include "game/blocks/BlockContainer.h"
#include "game/blocks/BlockRoom.h"
#include "game/core/BackgroundModuleLoad.h"
#include "game/core/TheGame.h"
#include "game/items/MovingBox.h"
#include "game/road/LocalRoadParameters.h"
#include "game/road/Road.h"
#include "game/road/RoadGlobals.h"
#include "game/road/WayModule.h"
#include "game/tasks/TaskTvCamera.h"
#include "game/tasks/viewer/OrbitCamera.h"
#include "game/tasks/viewer/Viewer.h"
#include "game/vehicle/Vehicle.h"
#include "game/weather/TaskWeatherAndTime.h"
#include "game/weather/WeatherGlobals.h"
#include "graphics/FrameProfiler.h"
#include "graphics/GraphicsDevice.h"
#include "graphics/SurfaceStore.h"
#include "graphics/Texture.h"
#include "graphics/frame/DeferredRenderer.h"
#include "graphics/frame/FrameRenderer.h"
#include "graphics/rhi/FrameCounters.h"
#include "math/Angles.h"
#include "math/EngineAxes.h"
#include "platform/Window.h"
#include "test/harness/AiProbe.h"
#include "test/harness/HarnessUtil.h"
#include "test/harness/PhysicsProbe.h"
#include "ui/menu/MenuControls.h"
#include "ui/menu/ingame/InGameMenu.h"

#include <SDL3/SDL.h>
#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <functional>
#include <queue>
#include <unordered_map>

#ifdef _WIN32
#include <stdlib.h>
#endif

namespace {

// Первые пурпурные кадры сохраняются все, дальше - каждый N-й
constexpr uint32 kMagentaSavedAll   = 16;
constexpr uint32 kMagentaSaveEvery  = 25;
constexpr uint32 kNo3DSavedMax      = 30;
constexpr uint32 kSeedBase          = 12345u;
constexpr int16 kDefaultFixedStepMs = 33;
// Телепорт к цели, комната которой ещё не загружена: пробы назад к машине через столько метров
constexpr float kTeleportHopStep = 100.0f;
// Метка ввода харнесса в поле which: настоящий ввод фильтр отбрасывает
constexpr SDL_MouseID kHarnessMouse       = 0x52484D53u;
constexpr SDL_KeyboardID kHarnessKeyboard = 0x52484B42u;

void PushKey(const char* name, bool down) {
    SDL_Event event {};
    event.type         = down ? SDL_EVENT_KEY_DOWN : SDL_EVENT_KEY_UP;
    event.key.scancode = SDL_GetScancodeFromName(name);
    event.key.key      = SDL_GetKeyFromScancode(event.key.scancode, SDL_KMOD_NONE, false);
    event.key.down     = down;
    event.key.windowID = 0;
    event.key.which    = kHarnessKeyboard;
    SDL_PushEvent(&event);
}

void PushMouse(Uint32 type, float x, float y) {
    SDL_Event event {};
    event.type = type;
    // Слой imgui принимает события только своего окна
    const SDL_WindowID window = SDL_GetWindowID(static_cast<SDL_Window*>(platform::MainWindowSdlWindow()));
    if (type == SDL_EVENT_MOUSE_MOTION) {
        event.motion.windowID = window;
        event.motion.which    = kHarnessMouse;
        event.motion.x        = x;
        event.motion.y        = y;
    } else {
        event.button.windowID = window;
        event.button.which    = kHarnessMouse;
        event.button.button   = SDL_BUTTON_LEFT;
        event.button.down     = type == SDL_EVENT_MOUSE_BUTTON_DOWN;
        event.button.clicks   = 1;
        event.button.x        = x;
        event.button.y        = y;
    }
    SDL_PushEvent(&event);
}

// Мышь и клавиатура - только из сценария: настоящий курсор и случайные нажатия
// в окне прогона меняли бы кадры
bool SDLCALL DropRealInput(void*, SDL_Event* event) {
    switch (event->type) {
        case SDL_EVENT_MOUSE_MOTION:
            return event->motion.which == kHarnessMouse;
        case SDL_EVENT_MOUSE_BUTTON_DOWN:
        case SDL_EVENT_MOUSE_BUTTON_UP:
            return event->button.which == kHarnessMouse;
        case SDL_EVENT_MOUSE_WHEEL:
            return false;
        case SDL_EVENT_KEY_DOWN:
        case SDL_EVENT_KEY_UP:
            return event->key.which == kHarnessKeyboard;
        case SDL_EVENT_TEXT_INPUT:
            return false;
        default:
            return true;
    }
}

} // namespace

TestHarness& TestHarness::Get() {
    static TestHarness sHarness;
    return sHarness;
}

TestHarness::TestHarness() {
    const char* const script = getenv("KING_HARNESS_SCRIPT");
    const char* const out    = getenv("KING_HARNESS_OUT");
    if (!script || !out) {
        return;
    }
    mActive     = true;
    mScriptPath = script;
    mOutDir     = out;
    if (const char* const replay = getenv("KING_HARNESS_REPLAY")) {
        mReplayName = replay;
    }
    if (const char* const config = getenv("KING_HARNESS_INI")) {
        mConfigPath = config;
    }
    if (const char* const directory = getenv("KING_HARNESS_CONFIG")) {
        mConfigDirectory = directory;
    }
#ifdef _WIN32
    // Сбой проверки пишется в stderr и завершает процесс без окна, которое ждало бы человека
    _set_error_mode(_OUT_TO_STDERR);
    _set_abort_behavior(0, _WRITE_ABORT_MSG | _CALL_REPORTFAULT);
#endif
}

void TestHarness::Start() {
    mStarted = true;
    mLog     = fopen((mOutDir + "/harness.log").c_str(), "a");
    if (!mScenario.Load(mScriptPath.c_str()) && mLog) {
        fprintf(mLog, "script %s not found\n", mScriptPath.c_str());
    }
    if (const char* const list = getenv("KING_HARNESS_SAVEFRAMES")) {
        ParseSaveFrames(list);
    }
    mMagenta         = getenv("KING_HARNESS_MAGENTA") != nullptr;
    mRealTime        = getenv("KING_HARNESS_REALTIME") != nullptr;
    mUiInFrame       = getenv("KING_HARNESS_UI") != nullptr;
    const char* step = getenv("KING_HARNESS_STEP");
    gFixedStepMs     = step ? static_cast<int16>(atoi(step)) : kDefaultFixedStepMs;
    SDL_SetEventFilter(DropRealInput, nullptr);
    // Курсор, который игра успела получить от настоящей мыши, уходит в угол окна
    PushMouse(SDL_EVENT_MOUSE_MOTION, 0.0f, 0.0f);
}

// Список кадров от начала игры: "a-b,c,..."
void TestHarness::ParseSaveFrames(const char* list) {
    const std::string text = list;
    size_t pos             = 0;
    while (pos < text.size()) {
        size_t end = text.find(',', pos);
        if (end == std::string::npos) {
            end = text.size();
        }
        const std::string item = text.substr(pos, end - pos);
        const size_t dash      = item.find('-');
        if (dash == std::string::npos) {
            mSaveFrames.insert(static_cast<uint32>(atoi(item.c_str())));
        } else {
            const uint32 first = static_cast<uint32>(atoi(item.substr(0, dash).c_str()));
            const uint32 last  = static_cast<uint32>(atoi(item.substr(dash + 1).c_str()));
            for (uint32 i = first; i <= last; ++i) {
                mSaveFrames.insert(i);
            }
        }
        pos = end + 1;
    }
}

bool TestHarness::IsStepNow(const ScenarioStep& step) const {
    if (step.mRelative) {
        return mGameStart != 0 && step.mFrame + mGameStart == mFrame;
    }
    return step.mFrame == mFrame;
}

uint32 TestHarness::GetGameFrame() const {
    return mGameStart ? mFrame - mGameStart : 0;
}

void TestHarness::OnPresent() {
    if (!mActive) {
        return;
    }
    if (!mStarted) {
        Start();
    }
    ++mFrame;
    if (const uint32 other = mClock.TakeOtherThreadCalls(); other && mLog && !mRealTime) {
        fprintf(mLog, "clockx %u g%u %u\n", mFrame, GetGameFrame(), other);
    }
    if (mRealTime && mGameStart != 0) {
        LogStats();
        for (const ScenarioStep& step : mScenario.GetSteps()) {
            if (IsStepNow(step)) {
                RunStep(step);
            }
        }
        return;
    }
    mClock.SetFrame(mFrame);
    if (mGameStart != 0) {
        LogStats();
    }
    if (mGameStart == 0 && rhi::gFrameCounters.mDraws3D > 0) {
        mGameStart = mFrame;
        if (mLog) {
            fprintf(mLog, "game start at frame %u\n", mFrame);
        }
        if (mRealTime) {
            mClock.SwitchToRealTime();
        }
    }
    const char* shotName = nullptr;
    for (const ScenarioStep& step : mScenario.GetSteps()) {
        if (step.mCommand == "shot" && IsStepNow(step)) {
            shotName = step.mArg.c_str();
        }
    }
    LogScene();
    AnalyzeFrame(shotName);
    LogState();
    physprobe::Tick(mLog, GetGameFrame());
    if (mGameStart != 0) {
        aiprobe::OnFrame(GetGameFrame(), mLog);
    }
    KingSrand(kSeedBase + mFrame);
    for (const ScenarioStep& step : mScenario.GetSteps()) {
        if (IsStepNow(step)) {
            RunStep(step);
        }
    }
    mClears.Reset();
}

// Строки статистики рендера при каждом обновлении (раз в секунду)
void TestHarness::LogStats() {
    if (!mLog || gFrameProfiler.GetLine(0)[0] == '\0') {
        return;
    }
    std::string line;
    for (uint32 i = 0; i < FrameProfiler::kLineCount; ++i) {
        const char* const text = gFrameProfiler.GetLine(i);
        if (text[0] != '\0') {
            line += line.empty() ? text : std::string(" | ") + text;
        }
    }
    if (line != mStatsLine) {
        fprintf(mLog, "stats g%u %s\n", GetGameFrame(), line.c_str());
        mStatsLine = line;
    }
}

void TestHarness::OnColorClear(const char* kind, int32 left, int32 top, int32 right, int32 bottom, uint32 color) {
    if (!mMagenta) {
        return;
    }
    mClears.Add(kind, left, top, right, bottom, color);
}

// Перенос курсора доходит до игры событием движения: от системы - когда
// придётся, от харнесса - к следующему опросу событий
bool TestHarness::OnWarpMouse(float x, float y) {
    if (!mActive) {
        return false;
    }
    PushMouse(SDL_EVENT_MOUSE_MOTION, x, y);
    return true;
}

void TestHarness::LogScene() {
    if (!mLog) {
        return;
    }
    const uint32 game = GetGameFrame();
    if (gCurrentRoomBlock != mRoom) {
        fprintf(mLog, "room g%u %s\n", game, gCurrentRoomName);
        mRoom = gCurrentRoomBlock;
    }
    // Фоновая догрузка модуля: заявка и кадр, на котором модуль вошёл в мир
    const BackgroundModuleLoad* const loader = gTheGame ? gTheGame->mBackgroundLoader : nullptr;
    const char* const pending                = loader ? loader->mPendingModuleName : nullptr;
    if (pending != mPendingModule) {
        fprintf(mLog, "module g%u %s\n", game, pending ? pending : "-");
        mPendingModule = pending;
    }
    if (gViewerInstance && gViewerInstance->mAttachedVehicle && mSaveFrames.count(game)) {
        Vehicle* const vehicle = gViewerInstance->mAttachedVehicle;
        const Matrix pose      = vehicle->GetTaskPosMatrix();
        BlockBase* const block = vehicle->GetTaskBlock();
        fprintf(mLog, "veh g%u block %s pos %.3f %.3f %.3f cam %.3f %.3f %.3f viewroom %s rtime %.1f\n", game, block ? block->mName : "-", pose.pos.x, pose.pos.y, pose.pos.z, gCameraMatrix.pos.x, gCameraMatrix.pos.y, gCameraMatrix.pos.z, gCurrentRoomName, gTheGame ? gTheGame->mReplayTimeMs : 0.0);
    }
}

// Итоговое изображение кадра перед выводом в окно: хеш, пурпурные пиксели, снимки
void TestHarness::AnalyzeFrame(const char* shotName) {
    FrameRenderer::OutputFrame frame;
    if (!gFrameRenderer.MapOutputFrame(&frame)) {
        return;
    }
    const uint32 game = GetGameFrame();
    uint64 hash       = harness::kFnvBasis;
    uint32 magenta    = 0;
    uint32 minX = 0xFFFF, minY = 0xFFFF, maxX = 0, maxY = 0;
    for (uint32 y = 0; y < frame.mHeight; ++y) {
        const uint8* const row = frame.mData + static_cast<size_t>(y) * frame.mPitch;
        for (uint32 x = 0; x < frame.mWidth; ++x) {
            const uint8* const pixel = row + x * 4;
            hash                     = harness::Fnv1a(pixel, 3, hash);
            if (pixel[0] == 255 && pixel[1] == 0 && pixel[2] == 255) {
                ++magenta;
                minX = std::min(minX, x);
                minY = std::min(minY, y);
                maxX = std::max(maxX, x);
                maxY = std::max(maxY, y);
            }
        }
    }
    if (magenta) {
        ++mMagentaFrames;
    }
    const rhi::FrameCounters& counters = rhi::gFrameCounters;
    if (mLog) {
        fprintf(mLog, "img %u g%u hw %016llx d3 %u d2 %u mag %u", mFrame, game, static_cast<unsigned long long>(hash), counters.mDraws3D, counters.mDraws2D, magenta);
        if (magenta) {
            fprintf(mLog, " bbox %u,%u-%u,%u", minX, minY, maxX, maxY);
        }
        fprintf(mLog, "\n");
        if (mMagenta) {
            fprintf(mLog, "clr %u g%u %s\n", mFrame, game, mClears.Format(frame.mWidth, frame.mHeight).c_str());
        }
    }
    const std::string prefix = mOutDir + "/";
    if (mMagenta && magenta && (mMagentaSaved < kMagentaSavedAll || mMagentaFrames % kMagentaSaveEvery == 0)) {
        ++mMagentaSaved;
        harness::WriteFramePng(prefix + "mag_" + std::to_string(mFrame) + ".png", frame.mData, frame.mWidth, frame.mHeight, frame.mPitch);
    }
    // Кадр игры без трёхмерной сцены - признак мигания комнаты
    if (mGameStart && counters.mDraws3D == 0 && mNo3DSaved < kNo3DSavedMax) {
        ++mNo3DSaved;
        harness::WriteFramePng(prefix + "no3d_g" + std::to_string(game) + ".png", frame.mData, frame.mWidth, frame.mHeight, frame.mPitch);
    }
    if (mGameStart && mSaveFrames.count(game)) {
        harness::WriteFramePng(prefix + "f" + std::to_string(game) + ".png", frame.mData, frame.mWidth, frame.mHeight, frame.mPitch);
    }
    if (shotName) {
        harness::WriteFramePng(prefix + shotName + ".png", frame.mData, frame.mWidth, frame.mHeight, frame.mPitch);
    }
    gFrameRenderer.UnmapOutputFrame();
}

// Хеш денег, позиций и скоростей всех игроков и состояние KingRand
void TestHarness::LogState() {
    if (mGameStart == 0 || !mLog) {
        return;
    }
    uint64 hash    = harness::kFnvBasis;
    uint32 players = 0;
    for (AI_Player& player : gPlayersPool) {
        hash = harness::Fnv1a(&player.mMoney, sizeof(player.mMoney), hash);
        hash = harness::Fnv1a(&player.mPositionCoords, sizeof(player.mPositionCoords), hash);
        hash = harness::Fnv1a(&player.mCabPos, sizeof(player.mCabPos), hash);
        hash = harness::Fnv1a(&player.mVrAt, sizeof(player.mVrAt), hash);
        hash = harness::Fnv1a(&player.mSpeed, sizeof(player.mSpeed), hash);
        hash = harness::Fnv1a(&player.mPosition, sizeof(player.mPosition), hash);
        ++players;
    }
    fprintf(mLog, "state %u players %u rand %08x hash %016llx\n", mFrame - mGameStart, players, KingRandState(), static_cast<unsigned long long>(hash));
}

void TestHarness::RunStep(const ScenarioStep& step) {
    const std::string& command = step.mCommand;
    const char* const arg      = step.mArg.c_str();
    if (command == "key") {
        PushKey(arg, true);
        PushKey(arg, false);
    } else if (command == "keydown") {
        PushKey(arg, true);
    } else if (command == "keyup") {
        PushKey(arg, false);
    } else if (command == "move") {
        PushMouse(SDL_EVENT_MOUSE_MOTION, step.mX, step.mY);
    } else if (command == "click") {
        PushMouse(SDL_EVENT_MOUSE_MOTION, step.mX, step.mY);
        PushMouse(SDL_EVENT_MOUSE_BUTTON_DOWN, step.mX, step.mY);
        PushMouse(SDL_EVENT_MOUSE_BUTTON_UP, step.mX, step.mY);
    } else if (command == "tod") {
        if (gWeatherTask) {
            gWeatherTask->mDayTime = atof(arg);
        }
    } else if (command == "wtarget") {
        if (gWeatherTask) {
            gWeatherTask->mWeatherTarget = static_cast<decltype(gWeatherTask->mWeatherTarget)>(atof(arg));
        }
    } else if (command == "wangle") {
        if (gWeatherTask) {
            gWeatherTask->mWeatherAngle = static_cast<decltype(gWeatherTask->mWeatherAngle)>(atof(arg));
        }
    } else if (command == "gbview") {
        gGBufferViewMask = static_cast<uint32>(strtoul(arg, nullptr, 0));
    } else if (command == "replaystate") {
        gMenuControls->SetRecordPlayState(kReplayPlayback);
        if (mLog) {
            fprintf(mLog, "replaystate at %u\n", mFrame);
        }
    } else if (command == "photo") {
        Photo(arg);
    } else if (command == "thumb") {
        Thumb(arg);
    } else if (command == "togglefs") {
        const bool ok = gGraphicsDevice.ToggleFullscreen();
        if (mLog) {
            fprintf(mLog, "togglefs %d at %u\n", ok ? 1 : 0, mFrame);
        }
    } else if (command == "phys") {
        physprobe::Command(step.mArg, mLog, GetGameFrame(), mOutDir);
    } else if (command == "teleport") {
        Teleport(step);
    } else if (command == "goto") {
        Goto(step);
    } else if (command == "dumpmap") {
        DumpMap();
    } else if (command == "probe") {
        Probe(arg);
    } else if (command == "quit") {
        Quit();
    }
}

// Машина игрока - на ближайшую к (x, y) дорогу, по её направлению; с z - ровно в (x, y, z), с
// курсом - этим курсом. Модули грузятся вокруг машины, поэтому если комната цели не загружена,
// машина встаёт в самую дальнюю загруженную точку пути, и команду повторяют
void TestHarness::Teleport(const ScenarioStep& step) {
    const uint32 game      = GetGameFrame();
    Vehicle* const vehicle = gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
    if (!vehicle || step.mNumberCount < 2) {
        if (mLog) {
            fprintf(mLog, "teleport g%u failed: %s\n", game, vehicle ? "no x y" : "no vehicle");
        }
        return;
    }
    const Vector3 from = vehicle->GetTaskPosMatrix().pos;
    const float dx     = step.mX - from.x;
    const float dy     = step.mY - from.y;
    const int32 hops   = static_cast<int32>(std::sqrt(dx * dx + dy * dy) / kTeleportHopStep) + 1;
    for (int32 hop = hops; hop > 0; --hop) {
        const float t            = static_cast<float>(hop) / static_cast<float>(hops);
        const bool arrived       = hop == hops;
        const bool exact         = arrived && step.mNumberCount >= 3;
        const Vector3 probe      = {from.x + dx * t, from.y + dy * t, exact ? step.mZ : from.z};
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
        if (arrived && step.mNumberCount >= 4) {
            yaw = step.mYaw * kDegToRad;
        }
        const Matrix pose = Matrix::FromPosAndAngles(pos, yaw, 0.0f, 0.0f);
        vehicle->SetVelocity(&gZeroVector);
        vehicle->SetAngularVelocity(&gZeroVector);
        vehicle->PlaceAtPose(room, &pose, 0);
        gOrbitCamera.Reset();
        if (mLog) {
            fprintf(mLog, "teleport g%u %s room %s pos %.1f %.1f %.1f yaw %.0f\n", game, arrived ? "arrived" : "partial", room->mName, pos.x, pos.y, pos.z, yaw / kDegToRad);
        }
        return;
    }
    if (mLog) {
        fprintf(mLog, "teleport g%u failed: no loaded room toward %.1f %.1f\n", game, step.mX, step.mY);
    }
}

// Путь по дорожной сети к цели (x, y [, z]): машина встаёт на самую дальнюю точку пути, до которой
// все комнаты загружены; метки подгрузки модулей срабатывают у машины, поэтому команду повторяют,
// пока в журнале не появится arrived. На последнем шаге - обычный teleport в цель
void TestHarness::Goto(const ScenarioStep& step) {
    Vehicle* const vehicle = gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
    if (!vehicle || step.mNumberCount < 2 || gNodes.empty()) {
        Teleport(step);
        return;
    }
    const Vector3 from = vehicle->GetTaskPosMatrix().pos;
    auto nearest       = [](float x, float y) {
        size_t best = 0;
        double bd   = 1e30;
        for (size_t i = 0; i < gNodes.size(); ++i) {
            const double dx = gNodes[i]->mPos.x - x;
            const double dy = gNodes[i]->mPos.y - y;
            const double d  = dx * dx + dy * dy;
            if (d < bd) {
                bd   = d;
                best = i;
            }
        }
        return best;
    };
    const size_t src = nearest(from.x, from.y);
    std::unordered_map<const dNode*, size_t> index;
    for (size_t i = 0; i < gNodes.size(); ++i) {
        index[gNodes[i]] = i;
    }
    std::vector<double> dist(gNodes.size(), 1e30);
    std::vector<std::pair<size_t, dRoad*>> prev(gNodes.size(), {SIZE_MAX, nullptr});
    std::priority_queue<std::pair<double, size_t>, std::vector<std::pair<double, size_t>>, std::greater<>> queue;
    dist[src] = 0.0;
    queue.push({0.0, src});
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
    // цель - достижимый узел, ближайший к (x, y)
    size_t dst = src;
    double bd  = 1e30;
    for (size_t i = 0; i < gNodes.size(); ++i) {
        const double dx = gNodes[i]->mPos.x - step.mX;
        const double dy = gNodes[i]->mPos.y - step.mY;
        if (dist[i] < 1e29 && dx * dx + dy * dy < bd) {
            bd  = dx * dx + dy * dy;
            dst = i;
        }
    }
    if (src == dst || prev[dst].first == SIZE_MAX) {
        Teleport(step);
        return;
    }
    std::vector<std::pair<size_t, dRoad*>> steps; // (узел назначения, дорога), от цели к началу
    for (size_t n = dst; n != src; n = prev[n].first) {
        steps.push_back({n, prev[n].second});
    }
    struct Sample {
        Vector3 pos;
        const char* room;
    };
    std::vector<Sample> samples;
    for (auto it = steps.rbegin(); it != steps.rend(); ++it) {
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
    if (last + 1 >= samples.size()) {
        Teleport(step);
        return;
    }
    // Метка подгрузки срабатывает, когда камера в её объёме: на повторах машина обходит
    // последние точки загруженного пути, а не стоит на краю
    static uint32 sCycle = 0;
    last -= std::min<size_t>(sCycle++ % 6, last);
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
    if (mLog) {
        fprintf(mLog, "goto g%u partial room %s pos %.1f %.1f %.1f yaw %.0f sample %u of %u\n", GetGameFrame(), room->mName, probe.x, probe.y, probe.z, yaw / kDegToRad, static_cast<uint32>(last), static_cast<uint32>(samples.size()));
    }
}

// Вся дорожная сеть в файл map.txt: узлы, сегменты (комната, модуль, длина, три точки), чтобы
// искать места для сцен (тоннели, прямые, развязки)
void TestHarness::DumpMap() {
    FILE* f = fopen((mOutDir + "/map.txt").c_str(), "w");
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
    if (mLog) {
        fprintf(mLog, "dumpmap roads %u nodes %u\n", static_cast<uint32>(gRoads.size()), static_cast<uint32>(gNodes.size()));
    }
}

// Строка probe в журнал: место машины игрока, свободные расстояния по лучам коллизии (вверх,
// влево, вправо, вперёд, назад; потолок и стены) и число ламп тоннелей
void TestHarness::Probe(const char* tag) {
    Vehicle* const vehicle = gViewerInstance ? gViewerInstance->mAttachedVehicle : nullptr;
    if (!vehicle || !mLog) {
        return;
    }
    const Matrix pose     = vehicle->GetTaskPosMatrix();
    BlockRoom* const room = static_cast<BlockRoom*>(vehicle->GetTask()->GetRoot());
    const Vector3 from    = pose.pos + pose.up * 1.5f;
    struct Ray {
        const char* name;
        Vector3 dir;
        float reach;
    };
    const Ray rays[] = {{"up", pose.up, 40.0f}, {"left", pose.right * -1.0f, 40.0f}, {"right", pose.right, 40.0f}, {"front", pose.front, 80.0f}, {"back", pose.front * -1.0f, 80.0f}};
    // те же боковые лучи с высоты 10 м: стена, одинаково близкая внизу и вверху, вертикальна
    const Vector3 high = from + pose.up * 10.0f;
    const Ray sides[]  = {{"leftHi", pose.right * -1.0f, 40.0f}, {"rightHi", pose.right, 40.0f}};
    fprintf(mLog, "probe g%u %s room %s pos %.1f %.1f %.1f yaw %.0f", GetGameFrame(), tag, room && room->mName ? room->mName : "-", pose.pos.x, pose.pos.y, pose.pos.z, std::atan2(-static_cast<double>(pose.front.x), static_cast<double>(pose.front.y)) / kDegToRad);
    for (const Ray& ray : rays) {
        Vector3 to = from + ray.dir * ray.reach;
        ClipCameraSegment(kColQueryGeometry, vehicle->GetTask(), room, from, &to);
        fprintf(mLog, " %s %.1f", ray.name, (to - from).Length());
    }
    uint32 near150 = 0;
    uint32 near400 = 0;
    for (AI_Player& player : gPlayersPool) {
        const double dx = player.mCabPos.x - pose.pos.x;
        const double dy = player.mCabPos.y - pose.pos.y;
        const double d2 = dx * dx + dy * dy;
        near150 += d2 > 1.0 && d2 < 150.0 * 150.0;
        near400 += d2 > 1.0 && d2 < 400.0 * 400.0;
    }
    fprintf(mLog, " ai150 %u ai400 %u", near150, near400);
    for (const Ray& ray : sides) {
        Vector3 to = high + ray.dir * ray.reach;
        ClipCameraSegment(kColQueryGeometry, vehicle->GetTask(), room, high, &to);
        fprintf(mLog, " %s %.1f", ray.name, (to - high).Length());
    }
    fprintf(mLog, "\n");
    fflush(mLog);
}

// Снимок средствами игры (клавиша фото): PNG игры и хеш его байтов
uint64 TestHarness::WritePhoto(const std::string& fileName, size_t* size) {
    const std::string png = mOutDir + "/" + fileName + ".png";
    if (FILE* const file = fopen(png.c_str(), "wb")) {
        gGraphicsDevice.WritePhotoPng(file);
        fclose(file);
    }
    std::string bytes;
    harness::ReadFile(png, &bytes);
    if (size) {
        *size = bytes.size();
    }
    return harness::Fnv1a(bytes.data(), bytes.size());
}

void TestHarness::Photo(const std::string& name) {
    size_t size       = 0;
    const uint64 hash = WritePhoto("photo_" + name, &size);
    if (mLog) {
        fprintf(mLog, "photo %s %zu %016llx\n", name.c_str(), size, static_cast<unsigned long long>(hash));
    }
}

// 16-битная копия кадра паузы - источник миниатюры сохранения
void TestHarness::Thumb(const std::string& name) {
    if (!gPauseScreenshot) {
        if (mLog) {
            fprintf(mLog, "thumb %s none\n", name.c_str());
        }
        return;
    }
    gSurfaces.ReadFrameCopy(gPauseScreenshot);
    const size_t size = static_cast<size_t>(gPauseScreenshot->mWidth) * gPauseScreenshot->mHeight * 2;
    if (mLog) {
        fprintf(mLog, "thumb %s %dx%d %016llx\n", name.c_str(), gPauseScreenshot->mWidth, gPauseScreenshot->mHeight, static_cast<unsigned long long>(harness::Fnv1a(gPauseScreenshot->mImageData, size)));
    }
    harness::WriteRgb565Png(mOutDir + "/thumb_" + name + ".png", gPauseScreenshot->mImageData, gPauseScreenshot->mWidth, gPauseScreenshot->mHeight);
}

void TestHarness::Quit() {
    if (mLog) {
        physprobe::Summary(mLog);
        fprintf(mLog, "summary frames %u gamestart %u gameframes %u magframes %u\n", mFrame, mGameStart, GetGameFrame(), mMagentaFrames);
        fprintf(mLog, "magframes %u\nframe %u quit\n", mMagentaFrames, mFrame);
        fclose(mLog);
        mLog = nullptr;
    }
    fflush(nullptr);
    _Exit(0);
}
