#pragma once
#include "core/config/Section.h"

// Трафик: группа traffic файла config/settings.json
struct TrafficSettings : config::Section<TrafficSettings, config::Scope::User> {
    // Граница входа машины трафика в подробный режим (полная физика и коллизия) и нижняя
    // граница выхода из него, м; запас между ними не даёт машине переключаться каждый кадр
    static constexpr double kOriginalEnterDistance = 80.0;
    static constexpr double kOriginalLeaveDistance = 100.0;
    static constexpr double kEarlyEnterDistance    = 150.0;
    static constexpr double kEarlyLeaveDistance    = 170.0;

    // Машины трафика переходят в подробный режим дальше от игрока: переход не виден
    CONFIG_FIELD(bool, earlyDetail, true, {.label = "Трафик переходит на полную физику с 150 м", .tooltip = "Машины трафика переходят на полную физику в 150 м от игрока, а не в 80 м, как в оригинале: переход не виден, машины меньше дёргаются и реже едут задом", .labelEn = "Traffic switches to full physics at 150 m", .tooltipEn = "Traffic vehicles switch to full physics 150 m from the player instead of 80 m as in the original: the switch is out of sight, less jerking and reversing", .original = 0})

    double EnterDistance() const { return earlyDetail ? kEarlyEnterDistance : kOriginalEnterDistance; }
    double LeaveDistance() const { return earlyDetail ? kEarlyLeaveDistance : kOriginalLeaveDistance; }
};

extern TrafficSettings& gTrafficSettings;
