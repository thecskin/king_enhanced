/* Интерфейс нативных плагинов King of the Road: Enhanced (C, без зависимостей).
 *
 * Плагин - динамическая библиотека в папке мода, plugins/<платформа>/<имя>.<dll|dylib|so>,
 * с экспортируемой функцией KE_ModMain. Игра вызывает её один раз после открытия окна, в
 * порядке загрузки модов, а библиотеки одного мода - по имени файла. Все вызовы плагина -
 * в главном потоке. Плагины не выгружаются до выхода из игры.
 *
 * Совместимость: функции KeApi только добавляются в конец таблицы; KeApi::size - размер
 * таблицы в байтах у запущенной игры, по нему плагин видит, какие функции есть. Плагин
 * новее игры проверяет size перед вызовом новых функций. Все функции и обработчики -
 * соглашение KE_CALL (cdecl на 32-битной Windows), целые - фиксированной ширины, строки -
 * UTF-8; строки игры живут до выхода из игры, строки плагина игра копирует. */
#ifndef KE_MOD_H
#define KE_MOD_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define KE_MOD_API_VERSION 1

#if defined(_WIN32) && !defined(_WIN64)
#define KE_CALL __cdecl
#else
#define KE_CALL
#endif

/* Без украшения имён C++: игра ищет символ KE_ModMain */
#ifdef __cplusplus
#define KE_MOD_EXTERN_C extern "C"
#else
#define KE_MOD_EXTERN_C
#endif
#if defined(_WIN32)
#define KE_MOD_EXPORT KE_MOD_EXTERN_C __declspec(dllexport)
#else
#define KE_MOD_EXPORT KE_MOD_EXTERN_C __attribute__((visibility("default")))
#endif

typedef struct KeMod KeMod;                 /* плагин; выдаёт игра */
typedef struct KeDrawContext KeDrawContext; /* кадр события KE_EVENT_HUD; живёт только внутри обработчика */

/* События - значения int32_t */
#define KE_EVENT_GAME_START 0 /* начало игры (мир загружен); после перезапуска и загрузки сохранения - снова */
#define KE_EVENT_GAME_END   1 /* конец игры: выход в меню, перезапуск, загрузка сохранения, выход из программы */
#define KE_EVENT_FRAME      2 /* после каждого кадра, в меню и в игре */
#define KE_EVENT_HUD        3 /* поверх каждого кадра; data - KeDrawContext* */
#define KE_EVENT_KEY        4 /* клавиша для экрана игры; data - const KeKeyEvent*; см. ниже */
#define KE_EVENT_SHUTDOWN   5 /* выход из программы, последнее событие */
#define KE_EVENT_COUNT      6

/* KE_EVENT_KEY приходит перед тем, как клавишу получит экран игры (меню, игра, меню паузы);
 * обработчик, вернувший 1, забирает её у экрана и у следующих подписчиков. Клавиши, которые
 * игра обрабатывает раньше экрана (пауза, выход по Alt+F4, снимок экрана, коды), и системные
 * клавиши (F10 и клавиши с зажатым Alt) сюда не приходят. Нажатие и отпускание - отдельные события, удержание повторяет нажатие (автоповтор
 * системы); забравший нажатие сам решает про отпускание */
typedef struct KeKeyEvent {
    int32_t down; /* 1 - нажата, 0 - отпущена */
    int32_t key;  /* виртуальный код клавиши Windows (VK_*) на всех платформах */
} KeKeyEvent;

/* Обработчик события: data - по событию, user - из on(). Возврат важен только для KE_EVENT_KEY */
typedef int32_t(KE_CALL* KeEventFn)(int32_t event, void* data, void* user);

