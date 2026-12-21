#pragma once

#include "MainMenuElement.h"
#include "ui/menu/VehicleChoices.h"

#include <array>
#include <vector>

class Mask;
class SpriteList;

class MenuMultiplayer : public MainMenuElement {
public:
    // id спрайтов меню
    enum : int {
        kBtnJoin         = 118,
        kBtnHost         = 119,
        kBtnNextVehicle  = 120,
        kBtnPrevVehicle  = 121,
        kBtnNextColor    = 122,
        kListConnections = 123,
    };

protected:
    std::vector<std::array<Mask*, VehicleChoice::kPaints>> mVehicleMasks; // по машине списка
    SpriteList* m_pConnectionsSpriteList;
    // Выбор машины игрока на экране мультиплеера: индекс машины в
    // MultiplayerVehicleChoices и раскраски (0..3) - вместе адресуют
    // mVehicleMasks[машина][цвет], который рисует RenderMenu.
    int mSelectedVehicle {};
    int mSelectedColor {};

public:
    MenuMultiplayer(ScreenElement* a2);

    int VehicleCount() const { return static_cast<int>(mVehicleMasks.size()); }

    // Индекс модели и раскраски машины игрока в сетевой игре: их читают
    // BuildMpCarResourceName / FindTechIndexByMpCarPrefix и загрузчик уровня
    // (TheGame::PreLoadGame берёт цвет как индекс mCarClassRes)
    int GetSelectedVehicle() const { return mSelectedVehicle; }
    int GetSelectedColor() const { return mSelectedColor; }

    // sprite overrides
    int RenderMenu(GfxSurface* data) override;
    void SpriteClicked(int spriteId) override;
};

// Хелперы выбора игрока на экране мультиплеера; единственный вызыватель -
// TheGame::PreLoadGame.

// 0x51A370 - имя ресурса машины игрока в сетевой игре:
// scheme-имя выбранной окраски выбранной машины в общий статический буфер;
// возврат - он же.
char* BuildMpCarResourceName();

// 0x51A3B0 - индекс записи gTechData, чей mResourcePrefix совпал с
// префиксом выбранной машины ("Mercedes", не "MERCEDES_TRACTOR"); при неудаче
// LogError("Incorrect prefix", префикс), фатальная.
int32 FindTechIndexByMpCarPrefix();

// Глобальный инстанс (создаёт MainMenu)
inline MenuMultiplayer* gMenuMultiplayer = nullptr; // 0x6CECB4
