#include "modding/ModManager.h"

#include "audio/SoundFile.h"
#include "core/Log.h"
#include "core/config/File.h"
#include "io/FilePath.h"

#include <algorithm>
#include <map>
#include <string_view>

ModManager gModManager;

namespace {

const char* const kModsDirectory = "mods";
const char* const kLoadOrderFile = "mods\\loadorder.json";
const char* const kManifestName  = "mod.json";
const char* const kDataDirectory = "data";

#ifndef _WIN32
// Папка предметов подписки Steam (4487840 - игра в Steam) от папки игры: библиотека Steam
// (игра в steamapps/common/<папка>) или steamcmd с force_install_dir (игра в корне)
const char* const kSteamWorkshopDirectories[] = {"..\\..\\workshop\\content\\4487840", "steamapps\\workshop\\content\\4487840"};
#endif

// Глубже - скорее всего ссылка папки на саму себя
const int32 kMaxTreeDepth = 16;

// Файлы поддерева: пути относительно dir через '\\', в кодировке игры. Имена, которых
// нет в CP1251 (ListFiles отдаёт их с '?'), игре не открыть - они идут в problems (UTF-8)
void ListTree(const std::string& dir, const std::string& relative, int32 depth, std::vector<std::string>& out, std::vector<std::string>& problems) {
    if (depth > kMaxTreeDepth) {
        problems.push_back(FilePath::GameToUtf8(relative) + ": вложенность папок глубже " + std::to_string(kMaxTreeDepth));
        return;
    }
    for (const FileEntry& entry : FilePath::ListFiles(dir.c_str(), "*")) {
        // Скрытые (имя с точки, в том числе "._*" архиваторов macOS) - не содержимое мода
        if (entry.mName.empty() || entry.mName[0] == '.') {
            continue;
        }
        const std::string path = relative.empty() ? entry.mName : relative + "\\" + entry.mName;
        if (entry.mName.find('?') != std::string::npos) {
            problems.push_back(FilePath::GameToUtf8(path) + ": имя не записывается в кодировке игры (CP1251)");
        } else if (entry.mIsDirectory) {
            ListTree(dir + "\\" + entry.mName, path, depth + 1, out, problems);
        } else {
            out.push_back(path);
        }
    }
}

bool EndsWith(const std::u16string& key, std::u16string_view suffix) {
    return key.size() >= suffix.size() && key.compare(key.size() - suffix.size(), suffix.size(), suffix) == 0;
}

// Почему файл data/ не накладывается; nullptr - накладывается
const char* SkipReason(const std::u16string& key) {
    // Состояние игрока: игра пишет его сама, а перекрытый путь пишется в файл мода - с
    // модом игрок терял бы свои настройки, профили с сохранениями и записи
    if (key == u"TRUCK.INI" || key.rfind(u"CONFIG/", 0) == 0 || EndsWith(key, u".PL1") || EndsWith(key, u".TR")) {
        return "состояние игрока моды не заменяют";
    }
    // Кэш vehicle.tech игра сверяет с .tch по датам файлов: после смены набора модов он
    // оставался бы от прежнего набора
    if (key == u"VEHICLE.TECH" || EndsWith(key, u".TCH")) {
        return "данные машин из data/ не накладываются";
    }
    // Код для king.exe оригинала (exe, библиотеки, ASI-плагины): Enhanced его не запускает.
    // Такие файлы бывают у предметов Мастерской, рядом с данными
    if (EndsWith(key, u".EXE") || EndsWith(key, u".DLL") || EndsWith(key, u".ASI")) {
        return "код для king.exe оригинала не запускается";
    }
    return nullptr;
}

std::vector<std::string> ReadIdList(const config::Value* value, std::string& error) {
    std::vector<std::string> ids;
    if (!value) {
        return ids;
    }
    if (!value->IsArray()) {
        error = "список id - не массив";
        return ids;
    }
    for (size_t i = 0; i < value->Size(); ++i) {
        if (!value->At(i).IsString()) {
            error = "в списке id не строка";
            return {};
        }
        ids.push_back(FilePath::Utf8ToGame(value->At(i).AsString()));
    }
    return ids;
}

std::string ReadString(const config::Value& root, std::string_view key) {
    const config::Value* value = root.Find(key);
    return value && value->IsString() ? value->AsString() : std::string();
}

} // namespace

