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
#include <cmath>

CabLight gCabLight;

namespace {

// Самый длинный шаг сглаживания, с: после паузы или загрузки свет не прыгает дальше
constexpr float kMaxStep = 0.25f;

float Luma(float r, float g, float b) {
    return 0.299f * r + 0.587f * g + 0.114f * b;
}

// Сглаживание к цели за постоянную времени tau
float Approach(float value, float target, float dt, float tau) {
    if (tau <= 0.0f) {
        return target;
    }
    return value + (target - value) * (1.0f - std::exp(-dt / tau));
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

void CabLight::Begin(const TheGame& game) {
    // Шаг - игровое время между кадрами кабины: на паузе свет стоит
    const double now = game.mTimePassed;
    const float dt   = mLastTime < 0.0 ? kMaxStep : std::clamp(static_cast<float>(now - mLastTime), 0.0f, kMaxStep);
    mLastTime        = now;

    mWorldLight     = GetWorldLight(mWorldLight);
    const float bad = gTaskWeather ? static_cast<float>(gTaskWeather->mBadWeather) : 0.0f;
    mBadWeather     = Approach(mBadWeather, std::clamp(bad, 0.0f, 1.0f), dt, gCabLightSettings.weatherTime);
    if (!gGraphicsQuality.cabLight) {
        return;
    }
    const CabLightSettings& s = gCabLightSettings;
    const float span          = std::max(s.dayWorldLight - s.nightWorldLight, 0.001f);
    const float day           = std::clamp((mWorldLight - s.nightWorldLight) / span, 0.0f, 1.0f);
    const float night         = s.nightShare + (1.0f - s.nightShare) * day;
    // В непогоду мир за стеклом плоский и светлый (фоновый свет погоды выше), а кабина
    // оригинала светится как в ясный день. Потолок - дневная доля: лампа мира может
    // осветить кабину и ночью
    const float ceiling = s.dayShare * (1.0f - s.stormDimming * mBadWeather);
    gScene3D.SetCabDimming(1.0f - ceiling * night, 1.0f - ceiling);
}

void CabLight::End() {
    gScene3D.SetCabDimming(0.0f, 0.0f);
}
