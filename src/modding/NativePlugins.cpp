#include "modding/NativePlugins.h"

#include "core/Log.h"
#include "core/Version.h"
#include "graphics/GfxSurface.h"
#include "io/FilePath.h"
#include "modding/ModManager.h"
#include "modding/ModsSettings.h"
#include "modding/Symbols.h"
#include "platform/Platform.h"
#include "ui/Font.h"

#include <SDL3/SDL_platform.h>
#include <algorithm>
#include <cstddef>

// Плагин для KeApi: выдаётся плагину в KE_ModMain и в каждом вызове API
struct KeMod {
    std::string mModId; // кодировка игры
    std::string mName;  // "<id мода>/<файл>", UTF-8 - для журнала
    std::string mPath;  // абсолютный путь папки мода, UTF-8
    bool mFailed {};    // KE_ModMain отказал: подписки не принимаются
};

struct KeDrawContext {
    GfxSurface* mSurface;
    Font* mFont;
};

// Таблица - формат для плагинов: поля только добавляются в конец
static_assert(offsetof(KeApi, version) == 0 && offsetof(KeApi, size) == 4, "заголовок KeApi");
static_assert(offsetof(KeApi, log) == 8 && offsetof(KeApi, game_version) == 8 + 6 * sizeof(void*) && offsetof(KeApi, hook) == 8 + 9 * sizeof(void*), "порядок функций KeApi");
static_assert(sizeof(KeKeyEvent) == 8, "KeKeyEvent");

NativePlugins gNativePlugins;

namespace {

// Папка библиотек этой сборки внутри plugins/ мода
#if defined(SDL_PLATFORM_IOS)
constexpr const char* kPlatformDirectory = nullptr; // код из модов на iOS не грузится
#elif defined(_WIN32) && defined(_WIN64)
constexpr const char* kPlatformDirectory = "windows-x64";
#elif defined(_WIN32)
constexpr const char* kPlatformDirectory = "windows-x86";
#elif defined(__ANDROID__) && defined(__aarch64__)
constexpr const char* kPlatformDirectory = "android-arm64";
#elif defined(__APPLE__) && defined(__aarch64__)
constexpr const char* kPlatformDirectory = "macos-arm64";
#elif defined(__APPLE__) && defined(__x86_64__)
constexpr const char* kPlatformDirectory = "macos-x64";
#elif defined(__linux__) && defined(__x86_64__)
constexpr const char* kPlatformDirectory = "linux-x64";
#elif defined(__linux__) && defined(__aarch64__)
constexpr const char* kPlatformDirectory = "linux-arm64";
#else
constexpr const char* kPlatformDirectory = nullptr;
#endif

#if defined(_WIN32)
constexpr const char* kLibraryWildcard = "*.dll";
#elif defined(__APPLE__)
constexpr const char* kLibraryWildcard = "*.dylib";
#else
constexpr const char* kLibraryWildcard = "*.so";
#endif

// Стиль шрифта меню, которым рисуется счётчик кадров (цвет текста)
constexpr uint32 kHudTextStyle = 7;

} // namespace

void KE_CALL NativePlugins::ApiLog(KeMod* mod, const char* text) {
    DebugLog("Mods: %s: %s", mod->mName.c_str(), text ? text : "");
}

const char* KE_CALL NativePlugins::ApiModPath(KeMod* mod) {
    return mod->mPath.c_str();
}

int32_t KE_CALL NativePlugins::ApiOn(KeMod* mod, int32_t event, KeEventFn fn, void* user) {
    if (event < 0 || event >= KE_EVENT_COUNT || !fn || mod->mFailed) {
        return -1;
    }
    gNativePlugins.mSubscribers[event].push_back({mod, fn, user});
    return 0;
}

void KE_CALL NativePlugins::ApiDrawText(KeDrawContext* context, int32_t x, int32_t y, const char* text) {
    if (context && text) {
        DrawMenuText(context->mSurface, x, y, context->mFont, FilePath::Utf8ToGame(text).c_str(), kHudTextStyle, 0);
    }
}

int32_t KE_CALL NativePlugins::ApiTextWidth(KeDrawContext* context, const char* text) {
    return context && text ? context->mFont->GetProportionalTextLen(FilePath::Utf8ToGame(text).c_str()) : 0;
}

void KE_CALL NativePlugins::ApiFrameSize(KeDrawContext* context, int32_t* width, int32_t* height) {
    if (width) {
        *width = context ? context->mSurface->mWidth : 0;
    }
    if (height) {
        *height = context ? context->mSurface->mHeight : 0;
    }
}

const char* KE_CALL NativePlugins::ApiGameVersion() {
    return kGameVersion;
}

const void* KE_CALL NativePlugins::ApiFind(const char* name) {
    return name ? gSymbols.Find(name) : nullptr;
}

const void* KE_CALL NativePlugins::ApiFindOriginal(uint32_t original) {
    return gSymbols.FindOriginal(original);
}

