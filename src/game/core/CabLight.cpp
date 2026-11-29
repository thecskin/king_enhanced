#include "game/core/CabLight.h"

#include "core/UserSettings.h"
#include "game/blocks/BlockLamp.h"
#include "game/core/CabLightSettings.h"
#include "game/core/TheGame.h"
#include "game/weather/TaskThunders.h"
#include "game/weather/TaskWeatherAndTime.h"
#include "game/weather/WeatherGlobals.h"
#include "graphics/scene3d/Scene3D.h"

#include <algorithm>

CabLight gCabLight;

namespace {

float Luma(float r, float g, float b) {
    return 0.299f * r + 0.587f * g + 0.114f * b;
}

} // namespace

// Ночь и день берутся из света, которым погода освещает мир, а не из часа: на рассвете
// мир светлеет от фонового света и солнца раньше, чем по часу, а в тоннеле свет один в
// любой час. Солнце светит на грань в среднем вполовину. Луна не входит: она гаснет на
// рассвете ровно тогда, когда растёт фоновый свет. Вспышка молнии белит фоновый свет
// пять раз в секунду - на время вспышки свет мира держится прежним, кабина не мигает
float CabLight::GetWorldLight(float held) {
    const TaskWeatherAndTime* const weather = gTaskWeather;
    if (!weather) {
        return held;
    }
    if (weather->mThunders && (weather->mThunders->mFlags & TaskThunders::kFlagFlashActive) && held >= 0.0f) {
        return held;
    }
    float light                = Luma(weather->mBaseLightR, weather->mBaseLightG, weather->mBaseLightB);
    const BlockLamp* const sun = weather->mSunLampKey;
    if (sun && sun->mEmitsLight) {
        const LightData& l = sun->mLight;
        light += 0.5f * l.mIntensity * Luma(l.mColorR, l.mColorG, l.mColorB);
    }
    return light;
}

void CabLight::Begin(const TheGame& /*game*/) {
    mWorldLight = GetWorldLight(mWorldLight);
    if (!gGraphicsQuality.cabLight) {
        return;
    }
    const CabLightSettings& s = gCabLightSettings;
    const float span          = std::max(s.dayWorldLight - s.nightWorldLight, 0.001f);
    const float day           = std::clamp((mWorldLight - s.nightWorldLight) / span, 0.0f, 1.0f);
    const float night         = s.nightShare + (1.0f - s.nightShare) * day;
    // Потолок - дневная доля: лампа мира может осветить кабину и ночью
    const float ceiling = s.dayShare;
    gScene3D.SetCabDimming(1.0f - ceiling * night, 1.0f - ceiling);
}

void CabLight::End() {
    gScene3D.SetCabDimming(0.0f, 0.0f);
}
