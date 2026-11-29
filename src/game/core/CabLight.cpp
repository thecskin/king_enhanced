#include "game/core/CabLight.h"

#include "core/UserSettings.h"
#include "game/core/CabLightSettings.h"
#include "game/core/TheGame.h"
#include "graphics/scene3d/Scene3D.h"

CabLight gCabLight;

void CabLight::Begin(const TheGame& /*game*/) {
    if (!gGraphicsQuality.cabLight) {
        mOwnShare = 1.0f;
        mCeiling  = 1.0f;
        return;
    }
    mCeiling  = gCabLightSettings.dayShare;
    mOwnShare = mCeiling;
    gScene3D.SetCabDimming(1.0f - mOwnShare, 1.0f - mCeiling);
}

void CabLight::End() {
    gScene3D.SetCabDimming(0.0f, 0.0f);
}
