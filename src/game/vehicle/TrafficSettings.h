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
    CONFIG_FIELD(bool, earlyDetail, true, {.label = "Подробное движение трафика с 150 м", .tooltip = "Машины трафика переходят на полную физику в 150 м от игрока, а не в 80 м: меньше дёргаются и реже едут задом на виду. Выключено - как в оригинале"})

    // Полиция стреляет не так метко: предупредительные выстрелы, потом редкие попадания
    CONFIG_FIELD(bool, policeFairAim, true, {.label = "Полиция стреляет не так метко", .tooltip = "Полицейские машины и вертолёты сначала несколько секунд бьют предупредительными, а потом попадают тем реже, чем они дальше и чем быстрее едет игрок; промахи ложатся рядом с машиной. Выключено - как в оригинале: вертолёт добивает машину за полминуты"})

    double EnterDistance() const { return earlyDetail ? kEarlyEnterDistance : kOriginalEnterDistance; }
    double LeaveDistance() const { return earlyDetail ? kEarlyLeaveDistance : kOriginalLeaveDistance; }
};

extern TrafficSettings& gTrafficSettings;
