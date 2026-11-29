#pragma once
#include "core/IntTypes.h"
#include "game/core/DashDialFit.h"

#include <array>
#include <unordered_map>
#include <vector>

class BlockSpace;
class BoundSphere;
class ModelElement;
class Renderer;
class Viewer;

// Подсветка приборов: при включённых фарах циферблаты кабины игрока светятся, как лампы за
// приборами настоящей машины. Циферблат - диск вокруг оси стрелки (пространства стрелок
// тахометра, спидометра и топлива, которые ведёт Viewer) в плоскости, где стрелка
// поворачивается; длина диска - по сфере стрелки, которую запоминает отрисовка стрелки.
//
// Положение и вид берутся из текущих матриц пространств и камеры в момент, когда вид из
// кабины ставит камеру: подсветка идёт с циферблатом, а не отстаёт на кадр.
//
// Лицо циферблата - его грань в модели кабины - измеряется один раз (DashDialFit): центр и
// радиус диска по окружности оправы, слой по плоскости лица, чтобы обод руля перед прибором
// остался тёмным. Измеренное хранится в осях модели с гранью и переводится в мир матрицей
// пространства этой модели. Без лица диск идёт вокруг оси стрелки радиусом по её сфере
class DashBacklight {
public:
    // Перед видом кабины: сила подсветки кадра. sunLight - сила солнца мира (0 - нет, около 1 -
    // ясный полдень)
    void Begin(const Viewer& viewer, float sunLight, double sunHeight);
    // Рисуется элемент модуля кабин: пока лицо циферблата измеряется, кадр запоминает его
    void OnElementDrawn(const ModelElement& element, const Renderer& renderer);
    // Вид из кабины поставил камеру: циферблаты и вид этого кадра в Scene3D
    void OnCameraSet();
    // После вида кабины: остальные виды без подсветки
    void End();
    // Конец игры: измеренные циферблаты и пространства забываются, в новой игре кабина измеряется заново
    void Reset() { *this = DashBacklight {}; }
    // Отрисовка контейнера в пространстве space с мировой матрицей в стеке renderer
    void OnSpaceDrawn(const BlockSpace* space, const Renderer& renderer, const BoundSphere& sphere);

private:
    static constexpr int kDials = 3;

    // Лицо циферблата index по элементам кадра: слой и диск по грани и её текстуре
    void MeasureDial(int index);
    // Диск и слой измеренного лица циферблата index в мире вида (два вектора по четыре числа);
    // false - матрицы пространства модели нет
    bool GetFaceDial(int index, float (*dial)[4]) const;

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
    // Лицо циферблата: измерялось (mMeasured - попытка была, mFaceValid - лицо найдено)
    std::array<bool, kDials> mMeasured {};
    std::array<bool, kDials> mFaceValid {};
    std::array<dashdial::DialFace, kDials> mFaces {};
    // Измеренные лица по пространству стрелки: пересадка в уже виденную кабину не измеряет заново.
    // Пространства живут в модуле кабин всю сессию; Reset забывает кэш
    struct CachedFace {
        bool valid {};
        dashdial::DialFace face {};
    };
    std::unordered_map<const BlockSpace*, CachedFace> mCache;
    // Элементы, нарисованные в кадре, пока есть неизмеренный циферблат
    bool mCollect {};
    std::vector<dashdial::DrawnElement> mDrawn;
    // Оттенок подсветки кадра, w - сила; нулевая сила - подсветки нет
    float mTint[4] {};
    uint32 mFrame {};
};

extern DashBacklight gDashBacklight;
