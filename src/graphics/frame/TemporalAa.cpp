#include "graphics/frame/TemporalAa.h"

#include "core/Log.h"
#include "graphics/rhi/FrameCounters.h"
#include "graphics/rhi/Programs.h"
#include "graphics/scene3d/MotionTracker.h"
#include "math/Matrix.h"

#include <cmath>

namespace {

constexpr float kRadiansPerDegree = 3.14159265f / 180.0f;
// Основания последовательности Холтона сдвига по x и y
constexpr uint32 kHaltonBaseX = 2;
constexpr uint32 kHaltonBaseY = 3;

// Число Холтона с основанием base, index от 1
float Halton(uint32 index, uint32 base) {
    float result   = 0.0f;
    float fraction = 1.0f;
    while (index > 0) {
        fraction /= static_cast<float>(base);
        result += fraction * static_cast<float>(index % base);
        index /= base;
    }
    return result;
}

// Глаз и направление взгляда камеры (строки 0..2 вида - поворот, 3 - перенос): точка
// вида 0 и ось z вида в мире
struct Eye {
    Vector3 mPos;
    Vector3 mForward;
};

Eye EyeOf(const RenderMatrix& view) {
    const Matrix inverse = Matrix({view._11, view._12, view._13}, {view._21, view._22, view._23}, {view._31, view._32, view._33}, {view._41, view._42, view._43}).GetInverse();
    return {inverse.pos, inverse.up};
}

} // namespace

bool TemporalAa::Init(rhi::Device* device) {
    mDevice         = device;
    mProgram        = mDevice->CreateProgram(rhi::ProgramId::FrameTaa);
    mSharpenProgram = mDevice->CreateProgram(rhi::ProgramId::FrameTaaSharpen);
    rhi::BufferDesc buffer;
    buffer.mUsage = rhi::BufferUsage::Dynamic;
    buffer.mBind  = rhi::BufferBind::Constant;
    buffer.mSize  = sizeof(rhi::TaaConstants);
    mConstants    = mDevice->CreateBuffer(buffer, nullptr);
    if (!mProgram.IsValid() || !mSharpenProgram.IsValid() || !mConstants.IsValid()) {
        Shutdown();
        return false;
    }
    rhi::PipelineDesc desc;
    desc.mProgram    = mProgram;
    mPipeline        = mDevice->CreatePipeline(desc);
    desc.mProgram    = mSharpenProgram;
    mSharpenPipeline = mDevice->CreatePipeline(desc);
    if (!mPipeline.IsValid() || !mSharpenPipeline.IsValid()) {
        Shutdown();
        return false;
    }
    return true;
}

void TemporalAa::Shutdown() {
    ReleaseTargets();
    mProgram         = {};
    mSharpenProgram  = {};
    mPipeline        = {};
    mSharpenPipeline = {};
    mConstants       = {};
    mDevice          = nullptr;
}

bool TemporalAa::PrepareTargets(uint32 width, uint32 height) {
    if (!mDevice || !mPipeline.IsValid() || width == 0 || height == 0) {
        return false;
    }
    if (mMotionTarget.IsValid() && mWidth == width && mHeight == height) {
        return true;
    }
    ReleaseTargets();
    rhi::TextureDesc desc;
    desc.mWidth  = width;
    desc.mHeight = height;
    desc.mFormat = rhi::Format::RGBA16F;
    desc.mFlags  = rhi::kTextureSampled | rhi::kTextureRenderTarget;
    mMotion      = mDevice->CreateTexture(desc);
    rhi::RenderTargetDesc target;
    target.mColor[0] = mMotion;
    mMotionTarget    = mMotion.IsValid() ? mDevice->CreateRenderTarget(target) : rhi::RenderTarget {};
    bool ok          = mMotionTarget.IsValid();
    for (uint32 i = 0; ok && i < kHistoryCount; ++i) {
        mHistory[i]       = mDevice->CreateTexture(desc);
        target.mColor[0]  = mHistory[i];
        mHistoryTarget[i] = mHistory[i].IsValid() ? mDevice->CreateRenderTarget(target) : rhi::RenderTarget {};
        ok                = mHistoryTarget[i].IsValid();
    }
    if (!ok) {
        DebugLog("TAA: motion and history targets %ux%u were not created", width, height);
        DestroyTargets();
        return false;
    }
    mWidth  = width;
    mHeight = height;
    return true;
}

void TemporalAa::DestroyTargets() {
    if (mDevice) {
        for (rhi::RenderTarget* target : {&mMotionTarget, &mHistoryTarget[0], &mHistoryTarget[1]}) {
            if (target->IsValid()) {
                mDevice->DestroyRenderTarget(*target);
            }
            *target = {};
        }
        for (rhi::Texture* texture : {&mMotion, &mHistory[0], &mHistory[1]}) {
            if (texture->IsValid()) {
                mDevice->DestroyTexture(*texture);
            }
            *texture = {};
        }
    }
    mWidth          = 0;
    mHeight         = 0;
    mHistoryWritten = false;
}

