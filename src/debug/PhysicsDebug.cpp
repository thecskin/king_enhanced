#include "debug/DebugPanel.h"
#include "game/items/ItemWallSettings.h"
#include "game/vehicle/PhysicsSettings.h"
#include "third_party/imgui/imgui.h"

void DrawPhysicsSection() {
    ImGui::SeparatorText("Удары машин");
    gPhysicsSettings.DrawUi();
    ImGui::SeparatorText("Машина у стены и на земле");
    gItemWallSettings.DrawUi();
}
