#include "game/tasks/EngineTask.h"

#include "core/GameClock.h"
#include "game/core/GameBase.h"
#include "game/vehicle/Vehicle.h"
#include "game/world/CascadeShadows.h"
#include "game/world/EnvProbeViews.h"
#include "game/world/OffscreenLamps.h"
#include "game/world/ShadowViews.h"
#include "graphics/frame/FrameRenderer.h"

EngineTask::EngineTask(GameBase* game, int engineTaskId)
    : Task(engineTaskId, "taskinternal"), mTheGame(game), mEngineTaskId(engineTaskId) {}

void EngineTask::DrawRoomStage(GameBase* game) {
    gEnvProbeViews.BeginFrame();
    gFrameRenderer.BeginLitScene();
    gShadowViews.BeginFrame();
    Vehicle::SubmitDeferredLights();
    game->RenderRoom();
    gOffscreenLamps.Submit(game->mGameModules, game->mRenderer);
    gShadowViews.Render(game);
    gCascadeShadows.Render(game);
    gEnvProbeViews.Render(game);
}

// 0x5DE3A0 - стадия кадрового конвейера по id, затем перепланирование на следующий кадр.
// mStereoEye - индекс глаза/прохода (0/1) для стерео-пар.
void EngineTask::Process() {
    // Стадии отрисовки читают часы по дорожке рендера; логика внутри них
    // (UpdateBackgroundStage, UpdateForegroundStage) ставит дорожку логики сама
    const bool drawStage = mEngineTaskId == TaskId::kRoom || mEngineTaskId == TaskId::kRoom + 1 || mEngineTaskId == TaskId::kBackground || mEngineTaskId == TaskId::kBackground + 1 || mEngineTaskId == TaskId::kForeground || mEngineTaskId == TaskId::kForeground + 1;
    const ClockTrackScope clock(drawStage ? platform::ClockTrack::Render : platform::CurrentClockTrack());
    switch (mEngineTaskId) {
        case TaskId::kBeginFrame:
            mTheGame->BeginFrame();
            break;
        case TaskId::kRoom:
            mTheGame->mStereoEye = 0;
            mTheGame->PrepareFrame();
            DrawRoomStage(mTheGame);
            break;
        case TaskId::kRoom + 1:
            mTheGame->mStereoEye = 1;
            mTheGame->RenderRoom();
            break;
        case TaskId::kBackground:
            mTheGame->mStereoEye = 0;
            mTheGame->RenderBackground();
            break;
        case TaskId::kBackground + 1:
            mTheGame->mStereoEye = 1;
            mTheGame->RenderBackground();
            break;
        case TaskId::kForeground:
            mTheGame->mStereoEye = 0;
            mTheGame->RenderForeground();
            mTheGame->UpdateForegroundStage();
            mTheGame->DrawForegroundOverlay();
            break;
        case TaskId::kForeground + 1:
            mTheGame->mStereoEye = 1;
            mTheGame->RenderForeground();
            mTheGame->UpdateForegroundStage();
            mTheGame->DrawForegroundOverlay();
            break;
        case TaskId::kStepScene:
            mTheGame->StepScene();
            break;
        case TaskId::kBackgroundEvents:
        case TaskId::kBackgroundEvents - 1:
            mTheGame->UpdateBackgroundStage();
            break;
        case TaskId::kEndFrame:
            mTheGame->EndFrame();
            break;
        case TaskId::kUpdateView:
            mTheGame->UpdateView();
            break;
        default:
            break;
    }
    AddNodeToManager(1); // прогон на следующем кадре
}
