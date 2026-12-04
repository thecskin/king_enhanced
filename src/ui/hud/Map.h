#pragma once
#include "core/common.h"
#include "game/ai/PlayerId.h"
#include "math/Rect.h"
#include "math/Vector3.h"

#include <vector>

class GfxSurface;
struct LineSegment;

// Смещения значков и подписей городов от своей точки карты, пикселей при масштабе иконок 1:
// левый верхний угол значка отстоит на kMapIconOffset, подпись начинается левее и выше точки
inline constexpr int32 kMapIconOffset  = 5;
inline constexpr int32 kMapLabelShiftX = 20;
inline constexpr int32 kMapLabelShiftY = 5;

// Вид карты вместо мини-карты с центром на игроке: рамка в пикселях поверхности, центр в
// координатах карты (y на юг), масштаб и город, который мигает как город заказа. Игрок рисуется,
// только если он внутри рамки
struct MapView {
    Rect frame;
    double centerX {};
    double centerY {};
    int32 town {-1};
    // Пикселей поверхности на единицу карты
    double scale {};
};

// Отрезок дороги на карте. Y уже перевёрнут: карта рисуется с -world.y.
struct MapSegment {
    double mX1 {};
    double mY1 {};
    double mX2 {};
    double mY2 {};
    int32 mRoadId {-1};
    bool mDiscovered {}; // дорога открыта и рисуется без чита

    // 0x529050 - отрезок в координатах поверхности, обрезанный по рамке frame (nullptr - без
    // рамки); false - отрезок вне рамки
    bool Project(double scaleX, double scaleY, double offsetX, double offsetY, const Rect* frame, LineSegment& out) const;
};

// Карта заезда - статический объект gMap: отрезки дорог и габариты карты. Дорога снимается
// с шагом 1/400 высоты карты и упрощается: прямой участок - один отрезок
class Map {
private:
    std::vector<MapSegment> mSegments;
    double mMinX {};
    double mMaxX {};
    double mMinY {};
    double mMaxY {};
    // Во сколько раз точка подписи города уходит от города
    double LabelFactor(const GfxSurface* surface, double viewScale) const;
    // Отрезки кадра для одной отрисовки
    std::vector<LineSegment> mLines;

    // Отрезки дороги по её точкам; tolerance - наибольшее отклонение точки от отрезка
    void AddRoad(const std::vector<Vector3>& points, double tolerance, int32 roadId, bool discovered);

public:
    // 0x529120 - пересобрать карту по дорогам на старте сессии
    void Build();
    // 0x5297D0 - открыть все отрезки дороги
    void MarkRoadDiscovered(int32 roadId);
    // 0x529810 - карта на HUD; minimap - угловая мини-карта с центром на игроке, иначе на весь
    // экран; view - вид вместо мини-карты с центром на игроке (minimap тогда 1)
    void Draw(GfxSurface* surface, int32 minimap, const MapView* view = nullptr);
    // Пикселей поверхности на единицу карты: у мини-карты вдвое больше, чем у полной
    double Scale(const GfxSurface* surface, int32 minimap) const;
    // Точка подписи города town на карте (y не перевёрнут); mapSize - размер полной карты, viewScale -
    // масштаб вида, 0 - без вида
    Vector3 TownLabelPoint(const GfxSurface* surface, int32 town, int32 minimap, double mapSize, double viewScale) const;
    // Что занимает подпись города относительно её точки, пикселей поверхности (с масштабом иконок)
    RectF TownLabelExtent(int32 town) const;
    bool IsEmpty() const { return mSegments.empty(); }
};

// 0x6CE518
extern Map gMap;
// 0x6CEDB4 - чит SLMAP: открыть всю карту и все презенты
extern int32 gCheatSlMap;

// Первый / следующий наёмник фирмы boss. Курсор обхода общий - AI_Player::mCrewCursor самого
// boss
PlayerId FirstCrewMember(PlayerId boss);
PlayerId NextCrewMember(PlayerId boss);
