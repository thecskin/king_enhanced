#pragma once
#include "core/config/Section.h"

// Доработка BMW M5 игрока (параметр bmwTuning группы car): файл config/dev/cartuning.json.
// В оригинале сцепление шин BMW на асфальте выше, чем у остальных лёгких машин (1.5 и 0.3 против
// 1.1 и 0.1), и прижим скоростью полный
struct CarTuningSettings : config::Section<CarTuningSettings> {
    CONFIG_FIELD(double, gripScale, 1.1, {.min = 0.1, .max = 3.0, .label = "Сцепление: масштаб", .tooltip = "Множитель сцепления шин доработанного BMW на асфальте. В оригинале 1.5"})
    CONFIG_FIELD(double, gripOffset, 0.1, {.min = 0.0, .max = 1.0, .label = "Сцепление: добавка", .tooltip = "Добавка к сцеплению шин доработанного BMW на асфальте. В оригинале 0.3"})
    CONFIG_FIELD(double, aeroShare, 0.5, {.min = 0.0, .max = 1.0, .label = "Прижим скоростью: доля", .tooltip = "Доля прижимной силы от скорости, которую получает доработанный BMW. 1 - как в оригинале"})
};

inline CarTuningSettings gCarTuningSettings;
