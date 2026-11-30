#pragma once
#include "core/common.h"

#include <cstdio>

class Car_V;
class Vehicle;

// Зонд поведения AI тестового харнесса (сборка с KING_TEST_HARNESS). Включается переменной
// KING_AI_SCRIPT: файл со строками "g<кадр> <команда> [аргументы]" (кадр от начала игры) -
// команды спавна, расстановки и остановки машин, и пошаговый журнал каждой машины трафика
// (ai.csv, события - ai_events.csv в папке прогона). Без переменной все точки ничего не делают.
//
// Причина целевой скорости: точки в Car_V::Run и регуляторе газа сообщают, какое правило
// ограничило скорость машины в этом тике, а зонд не угадывает её по результату.
namespace aiprobe {

// Какое правило держит машину в этом тике. Порядок значений - порядок в журнале и отчёте
enum class Reason : uint8 {
    Free,        // скорость ничем не ограничена, кроме лимита трафика
    Follow,      // едет за лидером своей полосы
    Curve,       // кривизна, спуск, крен или увод с полосы
    SlotLock,    // слот занят, полоса заперта флагом (перекрёсток): стоп по правилу занятой полосы
    SlotFollow,  // слот занят, лидер быстрее 5 м/с: стоп по правилу занятой полосы
    SlotAll,     // слот занят, все соседние слоты тоже заняты
    StopNode,    // узел-стоп (светофор, стоп-линия) из дорожной сети
    StateStop,   // состояние стоянки (флаги остановки AI)
    Reverse,     // задний ход после застревания
    Turn,        // разворот
    ProbeTouch,  // луч препятствия: вплотную, полный тормоз
    Avoid,       // объезд препятствия лучами
    Held,        // запись удержана (поломка, ручной газ)
    ZeroDesired, // целевая скорость ноль без названной причины
    Count
};

const char* ReasonName(Reason reason);

bool IsActive();

// Раз за кадр игры из TestHarness::OnPresent: команды скрипта и пошаговый журнал
void OnFrame(uint32 gameFrame, FILE* log);

// Точки Car_V::Run
void NoteRunBegin(const Car_V* car);
void NoteLane(const Car_V* car, double limiter, double lateral, double halfLane, double sideMargin, int lane);
// Машина other заняла слоты lo..hi в скане машины me (вызывается из ScanTrafficAheadLaneMask)
void NoteScanHit(const Vehicle* me, const Vehicle* other, int lo, int hi, double dist);
// Машина other стала ближайшим лидером следования у машины me
void NoteFollowLeader(const Vehicle* me, const Vehicle* other, double dist);
// Выход LaneDecision, из-за которого полоса считается занятой
void NoteLaneExit(const Vehicle* me, Reason reason);
void NoteHeading(const Car_V* car, double dirDot);
void NoteState(const Car_V* car, Reason reason);
void NoteSlotCommit(const Car_V* car, double nodeStopDistance);
void NoteDesired(const Car_V* car, double speedLimit, double freeSpeed, double roadSpeed, double desired);

} // namespace aiprobe
