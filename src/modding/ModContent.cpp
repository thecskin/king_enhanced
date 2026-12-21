#include "modding/ModContent.h"

#include "audio/Sound.h"
#include "audio/SoundFile.h"
#include "core/Log.h"
#include "game/core/SceneElement.h"
#include "game/core/TheGame.h"
#include "game/world/GameModule.h"
#include "game/world/NamedResourceStorage.h"
#include "io/FileManager.h"
#include "io/FilePath.h"
#include "modding/ModManager.h"

#include <string>

namespace {

// Звуки списков - в отдельном модуле: он владеет ими, как common своими из SOUNDS, и
// выгружается вместе с остальными модулями игры, а с ним и их имена
void LoadModSounds(const std::vector<LegacyLists::Sound>& sounds) {
    GameModule* const module = new GameModule("mods");
    module->mSounds          = new Sound*[sounds.size()];

    GameModule* const previousModule = gNamedResourceStorage.GetCurrentModule();
    const std::string previousFolder = gCurrentFolder;
    gNamedResourceStorage.SetCurrentModule(module);
    FileManager::SetFolder("");

    int32 slot = SoundFile::FirstReservedSlot();
    for (const LegacyLists::Sound& entry : sounds) {
        SoundFile* const file = SoundFile::LoadExt(entry.mFile.c_str(), slot, false);
        if (!file) {
            DebugLog("Mods: звук %s не загружен", FilePath::GameToUtf8(entry.mFile).c_str());
            ++slot;
            continue;
        }
        gNamedResourceStorage.AddResource(entry.mFile.c_str(), file);
        Sound* const sound                     = new Sound(entry.mName.c_str(), slot, 1);
        module->mSounds[module->mSoundCount++] = sound;
        gNamedResourceStorage.AddResource(entry.mName.c_str(), sound);
        ++slot;
    }

    FileManager::SetFolder(previousFolder.c_str());
    gNamedResourceStorage.SetCurrentModule(previousModule);
    gTheGame->AddGameModule(module);
}

} // namespace

void LoadModContent() {
    const LegacyLists& lists = gModManager.GetLegacyLists();
    for (const LegacyLists::Module& entry : lists.mModules) {
        std::string b3dName = entry.mName + ".b3d";
        std::string resName = entry.mName + ".res";
        gTheGame->LoadGameModule(gTheGame->GetFullPath(entry.mFolder.c_str()), b3dName.data(), resName.data());
    }
    for (const LegacyLists::Module& entry : lists.mResources) {
        LoadResModule(entry.mFolder.c_str(), entry.mName.c_str());
    }
    // Без звука таблица звуков игры не создаётся, звуки списков тоже не грузятся
    if (!lists.mSounds.empty() && IsAudioActive()) {
        LoadModSounds(lists.mSounds);
    }
    if (!lists.mModules.empty() || !lists.mResources.empty() || !lists.mSounds.empty()) {
        DebugLog("Mods: из списков *.lst - модулей %d, ресурсов %d, звуков %d", static_cast<int32>(lists.mModules.size()), static_cast<int32>(lists.mResources.size()), static_cast<int32>(lists.mSounds.size()));
    }
}
