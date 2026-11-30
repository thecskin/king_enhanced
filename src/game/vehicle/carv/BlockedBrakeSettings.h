#pragma once
#include "core/config/Section.h"

// Занятая полоса и лидер следования машины трафика: файл config/dev/blockedbrake.json
struct BlockedBrakeSettings : config::Section<BlockedBrakeSettings> {
    CONFIG_FIELD(bool, brakeByDistance, true, {.label = "Тормозить по расстоянию", .tooltip = "Машина с занятой полосой подходит к занявшей слот машине по профилю торможения и встаёт у неё; выключено - встаёт сразу, как слот занят, даже если занявшая машина в десятках метров или едет прочь"})
    CONFIG_FIELD(float, stopGap, 10.0f, {.min = 0.0, .max = 20.0, .label = "Зазор остановки, м", .tooltip = "Машина с занятой полосой встаёт на таком зазоре между кузовами до занявшей слот машины", .format = "%.1f"})
    CONFIG_FIELD(bool, followOwnLane, true, {.label = "Лидер только своей полосы", .tooltip = "Лидером следования, который держит скорость и запрещает смену полосы, считается машина своей пары слотов; выключено - любая машина впереди в той же половине дороги, как в оригинале"})
};

inline BlockedBrakeSettings gBlockedBrakeSettings;
