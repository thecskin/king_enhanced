#include "io/FilePath.h"

#include <algorithm>
#include <cerrno>
#include <filesystem>
#include <map>
#include <memory>
#include <mutex>
#include <sys/stat.h>
#include <system_error>
#include <unordered_map>
#include <unordered_set>

#ifdef _WIN32
#include <direct.h>
#include <windows.h>
#endif

#ifdef KING_TEST_HARNESS
#include "test/harness/HarnessHooks.h"
#endif

namespace fs = std::filesystem;

namespace FilePath {

bool gForceCaseResolve = false;

namespace {

#ifdef _WIN32
const char kSep = '\\';
#else
const char kSep = '/';
#endif

// 0x98 в CP1251 не определён и отображается в U+0098, как у MultiByteToWideChar
const uint16 kCp1251High[0x40] = {
    0x0402,
    0x0403,
    0x201A,
    0x0453,
    0x201E,
    0x2026,
    0x2020,
    0x2021,
    0x20AC,
    0x2030,
    0x0409,
    0x2039,
    0x040A,
    0x040C,
    0x040B,
    0x040F,
    0x0452,
    0x2018,
    0x2019,
    0x201C,
    0x201D,
    0x2022,
    0x2013,
    0x2014,
    0x0098,
    0x2122,
    0x0459,
    0x203A,
    0x045A,
    0x045C,
    0x045B,
    0x045F,
    0x00A0,
    0x040E,
    0x045E,
    0x0408,
    0x00A4,
    0x0490,
    0x00A6,
    0x00A7,
    0x0401,
    0x00A9,
    0x0404,
    0x00AB,
    0x00AC,
    0x00AD,
    0x00AE,
    0x0407,
    0x00B0,
    0x00B1,
    0x0406,
    0x0456,
    0x0491,
    0x00B5,
    0x00B6,
    0x00B7,
    0x0451,
    0x2116,
    0x0454,
    0x00BB,
    0x0458,
    0x0405,
    0x0455,
    0x0457,
};

uint32 Cp1251ToCodePoint(uint8 c) {
    if (c < 0x80) {
        return c;
    }
    if (c < 0xC0) {
        return kCp1251High[c - 0x80];
    }
    return 0x0410 + (c - 0xC0);
}

int32 CodePointToCp1251(uint32 cp) {
    if (cp < 0x80) {
        return static_cast<int32>(cp);
    }
    if (cp >= 0x0410 && cp <= 0x044F) {
        return static_cast<int32>(cp - 0x0410 + 0xC0);
    }
    for (int32 i = 0; i < 0x40; ++i) {
        if (kCp1251High[i] == cp) {
            return 0x80 + i;
        }
    }
    return -1;
}

void AppendUtf8(std::string& out, uint32 cp) {
    if (cp < 0x80) {
        out += static_cast<char>(cp);
    } else if (cp < 0x800) {
        out += static_cast<char>(0xC0 | (cp >> 6));
        out += static_cast<char>(0x80 | (cp & 0x3F));
    } else if (cp < 0x10000) {
        out += static_cast<char>(0xE0 | (cp >> 12));
        out += static_cast<char>(0x80 | ((cp >> 6) & 0x3F));
        out += static_cast<char>(0x80 | (cp & 0x3F));
    } else {
        out += static_cast<char>(0xF0 | (cp >> 18));
        out += static_cast<char>(0x80 | ((cp >> 12) & 0x3F));
        out += static_cast<char>(0x80 | ((cp >> 6) & 0x3F));
        out += static_cast<char>(0x80 | (cp & 0x3F));
    }
}

// Байт вне корректной последовательности UTF-8 становится U+DC00 + байт:
// такие имена различимы и сравниваются побайтно
std::u32string DecodeUtf8(const std::string& text) {
    std::u32string out;
    out.reserve(text.size());
    size_t i = 0;
    while (i < text.size()) {
        const uint8 c = static_cast<uint8>(text[i]);
        int32 len     = 0;
        uint32 cp     = 0;
        if (c < 0x80) {
            len = 1;
            cp  = c;
        } else if ((c & 0xE0) == 0xC0) {
            len = 2;
            cp  = c & 0x1F;
        } else if ((c & 0xF0) == 0xE0) {
            len = 3;
            cp  = c & 0x0F;
        } else if ((c & 0xF8) == 0xF0) {
            len = 4;
            cp  = c & 0x07;
        }
        bool ok = len > 0 && i + len <= text.size();
        for (int32 k = 1; ok && k < len; ++k) {
            const uint8 next = static_cast<uint8>(text[i + k]);
            ok               = (next & 0xC0) == 0x80;
            cp               = (cp << 6) | (next & 0x3F);
        }
        if (ok) {
            out += static_cast<char32_t>(cp);
            i += len;
        } else {
            out += static_cast<char32_t>(0xDC00 + c);
            ++i;
        }
    }
    return out;
}

uint32 UpperChar(uint32 c) {
    if (c >= 'a' && c <= 'z') {
        return c - 0x20;
    }
    if (c < 0x80) {
        return c;
    }
    if ((c >= 0xE0 && c <= 0xFE && c != 0xF7) || (c >= 0x03B1 && c <= 0x03C9 && c != 0x03C2) || (c >= 0x0430 && c <= 0x044F)) {
        return c - 0x20;
    }
    if (c == 0xFF) {
        return 0x0178;
    }
    if (c >= 0x0450 && c <= 0x045F) {
        return c - 0x50;
    }
    if (((c >= 0x0460 && c <= 0x0481) || (c >= 0x048A && c <= 0x04BF)) && (c & 1) != 0) {
        return c - 1;
    }
    return c;
}

// Ключ сравнения имён: верхний регистр в единицах UTF-16
std::u16string NameKey(const std::string& utf8) {
    std::u16string key;
    for (char32_t cp : DecodeUtf8(utf8)) {
        const uint32 u = UpperChar(static_cast<uint32>(cp));
        if (u >= 0x10000) {
            key += static_cast<char16_t>(0xD800 + ((u - 0x10000) >> 10));
            key += static_cast<char16_t>(0xDC00 + ((u - 0x10000) & 0x3FF));
        } else {
            key += static_cast<char16_t>(u);
        }
    }
    return key;
}

bool MatchKey(const std::u16string& name, const std::u16string& pattern) {
    size_t n         = 0;
    size_t p         = 0;
    size_t starP     = std::u16string::npos;
    size_t starN     = 0;
    const size_t len = name.size();
    while (n < len) {
        if (p < pattern.size() && (pattern[p] == u'?' || pattern[p] == name[n])) {
            ++n;
            ++p;
        } else if (p < pattern.size() && pattern[p] == u'*') {
            starP = p++;
            starN = n;
        } else if (starP != std::u16string::npos) {
            p = starP + 1;
            n = ++starN;
        } else {
            return false;
        }
    }
    while (p < pattern.size() && pattern[p] == u'*') {
        ++p;
    }
    return p == pattern.size();
}

#ifdef _WIN32
std::wstring Utf8ToWide(const std::string& text) {
    if (text.empty()) {
        return std::wstring();
    }
    const int32 len = MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int32>(text.size()), nullptr, 0);
    std::wstring out(len, L'\0');
    MultiByteToWideChar(CP_UTF8, 0, text.data(), static_cast<int32>(text.size()), out.data(), len);
    return out;
}

std::string WideToUtf8(const std::wstring& text) {
    if (text.empty()) {
        return std::string();
    }
    const int32 len = WideCharToMultiByte(CP_UTF8, 0, text.data(), static_cast<int32>(text.size()), nullptr, 0, nullptr, nullptr);
    std::string out(len, '\0');
    WideCharToMultiByte(CP_UTF8, 0, text.data(), static_cast<int32>(text.size()), out.data(), len, nullptr, nullptr);
    return out;
}

fs::path ToFsPath(const std::string& utf8) {
    return fs::path(Utf8ToWide(utf8));
}

std::string FsNameToUtf8(const fs::path& name) {
    return WideToUtf8(name.native());
}
#else
fs::path ToFsPath(const std::string& utf8) {
    return fs::path(utf8);
}

std::string FsNameToUtf8(const fs::path& name) {
    return name.native();
}
#endif

// Строки внутри поиска - в UTF-8; в ОС уходит её кодировка
std::string Utf8ToOs(const std::string& utf8) {
#ifdef _WIN32
    return Utf8ToGame(utf8);
#else
    return utf8;
#endif
}

bool CaseMode() {
#ifdef _WIN32
    return gForceCaseResolve;
#else
    return true;
#endif
}

bool IsSep(char c) {
    return c == '\\' || c == '/';
}

bool IsAsciiLetter(char c) {
    return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z');
}

struct PathParts {
    std::string mRoot;
    std::vector<std::string> mParts;
    bool mTrailing = false;
    bool mEmpty    = true;
};

PathParts SplitPath(const char* path) {
    PathParts r;
    if (!path || !*path) {
        return r;
    }
    r.mEmpty      = false;
    const char* p = path;
#ifdef _WIN32
    if (IsSep(p[0]) && IsSep(p[1])) {
        r.mRoot = "\\\\";
        p += 2;
    } else if (IsAsciiLetter(p[0]) && p[1] == ':') {
        r.mRoot.assign(p, 2);
        p += 2;
        if (IsSep(*p)) {
            r.mRoot += kSep;
        }
    } else if (IsSep(*p)) {
        r.mRoot = kSep;
    }
#else
    if (IsSep(*p)) {
        r.mRoot = kSep;
    }
#endif
    std::string part;
    for (;; ++p) {
        if (*p == '\0' || IsSep(*p)) {
            if (!part.empty() && part != ".") {
                r.mParts.push_back(part);
            }
            part.clear();
            if (*p == '\0') {
                break;
            }
        } else {
            part += *p;
        }
    }
    r.mTrailing = IsSep(path[strlen(path) - 1]) && !r.mParts.empty();
    return r;
}

std::string AppendPart(const std::string& dir, const std::string& name) {
    if (dir.empty() || IsSep(dir.back()) || (dir.size() == 2 && dir[1] == ':')) {
        return dir + name;
    }
    return dir + kSep + name;
}

std::string JoinPath(const PathParts& parts) {
    if (parts.mEmpty) {
        return std::string();
    }
    std::string out = parts.mRoot;
    for (const std::string& part : parts.mParts) {
        out = AppendPart(out, part);
    }
    if (out.empty()) {
        return ".";
    }
    if (parts.mTrailing) {
        out += kSep;
    }
    return out;
}

struct DirEntry {
    std::string mName; // UTF-8
    std::u16string mKey;
    bool mIsDirectory = false;
};

bool EntryLess(const DirEntry& a, const DirEntry& b) {
    if (a.mKey != b.mKey) {
        return a.mKey < b.mKey;
    }
    return a.mName < b.mName;
}

struct DirListing {
    std::vector<DirEntry> mEntries; // по EntryLess
};

std::mutex& CacheMutex() {
    static std::mutex* mutex = new std::mutex;
    return *mutex;
}

// Ключ - путь каталога в UTF-8, как его собирает поиск
std::map<std::string, std::unique_ptr<DirListing>>& Cache() {
    static auto* cache = new std::map<std::string, std::unique_ptr<DirListing>>;
    return *cache;
}

// Под CacheMutex. nullptr - каталог не читается; отказ не кэшируется
const DirListing* GetListing(const std::string& dir) {
    const std::string key = dir.empty() ? std::string(".") : dir;
    auto it               = Cache().find(key);
    if (it != Cache().end()) {
        return it->second.get();
    }
    std::error_code ec;
    fs::directory_iterator iter(ToFsPath(key), ec);
    if (ec) {
        return nullptr;
    }
    auto listing = std::make_unique<DirListing>();
    for (const fs::directory_entry& entry : iter) {
        DirEntry e;
        e.mName = FsNameToUtf8(entry.path().filename());
        e.mKey  = NameKey(e.mName);
        std::error_code typeEc;
        e.mIsDirectory = entry.is_directory(typeEc);
        listing->mEntries.push_back(std::move(e));
    }
    std::sort(listing->mEntries.begin(), listing->mEntries.end(), EntryLess);
    const DirListing* result = listing.get();
    Cache()[key]             = std::move(listing);
    return result;
}

const DirEntry* FindEntry(const DirListing& listing, const std::string& name) {
    DirEntry probe;
    probe.mKey             = NameKey(name);
    auto it                = std::lower_bound(listing.mEntries.begin(), listing.mEntries.end(), probe, [](const DirEntry& a, const DirEntry& b) {
        return a.mKey < b.mKey;
    });
    const DirEntry* result = nullptr;
    for (; it != listing.mEntries.end() && it->mKey == probe.mKey; ++it) {
        if (it->mName == name) {
            return &*it;
        }
        if (!result) {
            result = &*it;
        }
    }
    return result;
}

struct Resolved {
    std::string mPath;     // кодировка ОС
    std::string mInternal; // UTF-8, без завершающего разделителя
    bool mFound = true;
};

Resolved Resolve(const char* path) {
    Resolved r;
    if (!CaseMode()) {
        r.mPath = NormalizePath(path);
        return r;
    }
    PathParts parts = SplitPath(path);
    parts.mRoot     = GameToUtf8(parts.mRoot);
    for (std::string& part : parts.mParts) {
        part = GameToUtf8(part);
    }
#ifndef _WIN32
    {
        PathParts plain        = parts;
        plain.mTrailing        = false;
        const std::string full = JoinPath(plain);
        struct stat st;
        if (!full.empty() && stat(full.c_str(), &st) == 0) {
            r.mInternal = full;
            r.mPath     = parts.mTrailing ? full + kSep : full;
            return r;
        }
    }
#endif
    std::lock_guard<std::mutex> lock(CacheMutex());
    std::string current = parts.mRoot;
    for (const std::string& part : parts.mParts) {
        std::string name = part;
        if (r.mFound && part != "..") {
            const DirListing* listing = GetListing(current);
            const DirEntry* entry     = listing ? FindEntry(*listing, part) : nullptr;
            std::error_code ec;
            if (entry) {
                name = entry->mName;
            } else if (!listing && fs::exists(ToFsPath(AppendPart(current, part)), ec)) {
                // Каталог без права чтения (песочница iOS выше контейнера
                // приложения): имя, которое есть на диске, проходит как задано
            } else {
                r.mFound = false;
            }
        }
        current = AppendPart(current, name);
    }
    if (current.empty() && !parts.mEmpty) {
        current = ".";
    }
    r.mInternal = current;
    r.mPath     = Utf8ToOs(parts.mTrailing ? current + kSep : current);
    return r;
}

bool IsWriteMode(const char* mode) {
    return strchr(mode, 'w') || strchr(mode, 'a') || strchr(mode, '+');
}

// Наложение модов: ключ - NameKey пути относительно корня игры с '/' между частями
struct ModOverlay {
    std::u16string mRootKey;                                // NameKey абсолютного пути корня игры с '/' на конце
    std::unordered_map<std::u16string, std::string> mFiles; // -> путь файла мода в кодировке ОС
    // Каталог -> записи наложения прямо в нём (файлы и подкаталоги, которых может не быть в игре)
    std::unordered_map<std::u16string, std::vector<DirEntry>> mDirectories;
};

// Живёт до выхода и не освобождается, как кэш каталогов: файлы открывают и во время
// разрушения статических объектов
const ModOverlay* sOverlay = nullptr;

std::string JoinWithSlash(const std::vector<std::string>& parts, size_t first) {
    std::string out;
    for (size_t i = first; i < parts.size(); ++i) {
        if (!out.empty()) {
            out += '/';
        }
        out += parts[i];
    }
    return out;
}

// Путь игры -> ключ относительно корня; false - путь вне корня или с ".."
bool OverlayKey(const ModOverlay& overlay, const char* path, std::u16string& key) {
    PathParts parts = SplitPath(path);
    for (std::string& part : parts.mParts) {
        if (part == "..") {
            return false;
        }
        part = GameToUtf8(part);
    }
    if (parts.mRoot.empty()) {
        key = NameKey(JoinWithSlash(parts.mParts, 0));
        return true;
    }
    std::string absolute = GameToUtf8(parts.mRoot);
    std::replace(absolute.begin(), absolute.end(), '\\', '/');
    absolute += JoinWithSlash(parts.mParts, 0);
    const std::u16string absoluteKey = NameKey(absolute);
    if (absoluteKey.compare(0, overlay.mRootKey.size(), overlay.mRootKey) != 0) {
        return false;
    }
    key = absoluteKey.substr(overlay.mRootKey.size());
    return true;
}

const std::string* FindOverlayFile(const char* path) {
    if (!sOverlay || !path) {
        return nullptr;
    }
    std::u16string key;
    if (!OverlayKey(*sOverlay, path, key)) {
        return nullptr;
    }
    const auto it = sOverlay->mFiles.find(key);
    return it != sOverlay->mFiles.end() ? &it->second : nullptr;
}

} // namespace

