#pragma once
#include "core/common.h"

class GameBase;

// Локальный диагностический журнал кадров (KING_FRAMELOG=1): framelog.csv в каталоге игры,
// по строке на кадр плюс строки событий. Без переменной окружения каждый вызов - одна проверка флага
namespace framelog {

bool Enabled();
// Конец кадра с фиксированным шагом: после отрисовки, пока миру ещё выставлены позы кадра
void FixedFrame(GameBase* game, int32 passes, double alpha, double elapsed);
// Конец кадра без фиксированного шага
void PlainFrame(GameBase* game);
// Событие: type - короткое имя, text - пояснение без запятых
void Event(const char* type, const char* text);

} // namespace framelog
