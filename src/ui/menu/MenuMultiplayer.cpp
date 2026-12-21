#include "MenuMultiplayer.h"

#include "MainMenu.h"
#include "MenuControls.h"
#include "MenuGameStart.h"
#include "MenuHost.h"
#include "MenuNode.h"
#include "core/GameApp.h"
#include "core/Log.h"                         // LogError - "Incorrect prefix"
#include "game/core/ScreenElement.h"
#include "game/vehicle/VehicleGlobals.h"      // gTechData
#include "game/vehicle/tech/TechData.h"       // TechData::mResourcePrefix
#include "game/vehicle/tech/TechDataLoader.h" // gTechDataCount
#include "game/world/NamedResourceStorage.h"
#include "graphics/Mask.h"
#include "graphics/Texture.h"
#include "io/FilePath.h"
#include "net/NetSession.h"
#include "ui/Font.h"
#include "ui/menu/VehicleChoices.h"
#include "ui/sprite/Sprite.h"
#include "ui/sprite/SpriteContainer.h"
#include "ui/sprite/SpriteList.h"
#include "ui/sprite/SpriteScroll.h"

#include <cstdio>
#include <cstring>

// Общий статический буфер имени ресурса машины игрока: вызыватель кладёт указатель
// в AiWorldStartInfo::mLiveVehicleName, копии не делает.
static char gMpCarResourceName[68] = {}; // 0x6CE9CC

// Выбранная машина. Машина мода, чьих окрасок нет в реестре (запись пропущена при загрузке),
// заменяется машиной своей основы: поиск записи по имени остановил бы игру
static const VehicleChoice& SelectedChoice() {
    const VehicleChoice& choice = MultiplayerVehicleChoices()[gMenuMultiplayer->GetSelectedVehicle()];
    if (!choice.mFromMod || IsModChoiceUsable(choice)) {
        return choice;
    }
    // Без своей основы в списке (основа - не тягач списка) - первая машина списка
    const VehicleChoice* replacement = &MultiplayerVehicleChoices().front();
    for (const VehicleChoice& base : MultiplayerVehicleChoices()) {
        if (!base.mFromMod && base.mTechPrefix == choice.mBasePrefix) {
            replacement = &base;
        }
    }
    DebugLog("Mods: окраски машины %s неполны (записи реестра, кластеры) - в сетевой игре вместо неё %s", FilePath::GameToUtf8(choice.mTechPrefix).c_str(), replacement->mTechPrefix.c_str());
    return *replacement;
}

// 0x51A370
char* BuildMpCarResourceName() {
    snprintf(gMpCarResourceName, sizeof(gMpCarResourceName), "%s", SelectedChoice().mModels[gMenuMultiplayer->GetSelectedColor()].c_str());
    return gMpCarResourceName;
}

// 0x51A3B0. При нулевом gTechDataCount сразу уходит в ветку ошибки.
int32 FindTechIndexByMpCarPrefix() {
    const char* const prefix = SelectedChoice().mTechPrefix.c_str();
    for (int32 i = 0; i < gTechDataCount; ++i) {
        if (strcmp(prefix, gTechData[i].mResourcePrefix) == 0) {
            return i;
        }
    }
    LogError("Incorrect prefix", prefix);
    return 0;
}

