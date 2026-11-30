#pragma once
#include "core/config/Section.h"

// Удары и поведение тел машин, параметры разработчика: файл config/dev/physics.json
struct PhysicsSettings : config::Section<PhysicsSettings> {
    CONFIG_FIELD(float, wheelStopRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость упора колеса", .tooltip = "Доля нормальной скорости точки колеса, с которой тело отскакивает от упора подвески", .format = "%.2f"})
    CONFIG_FIELD(float, pairRestitution, 0.1f, {.min = 0.0, .max = 1.0, .label = "Упругость удара машин", .tooltip = "Доля скорости сближения точек контакта, с которой две машины отскакивают друг от друга", .format = "%.2f"})
    CONFIG_FIELD(float, pairFriction, 0.2f, {.min = 0.0, .max = 2.0, .label = "Трение удара машин", .tooltip = "Коэффициент трения между двумя машинами в ударе: доля импульса по нормали, которой гасится скольжение точек контакта", .format = "%.2f"})
    CONFIG_FIELD(float, pairPushMaxSpeed, 9.0f, {.min = 0.5, .max = 100.0, .label = "Скорость выталкивания из машины, м/с", .tooltip = "Наибольший сдвиг машины из перекрытия с другой машиной за под-шаг - эта скорость на время кадра: без предела верхняя машина прыгает на метры", .format = "%.1f"})
};

inline PhysicsSettings gPhysicsSettings;

// Пороги ударов машин: исправления, не настройки
namespace PhysicsConst {
inline constexpr float pairSeparationSpeed   = 0.3f;
inline constexpr float pairSidePushMinNormal = 0.1f;
inline constexpr float pairCentreMinUpZ      = 0.7f;
inline constexpr float pairCentreMaxNormalZ  = 0.5f;
inline constexpr float pairSideFullCos       = 0.45f; // |n.front| ниже: удар бортом, плечо поперёк нормали ноль
inline constexpr float pairSideKeepCos       = 0.55f; // |n.front| выше: удар спереди или сзади, плечо целиком
} // namespace PhysicsConst
