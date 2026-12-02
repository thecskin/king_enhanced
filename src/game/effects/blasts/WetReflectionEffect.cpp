#include "game/effects/blasts/WetReflectionEffect.h"

#include "game/blocks/BlockContainer.h"
#include "game/blocks/BlockRoom.h"
#include "game/effects/AEffects.h"
#include "game/effects/shadows/BlockReflection.h"

WetReflectionEffect::WetReflectionEffect(const Vector3* pos, float vBase, float width, const Vector3* dir, int32 texColumn, BlockContainer* root, const ColPoint* hint, const PoseInterpolation::Anchor& anchor)
    : mPos(*pos), mVBase(vBase), mWidth(width), mDir(*dir), mTexColumn(texColumn), mRoot(root), mAnchor(anchor) {
    if (hint) {
        mHint    = *hint;
        mHasHint = 1;
    } else {
        mHasHint = 0;
    }
    mKind = kDelayedReflection;
}

void WetReflectionEffect::Queue(const Vector3* pos, float vBase, float width, const Vector3* dir, int32 texColumn, BlockContainer* root, const ColPoint* hint, const PoseInterpolation::Anchor& anchor) {
    if (!gTaskDelayEff) {
        return;
    }
    Push(new WetReflectionEffect(pos, vBase, width, dir, texColumn, root, hint, anchor));
}

void WetReflectionEffect::ForgetModule(const GameModule* module) {
    const BlockBase* const root = mRoot;
    if ((root && root->mModule == module) || (mHasHint && mHint.mRoomBlock && mHint.mRoomBlock->mModule == module)) {
        mCancelled = true;
    }
}

void WetReflectionEffect::Execute() {
    if (mCancelled) {
        return;
    }
    DrawWetRoadLightReflection(&mPos, mVBase, mWidth, &mDir, mTexColumn, mRoot, mHasHint ? &mHint : nullptr, mAnchor);
}
