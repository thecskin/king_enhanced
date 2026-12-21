#include "modding/LegacyLists.h"

#include "io/FilePath.h"
#include "io/Ini.h"

#include <algorithm>
#include <string>

namespace {

// Ключ секции: значение или def, если секции или ключа нет
std::string ReadKey(const std::string& section, const char* key, const char* def, const std::string& file) {
    char value[260];
    IniReadString(section.c_str(), key, def, value, sizeof(value), file.c_str());
    return value;
}

// Папка от корня игры: папка .lst + путь из списка, с '\' на конце
std::string JoinFolder(const std::string& listFolder, const std::string& path) {
    std::string folder = listFolder + path;
    if (!folder.empty() && folder.back() != '\\' && folder.back() != '/') {
        folder += '\\';
    }
    return folder;
}

// Файл записи есть; иначе строка в problems
bool CheckFile(const std::string& path, const std::string& listPath, std::vector<std::string>& problems) {
    if (FilePath::FileExists(path.c_str())) {
        return true;
    }
    problems.push_back(FilePath::GameToUtf8(FilePath::NormalizePath(listPath.c_str())) + ": нет файла " + FilePath::GameToUtf8(FilePath::NormalizePath(path.c_str())));
    return false;
}

// Конец нумерованных секций: нет name, у ModuleLoader - нет и path
bool EndOfSections(const std::string& section, const std::string& name, const std::string& listPath, LegacyLists::PathBase base) {
    return name.empty() || (base == LegacyLists::PathBase::GameRoot && ReadKey(section, "path", "", listPath).empty());
}

} // namespace

void LegacyLists::Read(const std::string& listPath, std::vector<std::string>& problems, PathBase base) {
    const size_t slash           = listPath.find_last_of("\\/");
    const std::string listFolder = (base == PathBase::GameRoot || slash == std::string::npos) ? std::string() : listPath.substr(0, slash + 1);

    // Как в загрузчиках: секции кончаются на первой без name (у ResourceLoader у SOUND - ещё без
    // path), у ModuleLoader - на первой без path или name
    for (int32 i = 1;; ++i) {
        const std::string section = "MODULE_" + std::to_string(i);
        const std::string name    = ReadKey(section, "name", "", listPath);
        if (EndOfSections(section, name, listPath, base)) {
            break;
        }
        const std::string folder = JoinFolder(listFolder, ReadKey(section, "path", "", listPath));
        if (CheckFile(folder + name + ".b3d", listPath, problems) && CheckFile(folder + name + ".res", listPath, problems)) {
            mModules.push_back({folder, name});
        }
    }
    for (int32 i = 1;; ++i) {
        const std::string section = "RESOURCE_" + std::to_string(i);
        const std::string name    = ReadKey(section, "name", "", listPath);
        if (EndOfSections(section, name, listPath, base)) {
            break;
        }
        // Глубина цвета выбирается при загрузке игры: нужен хотя бы файл для 16 бит
        const std::string folder = JoinFolder(listFolder, ReadKey(section, "path", "", listPath));
        if (CheckFile(folder + name + "16.res", listPath, problems)) {
            mResources.push_back({folder, name});
        }
    }
    for (int32 i = 1;; ++i) {
        const std::string section = "SOUND_" + std::to_string(i);
        const std::string path    = ReadKey(section, "path", "", listPath);
        const std::string name    = ReadKey(section, "name", "", listPath);
        if (path.empty() || name.empty()) {
            break;
        }
        if (CheckFile(listFolder + path, listPath, problems)) {
            mSounds.push_back({listFolder + path, name});
        }
    }
}

void LegacyLists::ReadModuleLoader(const std::string& listPath, std::vector<std::string>& problems) {
    std::vector<std::u16string> visited;
    ReadModuleLoaderOnce(listPath, problems, visited);
}

void LegacyLists::ReadModuleLoaderOnce(const std::string& listPath, std::vector<std::string>& problems, std::vector<std::u16string>& visited) {
    const std::u16string key = FilePath::PathKey(listPath);
    if (std::find(visited.begin(), visited.end(), key) != visited.end()) {
        return;
    }
    visited.push_back(key);
    Read(listPath, problems, PathBase::GameRoot);
    for (int32 i = 1;; ++i) {
        const std::string include = ReadKey("INCLUDE", ("list_" + std::to_string(i)).c_str(), "", listPath);
        if (include.empty()) {
            break;
        }
        if (CheckFile(include, listPath, problems)) {
            ReadModuleLoaderOnce(include, problems, visited);
        }
    }
}
