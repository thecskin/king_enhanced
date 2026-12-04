#include "ui/hud/OrderMap.h"

#include "core/TruckConfig.h"
#include "game/economy/AiTown.h"
#include "graphics/DrawTransformScope.h"
#include "graphics/GfxSurface.h"
#include "math/Vector3.h"
#include "ui/Font.h"
#include "ui/hud/HudLayout.h"
#include "ui/hud/Map.h"

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <vector>

namespace {

// Ширина квадрата в метрах мира: масштаб карты задаётся ею, а не размером кадра, поэтому на всех
// разрешениях виден один участок
const double kSpan = 1600.0;
// Поле внутри рамки, свободное от значка и подписи города, пикселей
const double kMargin = 6.0;
// Половина стороны значка места назначения без подписи, пикселей при масштабе иконок 1
const double kMarkerHalf = 7.0;
// Стрелка к ближайшему городу, пикселей при масштабе иконок 1: длина стержня, глубина и
// полуширина наконечника, зазор подписи от наконечника
const double kArrowShaft = 16.0;
const double kArrowBack  = 9.0;
const double kArrowWing  = 4.0;
const double kArrowGap   = 12.0;
// Отступ подписи стрелки от края квадрата, пикселей
const int32 kPointerPad     = 3;
const double kMetersPerKm   = 1000.0;
const double kMetersPerMile = 1609.344;

struct Box {
    double left;
    double top;
    double right;
    double bottom;
};

// Имя города для показа: пустое имя - пустая строка, а не nullptr из data() пустого вектора
const char* TownName(int32 town) {
    const std::vector<char>& name = gTowns[town]->mDisplayName;
    return name.empty() ? "" : name.data();
}

// Город с названием: не заправка и не пункт, имя не пустое
bool IsNamedTown(int32 town) {
    return (gTowns[town]->mFlags & (AI_Town::kFlagSellsFuel | AI_Town::kFlagGasStation)) == 0 && *TownName(town) != '\0';
}

// Что занимает город на мини-карте при масштабе scale, относительно точки карты (0, 0): значок
// и подпись, как их рисует карта
Box TownBox(const GfxSurface* surface, int32 town, double scale) {
    const double iconScale = GetMapIconScale();
    Vector3 pos;
    GetTownCoordinates(&pos, town);
    const Vector3 label = gMap.TownLabelPoint(surface, town, 1, 1.0, scale);
    const double tx     = pos.x * scale;
    const double ty     = -static_cast<double>(pos.y) * scale;
    const double lx     = label.x * scale;
    const double ly     = -static_cast<double>(label.y) * scale;
    const RectF extent  = gMap.TownLabelExtent(town);
    const double half   = kMapIconOffset * iconScale;
    return {std::min(tx - half, lx + extent.left), std::min(ty - half, ly + extent.top), std::max(tx + half, lx + extent.right), std::max(ty + half, ly + extent.bottom)};
}

struct Choice {
    double centerX;
    double centerY;
    // Ближайший город с названием, -1 - нет
    int32 near;
    double distance;
    // Оба города вмещаются в рамку
    bool framed;
};

// Вид для города town: он вместе с ближайшим названным городом, если те вмещаются в рамку,
// иначе - по центру рамки
Choice ChooseView(const GfxSurface* surface, int32 town, double scale, const Rect& frame) {
    Vector3 dest;
    GetTownCoordinates(&dest, town);
    const double destX = dest.x;
    const double destY = -static_cast<double>(dest.y);
    Choice choice {destX, destY, -1, 1e300, false};
    double nearest        = 1e300;
    const double iconHalf = kMarkerHalf * GetMapIconScale();
    Box own {destX * scale - iconHalf, destY * scale - iconHalf, destX * scale + iconHalf, destY * scale + iconHalf};
    if (gTowns[town]->mFlags & AI_Town::kFlagGasStation) {
        own = TownBox(surface, town, scale);
    }
    const double maxWidth  = frame.Width() - 2.0 * kMargin;
    const double maxHeight = frame.Height() - 2.0 * kMargin;
    // Дальше диагонали поля пара в кадр не вмещается: подпись такого города не меряется
    const double fitDistance = std::hypot(maxWidth, maxHeight) / scale;
    for (int32 other = 0; static_cast<uint32>(other) < gTowns.size(); ++other) {
        if (!IsNamedTown(other)) {
            continue;
        }
        Vector3 pos;
        GetTownCoordinates(&pos, other);
        const double distance = std::hypot(pos.x - destX, -static_cast<double>(pos.y) - destY);
        if (!choice.framed && distance < nearest) {
            nearest     = distance;
            choice.near = other;
        }
        if (distance > fitDistance || (choice.framed && distance >= choice.distance)) {
            continue;
        }
        const Box box       = TownBox(surface, other, scale);
        const double left   = std::min(own.left, box.left);
        const double top    = std::min(own.top, box.top);
        const double right  = std::max(own.right, box.right);
        const double bottom = std::max(own.bottom, box.bottom);
        if (right - left <= maxWidth && bottom - top <= maxHeight) {
            choice.framed   = true;
            choice.distance = distance;
            choice.near     = other;
            choice.centerX  = (left + right) * 0.5 / scale;
            choice.centerY  = (top + bottom) * 0.5 / scale;
        }
    }
    if (!choice.framed) {
        choice.distance = nearest;
    }
    return choice;
}

// Стрелка на краю рамки к ближайшему городу, его имя и расстояние
void DrawEdgePointer(GfxSurface* surface, const Rect& frame, const Choice& choice, double scale) {
    Vector3 pos;
    GetTownCoordinates(&pos, choice.near);
    double dx        = (pos.x - choice.centerX) * scale;
    double dy        = (-static_cast<double>(pos.y) - choice.centerY) * scale;
    const double len = std::hypot(dx, dy);
    if (len < 1.0) {
        return;
    }
    dx /= len;
    dy /= len;
    const double iconScale   = GetMapIconScale();
    const double midX        = (frame.left + frame.right) * 0.5;
    const double midY        = (frame.top + frame.bottom) * 0.5;
    const double reach       = (frame.Width() * 0.5 - kMargin) / std::max(std::abs(dx), std::abs(dy));
    const double tipX        = midX + dx * reach;
    const double tipY        = midY + dy * reach;
    const double back        = kArrowBack * iconScale;
    const double wing        = kArrowWing * iconScale;
    const double baseX       = tipX - dx * back;
    const double baseY       = tipY - dy * back;
    const SurfaceColor white = SurfaceColor::Pixel(ConvertRGB(0xFF, 0xFF, 0xFF));
    const auto line          = [&](double x1, double y1, double x2, double y2) { DrawLine(surface, static_cast<int32>(x1), static_cast<int32>(y1), static_cast<int32>(x2), static_cast<int32>(y2), white); };
    line(tipX, tipY, baseX - dy * wing, baseY + dx * wing);
    line(tipX, tipY, baseX + dy * wing, baseY - dx * wing);
    line(baseX - dy * wing, baseY + dx * wing, baseX + dy * wing, baseY - dx * wing);
    line(tipX, tipY, tipX - dx * kArrowShaft * iconScale, tipY - dy * kArrowShaft * iconScale);

    // Подпись вдоль верхнего или нижнего края на стороне стрелки: не через середину, где город назначения
    // Расстояние в единицах игрока, как скорость на приборной строке: мили при gUseKmph == 0
    char text[96];
    if (gUseKmph == 0) {
        std::snprintf(text, sizeof(text), "%s %.1f mi", TownName(choice.near), choice.distance / kMetersPerMile);
    } else {
        std::snprintf(text, sizeof(text), "%s %.1f km", TownName(choice.near), choice.distance / kMetersPerKm);
    }
    const int32 textWidth  = gMatrix1Font->GetProportionalTextLen(text);
    const int32 textHeight = gMatrix1Font->mDefaultCharHeight;
    const int32 pad        = kPointerPad;
    double textX           = std::abs(dx) >= std::abs(dy) ? (dx > 0 ? frame.right - pad - textWidth : frame.left + pad) : (tipX >= midX ? tipX - kArrowGap * iconScale - textWidth : tipX + kArrowGap * iconScale);
    double textY           = tipY < midY ? frame.top + pad : frame.bottom - pad - textHeight;
    textX                  = std::clamp(textX, static_cast<double>(frame.left + pad), static_cast<double>(frame.right - pad - textWidth));
    textY                  = std::clamp(textY, static_cast<double>(frame.top + pad), static_cast<double>(frame.bottom - pad - textHeight));
    // y - нижняя строка текста
    DrawMenuText(surface, static_cast<int32>(textX), static_cast<int32>(textY) + textHeight, gMatrix1Font, text, 5, 0);
}

} // namespace

