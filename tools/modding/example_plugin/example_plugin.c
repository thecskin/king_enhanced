/* Пример нативного плагина: строка поверх кадра со счётчиком кадров игры, клавиша F9,
 * которая её прячет и показывает, строки журнала о начале и конце игры и выходе, поиск
 * функций игры по имени и по адресу king.exe 8.2 и перехват функции (Windows): клавиша F11
 * прячет HUD заезда. Сборка - CMakeLists.txt рядом */
#include "ke_mod.h"

#include <stddef.h>
#include <stdio.h>

#define KEY_F9  0x78
#define KEY_F11 0x7A

static const KeApi* gApi;
static KeMod* gMod;
static int32_t gFrames;
static int32_t gVisible    = 1;
static int32_t gHudVisible = 1;

/* TaskPager::Draw() - метод: на 32-битной Windows this приходит в ECX (thiscall). Функция
 * __fastcall получает его так же, второй параметр (EDX) не используется */
#if defined(_WIN32) && !defined(_WIN64)
typedef void(__fastcall* PagerDrawFn)(void* pager, void* unused);
#define PAGER_DRAW_DETOUR(name)    void __fastcall name(void* pager, void* unused)
#define PAGER_DRAW_CALL(fn, pager) fn(pager, NULL)
#else
typedef void (*PagerDrawFn)(void* pager);
#define PAGER_DRAW_DETOUR(name)    void name(void* pager)
#define PAGER_DRAW_CALL(fn, pager) fn(pager)
#endif
static PagerDrawFn gPagerDraw;

static int32_t KE_CALL OnFrame(int32_t event, void* data, void* user) {
    (void)event;
    (void)data;
    (void)user;
    ++gFrames;
    return 0;
}

static int32_t KE_CALL OnHud(int32_t event, void* data, void* user) {
    (void)event;
    (void)user;
    if (gVisible) {
        char text[64];
        int32_t width  = 0;
        int32_t height = 0;
        gApi->frame_size((KeDrawContext*)data, &width, &height);
        snprintf(text, sizeof(text), "example plugin: %d frames", gFrames);
        gApi->draw_text((KeDrawContext*)data, 8, height - 8, text);
    }
    return 0;
}

static int32_t KE_CALL OnKey(int32_t event, void* data, void* user) {
    const KeKeyEvent* key = (const KeKeyEvent*)data;
    (void)event;
    (void)user;
    if (key->key == KEY_F9) {
        if (key->down) {
            gVisible = !gVisible;
        }
        return 1;
    }
    /* F11 забирается у игры, только пока перехват работает */
    if (key->key == KEY_F11 && gPagerDraw) {
        if (key->down) {
            gHudVisible = !gHudVisible;
        }
        return 1;
    }
    return 0;
}

/* Перехват TaskPager::Draw (весь HUD заезда): HUD рисуется, только пока его не спрятали клавишей F11 */
static PAGER_DRAW_DETOUR(PagerDrawDetour) {
#if defined(_WIN32) && !defined(_WIN64)
    (void)unused;
#endif
    if (gHudVisible) {
        PAGER_DRAW_CALL(gPagerDraw, pager);
    }
}

/* TaskPager::Draw - 0x569A40 в king.exe 8.2. При отказе gPagerDraw остаётся NULL */
static void HookPagerDraw(void) {
    int32_t result = 0;
    if (gApi->size < offsetof(KeApi, hook) + sizeof(gApi->hook)) {
        gApi->log(gMod, "hook: game too old");
        return;
    }
    result = gApi->hook(gMod, gApi->find_original(0x569A40), (const void*)PagerDrawDetour, (const void**)&gPagerDraw);
    gApi->log(gMod, result == KE_HOOK_OK ? "hook TaskPager::Draw: ok" : result == KE_HOOK_TAKEN     ? "hook TaskPager::Draw: taken"
                                                                    : result == KE_HOOK_UNSUPPORTED ? "hook TaskPager::Draw: unsupported"
                                                                                                    : "hook TaskPager::Draw: refused");
}

/* Поиск в игре: функция GameApp::ProcessFrame по имени, функция LoadEVehiclesFromScheme и
 * переменная gTheGame по имени и по адресу в king.exe 8.2 (0x42EC50, 0x696CC0). gInputFromDevice1
 * (0x6D207C) в Enhanced - ссылка на чужую переменную, а не переменная оригинала: её не находит ни
 * имя, ни адрес. Пример только сверяет адреса */
static void FindGameFunctions(void) {
    const void* byOriginal = NULL;
    if (gApi->size < offsetof(KeApi, find_original) + sizeof(gApi->find_original)) {
        gApi->log(gMod, "find: game too old");
        return;
    }
    gApi->log(gMod, gApi->find("GameApp::ProcessFrame") ? "find GameApp::ProcessFrame: found" : "find GameApp::ProcessFrame: not found");
    byOriginal = gApi->find_original(0x42EC50);
    gApi->log(gMod, byOriginal && byOriginal == gApi->find("LoadEVehiclesFromScheme") ? "find_original 0x42EC50: LoadEVehiclesFromScheme" : "find_original 0x42EC50: mismatch");
    byOriginal = gApi->find_original(0x696CC0);
    gApi->log(gMod, byOriginal && byOriginal == gApi->find("gTheGame") ? "find_original 0x696CC0: gTheGame" : "find_original 0x696CC0: mismatch");
    gApi->log(gMod, !gApi->find("gInputFromDevice1") && !gApi->find_original(0x6D207C) ? "alias 0x6D207C: not found" : "alias 0x6D207C: found");
}

static int32_t KE_CALL OnLifecycle(int32_t event, void* data, void* user) {
    (void)data;
    (void)user;
    gApi->log(gMod, event == KE_EVENT_GAME_START ? "game start" : event == KE_EVENT_GAME_END ? "game end"
                                                                                             : "shutdown");
    return 0;
}

KE_MOD_EXPORT int32_t KE_CALL KE_ModMain(const KeApi* api, KeMod* mod) {
    if (api->version < 1) {
        return 1;
    }
    gApi = api;
    gMod = mod;
    api->on(mod, KE_EVENT_FRAME, OnFrame, NULL);
    api->on(mod, KE_EVENT_HUD, OnHud, NULL);
    api->on(mod, KE_EVENT_KEY, OnKey, NULL);
    api->on(mod, KE_EVENT_GAME_START, OnLifecycle, NULL);
    api->on(mod, KE_EVENT_GAME_END, OnLifecycle, NULL);
    api->on(mod, KE_EVENT_SHUTDOWN, OnLifecycle, NULL);
    api->log(mod, "example plugin loaded");
    FindGameFunctions();
    HookPagerDraw();
    return 0;
}