void TemporalAa::ReleaseTargets() {
    DestroyTargets();
}

float TemporalAa::GetJitterX() const {
    return Halton(mFrame % kJitterPhases + 1, kHaltonBaseX) - 0.5f;
}

float TemporalAa::GetJitterY() const {
    return Halton(mFrame % kJitterPhases + 1, kHaltonBaseY) - 0.5f;
}

bool TemporalAa::HistoryValid(const scene3d::MotionTracker& tracker) {
    const char* reason = nullptr;
    if (!mHistoryWritten) {
        reason = "no history";
    } else if (mResolvedFrame + 1 != mFrame) {
        reason = "a frame without the 3D scene";
    } else if ((tracker.MainCamera(1, false) != nullptr) != (tracker.MainCamera(1, true) != nullptr)) {
        reason = "the cab view toggled";
    } else {
        const scene3d::MotionCamera* const now    = tracker.MainCamera(0, false);
        const scene3d::MotionCamera* const before = tracker.MainCamera(0, true);
        if (!now || !before) {
            reason = "no main view";
        } else if (!scene3d::SameProjection(now->mProjection, before->mProjection)) {
            reason = "the projection changed";
        } else {
            const Eye eye       = EyeOf(now->mView);
            const Eye eyeBefore = EyeOf(before->mView);
            const Vector3 step  = eye.mPos - eyeBefore.mPos;
            const float length  = std::sqrt(eye.mForward.Dot(eye.mForward) * eyeBefore.mForward.Dot(eyeBefore.mForward));
            const float turn    = length > 0.0f ? eye.mForward.Dot(eyeBefore.mForward) / length : 1.0f;
            if (step.Dot(step) > kMaxEyeStep * kMaxEyeStep) {
                reason = "the eye moved";
            } else if (turn < std::cos(kMaxEyeTurnDegrees * kRadiansPerDegree)) {
                reason = "the eye turned";
            }
        }
    }
    if (reason) {
        DebugLog("TAA: history reset at frame %u: %s", mFrame, reason);
    }
    return reason == nullptr;
}

bool TemporalAa::Resolve(rhi::Texture source, rhi::RenderTarget target, const scene3d::MotionTracker& tracker, float sharpen, rhi::Sampler linear, rhi::Sampler point) {
    if (!mMotionTarget.IsValid()) {
        return false;
    }
    const bool valid                   = HistoryValid(tracker);
    rhi::TaaConstants* const constants = static_cast<rhi::TaaConstants*>(mDevice->MapBuffer(mConstants, 0, sizeof(rhi::TaaConstants), rhi::MapMode::Discard));
    if (!constants) {
        return false;
    }
    constants->size[0]   = static_cast<float>(mWidth);
    constants->size[1]   = static_cast<float>(mHeight);
    constants->size[2]   = 1.0f / static_cast<float>(mWidth);
    constants->size[3]   = 1.0f / static_cast<float>(mHeight);
    constants->params[0] = valid ? 1.0f : 0.0f;
    constants->params[1] = kCurrentWeightStill;
    constants->params[2] = kCurrentWeightMoving;
    constants->params[3] = sharpen;
    mDevice->UnmapBuffer(mConstants);

    const uint32 next = mCurrent ^ 1u;
    const rhi::Texture none[3] {};
    rhi::Viewport viewport;
    viewport.mWidth  = static_cast<float>(mWidth);
    viewport.mHeight = static_cast<float>(mHeight);
    rhi::PassActions actions;
    actions.mColorLoad = rhi::LoadAction::DontCare;

    mDevice->SetTextures(0, 3, none);
    mDevice->BeginPass(mHistoryTarget[next], actions);
    mDevice->SetViewport(viewport);
    mDevice->SetPipeline(mPipeline);
    mDevice->SetConstantBuffer(rhi::kStagePixel, 0, mConstants, 0, 0);
    const rhi::Texture textures[3] = {source, mHistory[mCurrent], mMotion};
    const rhi::Sampler samplers[3] = {point, linear, point};
    mDevice->SetTextures(0, 3, textures);
    mDevice->SetSamplers(0, 3, samplers);
    ++rhi::gFrameCounters.mDraws2D;
    mDevice->Draw(3, 0);
    mDevice->SetTextures(0, 3, none);
    mDevice->EndPass();

    mDevice->BeginPass(target, actions);
    mDevice->SetViewport(viewport);
    mDevice->SetPipeline(mSharpenPipeline);
    mDevice->SetConstantBuffer(rhi::kStagePixel, 0, mConstants, 0, 0);
    mDevice->SetTextures(0, 1, &mHistory[next]);
    mDevice->SetSamplers(0, 1, &point);
    ++rhi::gFrameCounters.mDraws2D;
    mDevice->Draw(3, 0);
    mDevice->SetTextures(0, 1, none);
    mDevice->EndPass();

    mCurrent        = next;
    mHistoryWritten = true;
    mResolvedFrame  = mFrame;
    return true;
}
