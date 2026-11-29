#pragma once
#include "core/config/Section.h"

// Удары и поведение тел машин, параметры разработчика: файл config/dev/physics.json
struct PhysicsSettings : config::Section<PhysicsSettings> {
    CONFIG_FIELD(float, wheelStopRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость упора колеса", .tooltip = "Доля нормальной скорости точки колеса, с которой тело отскакивает от упора подвески", .format = "%.2f"})
    CONFIG_FIELD(float, tippedUpZ, 0.7f, {.min = 0.0, .max = 1.0, .label = "Порог крена, z оси up", .tooltip = "Машина, у которой вертикальная составляющая оси up кузова ниже этого значения, считается накренённой: на боку или на крыше. 1 - ровно, 0 - на боку", .format = "%.2f"})
    CONFIG_FIELD(float, tippedRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость накренённой машины", .tooltip = "Доля нормальной скорости точки контакта, с которой накренённая машина (ниже порога крена) отскакивает от земли и стен", .format = "%.2f"})
    CONFIG_FIELD(float, tippedFriction, 0.4f, {.min = 0.0, .max = 2.0, .label = "Трение накренённой машины", .tooltip = "Коэффициент трения удара накренённой машины: потеря скорости скольжения центра на единицу импульса", .format = "%.2f"})
    CONFIG_FIELD(float, groundNormalZ, 0.7f, {.min = 0.0, .max = 1.0, .label = "Порог нормали земли, z", .tooltip = "Контакт, у которого вертикальная составляющая нормали выше этого значения, считается землёй, а не стеной", .format = "%.2f"})
    CONFIG_FIELD(float, settleFriction, 0.4f, {.min = 0.0, .max = 2.0, .label = "Трение залипшего контакта", .tooltip = "Доля погашенной нормальной скорости, которую тело на земле теряет из скорости вдоль поверхности, когда решатель удара контакт не разрешил", .format = "%.2f"})
};

inline PhysicsSettings gPhysicsSettings;