bool IsOrderMapPlace(int32 town) {
    const AI_Town* const place = FindTownByIndex(town);
    return place && (place->mFlags & (AI_Town::kFlagSellsFuel | AI_Town::kFlagGasStation)) != 0;
}

void DrawOrderMap(GfxSurface* surface, int32 town, const Rect& square) {
    if (gMap.IsEmpty() || square.Width() < 40) {
        return;
    }
    // Карта рисуется в пикселях поверхности, как мини-карта: масштаб дорог, толщина линий и
    // размер значков те же, что без панели. Квадрат переводится из координат боковой панели
    const Rect window = surface->GetWindowRect();
    Rect frame        = {square.left + window.left, square.top + window.top, square.right + window.left, square.bottom + window.top};
    TransformDrawRect(frame);
    frame = {frame.left - window.left, frame.top - window.top, frame.right - window.left, frame.bottom - window.top};
    const DrawTransformScope identity(1.0f, 0, 0, DrawClipTop());

    const double scale  = frame.Width() / kSpan;
    const Choice choice = ChooseView(surface, town, scale, frame);
    const MapView view {frame, choice.centerX, choice.centerY, town, scale};
    gMap.Draw(surface, 1, &view);
    if (!choice.framed && choice.near >= 0) {
        DrawEdgePointer(surface, frame, choice, scale);
    }
}
