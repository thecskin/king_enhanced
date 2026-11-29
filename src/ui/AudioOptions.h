#pragma once
#include "ui/DisplayOptions.h"

// Вкладка "Звук" окна настроек: значения - копия gAudioSettings, пока окно открыто
struct AudioLabels {
    const char* mTab;
    const char* mSoftPan;
    const char* mSoftPanTip;
    const char* mDoppler;
    const char* mDopplerTip;
    const char* mSirenPerCar;
    const char* mSirenPerCarTip;
    const char* mReverb;
    const char* mReverbTip;
    const char* mSirenFade;
    const char* mSirenFadeTip;
    const char* mHornTail;
    const char* mHornTailTip;
    const char* mAmbience;
    const char* mAmbienceTip;
    const char* mOriginalValue;
};

extern const AudioLabels kAudioLabelsRussian;
extern const AudioLabels kAudioLabelsEnglish;

// Подписи на языке подписей окна display
const AudioLabels& GetAudioLabels(const DisplayLabels& display);

struct AudioValues {
    bool softPan     = true;
    bool doppler     = false;
    bool sirenPerCar = true;
    bool reverb      = true;
    double sirenFade = 1.0;
    double hornTail  = 1.2;
    double ambience  = 0.5;
};

AudioValues ReadAudioValues();
void ApplyAudioValues(const AudioValues& values);

// Колонка шириной width от текущей позиции курсора; text рисует подпись; true - значение изменено
bool DrawAudioOptions(const AudioLabels& labels, AudioValues& values, float width, void (*text)(const char*));
