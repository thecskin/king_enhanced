#include "ui/DisplayOptions.h"

#include "core/GameplayValues.h"
#include "third_party/imgui/imgui.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <type_traits>

const DisplayLabels kDisplayLabelsRussian = {
    "Монитор:",
    "Разрешение:",
    "В окне",
    "Вертикальная синхронизация",
    "Улучшенная графика",
    "Без LOD (модели всегда в полной детализации)",
    "Больше не показывать (Shift при запуске - показать)",
    "Играть",
    "Выход",
    "Как у монитора (%d x %d)",
    "Из настроек графики игры",
    " (основной)",
    "Исходный код и новости проекта",
    "Тени:",
    "Отражения:",
    {"Выкл", "Низко", "Средне", "Высоко", "Ультра"},
    "Отражения по экрану (SSR)",
    "применится после перезапуска",
    "после перезапуска",
    "Верт. синхронизация",
    "Без LOD",
    "SSR",
    "Отражения на машинах",
    "Детализация",
    "Качество графики",
    "Назад",
    "Графика",
    "Геймплей",
    "Как в оригинале",
    "По умолчанию",
    false,
};

const DisplayLabels kDisplayLabelsEnglish = {
    "Monitor:",
    "Resolution:",
    "Windowed",
    "Vertical sync",
    "Enhanced graphics",
    "No LOD (models always at full detail)",
    "Do not show again (hold Shift at startup to show)",
    "Play",
    "Exit",
    "Monitor size (%d x %d)",
    "From game graphics settings",
    " (primary)",
    "Source code and project news",
    "Shadows:",
    "Reflections:",
    {"Off", "Low", "Medium", "High", "Ultra"},
    "Screen space reflections (SSR)",
    "applies after restart",
    "after restart",
    "V-sync",
    "No LOD",
    "SSR",
    "Reflections on vehicles",
    "Detail",
    "Graphics quality",
    "Back",
    "Graphics",
    "Gameplay",
    "As in original",
    "Defaults",
    true,
};

std::vector<std::string> MakeMonitorItems(const std::vector<platform::MonitorInfo>& monitors, const DisplayLabels& labels) {
    std::vector<std::string> items;
    for (size_t i = 0; i < monitors.size(); ++i) {
        char text[96];
        snprintf(text, sizeof(text), "%d: %d x %d%s", static_cast<int32>(i) + 1, monitors[i].rect.Width(), monitors[i].rect.Height(), monitors[i].primary ? labels.mPrimary : "");
        items.push_back(text);
    }
    return items;
}

std::vector<std::string> MakeLevelItems(const DisplayLabels& labels) {
    std::vector<std::string> items;
    for (const char* level : labels.mLevels) {
        items.push_back(level);
    }
    return items;
}

int32 FillDisplayModes(const platform::MonitorInfo& monitor, const DisplayLabels& labels, platform::DisplayFrameSize frameSize, int32 width, int32 height, DisplayModeList& list) {
    return FillDisplayModes(platform::EnumerateDisplayModes(monitor), monitor, labels, frameSize, width, height, list);
}

int32 FillDisplayModes(const std::vector<Size>& modes, const platform::MonitorInfo& monitor, const DisplayLabels& labels, platform::DisplayFrameSize frameSize, int32 width, int32 height, DisplayModeList& list) {
    list.mModes = modes;
    list.mItems.clear();

    char text[96];
    snprintf(text, sizeof(text), labels.mMonitorSize, monitor.rect.Width(), monitor.rect.Height());
    list.mItems.push_back(text);
    int32 selected = 0;
    for (size_t i = 0; i < list.mModes.size(); ++i) {
        snprintf(text, sizeof(text), "%d x %d", list.mModes[i].width, list.mModes[i].height);
        list.mItems.push_back(text);
        if (frameSize == platform::DisplayFrameSize::Custom && list.mModes[i].width == width && list.mModes[i].height == height) {
            selected = static_cast<int32>(i) + 1;
        }
    }
    list.mItems.push_back(labels.mGameMenu);
    if (frameSize == platform::DisplayFrameSize::GameMenu) {
        selected = static_cast<int32>(list.mModes.size()) + 1;
    }
    return selected;
}

