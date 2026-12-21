/* Пример нативного плагина: строка поверх кадра со счётчиком кадров игры, клавиша F9,
 * которая её прячет и показывает, и строки журнала о начале и конце игры и выходе.
 * Сборка - CMakeLists.txt рядом */
#include "ke_mod.h"

#include <stdio.h>

#define KEY_F9 0x78

static const KeApi* gApi;
static KeMod* gMod;
static int32_t gFrames;
static int32_t gVisible = 1;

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
    if (key->key != KEY_F9) {
        return 0;
    }
    if (key->down) {
        gVisible = !gVisible;
    }
    return 1;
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
    return 0;
}
