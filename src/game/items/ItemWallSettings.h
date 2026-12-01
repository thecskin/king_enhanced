#pragma once
#include "core/config/Section.h"

// Удар машины о стену и землю, перевёрнутая машина: файл config/dev/itemwall.json
struct ItemWallSettings : config::Section<ItemWallSettings> {
    CONFIG_FIELD(float, overturnedUpZ, 0.3f, {.min = 0.0, .max = 1.0, .label = "Ось up перевёрнутой", .tooltip = "Ось up кузова ниже этого значения - машина на боку или на крыше", .format = "%.2f"})
    CONFIG_FIELD(float, overturnedFriction, 0.4f, {.min = 0.0, .max = 4.0, .label = "Трение перевёрнутой", .tooltip = "Доля нормального импульса, которую гладкий удар о стену снимает со скорости вдоль стены у перевёрнутой машины", .format = "%.2f"})
    CONFIG_FIELD(float, keptPoseMaxSpeed, 30.0f, {.min = 0.0, .max = 300.0, .label = "Скорость сдвига позы, м/с", .tooltip = "Насколько поза последнего под-шага может уйти от начала шага у стены, а у машины на колёсах - и у земли: эта скорость на время кадра. Так тело не откатывается на прошлый кадр", .format = "%.1f"})
    CONFIG_FIELD(float, frontalNormalCos, 0.95f, {.min = 0.5, .max = 1.0, .label = "Лобовой удар: косинус наименьший", .tooltip = "Наименьший косинус между нормалью стены и продольной осью машины, при котором удар лобовой или кормовой; ниже - косой, плечо не сокращается", .format = "%.2f"})
    CONFIG_FIELD(float, frontalFullCos, 0.985f, {.min = 0.5, .max = 1.0, .label = "Лобовой удар: косинус полный", .tooltip = "Косинус, выше которого плечо лобового удара сокращается полностью; между наименьшим и этим плечо возвращается плавно", .format = "%.2f"})
    CONFIG_FIELD(float, frontalWallProbeReach, 0.3f, {.min = 0.05, .max = 2.0, .label = "Проба ширины стены, м", .tooltip = "В обе стороны от плоскости стены на столько метров ищется стена у второго угла передка: найдена - стена во всю ширину, удар лобовой; не найдена - столб или торец стены", .format = "%.2f"})
    CONFIG_FIELD(float, frontalArmShare, 0.0f, {.min = 0.0, .max = 1.0, .label = "Боковое плечо лобового удара", .tooltip = "Доля бокового плеча от оси машины до угла передка в лобовом ударе о стену, которая остаётся: 0 - удар на оси, 1 - в самом углу, как в оригинале", .format = "%.2f"})
};

inline ItemWallSettings gItemWallSettings;
