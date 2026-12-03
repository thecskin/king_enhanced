#pragma once
#include "core/config/Section.h"

// Удар машины о стену и землю, перевёрнутая машина: файл config/dev/itemwall.json
struct ItemWallSettings : config::Section<ItemWallSettings> {
    CONFIG_FIELD(float, frontalArmShare, 0.0f, {.min = 0.0, .max = 1.0, .label = "Боковое плечо лобового удара", .tooltip = "Доля бокового плеча от оси машины до угла передка в лобовом ударе о стену, которая остаётся: 0 - удар на оси, 1 - в самом углу, как в оригинале", .format = "%.2f"})
};

inline ItemWallSettings gItemWallSettings;

// Пороги удара о стену и землю: исправления, не настройки
namespace ItemWallConst {
inline constexpr float overturnedUpZ         = 0.3f;
inline constexpr float overturnedFriction    = 0.4f;
inline constexpr float frontalNormalCos      = 0.95f;
inline constexpr float frontalFullCos        = 0.985f;
inline constexpr float frontalWallProbeReach = 0.3f;
inline constexpr float overturnedSweepLift   = 0.03f;
inline constexpr float convergedStepShare    = 0.005f; // остаток кадра, меньше которого шаг считается доведённым
inline constexpr float flatGroundNormalZ     = 0.9f;   // нормаль ровной земли: ниже - стена или скат
} // namespace ItemWallConst