void ModManager::Load() {
    Scan();
    if (mMods.empty()) {
        return;
    }
    InsertNewByPriority(ApplyLoadOrderFile());
    // До ResolveOrder: выключенный правилом предмет не должен остаться в чьих-то requires
    ApplyWorkshopRules();
    ResolveOrder();
    BuildOverlay();
    ReadLegacyLists();
}

static bool HasEntry(const std::string& directory, const char* name) {
    return FilePath::FileExists((directory + "\\" + name).c_str());
}

// Предмет Мастерской: mod.cfg без mod.json и data/
static bool IsWorkshopItem(const std::string& directory) {
    return HasEntry(directory, WorkshopItem::kDescriptorName) && !HasEntry(directory, kManifestName) && !HasEntry(directory, kDataDirectory);
}

// Папка мода: есть mod.json, data/, mod.cfg предмета Мастерской или список *.lst. Остальные
// папки в mods (например, служебные папки архиваторов) модами не считаются
static bool LooksLikeMod(const std::string& directory) {
    if (HasEntry(directory, kManifestName) || HasEntry(directory, kDataDirectory) || HasEntry(directory, WorkshopItem::kDescriptorName)) {
        return true;
    }
    std::vector<std::string> paths;
    std::vector<std::string> problems;
    ListTree(directory, "", 0, paths, problems);
    return std::any_of(paths.begin(), paths.end(), [](const std::string& path) { return EndsWith(FilePath::PathKey(path), u".LST"); });
}

void ModManager::Scan() {
    for (const FileEntry& entry : FilePath::ListFiles(kModsDirectory, "*")) {
        if (!entry.mIsDirectory || entry.mName.empty() || entry.mName[0] == '.') {
            continue;
        }
        const std::string directory = std::string(kModsDirectory) + "\\" + entry.mName;
        if (!LooksLikeMod(directory)) {
            continue;
        }
        Mod& mod = AddMod(entry.mName, directory);
        if (entry.mName.find('?') != std::string::npos) {
            mod.mError = "имя папки не записывается в кодировке игры (CP1251)";
        } else if (IsWorkshopItem(directory)) {
            ReadWorkshopItem(mod);
        } else {
            ReadManifest(mod);
        }
    }
    ScanSteamWorkshop();
}

// Предметы подписки Steam - моды прямо из папки Steam, без копирования. На Windows их до
// запуска игры раскладывает по папке игры синхронизатор издателя (WorkshopModSync.exe), и
// второй раз они не берутся. Остальные сборки синхронизатор не запускают
void ModManager::ScanSteamWorkshop() {
#ifndef _WIN32
    for (const char* root : kSteamWorkshopDirectories) {
        int32 items = 0;
        for (const FileEntry& entry : FilePath::ListFiles(root, "*")) {
            const std::string directory = std::string(root) + "\\" + entry.mName;
            if (!entry.mIsDirectory || entry.mName.empty() || entry.mName[0] == '.' || !IsWorkshopItem(directory)) {
                continue;
            }
            const bool known = std::any_of(mMods.begin(), mMods.end(), [&](const Mod& other) { return FilePath::PathKey(other.mId) == FilePath::PathKey(entry.mName); });
            if (known) {
                DebugLog("Mods: предмет Steam %s пропущен - мод с тем же id уже есть", FilePath::GameToUtf8(directory).c_str());
                continue;
            }
            ReadWorkshopItem(AddMod(entry.mName, directory));
            ++items;
        }
        if (items) {
            DebugLog("Mods: подписка Steam (%s) - предметов %d", FilePath::GameToUtf8(root).c_str(), items);
        }
    }
#endif
}

