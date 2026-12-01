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
void BudgetExhausted(const MovingItem* item);
// Удар, дошедший до урона кузову: hit - скорость удара (импульс / масса), severity - тяжесть для зон повреждений
void Damage(const MovingItem* item, float hit, float severity);

} // namespace physprobe

#ifdef KING_TEST_HARNESS
#define KING_PHYS_PROBE(call)            physprobe::call
#define KING_PHYS_SCOPE(Type, name, ...) physprobe::Type name(__VA_ARGS__)
#else
#define KING_PHYS_PROBE(call)            ((void)0)
#define KING_PHYS_SCOPE(Type, name, ...) ((void)0)
#endif
