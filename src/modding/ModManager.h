#pragma once
#include "core/common.h"
#include "modding/LegacyLists.h"
#include "modding/WorkshopItem.h"

#include <optional>
#include <string>
#include <vector>

// Моды из каталога mods игры: порядок загрузки, наложение файлов data/ поверх файлов
// игры и отчёт о том, какой мод что заменил. Собирается один раз при старте, до первого
// чтения данных игры; включение и порядок, изменённые в отладочной панели, сохраняются
// в mods/loadorder.json и действуют со следующего запуска
class ModManager {
public:
    // Версия описания мода (ключ "api" в mod.json): мод с большей версией не включается
    static constexpr int32 kApiVersion = 1;

    struct Mod {
        std::string mId;        // имя папки в mods, кодировка игры
        std::string mDirectory; // "mods\<id>" или папка предмета подписки Steam, кодировка игры
        // Корень файлов поверх игры: "<mDirectory>\data" или, у предмета Мастерской, сама папка
        std::string mDataRoot;
        std::optional<WorkshopItem> mWorkshop; // папка - предмет Мастерской Steam (mod.cfg)
        std::string mName;                     // из mod.json, UTF-8; без mod.json - mId
        std::string mVersion;
        std::string mAuthor;
        std::vector<std::string> mRequires;  // id модов, без которых этот не включается
        std::vector<std::string> mLoadAfter; // id модов, которые грузятся раньше, если они есть
        bool mHasManifest {};
        bool mEnabled {true};                // выбор игрока
        bool mActive {};                     // включён и прошёл проверки
        std::string mError;                  // почему не включился, UTF-8
        int32 mDataFiles {};                 // файлов поверх игры
    };

    // Файл игры, который заменили два мода или больше: побеждает последний по порядку
    struct Conflict {
        std::string mGamePath;                // кодировка игры
        std::string mWinner;                  // id мода
        std::vector<std::string> mHiddenMods; // id проигравших, по порядку загрузки
    };

    void Load();

    // В порядке игрока (mods/loadorder.json)
    const std::vector<Mod>& GetMods() const { return mMods; }
    const std::vector<Conflict>& GetConflicts() const { return mConflicts; }
    // Файлы data/, которые не накладываются, с причиной (UTF-8)
    const std::vector<std::string>& GetSkippedFiles() const { return mSkippedFiles; }

    // Списки *.lst включённых модов (формат KoTR_ResourceLoader), в порядке загрузки
    const LegacyLists& GetLegacyLists() const { return mLegacyLists; }

    // id модов через запятую, UTF-8
    static std::string JoinIds(const std::vector<std::string>& ids);

    // Изменения порядка и включения - на следующий запуск
    void SetEnabled(int32 index, bool enabled);
    void Move(int32 index, int32 delta);
    bool HasPendingChanges() const { return mPendingChanges; }

private:
    void Scan();
    Mod& AddMod(const std::string& id, const std::string& directory);
    void ReadManifest(Mod& mod);
    void ReadWorkshopItem(Mod& mod);
    void ScanSteamWorkshop();
    // Число модов из файла: они встают первыми в его порядке
    size_t ApplyLoadOrderFile();
    void InsertNewByPriority(size_t listed);
    void ApplyWorkshopRules();
    void ResolveOrder();
    void BuildOverlay();
    void ReadLegacyLists();
    void SaveLoadOrder() const;

    std::vector<Mod> mMods;
    // Индексы включённых модов в mMods в порядке загрузки: порядок игрока, исправленный по
    // requires и loadAfter. Верны до первого Move
    std::vector<int32> mLoadSequence;
    std::vector<Conflict> mConflicts;
    std::vector<std::string> mSkippedFiles;
    LegacyLists mLegacyLists;
    bool mPendingChanges {};
};

extern ModManager gModManager;