typedef struct KeApi {
    uint32_t version; /* KE_MOD_API_VERSION игры */
    uint32_t size;    /* sizeof(KeApi) у игры */

    /* Строка в журнал king_debug.log с именем мода и файла плагина */
    void(KE_CALL* log)(KeMod* mod, const char* text);
    /* Абсолютный путь папки мода с разделителями ОС, UTF-8 */
    const char*(KE_CALL* mod_path)(KeMod* mod);
    /* Подписка на событие; 0 - подписан, -1 - неизвестное событие или пустой fn. Подписка
     * внутри обработчика действует со следующего события */
    int32_t(KE_CALL* on)(KeMod* mod, int32_t event, KeEventFn fn, void* user);
    /* Текст шрифтом меню в кадре события KE_EVENT_HUD: x - левый край, y - нижняя строка
     * текста, в пикселях кадра; символы вне кодировки игры (CP1251) рисуются как "?" */
    void(KE_CALL* draw_text)(KeDrawContext* context, int32_t x, int32_t y, const char* text);
    /* Ширина текста шрифтом меню в пикселях */
    int32_t(KE_CALL* text_width)(KeDrawContext* context, const char* text);
    /* Размер кадра события KE_EVENT_HUD в пикселях */
    void(KE_CALL* frame_size)(KeDrawContext* context, int32_t* width, int32_t* height);
    /* Версия игры ("1.2.0") */
    const char*(KE_CALL* game_version)(void);
    /* Адрес функции или глобальной переменной игры по имени: функция - без параметров, как она
     * названа в коде ("GameApp::ProcessFrame"), или с параметрами в записи этой сборки; переменная
     * оригинала (с адресом в king.exe 8.2) - по имени ("gTheGame"). NULL - нет такого имени, под ним несколько разных символов (перегрузки;
     * конструкторы и деструкторы в сборках clang и gcc) или нет файла <имя exe>.symbols от этой
     * сборки. Вызовы, которые компилятор встроил, адрес функции не используют. Раскладка структур,
     * параметры функций и размер указателей (8 байт в 64-битной сборке) - свои у Enhanced, не как в
     * king.exe */
    const void*(KE_CALL* find)(const char* name);
    /* Адрес функции или глобальной переменной игры, которая в king.exe 8.2 лежала по адресу original;
     * NULL - нет такой */
    const void*(KE_CALL* find_original)(uint32_t original);
    /* Перехват функции игры (сейчас только в сборках Windows): вызовы target идут в detour,
     * *original - вызов исходной функции (detour зовёт её сам, если нужно); при отказе *original
     * не меняется. Только внутри KE_ModMain. Перехват действует до KE_EVENT_SHUTDOWN, после него
     * игра его снимает; у плагина, чей KE_ModMain отказал, перехваты снимаются сразу, и его
     * original больше вызывать нельзя. Включать и выключать своё поведение плагин может внутри
     * detour. Вызовы, которые компилятор встроил, перехват не видят; одинаковые по коду функции
     * сборка может слить в одну, и перехват одной ловит и другую. Результат - KE_HOOK_*, причина
     * отказа - в журнале */
    int32_t(KE_CALL* hook)(KeMod* mod, const void* target, const void* detour, const void** original);
} KeApi;

/* Результаты KeApi::hook */
#define KE_HOOK_OK          0
#define KE_HOOK_REFUSED     -1 /* пустой адрес, вызов вне KE_ModMain или начало функции нельзя переписать */
#define KE_HOOK_TAKEN       -2 /* функция уже перехвачена (этим или другим плагином) */
#define KE_HOOK_UNSUPPORTED -3 /* перехвата нет на этой платформе */

/* Точка входа плагина. 0 - плагин работает; иначе игра снимает его подписки и перехваты, больше их не
 * принимает и пишет код в журнал (библиотека остаётся загруженной: у плагина могли остаться
 * потоки или обработчики) */
typedef int32_t(KE_CALL* KeModMainFn)(const KeApi* api, KeMod* mod);
#define KE_MOD_MAIN_NAME "KE_ModMain"

#ifdef __cplusplus
}
#endif

#endif /* KE_MOD_H */
