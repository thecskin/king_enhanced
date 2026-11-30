#pragma once
#include "core/config/Section.h"

// Удары и поведение тел машин, параметры разработчика: файл config/dev/physics.json
struct PhysicsSettings : config::Section<PhysicsSettings> {
    CONFIG_FIELD(float, wheelStopRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость упора колеса", .tooltip = "Доля нормальной скорости точки колеса, с которой тело отскакивает от упора подвески", .format = "%.2f"})
    CONFIG_FIELD(float, pairRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость удара машин", .tooltip = "Доля скорости сближения точек контакта, с которой две машины отскакивают друг от друга", .format = "%.2f"})
    CONFIG_FIELD(float, pairSeparationSpeed, 0.3f, {.min = 0.0, .max = 5.0, .label = "Расхождение машин, м/с", .tooltip = "Наименьшая скорость расхождения точек контакта двух машин после удара: ниже неё пара не расцепляется", .format = "%.2f"})
    CONFIG_FIELD(float, pairFriction, 0.2f, {.min = 0.0, .max = 2.0, .label = "Трение удара машин", .tooltip = "Коэффициент трения между двумя машинами в ударе: доля импульса по нормали, которой гасится скольжение точек контакта", .format = "%.2f"})
    CONFIG_FIELD(float, pairPushMaxSpeed, 9.0f, {.min = 0.5, .max = 100.0, .label = "Скорость выталкивания из машины, м/с", .tooltip = "Наибольший сдвиг машины из перекрытия с другой машиной за под-шаг - эта скорость на время кадра: без предела верхняя машина прыгает на метры", .format = "%.1f"})
    CONFIG_FIELD(float, pairCentreMinUpZ, 0.7f, {.min = 0.0, .max = 1.0, .label = "Стоит на колёсах: ось up", .tooltip = "Точка удара двух машин - центр касаний грани, если у обеих ось up кузова выше этого значения; у опрокинутой машины точку выбирает сам контакт", .format = "%.2f"})
    CONFIG_FIELD(float, pairCentreMaxNormalZ, 0.5f, {.min = 0.0, .max = 1.0, .label = "Грань почти вертикальна: |n.z|", .tooltip = "Центр касаний берётся у грани, нормаль которой по модулю ниже этого значения по вертикали; у наклонной плоскости оболочки точку выбирает сам контакт", .format = "%.2f"})
    CONFIG_FIELD(float, pairSidePushMinNormal, 0.1f, {.min = 0.0, .max = 1.0, .label = "Боковая часть нормали для ухода вбок", .tooltip = "Наименьшая длина части нормали контакта, касательной к опоре, при которой нижняя машина стопки уходит вбок; ниже - машины лежат друг на друге ровно", .format = "%.2f"})
};

inline PhysicsSettings gPhysicsSettings;
