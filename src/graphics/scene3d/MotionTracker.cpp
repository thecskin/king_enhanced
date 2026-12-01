#include "graphics/scene3d/MotionTracker.h"

#include <algorithm>
#include <cmath>
#include <cstring>

namespace scene3d {

namespace {

bool SameMatrix(const RenderMatrix& a, const RenderMatrix& b) {
    return memcmp(&a, &b, sizeof(a)) == 0;
}

float TranslationDistance2(const RenderMatrix& a, const RenderMatrix& b) {
    const float dx = a._41 - b._41;
    const float dy = a._42 - b._42;
    const float dz = a._43 - b._43;
    return dx * dx + dy * dy + dz * dz;
}

// Относительное расхождение элементов одной проекции, собранной заново
constexpr float kProjectionTolerance = 0.0001f;

} // namespace

bool SameProjection(const RenderMatrix& a, const RenderMatrix& b) {
    const float* const l = &a._11;
    const float* const r = &b._11;
    for (uint32 i = 0; i < 16; ++i) {
        if (std::fabs(l[i] - r[i]) > kProjectionTolerance * std::max(1.0f, std::fabs(l[i]))) {
            return false;
        }
    }
    return true;
}

RenderMatrix MultiplyMatrix(const RenderMatrix& a, const RenderMatrix& b) {
    const float* const l = &a._11;
    const float* const r = &b._11;
    RenderMatrix out;
    float* const o = &out._11;
    for (uint32 row = 0; row < 4; ++row) {
        for (uint32 col = 0; col < 4; ++col) {
            o[row * 4 + col] = l[row * 4] * r[col] + l[row * 4 + 1] * r[4 + col] + l[row * 4 + 2] * r[8 + col] + l[row * 4 + 3] * r[12 + col];
        }
    }
    return out;
}

void MotionTracker::EndFrame(bool keep) {
    mRanges.clear();
    mOrdinals.clear();
    if (keep) {
        mPrevious.swap(mCurrent);
        std::sort(mPrevious.begin(), mPrevious.end(), [](const Record& a, const Record& b) { return a.mKey != b.mKey ? a.mKey < b.mKey : a.mOrder < b.mOrder; });
        for (uint32 i = 0; i < mPrevious.size(); ++i) {
            Range& range = mRanges[mPrevious[i].mKey];
            if (range.mCount == 0) {
                range.mFirst = i;
            }
            ++range.mCount;
        }
    } else {
        mPrevious.clear();
    }
    mCurrent.clear();
    for (uint8 view = 0; view < kViewCount; ++view) {
        mPreviousCameras[view].clear();
        if (keep) {
            mPreviousCameras[view].swap(mCameras[view]);
        }
        mCameras[view].clear();
    }
}

RenderMatrix MotionTracker::PreviousWorld(uint64 key, const RenderMatrix& world) {
    uint32& ordinal = mOrdinals[key];
    Record record;
    record.mKey   = key;
    record.mOrder = ordinal++;
    record.mWorld = world;
    mCurrent.push_back(record);
    const auto found = mRanges.find(key);
    if (found == mRanges.end()) {
        return world;
    }
    const Record* const first = mPrevious.data() + found->second.mFirst;
    const uint32 count        = found->second.mCount;
    if (record.mOrder < count && SameMatrix(first[record.mOrder].mWorld, world)) {
        return world;
    }
    const Record* nearest = nullptr;
    float best            = kMaxObjectStep * kMaxObjectStep;
    for (uint32 i = 0; i < count; ++i) {
        if (SameMatrix(first[i].mWorld, world)) {
            return world;
        }
        const float distance = TranslationDistance2(first[i].mWorld, world);
        if (distance <= best) {
            best    = distance;
            nearest = &first[i];
        }
    }
    return nearest ? nearest->mWorld : world;
}

uint32 MotionTracker::RecordCamera(uint8 view, const RenderMatrix& viewMatrix, const RenderMatrix& projection) {
    std::vector<MotionCamera>& cameras = mCameras[view];
    for (uint32 i = 0; i < cameras.size(); ++i) {
        if (SameMatrix(cameras[i].mView, viewMatrix) && SameMatrix(cameras[i].mProjection, projection)) {
            return i;
        }
    }
    MotionCamera camera;
    camera.mView       = viewMatrix;
    camera.mProjection = projection;
    cameras.push_back(camera);
    return static_cast<uint32>(cameras.size() - 1);
}

RenderMatrix MotionTracker::PreviousViewProj(uint8 view, const RenderMatrix& viewMatrix, const RenderMatrix& projection) const {
    const MotionCamera* nearest = nullptr;
    float best                  = 0.0f;
    for (const MotionCamera& camera : mPreviousCameras[view]) {
        if (!SameProjection(camera.mProjection, projection)) {
            continue;
        }
        const float distance = TranslationDistance2(camera.mView, viewMatrix);
        if (!nearest || distance < best) {
            best    = distance;
            nearest = &camera;
        }
    }
    return nearest ? MultiplyMatrix(nearest->mView, nearest->mProjection) : MultiplyMatrix(viewMatrix, projection);
}

const MotionCamera* MotionTracker::MainCamera(uint8 view, bool previous) const {
    const MotionCamera* main = nullptr;
    for (const MotionCamera& camera : previous ? mPreviousCameras[view] : mCameras[view]) {
        if (camera.mDraws != 0 && (!main || camera.mDraws > main->mDraws)) {
            main = &camera;
        }
    }
    return main;
}

} // namespace scene3d
