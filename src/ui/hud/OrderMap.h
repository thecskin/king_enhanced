#pragma once
#include "core/common.h"
#include "math/Rect.h"

class GfxSurface;

// Место назначения заказа, которое видно на карте только как значок без имени: заправка или
// пункт, где продают топливо
bool IsOrderMapPlace(int32 town);

// Карта окрестностей города town в квадрате square страницы заказа (координаты боковой
// панели): мини-карта в своём масштабе, город назначения мигает. Ближайший город с названием
// в кадре, если оба вмещаются, иначе - стрелка к нему на краю квадрата
void DrawOrderMap(GfxSurface* surface, int32 town, const Rect& square);