int32_t KE_CALL NativePlugins::ApiHook(KeMod* mod, const void* target, const void* detour, const void** original) {
    // Вне KE_ModMain mStartingMod пуст: пустой mod с ним не совпадает
    if (!mod || mod != gNativePlugins.mStartingMod) {
        DebugLog("Mods: %s: перехват %p отклонён: только внутри KE_ModMain", mod ? mod->mName.c_str() : "?", target);
        return KE_HOOK_REFUSED;
    }
    const FunctionHooks::Result result = gNativePlugins.mHooks.Install(mod, target, detour, original);
    if (result.mCode == KE_HOOK_OK) {
        DebugLog("Mods: %s: перехват %p", mod->mName.c_str(), target);
    } else if (result.mCode == KE_HOOK_TAKEN) {
        DebugLog("Mods: %s: перехват %p отклонён: функцию уже перехватил %s", mod->mName.c_str(), target, gNativePlugins.mHooks.FindOwner(target)->mName.c_str());
    } else {
        DebugLog("Mods: %s: перехват %p отклонён: %s", mod->mName.c_str(), target, result.mReason);
    }
    return result.mCode;
}

void NativePlugins::Load() {
    if (!kPlatformDirectory) {
        return;
    }
    int32 skipped = 0;
    for (const ModManager::Mod* mod : gModManager.GetLoadedMods()) {
        const std::string directory = mod->mDirectory + "\\" + ModManager::kPluginsDirectory + "\\" + kPlatformDirectory;
        std::vector<std::string> names;
        for (const FileEntry& entry : FilePath::ListFiles(directory.c_str(), kLibraryWildcard)) {
            if (!entry.mIsDirectory) {
                names.push_back(entry.mName);
            }
        }
        // Порядок списка файлов зависит от файловой системы
        std::sort(names.begin(), names.end());
        for (const std::string& name : names) {
            if (gModsSettings.nativePlugins) {
                LoadFile(mod->mId, mod->mDirectory, directory + "\\" + name);
            } else {
                // Плагин виден в отладочной панели: игрок знает, что мод его принёс
                mPlugins.push_back({mod->mId, directory + "\\" + name, "нативные плагины выключены в настройках"});
                ++skipped;
            }
        }
    }
    if (skipped) {
        DebugLog("Mods: нативные плагины выключены в настройках - не загружено: %d", skipped);
    }
}

void NativePlugins::LoadFile(const std::string& modId, const std::string& modDir, const std::string& file) {
    Plugin& plugin             = mPlugins.emplace_back(Plugin {modId, file, {}});
    const std::string fileUtf8 = FilePath::GameToUtf8(file);
    void* const library        = platform::LoadDynamicLibrary(FilePath::AbsolutePathUtf8(file.c_str()).c_str());
    const auto main            = library ? reinterpret_cast<KeModMainFn>(platform::FindLibrarySymbol(library, KE_MOD_MAIN_NAME)) : nullptr;
    if (!library) {
        plugin.mError = "библиотека не загрузилась: " + platform::LastLibraryError();
    } else if (!main) {
        plugin.mError = "нет функции " KE_MOD_MAIN_NAME;
    } else {
        static const KeApi kApi    = {KE_MOD_API_VERSION, sizeof(KeApi), &ApiLog, &ApiModPath, &ApiOn, &ApiDrawText, &ApiTextWidth, &ApiFrameSize, &ApiGameVersion, &ApiFind, &ApiFindOriginal, &ApiHook};
        const std::string fileName = fileUtf8.substr(fileUtf8.find_last_of("\\/") + 1);
        KeMod* const mod           = mMods.emplace_back(std::make_unique<KeMod>(KeMod {modId, FilePath::GameToUtf8(modId) + "/" + fileName, FilePath::AbsolutePathUtf8(modDir.c_str())})).get();
        mStartingMod               = mod;
        const int32_t result       = main(&kApi, mod);
        mStartingMod               = nullptr;
        if (result != 0) {
            plugin.mError = "KE_ModMain вернула " + std::to_string(result);
            mod->mFailed  = true;
            mHooks.RemoveOwner(mod);
            for (std::vector<Subscriber>& list : mSubscribers) {
                std::erase_if(list, [&](const Subscriber& subscriber) { return subscriber.mMod == mod; });
            }
        }
    }
    if (!plugin.mError.empty()) {
        // Библиотека остаётся загруженной: KE_ModMain мог запустить потоки или обработчики
        DebugLog("Mods: плагин %s не работает: %s", fileUtf8.c_str(), plugin.mError.c_str());
        return;
    }
    DebugLog("Mods: плагин %s загружен", fileUtf8.c_str());
}

void NativePlugins::GameStarted() {
    if (!mInGame) {
        mInGame = true;
        Emit(KE_EVENT_GAME_START, nullptr);
    }
}

bool NativePlugins::GameEnded() {
    if (!mInGame) {
        return false;
    }
    mInGame = false;
    Emit(KE_EVENT_GAME_END, nullptr);
    return true;
}

void NativePlugins::Shutdown() {
    if (mShutDown) {
        return;
    }
    mShutDown = true;
    GameEnded();
    Emit(KE_EVENT_SHUTDOWN, nullptr);
    mHooks.RemoveAll();
}

bool NativePlugins::Emit(int32 event, void* data) {
    // Обработчик может подписаться и на это событие: список растёт, новые - со следующего раза
    std::vector<Subscriber>& list = mSubscribers[event];
    const size_t count            = list.size();
    for (size_t i = 0; i < count; ++i) {
        const Subscriber subscriber = list[i];
        if (subscriber.mFn(event, data, subscriber.mUser) != 0 && event == KE_EVENT_KEY) {
            return true;
        }
    }
    return false;
}
void NativePlugins::EmitHud(GfxSurface* surface, Font* font) {
    if (mSubscribers[KE_EVENT_HUD].empty() || !surface || !font) {
        return;
    }
    KeDrawContext context {surface, font};
    Emit(KE_EVENT_HUD, &context);
}
