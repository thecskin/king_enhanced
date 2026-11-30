#pragma once
#include "core/common.h"

#include <span>

class Texture;

// Центр лампы, нарисованной на текстуре, в развёртке (u, v); текстуры повторяются
struct TunnelLampUv {
    float u;
    float v;
};

// Текстура тоннеля с нарисованными лампами (люминесцентные панели тоннелей dr и db,
// полосы ламп тоннеля ac, круглые лампы под потолком переходов bf и bg). В
// запечённом свете ламп нет: лампа не ярче грани вокруг и ничего не освещает
struct TunnelLampTexture {
    // Имя, как в .res модуля
    const char* mName;
    // Тексель с яркостью (0..1) от mGlowLow светится сам, от mGlowHigh - в полную силу
    float mGlowLow;
    float mGlowHigh;
    // Центры нарисованных ламп; пусто - текстура только светится
    std::span<const TunnelLampUv> mLamps;
};

// Текстура тоннеля по имени текстуры (без учёта регистра и вида косой черты);
// nullptr - не она. Ответ кэшируется в текстуре
const TunnelLampTexture* FindTunnelLampTexture(const Texture* texture);