void ModManager::ReadManifest(Mod& mod) {
    const std::string path = mod.mDirectory + "\\" + kManifestName;
    std::string text;
    if (!FilePath::ReadAll(path.c_str(), text)) {
        return;
    }
    mod.mHasManifest = true;
    config::Value root;
    std::string error;
    if (!config::ParseObject(text, root, error)) {
        mod.mError = "mod.json: " + error;
        return;
    }
    if (const std::string name = ReadString(root, "name"); !name.empty()) {
        mod.mName = name;
    }
    mod.mVersion = ReadString(root, "version");
    mod.mAuthor  = ReadString(root, "author");
    if (const config::Value* api = root.Find("api")) {
        if (!api->IsInteger() || api->AsInteger() < 1) {
            mod.mError = "mod.json: api - не целое число от 1";
            return;
        }
        if (api->AsInteger() > kApiVersion) {
            mod.mError = "нужна версия описания " + std::to_string(api->AsInteger()) + ", игра знает " + std::to_string(kApiVersion);
            return;
        }
    }
    mod.mRequires  = ReadIdList(root.Find("requires"), error);
    mod.mLoadAfter = ReadIdList(root.Find("loadAfter"), error);
    if (!error.empty()) {
        mod.mError = "mod.json: " + error;
    }
}

ModManager::Mod& ModManager::AddMod(const std::string& id, const std::string& directory) {
    Mod& mod       = mMods.emplace_back();
    mod.mId        = id;
    mod.mDirectory = directory;
    mod.mDataRoot  = directory + "\\" + kDataDirectory;
    mod.mName      = FilePath::GameToUtf8(id);
    return mod;
}

// Предмет Мастерской: файлы игры лежат прямо в его папке, рядом с mod.cfg
void ModManager::ReadWorkshopItem(Mod& mod) {
    WorkshopItem& item = mod.mWorkshop.emplace();
    mod.mDataRoot      = mod.mDirectory;
    std::string text;
    if (!FilePath::ReadAll((mod.mDirectory + "\\" + WorkshopItem::kDescriptorName).c_str(), text)) {
        mod.mError = "mod.cfg не читается";
        return;
    }
    item.Parse(text);
    mod.mVersion = item.mVersion;
    if (!item.mTitle.empty()) {
        mod.mName = item.mTitle;
    }
}

// Порядок из файла, новые моды - после них
size_t ModManager::ApplyLoadOrderFile() {
    config::File file(kLoadOrderFile);
    if (!file.Load()) {
        return 0;
    }
    const config::Value* list = file.Root().Find("mods");
    if (!list || !list->IsArray()) {
        return 0;
    }
    std::vector<Mod> ordered;
    for (size_t i = 0; i < list->Size(); ++i) {
        const config::Value& item = list->At(i);
        if (!item.IsObject()) {
            continue;
        }
        const std::string id = FilePath::Utf8ToGame(ReadString(item, "id"));
        const auto it        = std::find_if(mMods.begin(), mMods.end(), [&](const Mod& m) { return FilePath::PathKey(m.mId) == FilePath::PathKey(id); });
        if (it == mMods.end()) {
            continue;
        }
        if (const config::Value* enabled = item.Find("enabled"); enabled && enabled->IsBool()) {
            it->mEnabled = enabled->AsBool();
        }
        ordered.push_back(std::move(*it));
        mMods.erase(it);
    }
    const size_t listed = ordered.size();
    for (Mod& rest : mMods) {
        ordered.push_back(std::move(rest));
    }
    mMods = std::move(ordered);
    return listed;
}