void SetModOverlay(const std::vector<OverlayFile>& files) {
    auto overlay = std::make_unique<ModOverlay>();
    std::error_code ec;
    std::string root = FsNameToUtf8(fs::current_path(ec));
    std::replace(root.begin(), root.end(), '\\', '/');
    if (root.empty() || root.back() != '/') {
        root += '/';
    }
    overlay->mRootKey = NameKey(root);
    // Ключи записей каталога, уже внесённых в mDirectories
    std::unordered_map<std::u16string, std::unordered_set<std::u16string>> listed;
    for (const OverlayFile& file : files) {
        PathParts parts = SplitPath(file.mGamePath.c_str());
        if (!parts.mRoot.empty() || parts.mParts.empty()) {
            continue;
        }
        for (std::string& part : parts.mParts) {
            part = GameToUtf8(part);
        }
        overlay->mFiles[NameKey(JoinWithSlash(parts.mParts, 0))] = Resolve(file.mSourcePath.c_str()).mPath;
        // Файл и каждый его каталог видны в листинге каталога выше
        for (size_t depth = 0; depth < parts.mParts.size(); ++depth) {
            const std::u16string directoryKey = NameKey(JoinWithSlash({parts.mParts.begin(), parts.mParts.begin() + depth}, 0));
            std::vector<DirEntry>& entries    = overlay->mDirectories[directoryKey];
            DirEntry entry;
            entry.mName        = parts.mParts[depth];
            entry.mKey         = NameKey(entry.mName);
            entry.mIsDirectory = depth + 1 < parts.mParts.size();
            if (listed[directoryKey].insert(entry.mKey).second) {
                entries.push_back(std::move(entry));
            }
        }
    }
    delete sOverlay;
    sOverlay = files.empty() ? nullptr : overlay.release();
}

