#pragma once
#include "core/common.h"
#include "modding/include/ke_mod.h"

#include <vector>

// Перехваты функций игры нативными плагинами: переход в начале функции на функцию плагина и
// вызов исходной через копию её начала. Начало функции переписывает MinHook; он есть только в
// сборках Windows, на остальных платформах перехват отказывает. У функции один перехват
class FunctionHooks {
public:
    struct Result {
        int32 mCode;         // KE_HOOK_*
        const char* mReason; // причина отказа для журнала; nullptr при KE_HOOK_OK
    };

    Result Install(const KeMod* owner, const void* target, const void* detour, const void** original);
    // Плагин, который перехватил target; nullptr - никто
    const KeMod* FindOwner(const void* target) const;
    // Перехваты плагина, чей KE_ModMain отказал: его код больше не вызывается
    void RemoveOwner(const KeMod* owner);
    // Выход из программы: после последнего события плагины не вызываются
    void RemoveAll();

private:
    struct Hook {
        const void* mTarget;
        const KeMod* mOwner;
    };

    std::vector<Hook> mHooks;
    bool mEngineReady {};
};
