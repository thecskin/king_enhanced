#pragma once
#include "core/config/Section.h"

// Торможение машины трафика с занятой полосой: файл config/dev/blockedbrake.json
struct BlockedBrakeSettings : config::Section<BlockedBrakeSettings> {
    CONFIG_FIELD(bool, brakeByDistance, true, {.label = "Тормозить по расстоянию", .tooltip = "Машина с занятой полосой подходит к занявшей слот машине по профилю торможения и встаёт у неё; выключено - встаёт сразу, как слот занят, даже если занявшая машина в десятках метров или едет прочь"})
};

inline BlockedBrakeSettings gBlockedBrakeSettings;
