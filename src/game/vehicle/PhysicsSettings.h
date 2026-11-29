#pragma once
#include "core/config/Section.h"

// Удары и поведение тел машин, параметры разработчика: файл config/dev/physics.json
struct PhysicsSettings : config::Section<PhysicsSettings> {
    CONFIG_FIELD(float, wheelStopRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость упора колеса", .tooltip = "Доля нормальной скорости точки колеса, с которой тело отскакивает от упора подвески", .format = "%.2f"})
    CONFIG_FIELD(float, farLaneBlendTime, 0.6f, {.min = 0.05, .max = 5.0, .label = "Сход далёкой машины к полосе, с", .tooltip = "Постоянная времени, за которую тело далёкой машины трафика сходит к центру своей полосы", .format = "%.2f"})
    CONFIG_FIELD(float, farPoseMaxGap, 1.0f, {.min = 0.1, .max = 10.0, .label = "Устаревание прогона далёкой машины, с", .tooltip = "Если между прогонами тела далёкой машины прошло больше, прошлый прогон считается устаревшим: скорость по ходу не измеряется", .format = "%.2f"})
    CONFIG_FIELD(float, farPoseTeleportSpeed, 60.0f, {.min = 1.0, .max = 500.0, .label = "Телепорт далёкой машины, м/с", .tooltip = "Поза далёкой машины сдвинулась между прогонами быстрее этой скорости - это телепорт или возрождение, скорость по ходу не измеряется", .format = "%.1f"})
    CONFIG_FIELD(float, farPoseMaxSpeed, 60.0f, {.min = 1.0, .max = 200.0, .label = "Потолок скорости далёкой машины, м/с", .tooltip = "Скорость тела далёкой машины вдоль дороги не выше этого", .format = "%.1f"})
};

inline PhysicsSettings gPhysicsSettings;
