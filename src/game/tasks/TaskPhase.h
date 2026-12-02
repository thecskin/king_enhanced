#pragma once
#include <limits>

// Порядок задач в кадре: больший идентификатор исполняется раньше. Идентификаторы сгруппированы в три
// фазы, планировщик гонит их по очереди (TaskManager::RunPhase). Порядок исполнения внутри кадра задают
// только эти числа; новая задача берёт идентификатор из своей фазы.
// Фаза - порядок исполнения, а не запрет на запись: в Draw и Tail остаются задачи, которые считают
// (отложенные эффекты, дворники, анимации, взрывы, светофоры).
enum class TaskPhase {
    Simulate, // время кадра, машины и предметы, мир, погода, камера, эффекты
    Draw,     // стадии отрисовки и задачи интерфейса, привязанные к ним
    Tail      // конец кадра: взрывы, светофоры, анимации
};

namespace TaskId {
enum : int {
    // Фаза Simulate
    kWorldTick        = 410, // тик мира AI: до BeginFrame, машины едут по его записям
    kBeginFrame       = 400, // BeginFrame: шаг времени, начало отрисовки
    kVehicleGlow      = 390, // огни машин: сбор до расчёта машин
    kWorld            = 100, // светофоры, погода, грозы, система частиц; машины и движущиеся предметы идут от 100 (AllocMovingPriority)
    kBlast            = 105, // взрыв
    kViewer           = 99,  // камера и приборы
    kTvCamera         = 99,
    kEffects          = 98,  // частицы, осадки, капли, пыль, ветровой мусор
    kTvCameraMonitor  = 98,
    kUpdateView       = 40,  // коллизия вида, смена комнаты камеры
    kBackgroundEvents = 37,  // очередь событий, заявка фоновой подгрузки; у стереопары на единицу меньше
    kStepScene        = 35,  // террейн, море, ветер деревьев
    // Фаза Draw
    kBackground    = 30, // небо и фон; у стереопары на единицу больше
    kLightOnGlass  = 31, // блики на стекле
    kRoom          = 20, // террейн, море, комната; у стереопары на единицу больше
    kDelayedEffect = 20,
    kUnManager     = 15,
    kForeground    = 10, // передний план, сетевой насос; у стереопары на единицу больше
    kHud           = 11, // сообщения, подсказки, капли на экране
    kInfo          = 9,  // инфопанель, дворники
    // Фаза Tail
    kTwinsCollector = 1,
    kEndFrame       = 0, // EndFrame, взрывы, светофоры, анимации
};

// Наименьший идентификатор фазы: задача с меньшим идентификатором относится к следующей фазе
constexpr int kSimulateFloor = kLightOnGlass + 1;
constexpr int kDrawFloor     = kInfo;
static_assert(kSimulateFloor > kDrawFloor && kDrawFloor > kEndFrame, "фазы идут по убыванию идентификаторов");

constexpr int PhaseFloor(TaskPhase phase) {
    return phase == TaskPhase::Simulate ? kSimulateFloor : phase == TaskPhase::Draw ? kDrawFloor
                                                                                    : std::numeric_limits<int>::min();
}
} // namespace TaskId
