#include "debug/DebugPanel.h"
#include "game/core/SimulationTuning.h"
#include "third_party/imgui/imgui.h"

void DrawSimulationSection() {
    ImGui::SeparatorText("Постоянный шаг расчёта");
    gSimulationTuning.DrawUi();
    ImGui::TextDisabled("Флажок постоянного шага - на вкладке \"Геймплей\" настроек графики; правки действуют со следующего кадра");
}
