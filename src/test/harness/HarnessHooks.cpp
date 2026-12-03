#include "test/harness/HarnessHooks.h"

#include "game/ai/EVehicle.h"
#include "game/scheme/SchemeSymbol.h"
#include "game/vehicle/VehicleGlobals.h"
#include "game/vehicle/tech/TechData.h"
#include "test/harness/TestHarness.h"

#include <SDL3/SDL.h>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace harness {

bool IsActive() {
    return TestHarness::Get().IsActive();
}

uint64 PerfCounter() {
    return TestHarness::Get().GetClock().Read();
}

uint64 PerfFrequency() {
    return VirtualClock::kFrequency;
}

uint32 CoarseTicksMs() {
    return static_cast<uint32>(PerfCounter() / 1000000ull);
}

platform::ClockTrack SetClockTrack(platform::ClockTrack track) {
    return TestHarness::Get().GetClock().SetTrack(track);
}

platform::ClockTrack CurrentClockTrack() {
    return TestHarness::Get().GetClock().GetTrack();
}

void OnPresent() {
    TestHarness::Get().OnPresent();
}

bool DrawsUiInFrame() {
    return TestHarness::Get().IsActive() && TestHarness::Get().DrawsUiInFrame();
}

void OnFreshTargetClear(float* rgba) {
    if (TestHarness::Get().IsMagenta()) {
        rgba[0] = 1.0f;
        rgba[1] = 0.0f;
        rgba[2] = 1.0f;
        rgba[3] = 1.0f;
    }
}

void OnColorClear(const char* kind, int32 left, int32 top, int32 right, int32 bottom, uint32 color) {
    TestHarness::Get().OnColorClear(kind, left, top, right, bottom, color);
}

bool OnWarpMouse(float x, float y) {
    return TestHarness::Get().OnWarpMouse(x, y);
}

const char* MapConfigFile(const char* fileName) {
    const std::string& config = TestHarness::Get().GetConfigPath();
    if (config.empty() || !fileName) {
        return fileName;
    }
    const char* name = fileName;
    for (const char* p = fileName; *p; ++p) {
        if (*p == '/' || *p == '\\') {
            name = p + 1;
        }
    }
    return SDL_strcasecmp(name, "truck.ini") == 0 ? config.c_str() : fileName;
}

std::string MapConfigDirectory(const char* directory) {
    TestHarness& harness = TestHarness::Get();
    if (!harness.IsActive()) {
        return directory;
    }
    if (!harness.GetConfigDirectory().empty()) {
        return harness.GetConfigDirectory();
    }
    return harness.GetOutDir() + "/" + directory;
}

std::string MapOutputFile(const char* fileName) {
    TestHarness& harness = TestHarness::Get();
    if (!harness.IsActive() || !fileName || strpbrk(fileName, "/\\:")) {
        return fileName ? fileName : "";
    }
    return harness.GetOutDir() + "/" + fileName;
}

const char* OverrideReplayName(const char* name) {
    const std::string& replay = TestHarness::Get().GetReplayName();
    return replay.empty() ? name : replay.c_str();
}

const char* OverrideLiveVehicle(const char* name) {
    const char* const want = getenv("KING_HARNESS_CAR");
    if (!want || !*want || !TestHarness::Get().IsActive()) {
        return name;
    }
    auto text   = [](const std::vector<char>& v) { return v.empty() ? "" : v.data(); };
    auto scheme = [](const EVehicle* rec) {
        SchemeValue value             = rec->mSchemeName;
        const SchemeSymbol* const sym = static_cast<const SchemeSymbol*>(value.Deref());
        return sym && sym->GetName() ? sym->GetName() : "";
    };
    const bool list        = SDL_strcasecmp(want, "list") == 0;
    const EVehicle* byTech = nullptr;
    const EVehicle* byShow = nullptr;
    for (const EVehicle* rec : gEVehicles) {
        if (list) {
            const float mass = rec->mTechIndex >= 0 ? gTechData[rec->mTechIndex].mMass : -1.0f;
            fprintf(stderr, "harness car: scheme %s tech %s kind %d mass %.0f name %s\n", scheme(rec), text(rec->mTechName), rec->mKind, mass, text(rec->mDisplayName));
            continue;
        }
        if (SDL_strcasecmp(scheme(rec), want) == 0) {
            fprintf(stderr, "harness car: %s (scheme name)\n", scheme(rec));
            return scheme(rec);
        }
        if (!byTech && SDL_strcasecmp(text(rec->mTechName), want) == 0) {
            byTech = rec;
        }
        if (!byShow && SDL_strcasecmp(text(rec->mDisplayName), want) == 0) {
            byShow = rec;
        }
    }
    if (const EVehicle* const rec = byTech ? byTech : byShow) {
        fprintf(stderr, "harness car: %s -> %s\n", want, scheme(rec));
        return scheme(rec);
    }
    if (!list) {
        fprintf(stderr, "harness car: %s not found (KING_HARNESS_CAR=list prints the registry)\n", want);
    }
    return name;
}

} // namespace harness
