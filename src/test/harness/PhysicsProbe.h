#pragma once
#include "core/common.h"
#include "math/Vector3.h"

#include <cstdio>
#include <string>

class MovingItem;

// Проба физики столкновений для test harness (команда сценария "phys"): расстановка машин,
// предметов и стен, покадровая запись поз и скоростей в phys.csv, события контактов
// (пара, стена, упор колеса, исчерпанный бюджет под-шагов) в phys_events.csv.
// Крючки в коде игры стоят под KING_TEST_HARNESS через KING_PHYS_PROBE.
class CarVBase;

namespace physprobe {

// Команда сценария "phys <глагол>,<ключ>=<значение>,..."
void Command(const std::string& arg, FILE* log, uint32 frame, const std::string& outDir);
// Конец кадра игры: строки поз и счётчиков
void Tick(FILE* log, uint32 frame);

// Вызов решателя удара двух тел: скорости до входа и после выхода дают приращение скорости
// центра каждого тела по нормали и в целом
class PairScope {
public:
    PairScope(const MovingItem* item, const MovingItem* other, const Vector3& point, const Vector3& normal);
    ~PairScope();
    PairScope(const PairScope&)            = delete;
    PairScope& operator=(const PairScope&) = delete;

private:
    const MovingItem* mItem;
    const MovingItem* mOther;
    Vector3 mPoint;
    Vector3 mNormal;
    Vector3 mV1;
    Vector3 mV2;
    Vector3 mW1;
    Vector3 mW2;
};

// Вызов решателя удара тела о стену; kind: 0 шершавая, 1 гладкая, 2 простая
class WallScope {
public:
    WallScope(const MovingItem* item, int kind, const Vector3& point, const Vector3& normal);
    ~WallScope();
    WallScope(const WallScope&)            = delete;
    WallScope& operator=(const WallScope&) = delete;

private:
    const MovingItem* mItem;
    int mKind;
    Vector3 mPoint;
    Vector3 mNormal;
    Vector3 mV;
    Vector3 mW;
};

void WheelStop(const void* carData, int wheel, const Vector3& point, const Vector3& normal, const Vector3& velBefore, const Vector3& velAfter);
// Бюджет под-шагов исчерпан в FinishStep: keptContactPose - поза принята из точки касания с соседом (HasItemContact),
// иначе откат на прошлый кадр. Счётчик откатов и "замороженных" шагов инвариантов (phys_inv.csv)
void BudgetExhausted(const MovingItem* item, bool keptContactPose);

// Инварианты шага: один вызов MovingItem::RunStep. Вложенный вход на то же тело (удар по соседу, сосед бьёт в ответ,
// пока внешний RunSubSteps ещё на стеке) считается как nest; глубина стека - nestmax; число контактов за шаг - cmax.
class StepScope {
public:
    explicit StepScope(const MovingItem* item);
    ~StepScope();
    StepScope(const StepScope&)            = delete;
    StepScope& operator=(const StepScope&) = delete;

private:
    const MovingItem* mItem;
};

// Конец шага в FinishStep: номер под-шага (число пройденных под-шагов)
void StepDone(int subSteps);

// Сводка инвариантов за весь прогон (в том числе вне записи сцены): строка "physinv total ..." в журнал харнесса
void Summary(FILE* log);
// Решатель гладкого удара: kind 1 - нулевое плечо (деление на ноль), 2 - обратная инерция по касательной <= 0 ("d<=0"),
// 3 - отношение k вне [0, 1.01] или NaN, 4 - энергия после удара больше 1.01 энергии до (условия "FATAL" оригинала)
void SmoothSolve(int kind, const Vector3& point, const Vector3& normal, float v1, float v2);
// Удар, дошедший до урона кузову: hit - скорость удара (импульс / масса), severity - тяжесть для зон повреждений
void Damage(const MovingItem* item, float hit, float severity);

// Сцепка: один суб-шаг RunCoupledTrailerPhysics. mode 0 - ветка связи седла (пружина + демпфер), 1 - свободная.
// gap - зазор точек сцепки, rel - модуль относительной скорости точек, spring - модуль пружины
void HitchSubstep(float gap, float rel, float spring, int mode);
// Счётчики сцепки: kind 1 - UnTangleSemiTrailer сработал, 2 - суб-шаг Tractor::Move с контактом (пара считается одним телом)
void HitchEvent(int kind);
// Руление: сцена фиксирует mSteerInput машины игрока (ключ steer), чтобы круги шли с заданным рулём
void SteerOverride(const void* carData, float& steer);

// KE144: состояние машины сцепки (T - тягач, S - полуприцеп) в фазе: 0 - конец IntegrateStep (силы кадра), 1 - конец суб-шага солвера
void CarPhase(const CarVBase* car, int phase);

} // namespace physprobe

#ifdef KING_TEST_HARNESS
#define KING_PHYS_PROBE(call)            physprobe::call
#define KING_PHYS_SCOPE(Type, name, ...) physprobe::Type name(__VA_ARGS__)
#else
#define KING_PHYS_PROBE(call)            ((void)0)
#define KING_PHYS_SCOPE(Type, name, ...) ((void)0)
#endif
