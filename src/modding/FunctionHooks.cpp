#include "modding/FunctionHooks.h"

#include <algorithm>

#if defined(_WIN32)
#include "third_party/minhook/include/MinHook.h"
#endif

#if defined(_WIN32)

namespace {

// MinHook принимает адреса без const: код по ним он переписывает сам
void* CodeAddress(const void* address) {
    return const_cast<void*>(address);
}

void RemoveHook(const void* target) {
    MH_RemoveHook(CodeAddress(target));
}

} // namespace

FunctionHooks::Result FunctionHooks::Install(const KeMod* owner, const void* target, const void* detour, const void** original) {
    if (!target || !detour || !original) {
        return {KE_HOOK_REFUSED, "пустой адрес"};
    }
    if (FindOwner(target)) {
        return {KE_HOOK_TAKEN, "функция уже перехвачена"};
    }
    if (!mEngineReady) {
        const MH_STATUS status = MH_Initialize();
        if (status != MH_OK) {
            return {KE_HOOK_REFUSED, MH_StatusToString(status)};
        }
        mEngineReady = true;
    }
    void* trampoline       = nullptr;
    const MH_STATUS create = MH_CreateHook(CodeAddress(target), CodeAddress(detour), &trampoline);
    if (create != MH_OK) {
        return {KE_HOOK_REFUSED, MH_StatusToString(create)};
    }
    // Остальные потоки MinHook останавливает на время записи
    const MH_STATUS enable = MH_EnableHook(CodeAddress(target));
    if (enable != MH_OK) {
        RemoveHook(target);
        return {KE_HOOK_REFUSED, MH_StatusToString(enable)};
    }
    *original = trampoline;
    mHooks.push_back({target, owner});
    return {KE_HOOK_OK, nullptr};
}

void FunctionHooks::RemoveAll() {
    for (const Hook& hook : mHooks) {
        RemoveHook(hook.mTarget);
    }
    mHooks.clear();
    if (mEngineReady) {
        MH_Uninitialize();
        mEngineReady = false;
    }
}

#else

namespace {

void RemoveHook(const void*) {}

} // namespace

FunctionHooks::Result FunctionHooks::Install(const KeMod*, const void*, const void*, const void**) {
    return {KE_HOOK_UNSUPPORTED, "перехвата нет на этой платформе"};
}

void FunctionHooks::RemoveAll() {}

#endif

const KeMod* FunctionHooks::FindOwner(const void* target) const {
    const auto hook = std::find_if(mHooks.begin(), mHooks.end(), [&](const Hook& item) { return item.mTarget == target; });
    return hook != mHooks.end() ? hook->mOwner : nullptr;
}

void FunctionHooks::RemoveOwner(const KeMod* owner) {
    std::erase_if(mHooks, [&](const Hook& hook) {
        if (hook.mOwner != owner) {
            return false;
        }
        RemoveHook(hook.mTarget);
        return true;
    });
}
