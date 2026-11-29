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
// стрелки. Сфера стрелки запоминается, когда её рисует вид из кабины (действует со следующего
// кадра: панель может рисоваться раньше стрелки); положение и вид берутся из текущих матриц
// пространств и камеры в момент, когда вид из кабины ставит камеру, чтобы подсветка шла
// с циферблатом, а не отставала на кадр
class DashBacklight {
public:
    // Перед видом кабины: сила подсветки кадра. sunLight - сила солнца мира (0 - нет, около 1 -
    // ясный полдень)
    void Begin(const Viewer& viewer, float sunLight, double sunHeight);
    // Вид из кабины поставил камеру: циферблаты и вид этого кадра в Scene3D
    void OnCameraSet();
    // После вида кабины: остальные виды без подсветки
    void End();
    // Отрисовка контейнера в пространстве space с мировой матрицей в стеке renderer
    void OnSpaceDrawn(const BlockSpace* space, const Renderer& renderer, const BoundSphere& sphere);

private:
    static constexpr int kDials = 3;

    // Пиксель вида из кабины -> мировые оси вида (обратная к виду и проекции, строки) и вьюпорт
    // текущего вида: позицию пикселя шейдер восстанавливает по ним
    static bool ReadView(float (&clipToWorld)[16], float (&viewport)[4]);

    // Сфера стрелки в её пространстве
    struct DialSphere {
        float mCenterLength {};
        float mRadius {};
    };

    std::array<BlockSpace*, kDials> mSpaces {};
    std::array<DialSphere, kDials> mSpheres {};
    // Кадр кабины, в котором циферблат видели последний раз
    std::array<uint32, kDials> mSeen {};
    // Оттенок подсветки кадра, w - сила; нулевая сила - подсветки нет
    float mTint[4] {};
    uint32 mFrame {};
};

extern DashBacklight gDashBacklight;
