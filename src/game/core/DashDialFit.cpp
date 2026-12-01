#include "game/core/DashDialFit.h"

#include "game/blocks/model/ModelElement.h"
#include "graphics/Material.h"
#include "graphics/SurfaceStore.h"
#include "graphics/Texture.h"
#include "math/Angles.h"

#include <algorithm>
#include <array>
#include <cmath>
#include <numbers>

namespace dashdial {

namespace {

// Грань дальше от точки поворота вдоль оси - не лицо этого циферблата, м
constexpr float kMaxFaceDistance = 0.15f;
// Грань, повёрнутая к оси стрелки меньше этого косинуса, - не лицо
constexpr float kMinFaceCosine = 0.7f;
// Элемент, весь лежащий в этой доле длины стрелки от точки поворота, - сама стрелка
constexpr float kNeedleExtent = 1.15f;
// Треугольник с вершиной ближе этого к плоскости, где поворачивается стрелка, входит в лицо; из пересекающихся
// в точке лица выбирается ближайший к плоскости, м
constexpr float kFaceDepth = 0.15f;

// Направлений на кольцо при поиске края
constexpr int kDirections = 64;
// Край циферблата ищется на растре яркости лица: растр охватывает эту долю длины стрелки вокруг оси, шаг растра
constexpr float kGridReach = 2.2f;
constexpr float kGridStep  = 0.02f;
// Центры колец - до этой доли длины стрелки от оси с шагом kCentreStep, радиусы - от kMinRim до kMaxRim с шагом kRadiusStep
constexpr float kMaxCentreShift = 0.6f;
constexpr float kCentreStep     = 0.04f;
constexpr float kMinRim         = 0.7f;
constexpr float kMaxRim         = 1.4f;
constexpr float kRadiusStep     = 0.02f;
// Яркость снаружи кольца на этом расстоянии (доля длины стрелки) выше яркости внутри не меньше этого - скачок
constexpr float kEdgeGap   = 0.04f;
constexpr float kEdgeDelta = 30.0f;
// Доля окружности со скачком: кольцо не меньше этого - край; из колец не хуже этой доли лучшего берётся внешнее
constexpr float kMinRingScore = 0.55f;
constexpr float kRingTie      = 0.9f;
// Запас слоя за лицом и перед стрелкой, м; перед стрелкой мал: обод и ступица руля стоят в нескольких сантиметрах от неё
constexpr float kSlabBackMargin  = 0.01f;
constexpr float kSlabFrontMargin = 0.005f;
// Шаг проб лица для плоскости слоя, доля длины стрелки
constexpr float kFitStep = 0.05f;

struct SurfaceTriangle {
    float a[3], b[3], d[3], u[3], v[3];
    size_t image;
};

// Пиксели текстуры в BGRA
struct Image {
    const Texture* texture {};
    std::vector<uint32> pixels;
    uint32 width {};
    uint32 height {};
};

struct Hit {
    bool found {};
    float t {};
    Vector3 normal {};
    const DrawnElement* drawn {};
};

// Вершины треугольника элемента в мире
void WorldTriangle(const DrawnElement& d, const DashFaceTriangle& tri, Vector3 (&out)[3]) {
    for (int k = 0; k < 3; ++k) {
        out[k] = d.world.TransformPoint(tri.pos[k]);
    }
}

// Пересечение луча (origin, dir) с треугольником: расстояние вдоль луча
bool Raycast(const Vector3& origin, const Vector3& dir, const Vector3 (&p)[3], float& t) {
    const Vector3 e1 = p[1] - p[0];
    const Vector3 e2 = p[2] - p[0];
    const Vector3 h  = dir.Cross(e2);
    const float det  = e1.Dot(h);
    if (std::fabs(det) < 1e-9f) {
        return false;
    }
    const Vector3 s = origin - p[0];
    const float bu  = s.Dot(h) / det;
    if (bu < 0.0f || bu > 1.0f) {
        return false;
    }
    const Vector3 q = s.Cross(e1);
    const float bv  = dir.Dot(q) / det;
    if (bv < 0.0f || bu + bv > 1.0f) {
        return false;
    }
    t = e2.Dot(q) / det;
    return true;
}

// Лицо циферблата как поверхность над плоскостью (a, b): текстура и высота d над плоскостью в точке
class Face {
public:
    explicit Face(std::vector<SurfaceTriangle> triangles, std::vector<Image> images)
        : mTriangles(std::move(triangles)), mImages(std::move(images)) {}

