#include "game/core/DashBacklight.h"

#include "core/UserSettings.h"
#include "game/blocks/BlockContainer.h"
#include "game/blocks/BlockSpace.h"
#include "game/blocks/model/BlockModel6.h"
#include "game/blocks/model/ModelElement.h"
#include "game/core/CabLightSettings.h"
#include "game/tasks/viewer/Viewer.h"
#include "game/vehicle/Vehicle.h"
#include "graphics/Renderer.h"
#include "graphics/frame/FrameRenderer.h"
#include "graphics/scene3d/Scene3D.h"
#include "math/BoundSphere.h"
#include "math/MatrixInvert.h"
#include "math/SmoothStep.h"

#include <algorithm>
#include <cmath>
#include <cstring>

DashBacklight gDashBacklight;

namespace {

// Циферблат, который столько кадров кабины не рисовали (другая кабина, вид снаружи), гаснет
constexpr uint32 kDialLifetime = 3;

} // namespace

void DashBacklight::Begin(const Viewer& viewer, float sunLight, double sunHeight) {
    ++mFrame;
    const std::array<BlockSpace*, kDials> spaces = {viewer.mTachoSpace, viewer.mSpeedSpace, viewer.mFuelArrowSpace};
    for (int i = 0; i < kDials; ++i) {
        if (spaces[i] != mSpaces[i]) {
            mMeasured[i]  = false;
            mFaceValid[i] = false;
            // Лицо зависит только от модели кабины: при пересадке в уже измеренную кабину оно берётся из кэша
            const auto cached = mCache.find(spaces[i]);
            if (cached != mCache.end()) {
                mMeasured[i]  = true;
                mFaceValid[i] = cached->second.valid;
                mFaces[i]     = cached->second.face;
            }
        }
    }
    mSpaces                      = spaces;
    const Vehicle* const vehicle = viewer.mAttachedVehicle;
    const CabLightSettings& s    = gCabLightSettings;
    float strength               = 0.0f;
    if (gGraphicsQuality.dashBacklight && vehicle && vehicle->mHeadlightMode != Vehicle::kHeadlightsOff) {
        // Лампы приборов теряются в дневном свете, но светят в сумерки, в грозу и в тоннеле
        const float sun  = SmoothStep(s.backlightSunDim, s.backlightSunFull, sunLight);
        const float dusk = SmoothStep(0.0f, s.backlightDuskEnd, static_cast<float>(sunHeight));
        strength         = s.backlight * (1.0f - (1.0f - s.backlightDayShare) * sun * dusk);
    }
    // Без подсветки константы остаются нулевыми, как в оригинале
    mTint[0] = s.backlightTint[0];
    mTint[1] = s.backlightTint[1];
    mTint[2] = s.backlightTint[2];
    mTint[3] = std::max(strength, 0.0f);
    End();
    // Лицо измеряется, только пока подсветка включена
    for (int i = 0; i < kDials && mTint[3] > 0.0f; ++i) {
        mCollect = mCollect || (mSpaces[i] && mSeen[i] != 0 && !mMeasured[i]);
    }
}

void DashBacklight::OnCameraSet() {
    if (mTint[3] <= 0.0f || gFrameRenderer.GetView() != FrameView::Cab) {
        return;
    }
    float dials[kDials * 2][4] {};
    bool any = false;
    for (int i = 0; i < kDials; ++i) {
        Matrix world;
        // Пространство без родителей-цепочки (относительная матрица) положения не даёт
        if (!mSpaces[i] || mFrame - mSeen[i] > kDialLifetime || mSpaces[i]->GetMatrix(world) != nullptr) {
            continue;
        }
        const float scale   = static_cast<float>(world.right.Length());
        const float reach   = (mSpheres[i].mCenterLength + mSpheres[i].mRadius) * scale * gCabLightSettings.dialReach;
        const Vector3 axis  = world.front.Normalized();
        dials[2 * i][0]     = world.pos.x;
        dials[2 * i][1]     = world.pos.y;
        dials[2 * i][2]     = world.pos.z;
        dials[2 * i][3]     = reach;
        dials[2 * i + 1][0] = axis.x;
        dials[2 * i + 1][1] = axis.y;
        dials[2 * i + 1][2] = axis.z;
        dials[2 * i + 1][3] = gCabLightSettings.slabDepth * std::max(1.0f, reach / gCabLightSettings.slabReference);
        if (mFaceValid[i]) {
            GetFaceDial(i, &dials[2 * i]);
        }
        any = true;
    }
    float clipToWorld[16] {};
    float viewport[4] {};
    if (!any || !ReadView(clipToWorld, viewport) || viewport[2] <= 0.0f || viewport[3] <= 0.0f) {
        return;
    }
    gScene3D.SetDials(dials, mTint, clipToWorld, viewport);
}

