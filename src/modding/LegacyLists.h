#pragma once
#include "core/common.h"

#include <string>
#include <vector>

// Списки ресурсов загрузчика KoTR_ResourceLoader (ASI-плагин оригинала): файлы *.lst в
// формате ini. Секции MODULE_n (модуль <name>.b3d + <name>.res), RESOURCE_n (ресурс
// <name>16.res или <name>15.res) и SOUND_n (WAV под именем звука игры) нумеруются с 1 до
// первой пропущенной; пути - от папки файла .lst
struct LegacyLists {
    struct Module {
        std::string mFolder; // папка от корня игры с '\' на конце, кодировка игры
        std::string mName;
    };
    struct Sound {
        std::string mFile; // путь от корня игры
        std::string mName; // имя звука для поиска по имени
    };

    std::vector<Module> mModules;
    std::vector<Module> mResources;
    std::vector<Sound> mSounds;

    // listPath - путь файла .lst от корня игры. Записи, файлов которых нет, не добавляются,
    // а попадают в problems (UTF-8): без файла игра остановилась бы при загрузке игры
    void Read(const std::string& listPath, std::vector<std::string>& problems);
};
