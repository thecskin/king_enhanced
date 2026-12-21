#pragma once
#include "core/common.h"

#include <string>
#include <vector>

// Списки ресурсов загрузчиков KoTR_ResourceLoader и KoTR_ModuleLoader (ASI-плагины
// оригинала) в формате ini. Секции MODULE_n (модуль <name>.b3d + <name>.res), RESOURCE_n
// (ресурс <name>16.res или <name>15.res) и SOUND_n (WAV под именем звука игры) нумеруются
// с 1 до первой пропущенной. У ResourceLoader (файлы *.lst) пути - от папки списка; у
// ModuleLoader (ModuleLoader.ini в папке игры) - от папки игры, а секция [INCLUDE] с ключами
// list_1, list_2, ... подключает другие списки того же вида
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

    // Откуда считаются пути записей
    enum class PathBase {
        ListFolder,
        GameRoot
    };

    // listPath - путь файла списка от корня игры. Записи, файлов которых нет, не добавляются,
    // а попадают в problems (UTF-8): без файла игра остановилась бы при загрузке игры
    void Read(const std::string& listPath, std::vector<std::string>& problems, PathBase base = PathBase::ListFolder);
    // Список ModuleLoader и подключённые им ([INCLUDE]) списки; каждый список читается один раз
    // (круг подключений и список, подключённый дважды)
    void ReadModuleLoader(const std::string& listPath, std::vector<std::string>& problems);

private:
    void ReadModuleLoaderOnce(const std::string& listPath, std::vector<std::string>& problems, std::vector<std::u16string>& visited);
};
