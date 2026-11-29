#include "ui/GraphicsOptions.h"

#include "core/DisplaySettings.h"
#include "game/tasks/viewer/CameraSettings.h"
#include "third_party/imgui/imgui.h"

#include <algorithm>
#include <cstdio>
#include <iterator>
#include <string>
#include <vector>

const GraphicsOptionLabels kGraphicsOptionLabelsRussian = {
    "Свой угол обзора из кабины",
    "Поле зрения из кабины по горизонтали в градусах при кадре 4:3, на широком кадре шире. Кабина и мир за окном меняются вместе, клавиши обзора меняют угол до выхода из игры. Выключено - как в оригинале: 77 градусов, клавиши обзора меняют только мир за окном",
    "как в оригинале",
    "Предел кадров в секунду",
    "Без вертикальной синхронизации игра выводит кадры не чаще этого предела: видеокарта не греется зря. С вертикальной синхронизацией предел задаёт монитор. Без предела - так часто, как успевает компьютер",
    "частота монитора",
    "без предела",
    "Игра не останавливается без фокуса",
    "Когда окно игры теряет фокус (переключение на другое окно), игра идёт дальше со звуком. Рассчитано на оконный режим. Выключено - как в оригинале: игра встаёт до возврата в окно",
    "Ролики во время игры на весь кадр",
    "Ролики посреди игры (победа, арест, конец игры) растягиваются на весь кадр с сохранением пропорций. Выключено - как в оригинале: на большом кадре ролик идёт маленьким окном 800x600 по центру",
    "Чистые края полупрозрачных текстур",
    "Под прозрачными точками полупрозрачных текстур (кабина, листва, дым, трещины на стекле) лежит цвет соседних видимых точек, а не чёрный: вдали и при сглаживании текстур у краёв нет тёмной каймы. Выключено - как в оригинале: у таких текстур кайма остаётся. Действует со следующей загрузки уровня",
    "Сглаживание",
    "Сглаживание лесенки на краях трёхмерной картинки. FXAA ищет резкие перепады яркости и смягчает их. TAA каждый кадр чуть сдвигает картинку и копит кадры: края и листва ровнее и не мерцают, текстуры в движении немного мягче. MSAA проверяет края по нескольким точкам внутри пикселя: края ровные, текстуры резкие, края листвы и решёток тоже сглажены, но видеокарте тяжелее. MSAA работает с обычной графикой, с улучшенной графикой вместо него FXAA. Полоса приборов сверху, карта, надписи и меню поверх картинки не размываются. Выключено - как в оригинале",
    {"выключено", "FXAA", "TAA", "MSAA"},
    "MSAA (с улучшенной графикой - FXAA)",
    "MSAA -> FXAA",
    "Резкость TAA",
    "Насколько TAA подчёркивает мелкие детали после сглаживания: 0 - без этого, картинка мягче всего; больше - резче, но края снова чуть заметнее",
    "Число выборок MSAA",
    "Сколько точек внутри пикселя проверяет MSAA: больше - ровнее края, но тяжелее видеокарте. Числа больше, чем умеет видеокарта, недоступны",
};