// Новые моды (их нет в loadorder.json) встают по ~priority, как предметы накладывает
// синхронизатор Steam: от большего к меньшему, файл предмета с меньшим приоритетом
// побеждает. Новый мод встаёт перед первым предметом с меньшим приоритетом, иначе в конец;
// у модов без mod.cfg приоритет 0, равные - в порядке каталога
void ModManager::InsertNewByPriority(size_t listed) {
    const auto priority = [](const Mod& mod) { return mod.mWorkshop ? mod.mWorkshop->mPriority : 0; };
    std::vector<Mod> added(std::make_move_iterator(mMods.begin() + static_cast<std::ptrdiff_t>(listed)), std::make_move_iterator(mMods.end()));
    mMods.resize(listed);
    std::stable_sort(added.begin(), added.end(), [&](const Mod& a, const Mod& b) { return priority(a) > priority(b); });
    for (Mod& mod : added) {
        const auto lowerItem = std::find_if(mMods.begin(), mMods.end(), [&](const Mod& other) { return other.mWorkshop && priority(other) < priority(mod); });
        mMods.insert(lowerItem, std::move(mod));
    }
}

// Включённые моды без ошибок, у которых есть все requires; затем устойчивая
// топологическая сортировка по requires и loadAfter поверх порядка игрока
void ModManager::ResolveOrder() {
    for (Mod& mod : mMods) {
        mod.mActive = mod.mEnabled && mod.mError.empty();
    }
    const auto findActive = [&](const std::string& id) -> Mod* {
        for (Mod& m : mMods) {
            if (m.mActive && FilePath::PathKey(m.mId) == FilePath::PathKey(id)) {
                return &m;
            }
        }
        return nullptr;
    };
    for (bool changed = true; changed;) {
        changed = false;
        for (Mod& mod : mMods) {
            if (!mod.mActive) {
                continue;
            }
            for (const std::string& id : mod.mRequires) {
                if (!findActive(id)) {
                    mod.mActive = false;
                    mod.mError  = "нет включённого мода " + FilePath::GameToUtf8(id);
                    changed     = true;
                    break;
                }
            }
        }
    }

    mLoadSequence.clear();
    std::vector<int32> pending;
    for (int32 i = 0; i < static_cast<int32>(mMods.size()); ++i) {
        if (mMods[i].mActive) {
            pending.push_back(i);
        }
    }
    const auto placed = [&](const std::string& id) {
        const Mod* dependency = findActive(id);
        return !dependency || std::any_of(mLoadSequence.begin(), mLoadSequence.end(), [&](int32 i) { return &mMods[i] == dependency; });
    };
    while (!pending.empty()) {
        const auto ready = std::find_if(pending.begin(), pending.end(), [&](int32 i) {
            const Mod& mod = mMods[i];
            return std::all_of(mod.mRequires.begin(), mod.mRequires.end(), placed) && std::all_of(mod.mLoadAfter.begin(), mod.mLoadAfter.end(), placed);
        });
        if (ready != pending.end()) {
            mLoadSequence.push_back(*ready);
            pending.erase(ready);
            continue;
        }
        // loadAfter - пожелание: мод, которого держит только круг loadAfter, встаёт по
        // порядку игрока. Круг requires не разрешается: его моды не включаются
        const auto softReady = std::find_if(pending.begin(), pending.end(), [&](int32 i) {
            const Mod& mod = mMods[i];
            return std::all_of(mod.mRequires.begin(), mod.mRequires.end(), placed);
        });
        if (softReady != pending.end()) {
            DebugLog("Mods: %s - круг в loadAfter, мод встаёт по порядку игрока", FilePath::GameToUtf8(mMods[*softReady].mId).c_str());
            mLoadSequence.push_back(*softReady);
            pending.erase(softReady);
            continue;
        }
        std::vector<std::string> cycleIds;
        for (int32 i : pending) {
            cycleIds.push_back(mMods[i].mId);
        }
        const std::string cycle = JoinIds(cycleIds);
        for (int32 i : pending) {
            mMods[i].mActive = false;
            mMods[i].mError  = "круговая зависимость в requires: " + cycle;
        }
        break;
    }
}

