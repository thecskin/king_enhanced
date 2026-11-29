#include "graphics/frame/HeadlightSettings.h"

#include "core/UserSettings.h"

#include <algorithm>
#include <cmath>

HeadlightSettings gHeadlightSettings;

namespace {

// Мягкие фары днём: солнце ярче kDaySunLow начинает гасить фары, с kDaySunFull - до
// доли softDayShare; сила света дня (синус суток, полдень 1.5, полночь -0.5) - от 0
// до kDaylightFull. Луна и солнце в тучах (яркость до 0.25) и ночь фар не гасят
constexpr float kDaySunLow    = 0.35f;
constexpr float kDaySunFull   = 0.85f;
constexpr float kDaylightFull = 0.35f;
// Пик силы света дня - в 14 часов; сутки - 24 часа
constexpr double kDaylightPeakHour = 14.0;
constexpr double kHoursPerDay      = 24.0;
constexpr double kDaylightShift    = 0.5;
constexpr double kTwoPi            = 6.283185307179586;

float SmoothStepF(float edge0, float edge1, float x) {
    const float t = std::clamp((x - edge0) / (edge1 - edge0), 0.0f, 1.0f);
    return t * t * (3.0f - 2.0f * t);
}

void SanitizeColor(LightColor& color) {
    for (float& channel : color) {
        channel = std::clamp(channel, 0.0f, 10.0f);
    }
}

void SanitizeBeam(BeamSettings& beam) {
    beam.brightness = std::clamp(beam.brightness, 0.0f, 1000000.0f);
    SanitizeColor(beam.color);
    beam.range  = std::clamp(beam.range, 5.0f, 1000.0f);
    beam.width  = std::clamp(beam.width, 1.0f, 80.0f);
    beam.height = std::clamp(beam.height, 1.0f, 60.0f);
    beam.tilt   = std::clamp(beam.tilt, -10.0f, 20.0f);
    beam.start  = std::clamp(beam.start, 0.0f, beam.range * 0.5f);
}

void SanitizeTail(TailLightSettings& tail) {
    tail.brightness = std::clamp(tail.brightness, 0.0f, 100.0f);
    SanitizeColor(tail.color);
    tail.range = std::clamp(tail.range, 0.5f, 100.0f);
}

void SanitizeCone(ConeBeamSettings& beam) {
    beam.brightness = std::clamp(beam.brightness, 0.0f, 100.0f);
    SanitizeColor(beam.color);
    beam.range   = std::clamp(beam.range, 5.0f, 1000.0f);
    beam.falloff = std::clamp(beam.falloff, 1.0f, 500.0f);
    beam.inner   = std::clamp(beam.inner, 0.5f, 80.0f);
    beam.outer   = std::clamp(beam.outer, beam.inner + 0.5f, 85.0f);
    beam.aim     = std::clamp(beam.aim, 2.0f, 500.0f);
    beam.start   = std::clamp(beam.start, 0.0f, beam.range * 0.5f);
}

void SanitizePool(RoadPoolSettings& pool) {
    pool.brightness = std::clamp(pool.brightness, 0.0f, 100.0f);
    SanitizeColor(pool.color);
    pool.height  = std::clamp(pool.height, 1.0f, 200.0f);
    pool.falloff = std::clamp(pool.falloff, 1.0f, 500.0f);
    pool.inner   = std::clamp(pool.inner, 0.5f, 80.0f);
    pool.outer   = std::clamp(pool.outer, pool.inner + 0.5f, 85.0f);
}

void SanitizePoint(LightPointOffset& point) {
    point.along   = std::clamp(point.along, -2.0f, 2.0f);
    point.up      = std::clamp(point.up, -2.0f, 2.0f);
    point.outward = std::clamp(point.outward, -2.0f, 2.0f);
}

} // namespace

LowBeamSettings HeadlightSettings::DefaultLowBeam() {
    LowBeamSettings low;
    low.brightness = 482.0f;
    low.color      = {1.0f, 0.93f, 0.82f};
    low.range      = 12.0f;
    low.width      = 61.2f;
    low.height     = 60.0f;
    low.tilt       = 5.69f;
    low.start      = kBeamDefaultStart;
    low.cutTop     = true;
    low.cutHeight  = -0.6f;
    low.rightStep  = true;
    return low;
}