const GraphicsOptionLabels kGraphicsOptionLabelsEnglish = {
    "Custom cab field of view",
    "Horizontal field of view from the cab in degrees at 4:3, wider on a wide frame. The cab and the world outside change together, the view keys change the angle until the game exits. Off - as in the original: 77 degrees, the view keys change only the world outside",
    "as in original",
    "Frame rate limit",
    "Without vertical sync the game shows frames no more often than this limit, so the video card does not work for nothing. With vertical sync the monitor sets the limit. No limit - as often as the computer manages",
    "monitor refresh rate",
    "no limit",
    "Keep running without focus",
    "When the game window loses focus (switching to another window), the game keeps running with sound. Meant for windowed mode. Off - as in the original: the game stops until you return to the window",
    "Full-frame movies in a session",
    "Movies during a session (a win, an arrest, game over) are stretched over the whole frame keeping their proportions. Off - as in the original: on a large frame the movie plays in a small 800x600 box in the middle",
    "Clean edges of semi-transparent textures",
    "Transparent points of semi-transparent textures (cab, leaves, smoke, glass cracks) carry the colour of their visible neighbours instead of black: no dark rim along edges in the distance and with texture smoothing. Off - as in the original: such textures keep the rim. Applies from the next session load",
    "Anti-aliasing",
    "Smooths the jagged edges of the 3D picture. FXAA finds sharp brightness steps and softens them. TAA shifts the picture slightly every frame and accumulates frames: edges and leaves are smoother and do not flicker, textures are a little softer in motion. MSAA tests edges at several points inside a pixel: edges are smooth, textures stay sharp, the edges of leaves and fences are smoothed too, but it is harder on the video card. MSAA works with normal graphics; with enhanced graphics FXAA is used instead. The gauge strip at the top, the map, text and menus over the picture stay sharp. Off - as in the original",
    {"off", "FXAA", "TAA", "MSAA"},
    "MSAA (FXAA with enhanced graphics)",
    "MSAA -> FXAA",
    "TAA sharpening",
    "How much TAA brings out fine detail after smoothing: 0 - none, the softest picture; more - sharper, but edges show a little again",
    "MSAA samples",
    "How many points inside a pixel MSAA tests: more - smoother edges, but harder on the video card. Numbers above what the video card supports are unavailable",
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

// Пределы частоты кадров в списке; другое значение из файла добавляется к ним
constexpr int32 kFpsLimitPresets[] = {DisplaySettings::kFpsLimitRefresh, DisplaySettings::kFpsLimitOff, 30, 60, 75, 120, 144, 165, 240};

std::string FpsLimitText(const GraphicsOptionLabels& labels, int32 limit) {
    if (limit == DisplaySettings::kFpsLimitRefresh) {
        return labels.mFpsLimitRefresh;
    }
    if (limit == DisplaySettings::kFpsLimitOff) {
        return labels.mFpsLimitOff;
    }
    char text[16];
    snprintf(text, sizeof(text), "%d", limit);
    return text;
}

bool FpsLimitCombo(const GraphicsOptionLabels& labels, int32& limit) {
    std::vector<int32> values(std::begin(kFpsLimitPresets), std::end(kFpsLimitPresets));
    if (std::find(values.begin(), values.end(), limit) == values.end()) {
        values.push_back(limit);
    }
    bool changed = false;
    if (ImGui::BeginCombo("##fpsLimit", FpsLimitText(labels, limit).c_str())) {
        for (const int32 value : values) {
            const bool current = value == limit;
            if (ImGui::Selectable(FpsLimitText(labels, value).c_str(), current)) {
                changed = !current;
                limit   = value;
            }
            if (current) {
                ImGui::SetItemDefaultFocus();
            }
        }
        ImGui::EndCombo();
    }
    return changed;
}

// Число выборок не больше maxSamples (0 - видеокарта ещё неизвестна)
bool MsaaSamplesCombo(int32& samples, int32 maxSamples) {
    char shown[16];
    snprintf(shown, sizeof(shown), "%d", samples);
    bool changed = false;
    if (ImGui::BeginCombo("##msaaSamples", shown)) {
        for (const int32 value : DisplaySettings::kMsaaSampleChoices) {
            char text[16];
            snprintf(text, sizeof(text), "%d", value);
            const bool current   = value == samples;
            const bool supported = maxSamples == 0 || value <= maxSamples;
            if (ImGui::Selectable(text, current, supported ? ImGuiSelectableFlags_None : ImGuiSelectableFlags_Disabled)) {
                changed = !current;
                samples = value;
            }
            if (current) {
                ImGui::SetItemDefaultFocus();
            }
        }
        ImGui::EndCombo();
    }
    return changed;
}

const char* AntialiasingModeText(const GraphicsOptionLabels& labels, int32 mode, bool deferredLighting, bool preview) {
    if (deferredLighting && mode == static_cast<int32>(DisplaySettings::Antialiasing::Msaa)) {
        return preview ? labels.mMsaaDeferredShort : labels.mMsaaDeferred;
    }
    return labels.mAntialiasingModes[mode];
}

bool AntialiasingCombo(const GraphicsOptionLabels& labels, int32& mode, bool deferredLighting) {
    constexpr int32 kModeCount = static_cast<int32>(DisplaySettings::kAntialiasingModeCount);
    const int32 shown          = mode >= 0 && mode < kModeCount ? mode : 0;
    bool changed               = false;
    if (ImGui::BeginCombo("##antialiasing", AntialiasingModeText(labels, shown, deferredLighting, true))) {
        for (int32 value = 0; value < kModeCount; ++value) {
            const bool current = value == mode;
            if (ImGui::Selectable(AntialiasingModeText(labels, value, deferredLighting, false), current)) {
                changed = !current;
                mode    = value;
            }
            if (current) {
                ImGui::SetItemDefaultFocus();
            }
        }
        ImGui::EndCombo();
    }
    return changed;
}

} // namespace

