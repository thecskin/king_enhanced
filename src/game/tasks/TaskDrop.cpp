#include "game/tasks/TaskDrop.h"

#include "core/KingRand.h"
#include "game/core/TheGame.h"
#include "game/tasks/wipers/TaskWipersBase.h"
#include "graphics/GfxSurface.h"

#include <cstdlib>

TaskDrop::TaskDrop(TheGame* game, int* counter, GfxSurface* surface, Mask* glass2Mask, int x, int y)
    : Task(11, "drop") {
    mSurface    = surface;
    mY          = y;
    mTheGame    = game;
    mCounterPtr = counter;
    mX          = x;
    game->mTaskManager.Add(this);
    mGlass2Mask = glass2Mask;
    Task::Activate(1);
}

namespace {

// Капля шагает не чаще 25 раз в секунду и падает на 50 пикселей в секунду
constexpr double kDropStepPeriod = 0.04;
constexpr double kDropFallSpeed  = 50.0;

} // namespace

// Капля падает (50 пикселей в секунду) и дрейфует вбок (vx = (mX/width - 0.5)*speed*0.9 +
// (rand%8 - 4)); рисует трек из 3 splat'ов на 1/3, 2/3, 3/3 движения этого шага. Шаг идёт
// по своим часам, а падение копится в пикселях: при частом кадре округление вниз давало бы
// 0 пикселей за кадр, и капля только дрейфовала бы вбок.
void TaskDrop::Process() {
    mStepTime += mTheGame->mGlobalRate;
    if (mStepTime < kDropStepPeriod) {
        Task::AddNodeToManager(1);
        return;
    }
    mFallCarry += mStepTime * kDropFallSpeed;
    mStepTime = 0.0;
    int vy    = static_cast<int>(mFallCarry);
    mFallCarry -= vy;
    int r            = VisualRand() % 8;
    GfxSurface* surf = mSurface;
    int vx           = static_cast<int>(
        (static_cast<double>(mX) / static_cast<double>(surf->mWidth) - 0.5) * gWiperSpeed * 0.9 + static_cast<double>(r - 4));

    if (gRainDetailMode) {
        DrawWiperDropAlpha(surf, mX + vx / 3, mY + vy / 3, mGlass2Mask);
        DrawWiperDropAlpha(surf, mX + 2 * vx / 3, mY + 2 * vy / 3, mGlass2Mask);
        DrawWiperDropAlpha(surf, mX + vx, mY + vy, mGlass2Mask);
    } else {
        DrawWiperDropPixel(surf, mX + vx / 3, mY + vy / 3, mGlass2Mask);
        DrawWiperDropPixel(surf, mX + 2 * vx / 3, mY + 2 * vy / 3, mGlass2Mask);
        DrawWiperDropPixel(surf, mX + vx, mY + vy, mGlass2Mask);
    }

    mY += vy;
    mX += vx;
    if (surf->mHeight <= mY || mX <= 0 || mX >= surf->mWidth) {
        // Декрементируется указатель, а не счётчик: owner.mActiveDropCount при смерти капли не убывает.
        --mCounterPtr;
        Task::CreateNode(1); // деактивация -> деструктор
    } else {
        Task::AddNodeToManager(1);
    }
}
