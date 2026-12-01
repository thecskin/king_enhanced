#pragma once
#include "core/config/Section.h"

// Удержание полосы машиной трафика: файл config/dev/lanekeep.json
struct LaneKeepSettings : config::Section<LaneKeepSettings> {
    CONFIG_FIELD(float, narrowLookahead, 4.0f, {.min = 0.0, .max = 10.0, .label = "Упреждение сужения, с", .tooltip = "За столько секунд хода до более узкой дороги машина переходит на полосу, которая есть и на ней", .format = "%.1f"})
};

inline LaneKeepSettings gLaneKeepSettings;