BeamSettings HeadlightSettings::DefaultHighBeam() {
    BeamSettings high = DefaultLowBeam();
    high.brightness   = 2073.0f;
    high.range        = 60.0f;
    high.width        = 59.9f;
    high.height       = 40.3f;
    high.tilt         = 10.0f;
    return high;
}

TailLightSettings HeadlightSettings::DefaultStop() {
    TailLightSettings stop;
    stop.brightness = 0.6f;
    stop.color      = {1.0f, 0.033f, 0.02f};
    stop.range      = 6.0f;
    return stop;
}

TailLightSettings HeadlightSettings::DefaultReverse() {
    TailLightSettings reverse;
    reverse.brightness = 0.5f;
    reverse.color      = {1.0f, 1.0f, 1.0f};
    reverse.range      = 7.0f;
    return reverse;
}

// Углы мягких фар и пятен - от ламп фар модели (setLampValue): лампа ближнего света
// шириной 22.5, дальнего - 30
ConeBeamSettings HeadlightSettings::DefaultSoftLowBeam() {
    ConeBeamSettings low;
    low.brightness = 2.4f;
    low.color      = {1.0f, 1.0f, 1.0f};
    low.range      = 120.0f;
    low.falloff    = 30.0f;
    low.inner      = 20.6f;
    low.outer      = 41.1f;
    low.aim        = 20.0f;
    low.start      = kBeamDefaultStart;
    return low;
}

ConeBeamSettings HeadlightSettings::DefaultSoftHighBeam() {
    ConeBeamSettings high = DefaultSoftLowBeam();
    high.brightness       = 4.8f;
    high.range            = 200.0f;
    high.falloff          = 70.0f;
    high.inner            = 8.0f;
    high.outer            = 22.8f;
    high.aim              = 100.0f;
    return high;
}

// Пятно на дороге: узкий конус держит свет на дороге, склоны рядом освещаются слабее
RoadPoolSettings HeadlightSettings::DefaultNearPool() {
    RoadPoolSettings pool;
    pool.brightness = 2.1f;
    pool.color      = {1.0f, 1.0f, 1.0f};
    pool.height     = 30.0f;
    pool.falloff    = 30.0f;
    pool.inner      = 15.0f;
    pool.outer      = 43.0f;
    return pool;
}

RoadPoolSettings HeadlightSettings::DefaultFarPool() {
    RoadPoolSettings pool = DefaultNearPool();
    pool.brightness       = 2.6f;
    pool.inner            = 21.0f;
    pool.outer            = 50.0f;
    return pool;
}

void HeadlightSettings::Sanitize() {
    SanitizeBeam(lowBeam);
    SanitizeBeam(highBeam);
    SanitizeCone(softLowBeam);
    SanitizeCone(softHighBeam);
    SanitizePool(nearPool);
    SanitizePool(farPool);
    lowBeam.cutHeight = std::clamp(lowBeam.cutHeight, -10.0f, 10.0f);
    SanitizeTail(stop);
    SanitizeTail(reverse);
    SanitizePoint(headlightPoint);
    SanitizePoint(tailLightPoint);
    softDayShare = std::clamp(softDayShare, 0.0f, 1.0f);
    gain         = std::clamp(gain, 0.0f, 10.0f);
    maxDistance  = std::clamp(maxDistance, 10.0f, 2000.0f);
}

HeadlightLook HeadlightSettings::Look() {
    return gGraphicsQuality.headlights;
}

BeamShape HeadlightSettings::Shape(bool high) const {
    if (Look() == HeadlightLook::Soft) {
        return BeamShape::From(high ? softHighBeam : softLowBeam);
    }
    return high ? BeamShape::From(highBeam) : BeamShape::From(lowBeam);
}

float HeadlightSettings::SoftDayFactor(float sun, double hour) const {
    const float daylight = static_cast<float>(std::cos(kTwoPi * (hour - kDaylightPeakHour) / kHoursPerDay) + kDaylightShift);
    const float day      = SmoothStepF(kDaySunLow, kDaySunFull, sun) * SmoothStepF(0.0f, kDaylightFull, daylight);
    return 1.0f - (1.0f - softDayShare) * day;
}

const float* HeadlightSettings::BeamColor(bool high) const {
    if (Look() == HeadlightLook::Soft) {
        return high ? softHighBeam.color.data() : softLowBeam.color.data();
    }
    return high ? highBeam.color.data() : lowBeam.color.data();
}
