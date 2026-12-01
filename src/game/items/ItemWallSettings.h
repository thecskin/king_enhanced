#pragma once
#include "core/config/Section.h"

// Удар машины о стену и землю, перевёрнутая машина: файл config/dev/itemwall.json
struct ItemWallSettings : config::Section<ItemWallSettings> {
    CONFIG_FIELD(float, overturnedUpZ, 0.3f, {.min = 0.0, .max = 1.0, .label = "Ось up перевёрнутой", .tooltip = "Ось up кузова ниже этого значения - машина на боку или на крыше", .format = "%.2f"})
    CONFIG_FIELD(float, overturnedFriction, 0.4f, {.min = 0.0, .max = 4.0, .label = "Трение перевёрнутой", .tooltip = "Доля нормального импульса, которую гладкий удар о стену снимает со скорости вдоль стены у перевёрнутой машины", .format = "%.2f"})
    CONFIG_FIELD(float, keptPoseMaxSpeed, 30.0f, {.min = 0.0, .max = 300.0, .label = "Скорость сдвига позы, м/с", .tooltip = "Насколько поза последнего под-шага может уйти от начала шага у стены, а у машины на колёсах - и у земли: эта скорость на время кадра. Так тело не откатывается на прошлый кадр", .format = "%.1f"})
};

inline ItemWallSettings gItemWallSettings;
