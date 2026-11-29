#pragma once
#include "core/config/Section.h"

// Свет вида из кабины: файл config/dev/cab.json. Доли - от света кабины оригинала
struct CabLightSettings : config::Section<CabLightSettings> {
    CONFIG_FIELD(float, dayShare, 0.8f, {.min = 0.0, .max = 1.0, .label = "Свет днём", .tooltip = "Доля собственного света кабины днём в ясную погоду", .format = "%.2f"})
};

inline CabLightSettings gCabLightSettings;