void ReadDisplayMode(const DisplayModeList& list, int32 index, platform::DisplayFrameSize& frameSize, int32& width, int32& height) {
    frameSize = platform::DisplayFrameSize::Monitor;
    width     = 0;
    height    = 0;
    if (index >= 1 && static_cast<size_t>(index) <= list.mModes.size()) {
        frameSize = platform::DisplayFrameSize::Custom;
        width     = list.mModes[static_cast<size_t>(index) - 1].width;
        height    = list.mModes[static_cast<size_t>(index) - 1].height;
    } else if (index > 0) {
        frameSize = platform::DisplayFrameSize::GameMenu;
    }
}

bool DisplayCombo(const char* id, const std::vector<std::string>& items, int32& selected) {
    bool changed = false;
    if (ImGui::BeginCombo(id, items[static_cast<size_t>(selected)].c_str())) {
        for (size_t i = 0; i < items.size(); ++i) {
            const bool current = static_cast<int32>(i) == selected;
            if (ImGui::Selectable(items[i].c_str(), current)) {
                changed  = !current;
                selected = static_cast<int32>(i);
            }
            if (current) {
                ImGui::SetItemDefaultFocus();
            }
        }
        ImGui::EndCombo();
    }
    return changed;
}

void ItemTooltip(const char* text) {
    if (!ImGui::BeginItemTooltip()) {
        return;
    }
    // Тултип не выходит за экран imgui: в окне при запуске экран - само небольшое окно
    const float padding = ImGui::GetStyle().WindowPadding.x * 2.0f;
    const float wrap    = std::min(ImGui::GetFontSize() * 24.0f, ImGui::GetIO().DisplaySize.x - padding * 2.0f);
    ImGui::PushTextWrapPos(std::max(wrap, ImGui::GetFontSize() * 8.0f));
    ImGui::TextUnformatted(text);
    ImGui::PopTextWrapPos();
    ImGui::EndTooltip();
}