void DashBacklight::End() {
    for (int i = 0; mCollect && i < kDials; ++i) {
        // Один циферблат за кадр: измерение на главном потоке тяжёлое, три подряд дали бы заметный подвис
        if (mSeen[i] == mFrame && !mMeasured[i]) {
            MeasureDial(i);
            break;
        }
    }
    mCollect = false;
    mDrawn.clear();
    const float dials[kDials * 2][4] {};
    const float tint[4] {};
    const float clipToWorld[16] {};
    const float viewport[4] {};
    gScene3D.SetDials(dials, tint, clipToWorld, viewport);
}

void DashBacklight::OnSpaceDrawn(const BlockSpace* space, const Renderer& renderer, const BoundSphere& sphere) {
    if (!space || gFrameRenderer.GetView() != FrameView::Cab) {
        return;
    }
    for (int i = 0; i < kDials; ++i) {
        if (space == mSpaces[i]) {
            mSpheres[i] = {static_cast<float>(sphere.center.Length()), sphere.radius};
            mSeen[i]    = mFrame;
        }
    }
}

void DashBacklight::OnElementDrawn(const ModelElement& element, const Renderer& renderer) {
    if (!mCollect || gFrameRenderer.GetView() != FrameView::Cab || element.mDashFaces.empty()) {
        return;
    }
    // Пространство ведёт ближайший объемлющий BlockModel6; у статичного меша без него (циферблаты приборной панели
    // BMW) матрица элемента - постоянная матрица вида кабины
    const BlockContainer* container = gCurrentRenderingBlockContainer;
    while (container && container->mType != BlockType::Model6) {
        container = container->mParentBlock;
    }
    BlockSpace* const space = container ? static_cast<const BlockModel6*>(container)->mSpace : nullptr;
    mDrawn.push_back({&element, space, renderer.mWorldMatrixStack[renderer.mWorldMatrixTop]});
}

void DashBacklight::MeasureDial(int index) {
    mMeasured[index] = true;
    Matrix world;
    if (mSpaces[index]->GetMatrix(world) != nullptr) {
        return;
    }
    const float scale        = static_cast<float>(world.right.Length());
    const float needleLength = (mSpheres[index].mCenterLength + mSpheres[index].mRadius) * scale;
    mFaceValid[index]        = dashdial::Fit(mDrawn, world.pos, world.front.Normalized(), needleLength, needleLength * gCabLightSettings.dialReach, mFaces[index]);
    mCache[mSpaces[index]]   = {mFaceValid[index], mFaces[index]};
}

// Матрица пространства модели лица: у модели без цепочки родителей она и есть мировая матрица её элементов; без пространства оси лица мировые
bool DashBacklight::GetFaceDial(int index, float (*dial)[4]) const {
    const dashdial::DialFace& face = mFaces[index];
    Matrix world;
    if (face.space && face.space->GetMatrix(world) != nullptr) {
        return false;
    }
    const float scale    = static_cast<float>(world.right.Length());
    const Vector3 centre = world.TransformPoint(face.centre);
    const Vector3 normal = world.TransformDir(face.normal).Normalized();
    dial[0][0]           = centre.x;
    dial[0][1]           = centre.y;
    dial[0][2]           = centre.z;
    dial[0][3]           = face.radius * scale;
    dial[1][0]           = normal.x;
    dial[1][1]           = normal.y;
    dial[1][2]           = normal.z;
    dial[1][3]           = face.halfDepth * scale;
    return true;
}

bool DashBacklight::ReadView(float (&clipToWorld)[16], float (&viewport)[4]) {
    const rhi::SceneViewConstants& view = gScene3D.GetViewConstants();
    double viewProj[4][4];
    for (int r = 0; r < 4; ++r) {
        for (int c = 0; c < 4; ++c) {
            double sum = 0.0;
            for (int k = 0; k < 4; ++k) {
                sum += static_cast<double>(view.view[r * 4 + k]) * view.proj[k * 4 + c];
            }
            viewProj[r][c] = sum;
        }
    }
    double inverse[4][4];
    if (!InvertMatrix4(viewProj, inverse)) {
        return false;
    }
    for (int i = 0; i < 16; ++i) {
        clipToWorld[i] = static_cast<float>(inverse[i / 4][i % 4]);
    }
    const rhi::Viewport& cab = gFrameRenderer.GetCabViewport();
    viewport[0]              = cab.mX;
    viewport[1]              = cab.mY;
    viewport[2]              = cab.mWidth;
    viewport[3]              = cab.mHeight;
    return true;
}
