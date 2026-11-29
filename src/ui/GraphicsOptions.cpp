#include "ui/GraphicsOptions.h"

#include "game/tasks/viewer/CameraSettings.h"
#include "third_party/imgui/imgui.h"

#include <algorithm>

const GraphicsOptionLabels kGraphicsOptionLabelsRussian = {
    "Свой угол обзора из кабины",
    "Поле зрения из кабины по горизонтали в градусах при кадре 4:3, на широком кадре шире. Кабина и мир за окном меняются вместе, клавиши обзора меняют угол до выхода из игры. Выключено - как в оригинале: 77 градусов, клавиши обзора меняют только мир за окном",
    "как в оригинале",
};

const GraphicsOptionLabels kGraphicsOptionLabelsEnglish = {
    "Custom cab field of view",
    "Horizontal field of view from the cab in degrees at 4:3, wider on a wide frame. The cab and the world outside change together, the view keys change the angle until the game exits. Off - as in the original: 77 degrees, the view keys change only the world outside",
    "as in original",
};

const GraphicsOptionLabels& GraphicsOptionLabelsFor(const DisplayLabels& labels) {
    return &labels == &kDisplayLabelsEnglish ? kGraphicsOptionLabelsEnglish : kGraphicsOptionLabelsRussian;
}

namespace {

float CheckboxWidth(const char* label) {
    return ImGui::GetFrameHeight() + ImGui::GetStyle().ItemInnerSpacing.x + ImGui::CalcTextSize(label).x;
}

// Флажок с подписью от text: у текста флажка imgui тени нет
bool LabelledCheckbox(const char* id, bool* value, const char* label, const char* tooltip, void (*text)(const char*)) {
    const bool changed = ImGui::Checkbox(id, value);
    ItemTooltip(tooltip);
    ImGui::SameLine(0.0f, ImGui::GetStyle().ItemInnerSpacing.x);
    ImGui::AlignTextToFramePadding();
    text(label);
    ItemTooltip(tooltip);
    return changed;
}

} // namespace

float GraphicsOptionsWidth(const GraphicsOptionLabels& labels, float sliderWidth) {
    return CheckboxWidth(labels.mCabFov) + ImGui::GetStyle().ItemSpacing.x + sliderWidth;
}

bool DrawGraphicsOptions(const GraphicsOptionLabels& labels, GraphicsOptionValues& values, float width, void (*text)(const char*)) {
    const float startX = ImGui::GetCursorPosX();
    bool changed       = false;

    bool customFov = values.cabFov != 0;
    if (LabelledCheckbox("##customCabFov", &customFov, labels.mCabFov, labels.mCabFovTip, text)) {
        values.cabFov = customFov ? CameraSettings::kDefaultCustomCabFov : 0;
        changed       = true;
    }
    ImGui::SameLine();
    const float sliderX = ImGui::GetCursorPosX();
    ImGui::SetNextItemWidth(std::max(startX + width - sliderX, ImGui::GetFontSize() * 4.0f));
    ImGui::BeginDisabled(!customFov);
    int32 degrees = customFov ? values.cabFov : CameraSettings::kDefaultCustomCabFov;
    if (ImGui::SliderInt("##cabFov", &degrees, CameraSettings::kMinCabFov, CameraSettings::kMaxCabFov, customFov ? "%d" : labels.mOriginal, ImGuiSliderFlags_AlwaysClamp)) {
        values.cabFov = degrees;
        changed       = true;
    }
    ImGui::EndDisabled();
    ItemTooltip(labels.mCabFovTip);
    return changed;
}
