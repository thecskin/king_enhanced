#include "game/vehicle/PoliceAim.h"

#include "core/GameClock.h"
#include "core/KingRand.h"
#include "game/ai/AiWorldStart.h"
#include "game/vehicle/TrafficSettings.h"

#include <algorithm>
#include <cmath>

namespace {

// Вероятность попадания p = kBaseHitChance * min(1, mDistanceRef / d) * mSpeedRef / (mSpeedRef + v)
// d - дистанция до цели, v - скорость цели, м/с. Первые mWarnTime с погони - только
// предупредительные выстрелы
struct AimParams {
    double mDistanceRef;
    double mSpeedRef;
    double mWarnTime;
};
constexpr double kBaseHitChance = 0.25;
constexpr AimParams kCarAim     = {20.0, 8.0, 3.0};
constexpr AimParams kCopterAim  = {30.0, 8.0, 4.0};
// Выстрел после такой паузы, с, начинает новую погоню
constexpr double kEngagementGap = 20.0;

// Промах: точка у борта, обращённого к стрелку, в kMissMinOffset..kMissMinOffset + kMissOffsetSpread м
// от оси цели, вдоль неё от kMissAlongMin до kMissAlongMin + kMissAlongSpread м (с прицепом),
// на kMissDrop м ниже центра: пыль от пули видна рядом с машиной.
constexpr double kMissMinOffset    = 3.0;
constexpr double kMissOffsetSpread = 2.5;
constexpr double kMissAlongMin     = -10.0;
constexpr double kMissAlongSpread  = 14.0;
constexpr double kMissDrop         = 1.0;

// Свой поток случайных чисел: поток логики KingRand остаётся тем же при любой настройке
uint32 gPoliceAimRandState = 0x504F4C49u;

double AimRandom() {
    return MsvcRandNext(gPoliceAimRandState) * kKingRandScale;
}

} // namespace

bool PoliceAim::IsFair() {
    return gTrafficSettings.policeFairAim && gIsMultiplayerRunning == 0;
}

Vector3 PoliceAim::AimPoint(Shooter shooter, const Vector3& shooterPos, const Matrix& targetPose, double targetSpeed) {
    const AimParams& params = shooter == Shooter::Helicopter ? kCopterAim : kCarAim;
    const double now        = GetGameTickCount();
    if (now - mLastShot > kEngagementGap) {
        mEngagementStart = now;
    }
    mLastShot = now;

    bool hit = false;
    if (now - mEngagementStart >= params.mWarnTime) {
        const double distance = (targetPose.pos - shooterPos).Length();
        const double range    = std::min(1.0, params.mDistanceRef / distance);
        const double chance   = kBaseHitChance * range * params.mSpeedRef / (params.mSpeedRef + std::fabs(targetSpeed));
        hit                   = AimRandom() < chance;
    }
    if (hit) {
        return targetPose.pos;
    }

    const double side   = (shooterPos - targetPose.pos).DotD(targetPose.right);
    const double sign   = side > 0.0 ? 1.0 : -1.0;
    const double offset = (kMissMinOffset + kMissOffsetSpread * AimRandom()) * sign;
    const double along  = kMissAlongMin + kMissAlongSpread * AimRandom();
    Vector3 point       = targetPose.pos + targetPose.right * static_cast<float>(offset) + targetPose.front * static_cast<float>(along);
    point.z -= static_cast<float>(kMissDrop);
    return point;
}
