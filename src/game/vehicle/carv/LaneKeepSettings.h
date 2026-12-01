#pragma once
#include "core/config/Section.h"

// Удержание полосы машиной трафика: файл config/dev/lanekeep.json
struct LaneKeepSettings : config::Section<LaneKeepSettings> {
    CONFIG_FIELD(float, narrowLookahead, 4.0f, {.min = 0.0, .max = 10.0, .label = "Упреждение сужения, с", .tooltip = "За столько секунд хода до более узкой дороги машина переходит на полосу, которая есть и на ней", .format = "%.1f"})
    CONFIG_FIELD(float, lateralLimit, 0.75f, {.min = 0.1, .max = 2.0, .label = "Предел поправки на полосу, ширин слота", .tooltip = "Наибольшая боковая поправка к центру своего слота в ширинах слота (до смягчающих множителей руля); больше - быстрее возврат в полосу, но сильнее раскачка", .format = "%.2f"})
};

inline LaneKeepSettings gLaneKeepSettings;
