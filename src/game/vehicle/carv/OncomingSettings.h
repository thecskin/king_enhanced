#pragma once
#include "core/config/Section.h"

// Встречные машины для сканера полос трафика: файл config/dev/oncoming.json
struct OncomingSettings : config::Section<OncomingSettings> {
    CONFIG_FIELD(float, courseCos, 0.5f, {.min = 0.0, .max = 1.0, .label = "Косинус курса", .tooltip = "Встречная - курс против своей касательной с косинусом меньше минус этого значения (0.5 - больше 60 градусов)", .format = "%.2f"})
    CONFIG_FIELD(float, obstacleDist, 40.0f, {.min = 0.0, .max = 200.0, .label = "Дальность помехи, м", .tooltip = "Дальше этого расстояния встречная машина не препятствие для полосы", .format = "%.0f"})
    CONFIG_FIELD(float, slotOverlap, 0.5f, {.min = 0.0, .max = 1.0, .label = "Перекрытие слота", .tooltip = "Встречная закрывает слот полосы (полполосы), только если перекрывает его больше чем на эту долю", .format = "%.2f"})
    CONFIG_FIELD(float, minSpeed, 1.0f, {.min = 0.0, .max = 10.0, .label = "Встречная скорость, м/с", .tooltip = "Едущая навстречу быстрее этого; стоящая машина колеблется около нуля, ей курс не важен", .format = "%.2f"})
};

inline OncomingSettings gOncomingSettings;
