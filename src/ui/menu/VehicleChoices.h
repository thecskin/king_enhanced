#pragma once

#include <array>
#include <string>
#include <vector>

// Машины в списках выбора меню: заказ у дилера по рации и выбор машины в сетевой игре.
// Сначала машины игры (порядок и имена оригинала), за ними машины модов. Машины модов
// добавляются только при запуске, до первого чтения списков: меню держат указатели на
// элементы списков до выхода из игры, добавление после чтения отклоняется
struct VehicleChoice {
    static constexpr int kPaints = 4;

    std::string mImage;                       // основа имени маски-картинки; пусто - без картинки
    std::array<std::string, kPaints> mModels; // scheme-имена записей реестра по окраскам
    // Префикс записи техники (TechData::mResourcePrefix). У машин игры в списке рации - имя
    // маски: маски рации названы префиксами техники
    std::string mTechPrefix;
    std::string mBasePrefix; // машина мода: префикс машины основы
    bool mFromMod = false;
};

const std::vector<VehicleChoice>& RadioVehicleChoices();
const std::vector<VehicleChoice>& MultiplayerVehicleChoices();

// Машина мода в списках: models - основа scheme-имён (окраски <models>1..4); картинка
// пустая - картинка машины основы, если основа есть в этом списке, иначе без картинки
struct ModVehicleChoice {
    std::string mTechPrefix;
    std::string mBasePrefix;
    std::string mModels;
    std::string mRadioImage;
    std::string mMultiplayerImage;
    bool mMultiplayer = false;
};
void AddModVehicleChoice(const ModVehicleChoice& choice);

// Машину мода можно выбрать: все её окраски - записи реестра (gEVehicles) её собственной
// записи техники и у каждой окраски есть кластер. Иначе поиск записи по имени остановил бы игру
// или выбрал бы чужую машину, а машина без кластера окраски не строится. Записи реестра машины
// мода без загруженной модели при загрузке пропускаются, поэтому годная машина - с моделью
bool IsModChoiceUsable(const VehicleChoice& choice);
