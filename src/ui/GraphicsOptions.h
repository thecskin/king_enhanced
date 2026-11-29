#pragma once

#include "core/DisplaySettings.h"
#include "core/IntTypes.h"
#include "ui/DisplayOptions.h"

// Строки вкладки "Графика" под выводом и качеством: общие у окна выбора при старте и окна
// настроек графики

struct GraphicsOptionLabels {
    const char* mCabFov;
    const char* mCabFovTip;
    const char* mOriginal;
    const char* mFpsLimit;
    const char* mFpsLimitTip;
    const char* mFpsLimitRefresh;
    const char* mFpsLimitOff;
    const char* mRunInBackground;
    const char* mRunInBackgroundTip;
    const char* mFitMovies;
    const char* mFitMoviesTip;
    const char* mCleanTextureEdges;
    const char* mCleanTextureEdgesTip;
    const char* mAntialiasing;
    const char* mAntialiasingTip;
    // Режимы по порядку DisplaySettings::Antialiasing
    const char* mAntialiasingModes[DisplaySettings::kAntialiasingModeCount];
    // Пункт msaa при улучшенной графике, где вместо него FXAA: в списке и коротко в
    // закрытом списке
    const char* mMsaaDeferred;
    const char* mMsaaDeferredShort;
    const char* mTaaSharpen;
    const char* mTaaSharpenTip;
    const char* mMsaaSamples;
    const char* mMsaaSamplesTip;
};

extern const GraphicsOptionLabels kGraphicsOptionLabelsRussian;
extern const GraphicsOptionLabels kGraphicsOptionLabelsEnglish;
// Подписи на языке подписей окна
const GraphicsOptionLabels& GraphicsOptionLabelsFor(const DisplayLabels& labels);

struct GraphicsOptionValues {
    // CameraSettings::cabFov
    int32 cabFov = 0;
    // DisplaySettings::fpsLimit
    int32 fpsLimit = -1;
    // DisplaySettings::runInBackground
    bool runInBackground = false;
    // DisplaySettings::fitMovies
    bool fitMovies = true;
    // GraphicsQualitySettings::cleanTextureEdges
    bool cleanTextureEdges = true;
    // GraphicsQualitySettings::antialiasing
    int32 antialiasing = 0;
    // GraphicsQualitySettings::taaSharpen
    float taaSharpen = 0.25f;
    // GraphicsQualitySettings::msaaSamples
    int32 msaaSamples = 4;
    // Наибольшее число выборок видеокарты: варианты больше него недоступны; 0 -
    // видеокарта ещё неизвестна (окно до запуска игры)
    int32 maxMsaaSamples = 0;
    // Выбрана улучшенная графика (deferred): пункт msaa подписан mMsaaDeferred
    bool deferredLighting = false;
};

// Колонка шириной width от текущей позиции курсора; text рисует подпись (в главном меню - с
// тенью); true - значение изменено
bool DrawGraphicsOptions(const GraphicsOptionLabels& labels, GraphicsOptionValues& values, float width, void (*text)(const char*));
// Ширина, которой хватает строкам при ширине ползунков sliderWidth
float GraphicsOptionsWidth(const GraphicsOptionLabels& labels, float sliderWidth);