    // Яркость текселя и высота поверхности в точке (a, b); false - вне сетки лица. Из треугольников над точкой берётся
    // ближайший к плоскости стрелки
    bool Sample(float a, float b, float& luma, float& height) const {
        Pick pick;
        for (const SurfaceTriangle& T : mTriangles) {
            Consider(T, a, b, pick);
        }
        return Resolve(pick, luma, height);
    }

    // Яркость текселя; -1 - вне сетки лица
    float Luma(float a, float b) const {
        float luma = 0.0f, height = 0.0f;
        return Sample(a, b, luma, height) ? luma : -1.0f;
    }

    // Яркость лица в узлах сетки side x side с шагом cell и центром в узле (half, half); -1 - вне сетки лица. Тот же
    // выбор, что у Sample, но каждый треугольник обходит только узлы своего прямоугольника, а не весь список на узел
    std::vector<float> Raster(float cell, int half, int side) const {
        std::vector<Pick> picks(static_cast<size_t>(side) * side);
        for (const SurfaceTriangle& T : mTriangles) {
            const auto range = [&](const float(&v)[3], int& lo, int& hi) {
                lo = std::max(static_cast<int>(std::floor(std::min({v[0], v[1], v[2]}) / cell)) + half - 1, 0);
                hi = std::min(static_cast<int>(std::ceil(std::max({v[0], v[1], v[2]}) / cell)) + half + 1, side - 1);
            };
            int x0, x1, y0, y1;
            range(T.a, x0, x1);
            range(T.b, y0, y1);
            for (int y = y0; y <= y1; ++y) {
                for (int x = x0; x <= x1; ++x) {
                    Consider(T, (x - half) * cell, (y - half) * cell, picks[static_cast<size_t>(y) * side + x]);
                }
            }
        }
        std::vector<float> grid(picks.size(), -1.0f);
        for (size_t i = 0; i < picks.size(); ++i) {
            float height = 0.0f;
            Resolve(picks[i], grid[i], height);
        }
        return grid;
    }

private:
    // Выбранный над точкой треугольник: ближайший к плоскости стрелки
    struct Pick {
        const SurfaceTriangle* triangle {};
        float height {};
        float u {};
        float v {};
    };

    // Треугольник T над точкой (a, b): если он ближе к плоскости, чем выбранный, заменяет его
    static void Consider(const SurfaceTriangle& T, float a, float b, Pick& pick) {
        const float det = (T.b[1] - T.b[2]) * (T.a[0] - T.a[2]) + (T.a[2] - T.a[1]) * (T.b[0] - T.b[2]);
        if (std::fabs(det) < 1e-12f) {
            return;
        }
        const float l0 = ((T.b[1] - T.b[2]) * (a - T.a[2]) + (T.a[2] - T.a[1]) * (b - T.b[2])) / det;
        const float l1 = ((T.b[2] - T.b[0]) * (a - T.a[2]) + (T.a[0] - T.a[2]) * (b - T.b[2])) / det;
        const float l2 = 1.0f - l0 - l1;
        if (l0 < -1e-4f || l1 < -1e-4f || l2 < -1e-4f) {
            return;
        }
        const float h = l0 * T.d[0] + l1 * T.d[1] + l2 * T.d[2];
        if (std::fabs(h) > kFaceDepth || (pick.triangle && std::fabs(h) >= std::fabs(pick.height))) {
            return;
        }
        pick = {&T, h, l0 * T.u[0] + l1 * T.u[1] + l2 * T.u[2], l0 * T.v[0] + l1 * T.v[1] + l2 * T.v[2]};
    }