std::u16string PathKey(const std::string& gamePath) {
    PathParts parts = SplitPath(gamePath.c_str());
    for (std::string& part : parts.mParts) {
        part = GameToUtf8(part);
    }
    return NameKey(JoinWithSlash(parts.mParts, 0));
}

std::string NormalizePath(const char* path) {
    return JoinPath(SplitPath(path));
}

std::string ResolvePath(const char* path) {
    if (const std::string* source = FindOverlayFile(path)) {
        return *source;
    }
    return Resolve(path).mPath;
}

std::string AbsolutePathUtf8(const char* path) {
#ifdef _WIN32
    const std::string utf8 = GameToUtf8(ResolvePath(path));
#else
    const std::string utf8 = ResolvePath(path);
#endif
    std::error_code ec;
    const fs::path absolute = fs::absolute(ToFsPath(utf8), ec);
    return ec ? utf8 : FsNameToUtf8(absolute);
}

std::string GameToUtf8(const std::string& text) {
    std::string out;
    out.reserve(text.size());
    for (char c : text) {
        AppendUtf8(out, Cp1251ToCodePoint(static_cast<uint8>(c)));
    }
    return out;
}

std::string Utf8ToGame(const std::string& text) {
    std::string out;
    for (char32_t cp : DecodeUtf8(text)) {
        const int32 c = CodePointToCp1251(static_cast<uint32>(cp));
        out += c < 0 ? '?' : static_cast<char>(c);
    }
    return out;
}

