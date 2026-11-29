#pragma once
#include "core/common.h"
#include "math/Matrix.h"
#include "math/dVector3.h"

#include <vector>

class BlockSpace;
class GameBase;

// Отрисовка между двумя последними проходами фиксированного шага расчёта. Пространства
// (BlockSpace), матрица которых менялась с прошлого прохода, и камера на время отрисовки
// кадра ставятся в промежуточное положение, после неё возвращаются. Пространство, которое
// переписала сама отрисовка, остаётся с её матрицей
class PoseInterpolation {
public:
    // Начать запись изменений: следующий проход станет первым состоянием
    void Start();
    // Выключить: без фиксированного шага и между сессиями
    void Stop();
    bool IsRecording() const { return mRecording; }
    // Позиция камеры, с которой нарисован последний кадр
    const Vector3& GetDrawnCameraPos() const { return mDrawnCameraPos; }

    // Конец прохода: изменения с прошлого прохода становятся парой прошлое - текущее
    void Capture(GameBase* game);
    // Перед отрисовкой: alpha - доля шага от прошлого состояния к текущему
    void Apply(GameBase* game, double alpha);
    // После отрисовки кадра
    void Restore();

    // Для BlockSpace: матрица меняется (old - прежняя), пространство удаляется
    void OnSpaceChange(BlockSpace* space, const Matrix& old, uint32& stamp);
    void OnSpaceDestroy(BlockSpace* space, uint32 stamp);

private:
    struct Moved {
        BlockSpace* mSpace;
        Matrix mPrev;
        Matrix mCur;
        Matrix mDrawn;
        bool mRigid {}; // обе позы - жёсткие повороты
    };
    struct Camera {
        dVector3 mViewPos;
        double mYaw;
        double mPitch;
        double mRoll;
        double mYawOffset;
        Matrix mMatrix;
        const void* mRoom; // комната вида: портальный обход начинается с неё
    };

    static Camera ReadCamera(GameBase* game);
    static void WriteCamera(GameBase* game, const Camera& camera);

    bool mRecording {};
    bool mApplied {};
    bool mHasCamera {};
    uint32 mStamp {1};
    std::vector<Moved> mMoving; // меняются в текущем проходе: mPrev - до первой записи
    std::vector<Moved> mPairs;  // пары последнего прохода
    Camera mCameraPrev {};
    Camera mCameraCur {};
    GameBase* mAppliedGame {};
    double mAppliedTime {};
    double mSavedTime {};
    Vector3 mDrawnCameraPos {};
};

extern PoseInterpolation gPoseInterpolation;