// ~exclusive и ~conflicts предметов Мастерской в порядке игрока (между собой предметы и в
// порядке загрузки идут так же: requires и loadAfter у них нет), как у синхронизатора Steam:
// после исключительного предмета другие предметы не включаются, предмет, конфликтующий с
// любым предметом раньше него, не включается. Правила действуют только между предметами:
// синхронизатор знает только их, остальные моды расставляет игрок
void ModManager::ApplyWorkshopRules() {
    const auto lists = [](const Mod& mod, const Mod& other) {
        const std::vector<std::string>& ids = mod.mWorkshop->mConflicts;
        return std::any_of(ids.begin(), ids.end(), [&](const std::string& id) { return FilePath::PathKey(id) == FilePath::PathKey(other.mId); });
    };
    const Mod* exclusive = nullptr;
    std::vector<const Mod*> earlier;
    for (Mod& mod : mMods) {
        if (!mod.mWorkshop || !mod.mEnabled || !mod.mError.empty()) {
            continue;
        }
        const auto conflict = std::find_if(earlier.begin(), earlier.end(), [&](const Mod* other) { return lists(mod, *other) || lists(*other, mod); });
        if (exclusive) {
            mod.mError = "грузится после " + FilePath::GameToUtf8(exclusive->mId) + " с ~exclusive";
        } else if (conflict != earlier.end()) {
            mod.mError = "конфликтует с " + FilePath::GameToUtf8((*conflict)->mId) + " (~conflicts)";
        } else if (mod.mWorkshop->mExclusive) {
            exclusive = &mod;
        }
        earlier.push_back(&mod);
    }
}

void ModManager::BuildOverlay() {
    struct Entry {
        std::string mGamePath;
        std::string mSource;
        std::string mWinner;
        std::vector<std::string> mHidden;
    };
    std::map<std::u16string, Entry> files;
    for (int32 index : mLoadSequence) {
        Mod& mod = mMods[index];
        // Путь файла в отчёте - от папки mods
        const std::string shownRoot = mod.mWorkshop ? mod.mId + "\\" : mod.mId + "\\" + kDataDirectory + "\\";
        std::vector<std::string> paths;
        std::vector<std::string> problems;
        ListTree(mod.mDataRoot, "", 0, paths, problems);
        for (const std::string& problem : problems) {
            mSkippedFiles.push_back(FilePath::GameToUtf8(shownRoot) + problem);
        }
        for (const std::string& path : paths) {
            const std::u16string key = FilePath::PathKey(path);
            // Описание предмета Мастерской и его картинка - не файлы игры
            if (mod.mWorkshop && (key == FilePath::PathKey(WorkshopItem::kDescriptorName) || key == FilePath::PathKey(mod.mWorkshop->mPreviewImage))) {
                continue;
            }
            if (const char* reason = SkipReason(key)) {
                mSkippedFiles.push_back(FilePath::GameToUtf8(shownRoot + path) + ": " + reason);
                continue;
            }
            Entry& entry = files[key];
            if (!entry.mWinner.empty()) {
                entry.mHidden.push_back(entry.mWinner);
            }
            entry.mGamePath = path;
            entry.mSource   = mod.mDataRoot + "\\" + path;
            entry.mWinner   = mod.mId;
            ++mod.mDataFiles;
        }
    }

    std::vector<FilePath::OverlayFile> overlay;
    overlay.reserve(files.size());
    for (const auto& [key, entry] : files) {
        overlay.push_back({entry.mGamePath, entry.mSource});
        if (!entry.mHidden.empty()) {
            mConflicts.push_back({entry.mGamePath, entry.mWinner, entry.mHidden});
        }
    }
    FilePath::SetModOverlay(overlay);

    for (const Mod& mod : mMods) {
        if (mod.mActive) {
            DebugLog("Mods: %s %s - файлов в data: %d", FilePath::GameToUtf8(mod.mId).c_str(), mod.mVersion.c_str(), mod.mDataFiles);
        } else if (!mod.mError.empty()) {
            DebugLog("Mods: %s не включён: %s", FilePath::GameToUtf8(mod.mId).c_str(), mod.mError.c_str());
        }
    }
    for (const Conflict& conflict : mConflicts) {
        DebugLog("Mods: %s - из %s, перекрывает %s", FilePath::GameToUtf8(conflict.mGamePath).c_str(), FilePath::GameToUtf8(conflict.mWinner).c_str(), JoinIds(conflict.mHiddenMods).c_str());
    }
    for (const std::string& skipped : mSkippedFiles) {
        DebugLog("Mods: пропущен %s", skipped.c_str());
    }
}