void InvalidateCache() {
    std::lock_guard<std::mutex> lock(CacheMutex());
    Cache().clear();
}

FILE* OpenFile(const char* path, const char* mode) {
#ifdef KING_TEST_HARNESS
    if (IsWriteMode(mode)) {
        const std::string output = harness::MapOutputFile(path);
        if (output != path) {
            return fopen(output.c_str(), mode);
        }
    }
#endif
    if (const std::string* source = FindOverlayFile(path)) {
        return fopen(source->c_str(), mode);
    }
    const Resolved r = Resolve(path);
    FILE* f          = fopen(r.mPath.c_str(), mode);
    if (f && !r.mFound && IsWriteMode(mode)) {
        InvalidateCache();
    }
    return f;
}

bool ReadAll(const char* path, std::string& text) {
    FILE* const file = OpenFile(path, "rb");
    if (!file) {
        return false;
    }
    char buffer[4096];
    size_t read = 0;
    while ((read = fread(buffer, 1, sizeof(buffer), file)) > 0) {
        text.append(buffer, read);
    }
    fclose(file);
    return true;
}

bool GetFileInfo(const char* path, int64* size, int64* modifyTime) {
    const std::string resolved = ResolvePath(path);
#ifdef _WIN32
    struct _stat64 st;
    if (_stat64(resolved.c_str(), &st) != 0) {
        return false;
    }
#else
    struct stat st;
    if (stat(resolved.c_str(), &st) != 0) {
        return false;
    }
#endif
    if (size) {
        *size = st.st_size;
    }
    if (modifyTime) {
        *modifyTime = st.st_mtime;
    }
    return true;
}

