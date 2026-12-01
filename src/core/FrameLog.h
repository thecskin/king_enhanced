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
// Начало кадра игры: от него считается столбец workMs (проходы и отрисовка до записи строки)
void FrameStart();
// Present вернулся: по этим отметкам считается presentDt - интервал между показами кадров, то есть то,
// что видит игрок; elapsed и dt меряют главный поток в других точках
void Presented();
// Событие: type - короткое имя, text - пояснение без запятых
void Event(const char* type, const char* text);

} // namespace framelog
