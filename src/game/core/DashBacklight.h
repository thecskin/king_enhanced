#pragma once
#include "core/IntTypes.h"

#include <array>

class BlockSpace;
class BoundSphere;
class Renderer;
class Viewer;

// Подсветка приборов: при включённых фарах циферблаты кабины игрока светятся, как лампы за
// приборами настоящей машины. Циферблат - диск вокруг оси стрелки (пространства стрелок
// тахометра, спидометра и топлива, которые ведёт Viewer) в плоскости, где стрелка
// поворачивается. Стрелка поворачивается вокруг своей оси front, длина диска - по сфере
// стрелки. Положение берётся, когда стрелку рисует вид из кабины, и действует со следующего
// кадра: панель может рисоваться раньше стрелки
class DashBacklight {
public:
    // Перед видом кабины: циферблаты прошлого кадра и сила подсветки в Scene3D. sunLight -
    // сила солнца мира (0 - нет, около 1 - ясный полдень)
    void Begin(const Viewer& viewer, float sunLight, double sunHeight);
    // После вида кабины: остальные виды без подсветки
    void End();
    // Отрисовка контейнера в пространстве space с мировой матрицей в стеке renderer
    void OnSpaceDrawn(const BlockSpace* space, const Renderer& renderer, const BoundSphere& sphere);

private:
    static constexpr int kDials = 3;

    // Вид и вьюпорт, в которых рисуется стрелка
    void CaptureView();

    std::array<const BlockSpace*, kDials> mSpaces {};
    // На циферблат: центр и радиус, нормаль и полутолщина слоя (мировые оси вида)
    float mDials[kDials * 2][4] {};
    // Кадр кабины, в котором циферблат видели последний раз
    std::array<uint32, kDials> mSeen {};
    // Пиксель вида из кабины -> мировые оси вида (обратная к виду и проекции, строки) и вьюпорт:
    // позицию пикселя шейдер восстанавливает по ним
    float mClipToWorld[16] {};
    float mViewport[4] {};
    uint32 mFrame {};
};

extern DashBacklight gDashBacklight;
