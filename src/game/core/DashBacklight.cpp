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

#include <algorithm>
#include <cmath>
#include <cstring>

DashBacklight gDashBacklight;

namespace {

// Циферблат, который столько кадров кабины не рисовали (другая кабина, вид снаружи), гаснет
constexpr uint32 kDialLifetime = 3;
// Полутолщина слоя, м: грань под стрелкой и сама стрелка над ней, но не обод руля. У
// циферблатов больше kSlabReference м слой толще пропорционально; запас держит циферблат,
// повёрнутый к водителю от плоскости стрелки
constexpr float kSlabDepth     = 0.07f;
constexpr float kSlabReference = 0.2f;
// Сила солнца, с которой подсветка начинает гаснуть и до которой гаснет (лампа солнца ясным
// днём - около 1, в пасмурную погоду 0.5, в грозу 0.1)
constexpr float kSunDim  = 0.35f;
constexpr float kSunFull = 0.85f;
// Высота солнца по часу (TaskWeatherAndTime::mSunHeight), с которой и до которой сумерки:
// до 0.35 подсветка в полную силу при любом солнце
constexpr float kDuskEnd = 0.35f;

// Обратная матрица 4x4 по строкам (метод Гаусса с выбором ведущего); false - вырожденная
bool Invert4(const float (&m)[16], float (&out)[16]) {
    double a[4][8];
    for (int r = 0; r < 4; ++r) {
        for (int c = 0; c < 4; ++c) {
            a[r][c]     = m[r * 4 + c];
            a[r][c + 4] = r == c ? 1.0 : 0.0;
        }
    }
    for (int c = 0; c < 4; ++c) {
        int pivot = c;
        for (int r = c + 1; r < 4; ++r) {
            if (std::fabs(a[r][c]) > std::fabs(a[pivot][c])) {
                pivot = r;
            }
        }
        if (std::fabs(a[pivot][c]) < 1e-12) {
            return false;
        }
        std::swap(a[c], a[pivot]);
        const double inv = 1.0 / a[c][c];
        for (double& v : a[c]) {
            v *= inv;
        }
        for (int r = 0; r < 4; ++r) {
            if (r != c) {
                const double f = a[r][c];
                for (int k = 0; k < 8; ++k) {
                    a[r][k] -= f * a[c][k];
                }
            }
        }
    }
    for (int r = 0; r < 4; ++r) {
        for (int c = 0; c < 4; ++c) {
            out[r * 4 + c] = static_cast<float>(a[r][c + 4]);
        }
    }
    return true;
}

float SmoothStep(float edge0, float edge1, float x) {
    const float t = std::clamp((x - edge0) / (edge1 - edge0), 0.0f, 1.0f);
    return t * t * (3.0f - 2.0f * t);
}

} // namespace

void DashBacklight::Begin(const Viewer& viewer, float sunLight, double sunHeight) {
    ++mFrame;
    const std::array<BlockSpace*, kDials> spaces = {viewer.mTachoSpace, viewer.mSpeedSpace, viewer.mFuelArrowSpace};
    for (int i = 0; i < kDials; ++i) {
        if (spaces[i] != mSpaces[i]) {
            mMeasured[i]  = false;
            mFaceValid[i] = false;
        }
    }
    mSpaces                      = spaces;
    const Vehicle* const vehicle = viewer.mAttachedVehicle;
    const CabLightSettings& s    = gCabLightSettings;
    float strength               = 0.0f;
    if (gGraphicsQuality.dashBacklight && vehicle && vehicle->mHeadlightMode != Vehicle::kHeadlightsOff) {
        // Лампы приборов теряются в дневном свете, но светят в сумерки, в грозу и в тоннеле
        const float sun  = SmoothStep(kSunDim, kSunFull, sunLight);
        const float dusk = SmoothStep(0.0f, kDuskEnd, static_cast<float>(sunHeight));
        strength         = s.backlight * (1.0f - (1.0f - s.backlightDayShare) * sun * dusk);
    }
    // Без подсветки константы остаются нулевыми, как в оригинале
    mTint[0] = s.backlightTint[0];
    mTint[1] = s.backlightTint[1];
    mTint[2] = s.backlightTint[2];
    mTint[3] = std::max(strength, 0.0f);
    End();
    // Лицо измеряется, только пока подсветка включена: без неё кадр и затраты прежние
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
        dials[2 * i + 1][3] = kSlabDepth * std::max(1.0f, reach / kSlabReference);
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
        if (mSeen[i] == mFrame && !mMeasured[i]) {
            MeasureDial(i);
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
    const BlockContainer* const container = gCurrentRenderingBlockContainer;
    BlockSpace* const space               = container && container->mType == BlockType::Model6 ? static_cast<const BlockModel6*>(container)->mSpace : nullptr;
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
}

// Матрица пространства модели лица: у модели без цепочки родителей она и есть мировая матрица её элементов
bool DashBacklight::GetFaceDial(int index, float (*dial)[4]) const {
    const dashdial::DialFace& face = mFaces[index];
    Matrix world;
    if (!face.space || face.space->GetMatrix(world) != nullptr) {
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
    float viewProj[16];
    for (int r = 0; r < 4; ++r) {
        for (int c = 0; c < 4; ++c) {
            float sum = 0.0f;
            for (int k = 0; k < 4; ++k) {
                sum += view.view[r * 4 + k] * view.proj[k * 4 + c];
            }
            viewProj[r * 4 + c] = sum;
        }
    }
    if (!Invert4(viewProj, clipToWorld)) {
        return false;
    }
    const rhi::Viewport& cab = gFrameRenderer.GetCabViewport();
    viewport[0]              = cab.mX;
    viewport[1]              = cab.mY;
    viewport[2]              = cab.mWidth;
    viewport[3]              = cab.mHeight;
    return true;
}
