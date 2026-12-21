#pragma once
#include "core/common.h"
#include "modding/FunctionHooks.h"
#include "modding/include/ke_mod.h"

#include <memory>
#include <string>
#include <vector>

class Font;
class GfxSurface;

// Нативные плагины модов (plugins/<платформа>/*.<dll|dylib|so>): загрузка после открытия
// окна, в порядке загрузки модов, и события игры для них. Библиотеки не выгружаются до
// выхода из игры: у плагина могут быть свои потоки и обработчики
class NativePlugins {
public:
    struct Plugin {
        std::string mModId; // кодировка игры
        std::string mFile;  // путь от папки игры, кодировка игры
        std::string mError; // почему не работает, UTF-8; пусто - работает
    };

    void Load();

    // Начало и конец игры. Конец приходит по разным путям (выход в меню, конец сетевой
    // игры, выход из программы), поэтому событие уходит, только если игра идёт
    void GameStarted();
    // true - игра шла и событие ушло
    bool GameEnded();
    // Выход из программы: конец игры, если она идёт, и последнее событие. Повторный вызов
    // ничего не делает: выход приходит и из кадра, и после цикла событий
    void Shutdown();

    // Событие всем подписчикам в порядке загрузки. KE_EVENT_KEY: true - клавишу взял плагин,
    // остальные подписчики и игра её не получают
    bool Emit(int32 event, void* data);
    // KE_EVENT_HUD: кадр, в котором рисуют плагины
    void EmitHud(GfxSurface* surface, Font* font);

    const std::vector<Plugin>& GetPlugins() const { return mPlugins; }

private:
    struct Subscriber {
        KeMod* mMod;
        KeEventFn mFn;
        void* mUser;
    };

    static void KE_CALL ApiLog(KeMod* mod, const char* text);
    static const char* KE_CALL ApiModPath(KeMod* mod);
    static int32_t KE_CALL ApiOn(KeMod* mod, int32_t event, KeEventFn fn, void* user);
    static void KE_CALL ApiDrawText(KeDrawContext* context, int32_t x, int32_t y, const char* text);
    static int32_t KE_CALL ApiTextWidth(KeDrawContext* context, const char* text);
    static void KE_CALL ApiFrameSize(KeDrawContext* context, int32_t* width, int32_t* height);
    static const char* KE_CALL ApiGameVersion();
    static const void* KE_CALL ApiFind(const char* name);
    static const void* KE_CALL ApiFindOriginal(uint32_t original);
    static int32_t KE_CALL ApiHook(KeMod* mod, const void* target, const void* detour, const void** original);

    void LoadFile(const std::string& modId, const std::string& modDir, const std::string& file);

    std::vector<Plugin> mPlugins;
    std::vector<std::unique_ptr<KeMod>> mMods;
    std::vector<Subscriber> mSubscribers[KE_EVENT_COUNT];
    FunctionHooks mHooks;
    KeMod* mStartingMod {}; // плагин, чей KE_ModMain сейчас идёт: перехваты - только в нём
    bool mInGame {};
    bool mShutDown {};
};

extern NativePlugins gNativePlugins;
