#include "modding/Symbols.h"

#include "core/Log.h"
#include "platform/Platform.h"

#include <cstdio>
#include <cstdlib>
#include <sstream>

Symbols gSymbols;

namespace {

constexpr const char* kHeaderPrefix = "# king.symbols 3 ";

// <имя исполняемого файла без расширения>.symbols рядом с ним: king.exe и king64.exe лежат
// в одной папке
std::string SymbolsPath() {
    const std::string executable = platform::ExecutablePath();
    const size_t slash           = executable.find_last_of("\\/");
    const size_t dot             = executable.rfind('.');
    const bool hasExtension      = dot != std::string::npos && (slash == std::string::npos || dot > slash);
    return executable.substr(0, hasExtension ? dot : executable.size()) + ".symbols";
}

bool ReadFile(const std::string& path, std::string& text) {
    FILE* const file = fopen(path.c_str(), "rb");
    if (!file) {
        return false;
    }
    char buffer[1 << 16];
    for (size_t read; (read = fread(buffer, 1, sizeof(buffer), file)) > 0;) {
        text.append(buffer, read);
    }
    fclose(file);
    return true;
}

} // namespace

void Symbols::Add(std::unordered_map<std::string, uint64>& table, const std::string& name, uint64 offset) {
    const auto [it, inserted] = table.emplace(name, offset);
    if (!inserted && it->second != offset) {
        it->second = kAmbiguous;
    }
}

void Symbols::Parse(std::istream& lines) {
    // "<смещение> <адрес 8.2 или -> <имя без параметров>\t<имя с параметрами>"
    std::string line;
    while (std::getline(lines, line)) {
        const size_t space1 = line.find(' ');
        const size_t space2 = line.find(' ', space1 + 1);
        const size_t tab    = line.find('\t', space2 + 1);
        if (space1 == std::string::npos || space2 == std::string::npos || tab == std::string::npos) {
            continue;
        }
        const uint64 offset = strtoull(line.c_str(), nullptr, 16);
        Add(mByBareName, line.substr(space2 + 1, tab - space2 - 1), offset);
        Add(mByName, line.substr(tab + 1), offset);
        if (line[space1 + 1] != '-') {
            mByOriginal.emplace(static_cast<uint32>(strtoul(line.c_str() + space1 + 1, nullptr, 16)), offset);
        }
    }
}

void Symbols::Load() {
    const std::string path     = SymbolsPath();
    const std::string fileName = path.substr(path.find_last_of("\\/") + 1);
    std::string text;
    mBase = static_cast<const uint8*>(platform::ExecutableImageBase());
    if (!mBase) {
        DebugLog("Mods: начало образа игры не найдено - поиск функций игры по имени не работает");
        return;
    }
    if (!ReadFile(path, text)) {
        DebugLog("Mods: нет %s рядом с игрой - поиск функций игры по имени не работает", fileName.c_str());
        return;
    }
    std::istringstream lines(text);
    std::string header;
    const std::string imageId = platform::ExecutableImageId();
    if (!std::getline(lines, header) || header != kHeaderPrefix + imageId || imageId.empty()) {
        DebugLog("Mods: %s - не от этой сборки игры, поиск функций игры по имени не работает", fileName.c_str());
        return;
    }
    Parse(lines);
    DebugLog("Mods: %s - имён %zu", fileName.c_str(), mByName.size());
}

const void* Symbols::Address(const std::unordered_map<std::string, uint64>& table, const std::string& name) const {
    const auto it = table.find(name);
    return it != table.end() && it->second != kAmbiguous ? mBase + it->second : nullptr;
}

const void* Symbols::Find(const std::string& name) {
    std::call_once(mLoaded, [this] { Load(); });
    if (const void* exact = Address(mByName, name)) {
        return exact;
    }
    return Address(mByBareName, name);
}

const void* Symbols::FindOriginal(uint32 original) {
    std::call_once(mLoaded, [this] { Load(); });
    const auto it = mByOriginal.find(original);
    return it != mByOriginal.end() ? mBase + it->second : nullptr;
}
