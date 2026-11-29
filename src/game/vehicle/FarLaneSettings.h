#pragma once
#include "core/config/Section.h"

// Далёкие машины трафика: файл config/dev/farlane.json
struct FarLaneSettings : config::Section<FarLaneSettings> {
    CONFIG_FIELD(float, farLaneBlendTime, 0.6f, {.min = 0.05, .max = 5.0, .label = "Сход далёкой машины к полосе, с", .tooltip = "Постоянная времени, за которую тело далёкой машины трафика сходит к центру своей полосы", .format = "%.2f"})
};

inline FarLaneSettings gFarLaneSettings;