    // Яркость текселя и высота выбранного треугольника
    bool Resolve(const Pick& pick, float& luma, float& height) const {
        if (!pick.triangle) {
            return false;
        }
        const Image& image = mImages[pick.triangle->image];
        const int x        = std::clamp(static_cast<int>(std::floor((pick.u - std::floor(pick.u)) * image.width)), 0, static_cast<int>(image.width) - 1);
        const int y        = std::clamp(static_cast<int>(std::floor((pick.v - std::floor(pick.v)) * image.height)), 0, static_cast<int>(image.height) - 1);
        const uint32 p     = image.pixels[static_cast<size_t>(y) * image.width + x];
        luma               = 0.299f * ((p >> 16) & 255) + 0.587f * ((p >> 8) & 255) + 0.114f * (p & 255);
        height             = pick.height;
        return true;
    }

    std::vector<SurfaceTriangle> mTriangles;
    std::vector<Image> mImages;
};

} // namespace

bool Fit(const std::vector<DrawnElement>& drawn, const Vector3& pivot, const Vector3& axis, float needleLength, float baseRadius, DialFace& out) {
    // Ближайшая к точке поворота грань вдоль оси
    Hit hit;
    for (const DrawnElement& d : drawn) {
        const std::vector<DashFaceTriangle>& tris = d.element->mDashFaces;
        float reach2                              = 0.0f;
        for (const DashFaceTriangle& tri : tris) {
            for (int k = 0; k < 3; ++k) {
                reach2 = std::max(reach2, static_cast<float>((d.world.TransformPoint(tri.pos[k]) - pivot).LengthSq()));
            }
        }
        if (reach2 <= kNeedleExtent * kNeedleExtent * needleLength * needleLength) {
            continue;
        }
        for (const DashFaceTriangle& tri : tris) {
            Vector3 p[3];
            WorldTriangle(d, tri, p);
            float t = 0.0f;
            if (!Raycast(pivot, axis, p, t) || std::fabs(t) > kMaxFaceDistance || (hit.found && std::fabs(t) >= std::fabs(hit.t))) {
                continue;
            }
            const Vector3 cross = (p[1] - p[0]).Cross(p[2] - p[0]);
            if (cross.LengthSq() < 1e-12) {
                continue;
            }
            const Vector3 normal = cross.Normalized();
            if (std::fabs(normal.Dot(axis)) < kMinFaceCosine) {
                continue;
            }
            hit = {true, t, normal, &d};
        }
    }
    if (!hit.found) {
        return false;
    }
    // Базис плоскости лица (нормаль - к стрелке) и точка под осью
    Vector3 n = hit.normal;
    if (n.Dot(axis) < 0.0f) {
        n = -n;
    }
    Vector3 ub       = std::fabs(n.x) < 0.9f ? Vector3 {1.0f, 0.0f, 0.0f} : Vector3 {0.0f, 1.0f, 0.0f};
    ub               = (ub - n * ub.Dot(n)).Normalized();
    const Vector3 wb = n.Cross(ub);
    const Vector3 H  = pivot + axis * hit.t;

    std::vector<SurfaceTriangle> surface;
    std::vector<Image> images;
    for (const DrawnElement& d : drawn) {
        for (const DashFaceTriangle& tri : d.element->mDashFaces) {
            Vector3 p[3];
            WorldTriangle(d, tri, p);
            SurfaceTriangle st {};
            float nearest = kFaceDepth;
            for (int k = 0; k < 3; ++k) {
                const Vector3 r = p[k] - H;
                st.a[k]         = r.Dot(ub);
                st.b[k]         = r.Dot(wb);
                st.d[k]         = r.Dot(n);
                st.u[k]         = tri.u[k];
                st.v[k]         = tri.v[k];
                nearest         = std::min(nearest, std::fabs(st.d[k]));
            }
            if (nearest >= kFaceDepth) {
                continue;
            }
            const Texture* const texture = tri.material->mTexture;
            size_t index                 = 0;
            while (index < images.size() && images[index].texture != texture) {
                ++index;
            }
            if (index == images.size()) {
                Image image;
                image.texture = texture;
                if (!texture->mDDSurface || !gSurfaces.ReadPixels(texture->mDDSurface, image.pixels, image.width, image.height)) {
                    image.pixels.clear();
                }
                images.push_back(std::move(image));
            }
            if (!images[index].pixels.empty()) {
                st.image = index;
                surface.push_back(st);
            }
        }
    }
    const Face face(std::move(surface), std::move(images));
    // Край циферблата - окружность, по которой яркость скачком меняется почти по всему кругу (оправа, ободок лица): ищется
    // перебором центров и радиусов по растру яркости лица вокруг оси
    const int half                = static_cast<int>(std::ceil(kGridReach / kGridStep));
    const int side                = 2 * half + 1;
    const float cell              = kGridStep * needleLength;
    const std::vector<float> grid = face.Raster(cell, half, side);
    const auto gridLuma           = [&](float a, float b) {
        const int x = static_cast<int>(std::lround(a / cell)) + half;
        const int y = static_cast<int>(std::lround(b / cell)) + half;
        return x < 0 || y < 0 || x >= side || y >= side ? -1.0f : grid[static_cast<size_t>(y) * side + x];
    };
    float centreA = 0.0f, centreB = 0.0f, radius = baseRadius;
    float bestScore = 0.0f;
    struct Ring {
        float a, b, r, score;
    };
    std::vector<Ring> rings;
    // Косинус и синус направлений считаются один раз: в переборе колец они нужны для каждого центра и радиуса
    std::array<float, kDirections> directionCos, directionSin;
    for (int k = 0; k < kDirections; ++k) {
        const float angle = 2.0f * std::numbers::pi_v<float> * static_cast<float>(k) / kDirections;
        directionCos[k]   = std::cos(angle);
        directionSin[k]   = std::sin(angle);
    }
    const float span    = kMaxCentreShift * needleLength;
    const float edgeGap = kEdgeGap * needleLength;
    for (float cb = -span; cb <= span; cb += kCentreStep * needleLength) {
        for (float ca = -span; ca <= span; ca += kCentreStep * needleLength) {
            for (float r = kMinRim * needleLength; r <= kMaxRim * needleLength; r += kRadiusStep * needleLength) {
                const float rIn = r - edgeGap, rOut = r + edgeGap;
                int edges = 0;
                // Кольцо, которому уже не набрать kMinRingScore, дальше не считается: в список оно не попадёт, а лучший счёт
                // выше порога от него не зависит
                const int needed = static_cast<int>(std::ceil(kMinRingScore * kDirections));
                for (int k = 0; k < kDirections && edges + (kDirections - k) >= needed; ++k) {
                    const float cs = directionCos[k], sn = directionSin[k];
                    const float inner = gridLuma(ca + rIn * cs, cb + rIn * sn);
                    const float outer = gridLuma(ca + rOut * cs, cb + rOut * sn);
                    edges += inner >= 0.0f && outer >= 0.0f && outer - inner >= kEdgeDelta;
                }
                const float score = static_cast<float>(edges) / kDirections;
                bestScore         = std::max(bestScore, score);
                if (score >= kMinRingScore) {
                    rings.push_back({ca, cb, r, score});
                }
            }
        }
    }
    if (bestScore >= kMinRingScore) {
        // Из почти лучших колец - внешнее: шкала и цифры дают скачки и внутри лица
        const Ring* chosen = nullptr;
        for (const Ring& ring : rings) {
            if (ring.score >= kRingTie * bestScore && (!chosen || ring.r > chosen->r)) {
                chosen = &ring;
            }
        }
        centreA = chosen->a;
        centreB = chosen->b;
        radius  = chosen->r + 0.5f * edgeGap;
    }
    // Плоскость слоя: по высоте лица над диском (z = g + p a + q b), нормаль - к стрелке
    double s1 = 0, sa = 0, sb = 0, saa = 0, sab = 0, sbb = 0, sz = 0, saz = 0, sbz = 0;
    const float step = kFitStep * needleLength;
    for (float b = -radius; b <= radius; b += step) {
        for (float a = -radius; a <= radius; a += step) {
            float l = 0.0f, h = 0.0f;
            if (a * a + b * b > radius * radius || !face.Sample(centreA + a, centreB + b, l, h)) {
                continue;
            }
            const double x = centreA + a, y = centreB + b;
            s1 += 1;
            sa += x;
            sb += y;
            saa += x * x;
            sab += x * y;
            sbb += y * y;
            sz += h;
            saz += x * h;
            sbz += y * h;
        }
    }
    float slopeA = 0.0f, slopeB = 0.0f;
    float lift = 0.0f;
    if (s1 >= 3) {
        const double det = s1 * (saa * sbb - sab * sab) - sa * (sa * sbb - sab * sb) + sb * (sa * sab - saa * sb);
        if (std::fabs(det) > 1e-18) {
            const double g = (sz * (saa * sbb - sab * sab) - sa * (saz * sbb - sab * sbz) + sb * (saz * sab - saa * sbz)) / det;
            const double p = (s1 * (saz * sbb - sab * sbz) - sz * (sa * sbb - sab * sb) + sb * (sa * sbz - saz * sb)) / det;
            const double q = (s1 * (saa * sbz - saz * sab) - sa * (sa * sbz - saz * sb) + sz * (sa * sab - saa * sb)) / det;
            slopeA         = static_cast<float>(p);
            slopeB         = static_cast<float>(q);
            lift           = static_cast<float>(g + p * centreA + q * centreB);
        }
    }
    float deviation = 0.0f;
    for (float b = -radius; b <= radius; b += step) {
        for (float a = -radius; a <= radius; a += step) {
            float l = 0.0f, h = 0.0f;
            if (a * a + b * b <= radius * radius && face.Sample(centreA + a, centreB + b, l, h)) {
                deviation = std::max(deviation, std::fabs(h - (lift + slopeA * a + slopeB * b)));
            }
        }
    }
    const Vector3 tilted     = (n - ub * slopeA - wb * slopeB).Normalized();
    const Vector3 faceCentre = H + ub * centreA + wb * centreB + n * lift;
    const float gap          = (pivot - faceCentre).Dot(tilted);
    // Слой по нормали от лица: за лицом запас kSlabBackMargin, перед ним и стрелкой - kSlabFrontMargin. Нормаль смотрит туда же,
    // куда ось стрелки (от водителя в панель), поэтому водитель и руль - на отрицательной стороне
    const float slabLow       = std::min(gap, 0.0f) - kSlabFrontMargin;
    const float slabHigh      = std::max(gap, 0.0f) + kSlabBackMargin;
    const Vector3 centreWorld = faceCentre + tilted * (0.5f * (slabLow + slabHigh));
    const Matrix inverse      = hit.drawn->world.Inverse();
    const float scale         = static_cast<float>(hit.drawn->world.right.Length());
    out.space                 = hit.drawn->space;
    out.centre                = inverse.TransformPoint(centreWorld);
    out.normal                = inverse.TransformDir(tilted).Normalized();
    out.halfDepth             = (0.5f * (slabHigh - slabLow) + deviation) / scale;
    out.radius                = radius / scale;
    return true;
}

} // namespace dashdial