namespace {

// Формат числа ползунка, если у поля нет Meta.format
constexpr const char* kDefaultNumberFormat = "%.2f";

bool IsNumber(const config::Field& field) {
    return field.ValueType() == config::TypeKeyOf<double>();
}

bool IsFlag(const config::Field& field) {
    return field.ValueType() == config::TypeKeyOf<bool>();
}

// Края ползунка числа: sliderMin и sliderMax поля, иначе min и max
double SliderLow(const config::Meta& meta) {
    return std::isnan(meta.sliderMin) ? meta.min : meta.sliderMin;
}

double SliderHigh(const config::Meta& meta) {
    return std::isnan(meta.sliderMax) ? meta.max : meta.sliderMax;
}

// Вкладка рисует флажки и числа с конечными краями ползунка; прочие поля (в том числе
// перечисления и целые) и Ui::Hidden остаются в файле
bool IsShown(const config::Field& field) {
    const config::Meta& meta = field.GetMeta();
    if (meta.ui == config::Ui::Hidden) {
        return false;
    }
    return IsFlag(field) || (IsNumber(field) && std::isfinite(SliderLow(meta)) && std::isfinite(SliderHigh(meta)));
}

const char* LabelOf(const config::Field& field, const DisplayLabels& labels) {
    const config::Meta& meta = field.GetMeta();
    if (labels.mEnglish) {
        // Без labelEn - ключ в файле: кириллицу шрифт без неё не нарисует
        return meta.labelEn ? meta.labelEn : field.GetKey().c_str();
    }
    return field.GetLabel();
}

const char* TooltipOf(const config::Field& field, const DisplayLabels& labels) {
    const config::Meta& meta = field.GetMeta();
    if (labels.mEnglish) {
        return meta.tooltipEn;
    }
    return meta.tooltip;
}

void TooltipOfItem(const config::Field& field, const DisplayLabels& labels) {
    if (const char* tip = TooltipOf(field, labels)) {
        ItemTooltip(tip);
    }
}

// f(поле, адрес поля в копии) для каждого показанного поля групп вкладки, в порядке объявления
template <class F>
void ForEachShown(GameplayValues& values, F&& f) {
    values.ForEach([&](auto& group, auto&) {
        for (const config::Field* field : std::decay_t<decltype(group)>::Fields()) {
            if (IsShown(*field)) {
                f(*field, field->Address(&group));
            }
        }
    });
}

float GameplayLabelsWidth(const DisplayLabels& labels) {
    GameplayValues probe;
    float width = 0.0f;
    ForEachShown(probe, [&](const config::Field& field, void*) {
        if (IsNumber(field)) {
            width = std::max(width, ImGui::CalcTextSize(LabelOf(field, labels)).x);
        }
    });
    return width + ImGui::GetStyle().ItemSpacing.x * 2.0f;
}

float CheckboxWidth(const char* label) {
    return ImGui::GetFrameHeight() + ImGui::GetStyle().ItemInnerSpacing.x + ImGui::CalcTextSize(label).x;
}

// Ползунок с подписью слева
bool DrawNumber(const config::Field& field, double& value, const DisplayLabels& labels, float fieldX, float fieldWidth, void (*text)(const char*)) {
    const config::Meta& meta = field.GetMeta();
    const float low          = static_cast<float>(SliderLow(meta));
    const float high         = static_cast<float>(SliderHigh(meta));
    float number             = static_cast<float>(value);
    bool changed             = false;
    ImGui::PushID(&field);
    ImGui::AlignTextToFramePadding();
    text(LabelOf(field, labels));
    TooltipOfItem(field, labels);
    ImGui::SameLine(fieldX);
    ImGui::SetNextItemWidth(fieldWidth);
    if (ImGui::SliderFloat("##value", &number, low, high, meta.format ? meta.format : kDefaultNumberFormat, ImGuiSliderFlags_AlwaysClamp)) {
        value   = number;
        changed = true;
    }
    TooltipOfItem(field, labels);
    ImGui::PopID();
    return changed;
}

// Флажок с подписью справа; подпись рисует text: у текста флажка imgui тени нет
bool DrawFlag(const config::Field& field, bool& value, const DisplayLabels& labels, float startX, void (*text)(const char*)) {
    bool changed = false;
    ImGui::PushID(&field);
    ImGui::SetCursorPosX(startX);
    if (ImGui::Checkbox("##value", &value)) {
        changed = true;
    }
    TooltipOfItem(field, labels);
    ImGui::SameLine(0.0f, ImGui::GetStyle().ItemInnerSpacing.x);
    ImGui::AlignTextToFramePadding();
    text(LabelOf(field, labels));
    TooltipOfItem(field, labels);
    ImGui::PopID();
    return changed;
}

// Показанные поля получают значение оригинала из Meta.original (поля без него не трогаются)
// или умолчание группы
void ResetGameplay(GameplayValues& values, bool original) {
    if (original) {
        ForEachShown(values, [](const config::Field& field, void* address) {
            const double value = field.GetMeta().original;
            if (std::isnan(value)) {
                return;
            }
            if (IsNumber(field)) {
                *static_cast<double*>(address) = value;
            } else {
                *static_cast<bool*>(address) = value != 0.0;
            }
        });
        return;
    }
    values.ForEach([](auto& group, auto&) {
        using Group = std::decay_t<decltype(group)>;
        Group::CopyFields(group, Group {}.Baseline());
    });
}

} // namespace

float GameplayOptionsWidth(const DisplayLabels& labels, float sliderWidth) {
    GameplayValues probe;
    float width = GameplayLabelsWidth(labels) + sliderWidth;
    ForEachShown(probe, [&](const config::Field& field, void*) {
        if (IsFlag(field)) {
            width = std::max(width, CheckboxWidth(LabelOf(field, labels)));
        }
    });
    return width;
}

bool DrawGameplayOptions(const DisplayLabels& labels, GameplayValues& values, float width, void (*text)(const char*)) {
    const float startX     = ImGui::GetCursorPosX();
    const float fieldX     = startX + GameplayLabelsWidth(labels);
    const float fieldWidth = std::max(startX + width - fieldX, ImGui::GetFontSize() * 4.0f);
    bool changed           = false;
    // Сначала числа, затем кнопки сброса, затем флажки
    ForEachShown(values, [&](const config::Field& field, void* address) {
        if (IsNumber(field)) {
            changed |= DrawNumber(field, *static_cast<double*>(address), labels, fieldX, fieldWidth, text);
        }
    });
    ImGui::SetCursorPosX(fieldX);
    if (ImGui::Button(labels.mOriginalValues)) {
        ResetGameplay(values, true);
        changed = true;
    }
    ImGui::SameLine();
    if (ImGui::Button(labels.mDefaultValues)) {
        ResetGameplay(values, false);
        changed = true;
    }
    ImGui::Spacing();
    ForEachShown(values, [&](const config::Field& field, void* address) {
        if (IsFlag(field)) {
            changed |= DrawFlag(field, *static_cast<bool*>(address), labels, startX, text);
        }
    });
    return changed;
}