// 0x51A450
MenuMultiplayer::MenuMultiplayer(ScreenElement* a2)
    : MainMenuElement(a2, ScreenElement::DefaultPos, Sprite::kDrawTexture, gMatrix1Font, nullptr) {
    SetCursors(new MenuMouse("cursor.msk"));

    gDefaultStateDataTmp.mTexture = NamedResourceStorage::GetByName<Texture>("n\\backMult.txr");
    mSpriteData[0]                = gDefaultStateDataTmp;
    mSpriteData[1]                = gDefaultStateDataTmp;
    mSpriteData[2]                = gDefaultStateDataTmp;
    mSpriteData[3]                = gDefaultStateDataTmp;

    SpriteContainer* multiplayerBlock = new SpriteContainer("MENU", 0);

    SpriteContainer* connectionBlock = new SpriteContainer("MENU", Sprite::kDrawTexture);
    gDefaultStateDataTmp.mTexture    = NamedResourceStorage::GetByName<Texture>("n\\backMultConn.txr");
    connectionBlock->mSpriteData[0]  = gDefaultStateDataTmp2;
    connectionBlock->mSpriteData[1]  = gDefaultStateDataTmp;
    connectionBlock->mSpriteData[2]  = gDefaultStateDataTmp2;
    connectionBlock->mSpriteData[3]  = gDefaultStateDataTmp2;

    m_pConnectionsSpriteList                 = new SpriteList("**************************************", Sprite::kDrawMask, 70);
    m_pConnectionsSpriteList->mSpriteData[0] = gDefaultStateDataTmp2;
    m_pConnectionsSpriteList->mSpriteData[1] = gDefaultStateDataTmp3;
    m_pConnectionsSpriteList->mSpriteData[2] = gDefaultStateDataTmp6;
    m_pConnectionsSpriteList->mSpriteData[3] = gDefaultStateDataTmp7;

    for (int32 i = 0; i < NetSession::kConnectionCount; ++i) {
        m_pConnectionsSpriteList->AddRow(NetSession::GetConnectionName(i));
    }

    m_pConnectionsSpriteList->GetScroller()->SetSpriteId(kListConnections);
    m_pConnectionsSpriteList->SetSpriteId(kListConnections);
    m_pConnectionsSpriteList->SetActiveRow(NetSession::kConnectionLan);

    m_pConnectionsSpriteList->mRect.right += 323 - m_pConnectionsSpriteList->mRect.left;
    m_pConnectionsSpriteList->mRect.bottom += 350 - m_pConnectionsSpriteList->mRect.top;
    m_pConnectionsSpriteList->mRect.left = 323;
    m_pConnectionsSpriteList->mRect.top  = 350;

    m_pConnectionsSpriteList->mRowsIndentX = 41;
    m_pConnectionsSpriteList->UpdateScroller(10);
    m_pConnectionsSpriteList->GetScroller()->SetupArrows(64);

    connectionBlock->AddChild(m_pConnectionsSpriteList);
    connectionBlock->AddChild(Sprite::CreateRoundButton("aleft", kBtnPrevVehicle, 323, 200));
    connectionBlock->AddChild(Sprite::CreateRoundButton("aright", kBtnNextVehicle, 528, 200));
    connectionBlock->AddChild(Sprite::CreateButtonAtPos("n\\color", kBtnNextColor, 390, 303));
    connectionBlock->AddChild(Sprite::CreateButtonAtPos("n\\join", kBtnJoin, 451, 428));
    connectionBlock->AddChild(Sprite::CreateButtonAtPos("n\\host", kBtnHost, 348, 428));

    connectionBlock->mRect.right += 310 - connectionBlock->mRect.left;
    connectionBlock->mRect.bottom += 102 - connectionBlock->mRect.top;
    connectionBlock->mRect.left = 310;
    connectionBlock->mRect.top  = 102;
    connectionBlock->RecalculatePos();
    multiplayerBlock->AddChild(connectionBlock);

    multiplayerBlock->AddChild(Sprite::CreateButtonAtPos("n\\cancel", kBtnCancel, 323, 488));
    // Невиртуальный пересчёт границ
    multiplayerBlock->RecalcBoundsFromContent();
    mParent->AddChild(multiplayerBlock);

    for (const VehicleChoice& choice : MultiplayerVehicleChoices()) {
        std::array<Mask*, VehicleChoice::kPaints>& masks = mVehicleMasks.emplace_back();
        for (int colorId = 0; colorId < VehicleChoice::kPaints; ++colorId) {
            const std::string name = "n\\" + choice.mImage + std::to_string(colorId) + ".msk";
            masks[colorId]         = choice.mImage.empty() ? nullptr : NamedResourceStorage::GetByName<Mask>(name.c_str());
        }
    }
}

// 0x51AA20. Контейнер меню плюс маска выбранной машины поверх него: плоский индекс
// mSelectedColor + mSelectedVehicle*4 по mVehicleMasks, рисуется в
// собственную поверхность экрана (pGraphicsData), а не в data.
int MenuMultiplayer::RenderMenu(GfxSurface* data) {
    DrawContainer(data);
    DrawMask2(pGraphicsData, 0x168, 0x86, mVehicleMasks[mSelectedVehicle][mSelectedColor], -1);
    return 0;
}

// 0x51AA60. Кнопки экрана мультиплеера (список соединений + выбор машины).
void MenuMultiplayer::SpriteClicked(int spriteId) {
    switch (spriteId) {
        case kBtnCancel:
            SetActive();
            gMenuMain->m_pCurrentActiveMenu = nullptr;
            gMenuMain->Preload();
            break;
        case kBtnJoin: // подключиться клиентом к выбранному соединению
            if (PrepareForGameStart()) {
                gNetSession.mConnectionIndex = m_pConnectionsSpriteList->GetActiveRowIndex();
                SetActive();
                gMenuMain->m_pCurrentActiveMenu = nullptr;
                gMenuControls->SetMultiplayerMode(2);
                if (!gNetSession.UsesAddress()) {
                    gMenuMultiplayerScreen->ClearIpAddress();
                    gMenuNode2->InitMultiplayer(0);
                } else {
                    gMenuMultiplayerScreen->InitMultiplayer(0);
                }
            }
            break;
        case kBtnHost: // уйти на экран создания игры
            gMenuMain->m_pCurrentActiveMenu = gMenuHost;
            SetActive();
            gMenuHost->Preload();
            gNetSession.mConnectionIndex = m_pConnectionsSpriteList->GetActiveRowIndex();
            break;
        case kBtnNextVehicle: // следующая машина
            mSelectedVehicle = (mSelectedVehicle + 1) % VehicleCount();
            break;
        case kBtnPrevVehicle: // предыдущая машина
            if (--mSelectedVehicle < 0) {
                mSelectedVehicle += VehicleCount();
            }
            break;
        case kBtnNextColor: // следующая раскраска
            mSelectedColor = (mSelectedColor + 1) % VehicleChoice::kPaints;
            break;
        default:
            break;
    }
}