float GraphicsOptionsWidth(const GraphicsOptionLabels& labels, float sliderWidth) {
    return std::max({CheckboxWidth(labels.mCabFov) + ImGui::GetStyle().ItemSpacing.x + sliderWidth, CheckboxWidth(labels.mRunInBackground), CheckboxWidth(labels.mFitMovies), CheckboxWidth(labels.mCleanTextureEdges)});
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

    ImGui::SetCursorPosX(startX);
    ImGui::AlignTextToFramePadding();
    text(labels.mFpsLimit);
    ItemTooltip(labels.mFpsLimitTip);
    ImGui::SameLine(sliderX);
    ImGui::SetNextItemWidth(std::max(startX + width - sliderX, ImGui::GetFontSize() * 4.0f));
    if (FpsLimitCombo(labels, values.fpsLimit)) {
        changed = true;
    }
    ItemTooltip(labels.mFpsLimitTip);

    ImGui::SetCursorPosX(startX);
    ImGui::AlignTextToFramePadding();
    text(labels.mAntialiasing);
    ItemTooltip(labels.mAntialiasingTip);
    ImGui::SameLine(sliderX);
    ImGui::SetNextItemWidth(std::max(startX + width - sliderX, ImGui::GetFontSize() * 4.0f));
    if (AntialiasingCombo(labels, values.antialiasing, values.deferredLighting)) {
        changed = true;
    }
    ItemTooltip(labels.mAntialiasingTip);

    if (values.antialiasing == static_cast<int32>(DisplaySettings::Antialiasing::Taa)) {
        ImGui::SetCursorPosX(startX);
        ImGui::AlignTextToFramePadding();
        text(labels.mTaaSharpen);
        ItemTooltip(labels.mTaaSharpenTip);
        ImGui::SameLine(sliderX);
        ImGui::SetNextItemWidth(std::max(startX + width - sliderX, ImGui::GetFontSize() * 4.0f));
        if (ImGui::SliderFloat("##taaSharpen", &values.taaSharpen, 0.0f, 1.0f, "%.2f", ImGuiSliderFlags_AlwaysClamp)) {
            changed = true;
        }
        ItemTooltip(labels.mTaaSharpenTip);
    }

    if (values.antialiasing == static_cast<int32>(DisplaySettings::Antialiasing::Msaa)) {
        // С улучшенной графикой вместо MSAA работает FXAA: число выборок ни на что не влияет.
        ImGui::BeginDisabled(values.deferredLighting);
        ImGui::SetCursorPosX(startX);
        ImGui::AlignTextToFramePadding();
        text(labels.mMsaaSamples);
        ItemTooltip(labels.mMsaaSamplesTip);
        ImGui::SameLine(sliderX);
        ImGui::SetNextItemWidth(std::max(startX + width - sliderX, ImGui::GetFontSize() * 4.0f));
        if (MsaaSamplesCombo(values.msaaSamples, values.maxMsaaSamples)) {
            changed = true;
        }
        ItemTooltip(labels.mMsaaSamplesTip);
        ImGui::EndDisabled();
    }

    ImGui::SetCursorPosX(startX);
    if (LabelledCheckbox("##runInBackground", &values.runInBackground, labels.mRunInBackground, labels.mRunInBackgroundTip, text)) {
        changed = true;
    }
    ImGui::SetCursorPosX(startX);
    if (LabelledCheckbox("##fitMovies", &values.fitMovies, labels.mFitMovies, labels.mFitMoviesTip, text)) {
        changed = true;
    }
    ImGui::SetCursorPosX(startX);
    if (LabelledCheckbox("##cleanTextureEdges", &values.cleanTextureEdges, labels.mCleanTextureEdges, labels.mCleanTextureEdgesTip, text)) {
        changed = true;
    }
    return changed;
}
