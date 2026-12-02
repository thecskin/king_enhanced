#pragma once
#include "core/config/Section.h"

// Занятая полоса и лидер следования машины трафика: файл config/dev/blockedbrake.json
struct BlockedBrakeSettings : config::Section<BlockedBrakeSettings> {
    CONFIG_FIELD(float, stopGap, 10.0f, {.min = 0.0, .max = 20.0, .label = "Зазор остановки, м", .tooltip = "Машина с занятой полосой встаёт на таком зазоре между кузовами до занявшей слот машины", .format = "%.1f"})
    CONFIG_FIELD(float, passSpeed, 7.0f, {.min = 1.0, .max = 20.0, .label = "Скорость объезда, м/с", .tooltip = "Скорость, ниже которой машина не замедляется, объезжая игрока, стоящего в её полосе", .format = "%.1f"})
    CONFIG_FIELD(float, passDecel, 2.5f, {.min = 0.5, .max = 8.0, .label = "Торможение при объезде, м/с2", .tooltip = "С каким замедлением машина сбрасывает скорость к игроку, стоящему в её полосе, пока объезжает", .format = "%.1f"})
};

inline BlockedBrakeSettings gBlockedBrakeSettings;
