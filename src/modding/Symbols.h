#pragma once
#include "core/common.h"

#include <iosfwd>
#include <mutex>
#include <string>
#include <unordered_map>

// Адреса функций и глобальных переменных игры по именам: файл <имя исполняемого файла>.symbols рядом с ним (его
// пишет tools/modding/gen_symbols.py при сборке; формат - там же). Файл берётся, только если
// он от этой сборки (отметка образа в первой строке, platform::ExecutableImageId). Вызовы,
// которые компилятор встроил, адрес функции не используют
class Symbols {
public:
    // Адрес функции по имени с параметрами в записи этой сборки или по имени без них, адрес
    // переменной по имени; nullptr - нет такого имени, под ним несколько разных символов или
    // нет файла.
    // Потокобезопасно: файл читается при первом поиске
    const void* Find(const std::string& name);
    // Адрес функции или переменной, которая в king.exe 8.2 лежала по original
    const void* FindOriginal(uint32 original);

private:
    // Смещение от начала образа; kAmbiguous - под именем несколько разных символов
    static constexpr uint64 kAmbiguous = ~uint64 {0};

    void Load();
    void Parse(std::istream& lines);
    const void* Address(const std::unordered_map<std::string, uint64>& table, const std::string& name) const;
    static void Add(std::unordered_map<std::string, uint64>& table, const std::string& name, uint64 offset);

    std::once_flag mLoaded;
    const uint8* mBase {};
    std::unordered_map<std::string, uint64> mByName;     // имя с параметрами
    std::unordered_map<std::string, uint64> mByBareName; // имя без параметров
    std::unordered_map<uint32, uint64> mByOriginal;
};

extern Symbols gSymbols;
