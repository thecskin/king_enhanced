#include "debug/DebugPanel.h"
#include "io/FilePath.h"
#include "modding/ModManager.h"
#include "modding/NativePlugins.h"
#include "third_party/imgui/imgui.h"

#include <string>

void DrawModsSection() {
    const std::vector<ModManager::Mod>& mods = gModManager.GetMods();
    if (mods.empty()) {
        ImGui::TextUnformatted("В папке mods игры модов нет");
        return;
    }
    if (gModManager.HasPendingChanges()) {
        ImGui::TextUnformatted("Порядок и включение изменятся после перезапуска игры");
    }
    if (ImGui::BeginTable("mods", 4, ImGuiTableFlags_Borders | ImGuiTableFlags_RowBg | ImGuiTableFlags_SizingFixedFit)) {
        ImGui::TableSetupColumn("Вкл");
        ImGui::TableSetupColumn("Порядок");
        ImGui::TableSetupColumn("Мод");
        ImGui::TableSetupColumn("Состояние");
        ImGui::TableHeadersRow();
        for (int32 i = 0; i < static_cast<int32>(mods.size()); ++i) {
            const ModManager::Mod& mod = mods[i];
            ImGui::PushID(i);
            ImGui::TableNextRow();
            ImGui::TableNextColumn();
            bool enabled = mod.mEnabled;
            if (ImGui::Checkbox("##on", &enabled)) {
                gModManager.SetEnabled(i, enabled);
            }
            ImGui::TableNextColumn();
            if (ImGui::ArrowButton("##up", ImGuiDir_Up)) {
                gModManager.Move(i, -1);
            }
            ImGui::SameLine();
            if (ImGui::ArrowButton("##down", ImGuiDir_Down)) {
                gModManager.Move(i, 1);
            }
            ImGui::TableNextColumn();
            ImGui::Text("%s %s", mod.mName.c_str(), mod.mVersion.c_str());
            if (!mod.mAuthor.empty() && ImGui::IsItemHovered()) {
                ImGui::SetTooltip("%s, папка %s", mod.mAuthor.c_str(), FilePath::GameToUtf8(mod.mId).c_str());
            }
            ImGui::TableNextColumn();
            if (mod.mActive) {
                ImGui::Text("загружен, файлов: %d", mod.mDataFiles);
            } else if (!mod.mError.empty()) {
                ImGui::TextUnformatted(mod.mError.c_str());
            } else {
                ImGui::TextUnformatted("выключен");
            }
            ImGui::PopID();
        }
        ImGui::EndTable();
    }

    const std::vector<ModManager::Conflict>& conflicts = gModManager.GetConflicts();
    if (!conflicts.empty() && ImGui::CollapsingHeader("Конфликты файлов")) {
        for (const ModManager::Conflict& conflict : conflicts) {
            ImGui::BulletText("%s: %s поверх %s", FilePath::GameToUtf8(conflict.mGamePath).c_str(), FilePath::GameToUtf8(conflict.mWinner).c_str(), ModManager::JoinIds(conflict.mHiddenMods).c_str());
        }
    }
    const std::vector<NativePlugins::Plugin>& plugins = gNativePlugins.GetPlugins();
    if (!plugins.empty() && ImGui::CollapsingHeader("Нативные плагины")) {
        for (const NativePlugins::Plugin& plugin : plugins) {
            ImGui::BulletText("%s: %s", FilePath::GameToUtf8(plugin.mFile).c_str(), plugin.mError.empty() ? "работает" : plugin.mError.c_str());
        }
    }
    const std::vector<std::string>& skipped = gModManager.GetSkippedFiles();
    if (!skipped.empty() && ImGui::CollapsingHeader("Пропущенные файлы")) {
        for (const std::string& file : skipped) {
            ImGui::BulletText("%s", file.c_str());
        }
    }
}
