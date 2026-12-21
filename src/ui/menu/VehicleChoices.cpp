#include "ui/menu/VehicleChoices.h"

#include "core/Log.h"
#include "game/ai/EVehicle.h"
#include "game/vehicle/VehicleGlobals.h"      // gTechData
#include "game/vehicle/VehicleNodes.h"        // FindCarClassResource
#include "game/vehicle/tech/TechData.h"
#include "game/vehicle/tech/TechDataLoader.h" // gTechDataCount
#include "io/FilePath.h"

#include <iterator>

namespace {

// 0x675B38 - маски заказа по рации (m1x\<имя><1..4>.msk)
const char* const kRadioImages[] = {"Daf", "Freightliner", "International", "Kamaz", "Kenworth", "Mack", "Mercedes", "Peterbilt", "Renault", "Scania", "Storm", "Volvo", "Zil", "DafR", "Sobol", "KamazR", "MercedesR", "RenaultR", "ScaniaR", "StormR", "VolvoR", "ZilR", "BmwM5", "Patrol", "Gazelle", "Toyota", "Cayman"};

// 0x675BA4 - основы имён моделей: окраска дописывается номером 1..4 (машины 0..22)
const char* const kRadioModelBases[] = {"DAF_TRACTOR", "FREIGHTLINER_TRACTOR", "INTERNATIONAL_TRACTOR", "KAMAZ_TRACTOR", "KENWORTH_TRACTOR", "MACK_TRACTOR", "MERCEDES_TRACTOR", "PETERBILT_TRACTOR", "RENAULT_TRACTOR", "SCANIA_TRACTOR", "URAGAN_TRACTOR", "VOLVO_TRACTOR", "ZIL_TRACTOR", "DAF_LORRY", "GAZEL_LORRY", "KAMAZ_LORRY", "MERCEDES_LORRY", "RENAULT_LORRY", "SCANIA_LORRY", "STORM_LORRY", "VOLVO_LORRY", "ZIL_LORRY", "BMW_M5_"};

// 0x675C10 - готовые имена по окраскам для машин 23..26
const char* const kRadioModelsByPaint[] = {"JEEP_NISSAN_GREEN", "JEEP_NISSAN_BLACK", "JEEP_NISSAN_WHITE", "JEEP_NISSAN_VIOLET", "GAZEL_BLUE_VAN", "GAZEL_GREEN_VAN", "GAZEL_GRAY_VAN", "GAZEL_RED_VAN", "JEEP_TOYOTA_GREEN", "JEEP_TOYOTA_BLACK", "JEEP_TOYOTA_PINK", "JEEP_TOYOTA_BROWN", "CAYMAN1", "CAYMAN2", "CAYMAN3", "CAYMAN4"};

static_assert(std::size(kRadioModelBases) + std::size(kRadioModelsByPaint) / VehicleChoice::kPaints == std::size(kRadioImages));

// 0x675AB4 / 0x675AE0 / 0x675B0C - сетевая игра: маски n\<имя><0..3>.msk, основы
// scheme-имён, префиксы записей техники
const char* const kMultiplayerImages[]   = {"Peter", "Mers", "Frei", "Volvo", "Scania", "Zil", "Daf", "Kamaz", "Reno", "Kenw", "Mack"};
const char* const kMultiplayerModels[]   = {"PETERBILT_TRACTOR", "MERCEDES_TRACTOR", "FREIGHTLINER_TRACTOR", "VOLVO_TRACTOR", "SCANIA_TRACTOR", "ZIL_TRACTOR", "DAF_TRACTOR", "KAMAZ_TRACTOR", "RENAULT_TRACTOR", "KENWORTH_TRACTOR", "MACK_TRACTOR"};
const char* const kMultiplayerPrefixes[] = {"Peterbilt", "Mercedes", "Freightliner", "Volvo", "Scania", "Zil", "Daf", "Kamaz", "Renault", "Kenworth", "Mack"};

static_assert(std::size(kMultiplayerImages) == std::size(kMultiplayerModels) && std::size(kMultiplayerModels) == std::size(kMultiplayerPrefixes));

// Окраски <основа>1..4
std::array<std::string, VehicleChoice::kPaints> PaintsOf(const std::string& base) {
    std::array<std::string, VehicleChoice::kPaints> models;
    for (int paint = 0; paint < VehicleChoice::kPaints; ++paint) {
        models[paint] = base + std::to_string(paint + 1);
    }
    return models;
}

std::vector<VehicleChoice>& RadioList() {
    static std::vector<VehicleChoice> list = [] {
        std::vector<VehicleChoice> out;
        for (size_t i = 0; i < std::size(kRadioImages); ++i) {
            VehicleChoice choice;
            choice.mImage      = kRadioImages[i];
            choice.mTechPrefix = kRadioImages[i];
            if (i < std::size(kRadioModelBases)) {
                choice.mModels = PaintsOf(kRadioModelBases[i]);
            } else {
                const size_t first = (i - std::size(kRadioModelBases)) * VehicleChoice::kPaints;
                for (int paint = 0; paint < VehicleChoice::kPaints; ++paint) {
                    choice.mModels[paint] = kRadioModelsByPaint[first + paint];
                }
            }
            out.push_back(choice);
        }
        return out;
    }();
    return list;
}

std::vector<VehicleChoice>& MultiplayerList() {
    static std::vector<VehicleChoice> list = [] {
        std::vector<VehicleChoice> out;
        for (size_t i = 0; i < std::size(kMultiplayerImages); ++i) {
            out.push_back({kMultiplayerImages[i], PaintsOf(kMultiplayerModels[i]), kMultiplayerPrefixes[i]});
        }
        return out;
    }();
    return list;
}

} // namespace

