#pragma once
#include "math/Matrix.h"
#include "math/Vector3.h"

// Меткость полиции (TrafficSettings::policeFairAim): решает, попадёт ли очередной выстрел полицейской
// машины или вертолёта, и куда целить промах. Состояние - начало и последний выстрел погони стрелка
class PoliceAim {
public:
    enum class Shooter : uint8 {
        Car,
        Helicopter
    };

    // Меткость вместо оригинальной: настройка включена и игра не сетевая
    static bool IsFair();

    // Точка, в которую идёт выстрел shooter из shooterPos по цели с позой targetPose, едущей
    // со скоростью targetSpeed (м/с): центр цели при попадании, иначе точка рядом с её бортом
    Vector3 AimPoint(Shooter shooter, const Vector3& shooterPos, const Matrix& targetPose, double targetSpeed);

private:
    double mLastShot {-1.0e9};
    double mEngagementStart {};
};
