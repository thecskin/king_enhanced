#pragma once
#include "graphics/scene3d/Scene3D.h"

#include <unordered_map>
#include <vector>

namespace scene3d {

// Камера вида кадра: вид и проекция без сдвига сглаживания
struct MotionCamera {
    RenderMatrix mView {};
    RenderMatrix mProjection {};
    // Отрисовок с ней за кадр
    uint32 mDraws {};
};

// Матрицы, которыми нарисован прошлый кадр: откуда пришла точка этого кадра.
// Отрисовка узнаётся по ключу (меш или вершины в памяти и вид кадра); из записей
// прошлого кадра с тем же ключом (колёса, машины одной модели, деревья) берётся та же
// мировая матрица, иначе ближайшая по положению не дальше kMaxObjectStep. Камера
// прошлого кадра - с той же проекцией (SameProjection) и ближайшим положением
class MotionTracker {
public:
    // Дальше за кадр предмет не уезжает: дальняя запись того же меша - другой предмет, м
    static constexpr float kMaxObjectStep = 3.0f;
    // Виды с векторами движения: Main, Cab
    static constexpr uint8 kViewCount = 2;

    // Конец кадра: записи этого кадра становятся прошлым кадром; keep == false -
    // прошлого кадра у следующего нет
    void EndFrame(bool keep);
    // Мировая матрица отрисовки в прошлом кадре; запись этой отрисовки
    RenderMatrix PreviousWorld(uint64 key, const RenderMatrix& world);
    // Камера вида view в этом кадре: номер записи для CountDraw
    uint32 RecordCamera(uint8 view, const RenderMatrix& viewMatrix, const RenderMatrix& projection);
    void CountDraw(uint8 view, uint32 camera) { ++mCameras[view][camera].mDraws; }
    // Вид x проекция камеры прошлого кадра; без неё - этой камеры
    RenderMatrix PreviousViewProj(uint8 view, const RenderMatrix& viewMatrix, const RenderMatrix& projection) const;
    // Камера вида с наибольшим числом отрисовок; nullptr - вид не рисовался
    const MotionCamera* MainCamera(uint8 view, bool previous) const;

private:
    struct Record {
        uint64 mKey {};
        uint32 mOrder {};
        RenderMatrix mWorld {};
    };
    struct Range {
        uint32 mFirst {};
        uint32 mCount {};
    };

    std::vector<Record> mCurrent;
    std::vector<Record> mPrevious;
    // Записи прошлого кадра по ключу подряд, в порядке отрисовки
    std::unordered_map<uint64, Range> mRanges;
    // Отрисовок с ключом в этом кадре: n-я обычно та же, что n-я в прошлом
    std::unordered_map<uint64, uint32> mOrdinals;
    std::vector<MotionCamera> mCameras[kViewCount];
    std::vector<MotionCamera> mPreviousCameras[kViewCount];
};

// Проекция та же с точностью до округления: игра собирает её заново каждый кадр
bool SameProjection(const RenderMatrix& a, const RenderMatrix& b);

// a x b: вектор умножается слева
RenderMatrix MultiplyMatrix(const RenderMatrix& a, const RenderMatrix& b);

} // namespace scene3d
