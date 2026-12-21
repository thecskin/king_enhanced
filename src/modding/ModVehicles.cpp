#include "modding/ModVehicles.h"

#include "core/Log.h"
#include "game/vehicle/tech/TechData.h"
#include "game/vehicle/tech/TechDataLoader.h"
#include "io/FilePath.h"
#include "io/Ini.h"
#include "modding/ModManager.h"
#include "ui/menu/VehicleChoices.h"

#include <cstring>
#include <string>
#include <vector>

namespace {

// Номер первой записи техники из мода; записей модов нет - ёмкость таблицы
int32 sFirstModRecord = kTechDataCapacity;

int32 FindTechByPrefix(const char* prefix) {
    for (int32 techId = 0; techId < gTechDataCount; ++techId) {
        if (strcmp(gTechData[techId].mResourcePrefix, prefix) == 0) {
            return techId;
        }
    }
    return -1;
}

std::string ReadKey(const std::string& section, const char* key, const char* def, const std::string& file) {
    char value[64];
    IniReadString(section.c_str(), key, def, value, sizeof(value), file.c_str());
    return value;
}

// Секция - имя файла без расширения
std::string SectionOfFile(const std::string& path) {
    const size_t slash = path.find_last_of("\\/");
    const size_t start = slash == std::string::npos ? 0 : slash + 1;
    const size_t dot   = path.rfind('.');
    return path.substr(start, dot == std::string::npos || dot < start ? std::string::npos : dot - start);
}

// Запись машины мода: копия записи base (физика, геометрия, точки и плоскости
// коллизии) под своим префиксом. Возврат - пусто или причина отказа (UTF-8)
std::string AppendRecord(const std::string& path) {
    const std::string section = SectionOfFile(path);
    const std::string base    = ReadKey(section, "base", "", path);
    if (base.empty()) {
        return "нет ключа base: секция техники без записи-основы не поддерживается";
    }
    const int32 baseId = FindTechByPrefix(base.c_str());
    if (baseId < 0) {
        return "base " + FilePath::GameToUtf8(base) + " - нет такой машины";
    }
    if (gTechDataCount >= kTechDataCapacity) {
        return "таблица техники заполнена (" + std::to_string(kTechDataCapacity) + " записей)";
    }
    const std::string prefix    = ReadKey(section, "prefix", section.c_str(), path);
    const std::string prefixCab = ReadKey(section, "prefixCab", gTechData[baseId].mResourcePrefixCab, path);
    TechData& record            = gTechData[gTechDataCount];
    const auto tooLong          = [](const char* what, const std::string& value, size_t field) {
        return value.size() >= field ? std::string(what) + " длиннее " + std::to_string(field - 1) + " символов" : std::string();
    };
    for (const std::string& problem : {tooLong("prefix", prefix, sizeof(record.mResourcePrefix)), tooLong("prefixCab", prefixCab, sizeof(record.mResourcePrefixCab)), tooLong("имя файла (секция)", section, sizeof(record.mSectionTech))}) {
        if (!problem.empty()) {
            return problem;
        }
    }
    if (FindTechByPrefix(prefix.c_str()) >= 0) {
        return "префикс " + FilePath::GameToUtf8(prefix) + " уже занят";
    }
    record = gTechData[baseId];
    strcpy(record.mResourcePrefix, prefix.c_str());
    strcpy(record.mCarNode, prefix.c_str());
    strcpy(record.mResourcePrefixCab, prefixCab.c_str());
    strcpy(record.mSectionTech, section.c_str());
    record.mTechFile[0] = '\0';
    DebugLog("Mods: машина %s (основа %s) - запись техники %d", FilePath::GameToUtf8(prefix).c_str(), FilePath::GameToUtf8(base).c_str(), gTechDataCount);
    // В списках меню - если задана основа scheme-имён окрасок
    const std::string models = ReadKey(section, "models", "", path);
    const bool multiplayer   = IniReadInt(section.c_str(), "multiplayer", 0, path.c_str()) != 0;
    if (!models.empty()) {
        AddModVehicleChoice({prefix, base, models, ReadKey(section, "radioImage", "", path), ReadKey(section, "multiplayerImage", "", path), multiplayer});
    } else if (multiplayer) {
        DebugLog("Mods: машина %s - multiplayer без models, в списках меню её нет", FilePath::GameToUtf8(prefix).c_str());
    }
    ++gTechDataCount;
    return {};
}

} // namespace

void AppendModTechRecords() {
    const std::vector<std::string>& files = gModManager.GetVehicleFiles().mTech;
    if (files.empty()) {
        return;
    }
    // Кэш пересобирается из .tch: игра потом запишет его по gTechDataCount и потребует
    // перезапуск - записи модов в файл кэша попадать не должны
    if (!gTechCacheValid) {
        DebugLog("Mods: кэш vehicle.tech пересобирается - машины модов будут со следующего запуска");
        return;
    }
    sFirstModRecord = gTechDataCount;
    for (const std::string& path : files) {
        const std::string error = AppendRecord(path);
        if (!error.empty()) {
            DebugLog("Mods: %s не добавлена: %s", FilePath::GameToUtf8(path).c_str(), error.c_str());
        }
    }
}

bool IsModTechRecord(int32 techId) {
    return techId >= sFirstModRecord;
}