bool FileExists(const char* path) {
    return GetFileInfo(path, nullptr, nullptr);
}

bool RemoveFile(const char* path) {
    // Файл мода игра не удаляет: он часть мода, и без него наложение указывало бы в пустоту
    if (FindOverlayFile(path)) {
        return false;
    }
    const bool ok = remove(ResolvePath(path).c_str()) == 0;
    if (ok) {
        InvalidateCache();
    }
    return ok;
}

bool RenameFile(const char* from, const char* to) {
    // Файл мода с места не уводится (как и не удаляется); на его место - можно, это запись
    if (FindOverlayFile(from)) {
        return false;
    }
    const std::string source = ResolvePath(from);
    const std::string target = ResolvePath(to);
    // Цель может лежать в папке мода на другом томе, чем папка игры: там - копия и удаление
#ifdef _WIN32
    const bool ok = MoveFileExA(source.c_str(), target.c_str(), MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH | MOVEFILE_COPY_ALLOWED) != 0;
#else
    bool ok = rename(source.c_str(), target.c_str()) == 0;
    if (!ok && errno == EXDEV) {
        std::error_code ec;
        ok = fs::copy_file(ToFsPath(source), ToFsPath(target), fs::copy_options::overwrite_existing, ec) && remove(source.c_str()) == 0;
    }
#endif
    if (ok) {
        InvalidateCache();
    }
    return ok;
}