// Загрузчик искал *.lst во всём дереве mods; здесь - в папках включённых модов, по
// порядку загрузки. Список прямо в mods ни к какому моду не относится и не читается
void ModManager::ReadLegacyLists() {
    for (const FileEntry& entry : FilePath::ListFiles(kModsDirectory, "*.lst")) {
        if (!entry.mIsDirectory) {
            DebugLog("Mods: %s\\%s не читается - список должен лежать в папке мода", kModsDirectory, FilePath::GameToUtf8(entry.mName).c_str());
        }
    }
    for (int32 index : mLoadSequence) {
        const Mod& mod = mMods[index];
        std::vector<std::string> paths;
        std::vector<std::string> problems;
        ListTree(mod.mDirectory, "", 0, paths, problems);
        for (const std::string& path : paths) {
            if (!EndsWith(FilePath::PathKey(path), u".LST")) {
                continue;
            }
            const size_t modules   = mLegacyLists.mModules.size();
            const size_t resources = mLegacyLists.mResources.size();
            const size_t sounds    = mLegacyLists.mSounds.size();
            std::vector<std::string> listProblems;
            mLegacyLists.Read(mod.mDirectory + "\\" + path, listProblems);
            for (const std::string& problem : listProblems) {
                DebugLog("Mods: пропущена запись %s", problem.c_str());
                mSkippedFiles.push_back(problem);
            }
            DebugLog("Mods: %s\\%s - модулей %d, ресурсов %d, звуков %d", FilePath::GameToUtf8(mod.mId).c_str(), FilePath::GameToUtf8(path).c_str(), static_cast<int32>(mLegacyLists.mModules.size() - modules), static_cast<int32>(mLegacyLists.mResources.size() - resources), static_cast<int32>(mLegacyLists.mSounds.size() - sounds));
        }
    }
    SoundFile::ReserveSlots(static_cast<int32>(mLegacyLists.mSounds.size()));
}

std::string ModManager::JoinIds(const std::vector<std::string>& ids) {
    std::string out;
    for (const std::string& id : ids) {
        out += (out.empty() ? "" : ", ") + FilePath::GameToUtf8(id);
    }
    return out;
}

void ModManager::SetEnabled(int32 index, bool enabled) {
    if (index < 0 || index >= static_cast<int32>(mMods.size()) || mMods[index].mEnabled == enabled) {
        return;
    }
    mMods[index].mEnabled = enabled;
    mPendingChanges       = true;
    SaveLoadOrder();
}

void ModManager::Move(int32 index, int32 delta) {
    const int32 target = index + delta;
    if (index < 0 || target < 0 || index >= static_cast<int32>(mMods.size()) || target >= static_cast<int32>(mMods.size())) {
        return;
    }
    std::swap(mMods[index], mMods[target]);
    mPendingChanges = true;
    SaveLoadOrder();
}

void ModManager::SaveLoadOrder() const {
    // Чужие ключи файла переживают запись
    config::File file(kLoadOrderFile);
    file.Load();
    config::Value list = config::Value::MakeArray();
    for (const Mod& mod : mMods) {
        config::Value item   = config::Value::MakeObject();
        item.Slot("id")      = FilePath::GameToUtf8(mod.mId);
        item.Slot("enabled") = mod.mEnabled;
        list.Push(std::move(item));
    }
    file.Root().Slot("mods") = std::move(list);
    file.Save();
}
