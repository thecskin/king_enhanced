#pragma once
#include "core/config/Section.h"

// Появление машин трафика (госты): файл config/dev/ghosts.json
struct GhostSpawnSettings : config::Section<GhostSpawnSettings> {
    CONFIG_FIELD(float, spawnClearDist, 15.0f, {.min = 0.0, .max = 100.0, .label = "Свободно при появлении, м", .tooltip = "Машина трафика не появляется ближе этого расстояния к другой записи AI", .format = "%.1f"})
};

inline GhostSpawnSettings gGhostSpawnSettings;
