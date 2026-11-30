#pragma once
#include "audio/AudioSettings.h"
#include "core/DisplaySettings.h"
#include "core/config/Section.h"
#include "game/ai/CareerSettings.h"
#include "game/effects/EffectsUserSettings.h"
#include "game/core/SimulationSettings.h"
#include "game/tasks/viewer/CameraSettings.h"
#include "game/vehicle/CarUserSettings.h"
#include "game/vehicle/TrafficSettings.h"
#include "graphics/frame/ReflectionUserSettings.h"
#include "graphics/frame/ShadowUserSettings.h"
#include "input/ControlsSettings.h"
#include "net/NetSettings.h"

// Качество картинки: группа graphics.quality
struct GraphicsQualitySettings : config::Section<GraphicsQualitySettings, config::Scope::User> {
    // "Улучшенная графика" - отложенное освещение; действует со следующего запуска
    CONFIG_FIELD(DisplaySettings::Lighting, lighting, DisplaySettings::Lighting::Deferred, {.label = "Освещение", .names = DisplaySettings::kLightingNames})
    // Цвет под прозрачными текселями текстур 4444 - от соседних видимых, как у ключевых и 8888;
    // действует с загрузки текстуры
    CONFIG_FIELD(bool, cleanTextureEdges, true, {.label = "Чистые края полупрозрачных текстур"})
    // Сглаживание краёв трёхмерной сцены; действует со следующего кадра
    CONFIG_FIELD(DisplaySettings::Antialiasing, antialiasing, DisplaySettings::Antialiasing::Off, {.label = "Сглаживание", .names = DisplaySettings::kAntialiasingNames})
    // Сила повышения резкости после сглаживания по кадрам (taa): 0 - без него
    CONFIG_FIELD(float, taaSharpen, 0.25f, {.min = 0.0, .max = 1.0, .label = "Резкость TAA", .format = "%.2f"})
    // Выборок на пиксель при сглаживании msaa: 2, 4 или 8, не больше, чем умеет
    // видеокарта; действует со следующего кадра
    CONFIG_FIELD(int32, msaaSamples, 4, {.min = 2, .max = 8, .label = "Число выборок MSAA"})
    // Лампы, нарисованные на стенах и потолке тоннелей, светят при улучшенной графике
    CONFIG_FIELD(bool, tunnelLamps, true, {.label = "Лампы тоннелей", .tooltip = "Нарисованные лампы тоннелей освещают дорогу и машины"})
    // Кабина темнее мира за стеклом; false - свет кабины оригинала
    CONFIG_FIELD(bool, cabLight, true, {.label = "Свет кабины", .tooltip = "Кабина освещена слабее мира за стеклом. Выключено - кабина светится, как в оригинале"})
    // Подсветка приборов при включённых фарах; false - тёмные приборы оригинала
    CONFIG_FIELD(bool, dashBacklight, true, {.label = "Подсветка приборов", .tooltip = "При включённых фарах шкалы и стрелки приборов в кабине подсвечены тёплым светом. Выключено - приборы без подсветки, как в оригинале"})
    // Фары и лампы освещают запечённое (стены и потолки тоннелей) при улучшенной графике
    CONFIG_FIELD(bool, wallLight, true, {.label = "Свет ламп на стенах", .tooltip = "Фары, фонари и лампы тоннелей освещают стены и потолки тоннелей и другие блоки с запечённым светом. Выключено - они освещают только дорогу и машины"})
    // Солнце, луна, лампы мира и фары машин освещают кабину при улучшенной графике
    CONFIG_FIELD(bool, cabWorldLight, true, {.label = "Свет мира в кабине", .tooltip = "Солнце, луна, фонари и фары других машин освещают капот и кабину. Выключено - кабину освещает только её собственный свет"})
};

// Графика: группа graphics
struct GraphicsUserSettings : config::Section<GraphicsUserSettings, config::Scope::User> {
    CONFIG_FIELD(DisplaySettings, display, {}, {.label = "Вывод"})
    CONFIG_FIELD(GraphicsQualitySettings, quality, {}, {.label = "Качество"})
    CONFIG_FIELD(ShadowUserSettings, shadows, {}, {.label = "Тени"})
    CONFIG_FIELD(ReflectionUserSettings, reflections, {}, {.label = "Отражения"})
};

// Выбор игрока: корень файла config/settings.json. Пишут окно выбора при старте, окно
// настроек графики и отладочная панель
struct UserSettings : config::Section<UserSettings, config::Scope::User> {
    CONFIG_FIELD(GraphicsUserSettings, graphics, {}, {.label = "Графика"})
    CONFIG_FIELD(CameraSettings, camera, {}, {.label = "Камера"})
    CONFIG_FIELD(CarUserSettings, car, {}, {.label = "Машина игрока"})
    CONFIG_FIELD(TrafficSettings, traffic, {}, {.label = "Трафик"})
    CONFIG_FIELD(CareerSettings, career, {}, {.label = "Карьера"})
    CONFIG_FIELD(EffectsUserSettings, effects, {}, {.label = "Эффекты"})
    CONFIG_FIELD(SimulationSettings, simulation, {}, {.label = "Расчёт мира"})
    CONFIG_FIELD(AudioSettings, audio, {}, {.label = "Звук"})
    CONFIG_FIELD(ControlsSettings, controls, {}, {.label = "Управление"})
    CONFIG_FIELD(NetSettings, net, {}, {.label = "Сеть"})

    // Умолчания, у SSR - по уровню отражений
    UserSettings MakeBaseline() const;
};

extern UserSettings gUserSettings;
extern GraphicsQualitySettings& gGraphicsQuality;
