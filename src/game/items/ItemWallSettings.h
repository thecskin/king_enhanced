#pragma once
#include "core/config/Section.h"

// Удар машины о стену и землю, перевёрнутая машина: файл config/dev/itemwall.json
struct ItemWallSettings : config::Section<ItemWallSettings> {
    CONFIG_FIELD(float, keptPoseMaxSpeed, 30.0f, {.min = 0.0, .max = 300.0, .label = "Скорость сдвига позы, м/с", .tooltip = "Сверх скорости самого тела: насколько поза последнего под-шага может уйти от начала шага у стены и у ската за кадр. Так тело не откатывается на прошлый кадр, но и не вылезает на откос", .format = "%.1f"})
};

inline ItemWallSettings gItemWallSettings;

// Пороги удара о стену и землю: исправления, не настройки
namespace ItemWallConst {
inline constexpr float overturnedUpZ      = 0.3f;
inline constexpr float overturnedFriction = 0.4f;
inline constexpr float flatGroundNormalZ  = 0.9f; // нормаль ровной земли: ниже - скат, поза кадра с него ограничена
} // namespace ItemWallConst