bool MakeDirectory(const char* path) {
    const std::string resolved = ResolvePath(path);
#ifdef _WIN32
    const bool ok = _mkdir(resolved.c_str()) == 0;
#else
    const bool ok = mkdir(resolved.c_str(), 0777) == 0;
#endif
    if (ok) {
        InvalidateCache();
    }
    return ok;
}

void ClearReadOnly(const char* path) {
    const std::string resolved = ResolvePath(path);
#ifdef _WIN32
    SetFileAttributesA(resolved.c_str(), FILE_ATTRIBUTE_ARCHIVE);
#else
    std::error_code error;
    fs::permissions(resolved, fs::perms::owner_write, fs::perm_options::add, error);
#endif
}

namespace {

std::vector<FileEntry> ListDiskFiles(const char* directory, const char* wildcard) {
    std::vector<FileEntry> out;
    if (!CaseMode()) {
#ifdef _WIN32
        std::string pattern = directory && *directory ? NormalizePath(directory) : std::string();
        pattern             = AppendPart(pattern, wildcard);
        WIN32_FIND_DATAA fd;
        HANDLE find = FindFirstFileA(pattern.c_str(), &fd);
        if (find == INVALID_HANDLE_VALUE) {
            return out;
        }
        do {
            FileEntry entry;
            entry.mName        = fd.cFileName;
            entry.mIsDirectory = (fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
            out.push_back(std::move(entry));
        } while (FindNextFileA(find, &fd));
        FindClose(find);
#endif
        return out;
    }
    const Resolved dir          = Resolve(directory && *directory ? directory : ".");
    const std::u16string filter = NameKey(GameToUtf8(wildcard));
    std::lock_guard<std::mutex> lock(CacheMutex());
    const DirListing* listing = GetListing(dir.mInternal);
    if (!listing) {
        return out;
    }
    for (const DirEntry& e : listing->mEntries) {
        if (MatchKey(e.mKey, filter)) {
            FileEntry entry;
            entry.mName        = Utf8ToGame(e.mName);
            entry.mIsDirectory = e.mIsDirectory;
            out.push_back(std::move(entry));
        }
    }
    return out;
}

} // namespace

std::vector<FileEntry> ListFiles(const char* directory, const char* wildcard) {
    std::vector<FileEntry> out = ListDiskFiles(directory, wildcard);
    std::u16string key;
    if (!sOverlay || !OverlayKey(*sOverlay, directory && *directory ? directory : ".", key)) {
        return out;
    }
    const auto it = sOverlay->mDirectories.find(key);
    if (it == sOverlay->mDirectories.end()) {
        return out;
    }
    // Маска - как у листинга диска на этой платформе: FindFirstFile отдаёт на "*.*" и
    // имена без точки
    std::u16string filter = NameKey(GameToUtf8(wildcard));
    if (!CaseMode() && filter == u"*.*") {
        filter = u"*";
    }
    std::unordered_set<std::u16string> onDisk;
    for (const FileEntry& entry : out) {
        onDisk.insert(NameKey(GameToUtf8(entry.mName)));
    }
    const size_t diskCount = out.size();
    for (const DirEntry& e : it->second) {
        if (!onDisk.count(e.mKey) && MatchKey(e.mKey, filter)) {
            FileEntry entry;
            entry.mName        = Utf8ToGame(e.mName);
            entry.mIsDirectory = e.mIsDirectory;
            out.push_back(std::move(entry));
        }
    }
    if (out.size() != diskCount) {
        std::stable_sort(out.begin(), out.end(), [](const FileEntry& a, const FileEntry& b) { return NameKey(GameToUtf8(a.mName)) < NameKey(GameToUtf8(b.mName)); });
    }
    return out;
}

} // namespace FilePath