// Списки читают - машины модов больше не добавляются
static bool sListsRead = false;

const std::vector<VehicleChoice>& RadioVehicleChoices() {
    sListsRead = true;
    return RadioList();
}

const std::vector<VehicleChoice>& MultiplayerVehicleChoices() {
    sListsRead = true;
    return MultiplayerList();
}

// Картинка машины основы - у машины этого списка с префиксом основы
static std::string ImageOfBase(const std::vector<VehicleChoice>& list, const std::string& basePrefix) {
    for (const VehicleChoice& choice : list) {
        if (choice.mTechPrefix == basePrefix) {
            return choice.mImage;
        }
    }
    return {};
}

// Своя маска или маска основы; нет ни той, ни другой - строка в журнал, машина без картинки
static std::string ChoiceImage(const std::vector<VehicleChoice>& list, const std::string& own, const ModVehicleChoice& mod, const char* listName) {
    const std::string image = own.empty() ? ImageOfBase(list, mod.mBasePrefix) : own;
    if (image.empty()) {
        DebugLog("Mods: машина %s в списке %s без картинки - своей маски нет, у основы %s маски в этом списке нет", FilePath::GameToUtf8(mod.mTechPrefix).c_str(), listName, FilePath::GameToUtf8(mod.mBasePrefix).c_str());
    }
    return image;
}

void AddModVehicleChoice(const ModVehicleChoice& mod) {
    if (sListsRead) {
        // Меню держат указатели на элементы списков: после первого чтения списки не растут
        DebugLog("Mods: машина %s добавлена после сборки меню - в списках её нет", FilePath::GameToUtf8(mod.mTechPrefix).c_str());
        return;
    }
    const std::array<std::string, VehicleChoice::kPaints> models = PaintsOf(mod.mModels);
    RadioList().push_back({ChoiceImage(RadioList(), mod.mRadioImage, mod, "дилера"), models, mod.mTechPrefix, mod.mBasePrefix, true});
    if (mod.mMultiplayer) {
        MultiplayerList().push_back({ChoiceImage(MultiplayerList(), mod.mMultiplayerImage, mod, "сетевой игры"), models, mod.mTechPrefix, mod.mBasePrefix, true});
    }
}

bool IsModChoiceUsable(const VehicleChoice& choice) {
    int32 techId = -1;
    for (int32 i = 0; i < gTechDataCount && techId < 0; ++i) {
        if (choice.mTechPrefix == gTechData[i].mResourcePrefix) {
            techId = i;
        }
    }
    // У каждой окраски - запись реестра этой машины и свой кластер: без кластера окраски
    // машина игрока в сетевой игре не строится
    for (int32 paint = 0; paint < VehicleChoice::kPaints; ++paint) {
        if (techId < 0 || EVehicle_TechOfRecord(choice.mModels[paint].c_str()) != techId || !FindCarClassResource(choice.mTechPrefix.c_str(), paint)) {
            return false;
        }
    }
    return true;
}
