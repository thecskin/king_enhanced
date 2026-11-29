#include "game/effects/particles/TaskParticleSystem.h"

#include "core/GameHeap.h"
#include "game/core/TheGame.h"
#include "game/effects/particles/ParticleSpray.h"
#include "game/tasks/TaskManager.h"
#include "game/world/GameModule.h"
#include "graphics/DisplayState.h"
#include "graphics/Renderer.h"
#include "ui/menu/MenuControls.h"

namespace {

const int32 kTaskId        = 100;
const int32 kClodsPerSpray = 10;
const double kSpeedScale   = 1.0 / 7.0;
// Пыль из-под колёс создаётся не чаще 80 раз в секунду игрового времени: каждая струя занимает узел
// пула из 500 задач и живёт до 0.6 с, при частых кадрах пул иссякает
const double kDustMinInterval = 1.0 / 80.0;

} // namespace

TaskParticleSystem::TaskParticleSystem(TheGame* game, const char* materialName, BlockContainer* parent)
    : Task(kTaskId, "particlesystemtask"), BlockEffectGroup(gPoolFreeListsText) {
    BlockContainer* const container = parent ? parent : game->mForegroundObject;
    if (container) {
        container->AddBlock(0, this);
    }
    mTheGame = game;
    game->mTaskManager.Add(this);
    mMaterial = GetMaterialByName(materialName, game->mGameModules);
    mSpray    = nullptr;
}

TaskParticleSystem::~TaskParticleSystem() {
    delete mSpray;
    BlockBase::Remove();
    Task::RemoveFromManager();
}

void TaskParticleSystem::Process() {
    if (!mSpray) {
        return;
    }
    mSpray->Update(mTheGame->mGlobalRate);
    // Залп жив только при mLife > 0, NaN - в снос
    if (!(mSpray->GetLife() > 0.0)) {
        delete mSpray;
        mSpray = nullptr;
        CreateNode(1);
        return;
    }
    AddNodeToManager(1);
}

int TaskParticleSystem::Render(int renderFlags, Renderer* renderer) {
    if (!mSpray || (renderFlags & (kDrawDepthOnly | kDrawNoEffects))) {
        return 0;
    }
    mPos.radius = 0.0f;
    if (!BlockEffectGroup::Render(renderFlags, renderer)) {
        return 0;
    }
    if (renderer->DescribeMaterial(mMaterial, 0, &mRenderContext.mMaterial)) {
        RenderParticles();
    }
    return 1;
}

void TaskParticleSystem::RenderParticles() {
    if (mSpray) {
        mSpray->Render(&mRenderContext);
    }
}

void TaskParticleSystem::Create(Vector3 pos, Vector3 dir, double speed, int32 variant) {
    TheGame* const game = gMenuControls->GetTheGame();

    // Решение одно на кадр: все колёса кадра обрабатываются одинаково
    static int32 sFrame     = -1;
    static bool sAllow      = true;
    static double sLastTime = -1.0e9;
    if (game->mGameModules->mFrameCounter != sFrame) {
        sFrame = game->mGameModules->mFrameCounter;
        sAllow = game->mTimePassed - sLastTime >= kDustMinInterval || game->mTimePassed < sLastTime;
        if (sAllow) {
            sLastTime = game->mTimePassed;
        }
    }
    if (!sAllow) {
        return;
    }

    TaskParticleSystem* const task = new TaskParticleSystem(game, "zero", nullptr);

    const uint32 greyPalette[2]  = {0xFF1E1E1E, 0xFF646464};
    const uint32 olivePalette[2] = {0xFF1E1E1E, 0xFF323C1E};
    task->mSpray                 = new ParticleSpray(kClodsPerSpray, pos, dir, speed * kSpeedScale, variant ? olivePalette : greyPalette, 2, 0);
    task->Activate(1);
}
