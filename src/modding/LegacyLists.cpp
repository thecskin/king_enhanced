#include "modding/LegacyLists.h"

#include "io/FilePath.h"
#include "io/Ini.h"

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

} // namespace

void LegacyLists::Read(const std::string& listPath, std::vector<std::string>& problems) {
    const size_t slash           = listPath.find_last_of("\\/");
    const std::string listFolder = slash == std::string::npos ? std::string() : listPath.substr(0, slash + 1);

    // Как в загрузчике: секция кончается, когда у неё нет name (у SOUND - ещё и path)
    for (int32 i = 1;; ++i) {
        const std::string section = "MODULE_" + std::to_string(i);
        const std::string name    = ReadKey(section, "name", "", listPath);
        if (name.empty()) {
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
        if (name.empty()) {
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
