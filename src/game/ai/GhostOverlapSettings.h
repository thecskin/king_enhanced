#pragma once
#include "core/config/Section.h"

// Появление и снос наложенных машин трафика: файл config/dev/ghosts.json
struct GhostOverlapSettings : config::Section<GhostOverlapSettings> {
    CONFIG_FIELD(float, spawnClearDist, 15.0f, {.min = 0.0, .max = 100.0, .label = "Свободно при появлении, м", .tooltip = "Машина трафика не появляется ближе этого расстояния к другой записи AI", .format = "%.1f"})
    CONFIG_FIELD(float, overlapDist, 4.0f, {.min = 0.0, .max = 20.0, .label = "Наложение, м", .tooltip = "Две записи на одной полосе ближе этого расстояния считаются наложенными", .format = "%.1f"})
    CONFIG_FIELD(float, overlapFarDist, 150.0f, {.min = 0.0, .max = 1000.0, .label = "Снос вне видимости, м", .tooltip = "Дальше этого расстояния от игрока наложенную машину убирают, пока её не видно", .format = "%.0f"})
    CONFIG_FIELD(float, freshAge, 1.0f, {.min = 0.0, .max = 10.0, .label = "Возраст новой записи, с", .tooltip = "Запись моложе этого возраста считается только что созданной или вернувшейся из сохранения", .format = "%.2f"})
};

inline GhostOverlapSettings gGhostOverlapSettings;
