#pragma once
#include "core/config/Section.h"

// Занятая полоса и лидер следования машины трафика: файл config/dev/blockedbrake.json
struct BlockedBrakeSettings : config::Section<BlockedBrakeSettings> {
    CONFIG_FIELD(float, stopGap, 10.0f, {.min = 0.0, .max = 20.0, .label = "Зазор остановки, м", .tooltip = "Машина с занятой полосой встаёт на таком зазоре между кузовами до занявшей слот машины", .format = "%.1f"})
};

inline BlockedBrakeSettings gBlockedBrakeSettings;
