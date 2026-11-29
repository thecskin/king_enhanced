#pragma once
#include "graphics/rhi/Device.h"

namespace scene3d {
class MotionTracker;
}

// Сглаживание по кадрам (graphics.quality.antialiasing = taa). Проекция видов Main и
// Cab сдвигается каждый кадр на долю пикселя (Холтон 2, 3, kJitterPhases фаз), отрисовки
// пишут вектор движения в цель движения. FrameTaa берёт историю в точке, откуда пришла
// точка этого кадра, зажимает её в коробку цвета соседей и смешивает с этим кадром в
// новую историю (RGBA16F, две цели попеременно); FrameTaaSharpen выводит её в кадр
// с повышением резкости. История не годится после кадра без трёхмерной сцены, при
// переставленной или повёрнутой камере, смене проекции, виде из кабины и размере цели
class TemporalAa {
public:
    // Фаз сдвига проекции
    static constexpr uint32 kJitterPhases = 8;
    // Доля этого кадра в новой истории: без движения и при kTaaFastMotion (шейдер) пикселях за кадр
    static constexpr float kCurrentWeightStill  = 0.1f;
    static constexpr float kCurrentWeightMoving = 0.25f;
    // Глаз переставлен дальше, м, или повёрнут больше kMaxEyeTurnDegrees: история не годится
    static constexpr float kMaxEyeStep        = 4.0f;
    static constexpr float kMaxEyeTurnDegrees = 30.0f;

    bool Init(rhi::Device* device);
    void Shutdown();
    // Цели размера сцены: цель движения и истории; false - формат RGBA16F не годится для цели
    bool PrepareTargets(uint32 width, uint32 height);
    void ReleaseTargets();
    rhi::Texture GetMotionTexture() const { return mMotion; }
    // Цель движения без других вложений: её очистка в начале кадра
    rhi::RenderTarget GetMotionTarget() const { return mMotionTarget; }
    // Сдвиг проекции этого кадра в пикселях цели
    float GetJitterX() const;
    float GetJitterY() const;
    // Новая история из сцены source (размера целей) и вывод в target; камеры видов -
    // из tracker. Проход по цели должен быть закрыт, после вызова закрыт
    bool Resolve(rhi::Texture source, rhi::RenderTarget target, const scene3d::MotionTracker& tracker, float sharpen, rhi::Sampler linear, rhi::Sampler point);
    // Кадр выведен
    void EndFrame() { ++mFrame; }

private:
    // История прошлого кадра годится для этого; иначе причина в журнал
    bool HistoryValid(const scene3d::MotionTracker& tracker);
    void DestroyTargets();

    rhi::Device* mDevice {};
    rhi::Program mProgram;
    rhi::Program mSharpenProgram;
    rhi::Pipeline mPipeline;
    rhi::Pipeline mSharpenPipeline;
    rhi::Buffer mConstants;
    rhi::Texture mMotion;
    rhi::RenderTarget mMotionTarget;
    // Прошлая история читается, новая пишется: две цели попеременно
    static constexpr uint32 kHistoryCount = 2;
    rhi::Texture mHistory[kHistoryCount];
    rhi::RenderTarget mHistoryTarget[kHistoryCount];
    uint32 mWidth {};
    uint32 mHeight {};
    // История последнего вывода; номер кадра вывода
    uint32 mCurrent {};
    bool mHistoryWritten {};
    uint32 mFrame {};
    uint32 mResolvedFrame {};
};
