# Настройки

У игры три места с настройками:

| Где | Что там | Кто меняет |
## Два вида настроек

- **Выбор игрока** (`config::Scope::User`) - то, что меняет игрок: вывод, улучшенная графика, уровни теней и отражений, SSR, камера, экранное управление, порт сети. Один файл `config/settings.json`, его пишут окно выбора при старте, окно настроек графики и отладочная панель.
- **Параметры разработчика** (`config::Scope::Dev`, по умолчанию) - то, что подбирается при разработке в отладочной панели: огни машин, погода, пыль, тонкие параметры теней и отражений, отложенное освещение, отладочные ключи рендера, частота рассылки сети. По файлу на подсистему, `config/dev/<раздел>.json`; файлы можно положить в поставку, игрок их обычно не трогает.

Вид задаётся на всю структуру настроек: параметр шаблона `config::Section<T, config::Scope::User>`. Подсистема, у которой есть и то и другое, держит две структуры: `ShadowUserSettings` и `ShadowSettings`, `ReflectionUserSettings` и `ReflectionSettings`, `NetSettings` и `NetDevSettings`.

Каталог `config` лежит рядом с `truck.ini`, в рабочем каталоге игры; на Android и iOS - в каталоге данных. Корень каждого файла - объект его корневой структуры.

### config/settings.json

Корень - `UserSettings` (`core/UserSettings.h`), группы - вложенные структуры:

| Группа | Структура | Поля | Ключи |
|---|---|---|---|
| `graphics.display` | `DisplaySettings` (`core/DisplaySettings.h`) | монитор, размер кадра, окно, vsync, предел кадров, игра без фокуса, ролики на весь кадр, окно выбора при старте, бэкенд, без LOD | [graphics.md](graphics.md#вывод) |
| `graphics.quality` | `GraphicsQualitySettings` (`core/UserSettings.h`) | `lighting` - улучшенная графика (deferred), `cleanTextureEdges` - чистые края полупрозрачных текстур, `antialiasing` - сглаживание, `taaSharpen` - резкость TAA, `msaaSamples` - число выборок MSAA | [graphics.md](graphics.md#вывод) |
| `graphics.shadows` | `ShadowUserSettings` (`graphics/frame/ShadowUserSettings.h`) | `enabled`, `quality` | [shadows.md](shadows.md#ключи) |
| `graphics.reflections` | `ReflectionUserSettings` (`graphics/frame/ReflectionUserSettings.h`) | `enabled`, `quality`, `ssr`, `paint` | [reflections.md](reflections.md#ключи) |
| `camera` | `CameraSettings` (`game/tasks/viewer/CameraSettings.h`) | внешняя камера, угол обзора из кабины, глаз в высокой кабине | [game-core.md](game-core.md#камера-и-ввод-игрока) |
| `traffic` | `TrafficSettings` (`game/vehicle/TrafficSettings.h`) | переход трафика в подробный режим | [game-core.md](game-core.md#камера-и-ввод-игрока) |
| `controls` | `ControlsSettings` (`input/ControlsSettings.h`) | экранное управление | [platform.md](platform.md#джойстик-руль-геймпад-сенсорное-управление) |
| `net` | `NetSettings` (`net/NetSettings.h`) | `port` | [state-and-network.md](state-and-network.md#сетевая-игра) |

Код обращается к группам через ссылки на них: `gDisplaySettings`, `gGraphicsQuality`, `gShadowUserSettings`, `gReflectionUserSettings`, `gCameraSettings`, `gControlsSettings`, `gNetSettings` (`core/UserSettings.cpp`).

### config/dev

| Файл | Структура | Ключи |
|---|---|---|
| `truck.ini` | ключи оригинальной игры | меню оригинала ([platform.md](platform.md#настройки)) |
| `config/settings.json` | настройки игрока: вывод, графика, камера, управление, сеть | окно выбора при старте, окно настроек графики, отладочная панель |
| `config/dev/*.json` | параметры, которые подбираются при разработке: тени, отражения, фары, погода, эффекты | отладочная панель или текстовый редактор |
| `dev/render.json` | `RenderSettings` (`graphics/RenderSettings.h`) | [graphics.md](graphics.md#устройство-и-отладка), [deferred.md](deferred.md#ключи) |
| `dev/shadows.json` | `ShadowSettings` (`graphics/frame/ShadowSettings.h`) | [shadows.md](shadows.md#ключи) |
| `dev/reflections.json` | `ReflectionSettings` (`graphics/frame/ReflectionSettings.h`) | [reflections.md](reflections.md#ключи) |
| `dev/net.json` | `NetDevSettings` (`net/NetDevSettings.h`) | [state-and-network.md](state-and-network.md#сетевая-игра) |
| `dev/headlights.json` | `HeadlightSettings` (`graphics/frame/HeadlightSettings.h`) | [deferred.md](deferred.md#файл-headlightsjson-и-debug-ui) |
| `dev/weather.json` | `WeatherSettings` (`game/weather/WeatherSettings.h`) | ниже |
| `dev/dust.json` | `DustSettings` (`game/effects/DustSettings.h`) | ниже |
| `dev/cabview.json` | `CabViewSettings` (`game/tasks/viewer/CabViewSettings.h`) | [game-core.md](game-core.md#камера-и-ввод-игрока) |
| `dev/cartuning.json` | `CarTuningSettings` (`game/vehicle/CarTuningSettings.h`) | [objects.md](objects.md#колёса-и-сцепление-машины-игрока) |

Каталог `config` лежит рядом с `truck.ini`, на Android и iOS - в каталоге данных. Файлов может не быть: тогда действуют умолчания.

## Как файл связан с кодом

Каждый файл - это одна структура C++: ключ JSON - имя поля, вложенный объект - вложенная структура. Умолчания, пределы и описание каждой настройки заданы у поля в коде.

```cpp
// game/effects/DustSettings.h, файл config/dev/dust.json
struct DustSettings : config::Section<DustSettings> {
    CONFIG_FIELD(float, startHeight, 1.0f, {.min = 0.05, .max = 20.0, .label = "Высота при рождении, м"})
};

inline DustSettings gDustSettings;
```

```json
{"startHeight": 1.5}
```

Код игры читает поле напрямую: `gDustSettings.startHeight`.

В файле лежат только значения, отличные от умолчаний. Поэтому новое умолчание в коде получают все, кто эту настройку не менял, а у свежей установки файлов `dev` нет.

### settings.json

Корень - `UserSettings` (`core/UserSettings.h`): каждое его поле - группа настроек.

```json
{
    "graphics": {
        "display": {"frameSize": "custom", "width": 1920, "height": 1080},
        "shadows": {"quality": "ultra"}
    },
    "camera": {"cabZoom": false}
}
```

### dev

По файлу на подсистему. Имена файлов и структуры перечислены в `core/Settings.cpp` (`RegisterSections`).

## Как добавить настройку

В существующую структуру - одно поле `CONFIG_FIELD`, больше ничего: загрузка, запись и проверка пределов его подхватят. Поле в отладочной панели рисует `DrawUi()` структуры или `DrawField()`, если панель собрана вручную.

Новая структура:

- **Настройка игрока:** структура наследует `config::Section<T, config::Scope::User>` и становится полем `UserSettings`; ссылка на неё (`gCameraSettings` и подобные) - в `core/UserSettings.cpp`.
- **Параметр разработчика:** структура наследует `config::Section<T>` и регистрируется в `core/Settings.cpp` (`Registry::AddDev`), имя файла задаётся там же.

Если у подсистемы есть и то и другое, структур две: `ShadowUserSettings` и `ShadowSettings`.

Что учесть:

- На строке одно поле: порядок в файле и панели - порядок строк. Умолчание с запятыми берётся в скобки.
- Переименование поля - это смена ключа: сохранённое значение потеряется.
- Значения, которые зависят друг от друга, правит `Sanitize()` структуры.
- Новый тип поля - специализация `config::Traits` (`core/config/Traits.h`).

## Ошибки в файле

- Значение неверного типа или вне пределов заменяется умолчанием, строка об этом - в `king_debug.log`.
- Файл, который не разобрался, переименовывается в `<файл>.bad`, действуют умолчания.
- Незнакомые ключи при записи сохраняются, комментарии теряются.
