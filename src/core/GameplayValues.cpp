#include "core/GameplayValues.h"

#include "game/ai/CareerSettings.h"
#include "game/core/SimulationSettings.h"
#include "game/effects/EffectsUserSettings.h"
#include "game/tasks/viewer/CameraSettings.h"
#include "game/vehicle/CarUserSettings.h"
#include "game/vehicle/TrafficSettings.h"

#include <array>

namespace {

constexpr GameplayRow NumberRow(double GameplayValues::*number, double* (*live)(), float low, float high, const char* label, const char* tip, const char* labelEn, const char* tipEn) {
    return {number, nullptr, live, nullptr, label, tip, labelEn, tipEn, low, high};
}

constexpr GameplayRow FlagRow(bool GameplayValues::*flag, bool* (*live)(), const char* label, const char* tip, const char* labelEn, const char* tipEn) {
    return {nullptr, flag, nullptr, live, label, tip, labelEn, tipEn, 0.0f, 0.0f};
}

// Строки вкладки в порядке показа: сначала ползунки камеры, затем флажки, ползунок плотности трафика
// стоит среди флажков
constexpr auto kRows = std::to_array<GameplayRow>({
    NumberRow(&GameplayValues::chaseSmoothing, [] { return &gCameraSettings.chaseSmoothing; }, 0.0f, 0.95f, "Отставание камеры", "Насколько внешняя камера отстаёт от машины: 0 - жёстко за машиной, больше - плавнее и дальше. В оригинале 0.85", "Camera lag", "How far the chase camera lags behind the vehicle: 0 - rigidly behind, more - smoother and farther. Original: 0.85"),
    NumberRow(&GameplayValues::chaseRotateSpeed, [] { return &gCameraSettings.chaseRotateSpeed; }, 0.1f, 3.0f, "Поворот камеры", "Скорость поворота внешней камеры клавишами, радиан в секунду. В оригинале 1.05 (60 градусов в секунду)", "Camera turn", "Chase camera turn speed with keys, radians per second. Original: 1.05 (60 degrees per second)"),
    FlagRow(&GameplayValues::highCabinEye, [] { return &gCameraSettings.highCabinEye; }, "Глаз в высокой кабине на месте водителя", "У высоких кабин вид из кабины - с высоты водителя из техданных машины. Выключено - как в оригинале: глаз опущен до 1 м ниже, вид слишком низкий", "Driver eye height in tall cabs", "In tall cabs the cab view is at the driver eye height from vehicle data. Off - as in the original: the eye is lowered by up to 1 m"),
    FlagRow(&GameplayValues::cabZoom, [] { return &gCameraSettings.cabZoom; }, "Зум в кабине приближает и саму кабину", "Клавиши зума в кабине (Home и End) приближают и отдаляют кабину вместе с миром за стеклом, пределы шире. Выключено - как в оригинале: зум меняет только мир за стеклом", "Cab zoom also zooms the cab", "Zoom keys in the cab (Home and End) zoom the cab together with the world outside, with wider limits. Off - as in the original: zoom changes only the world outside"),
    FlagRow(&GameplayValues::earlyTraffic, [] { return &gTrafficSettings.earlyDetail; }, "Трафик переходит на полную физику с 150 м", "Машины трафика переходят на полную физику в 150 м от игрока, а не в 80 м, как в оригинале: переход не виден, машины меньше дёргаются и реже едут задом", "Traffic switches to full physics at 150 m", "Traffic vehicles switch to full physics 150 m from the player instead of 80 m as in the original: the switch is out of sight, less jerking and reversing"),
    FlagRow(&GameplayValues::looseWheels, [] { return &gCarUserSettings.looseWheels; }, "Колёса не прилипают к земле",
            "Колёса вашей машины не притягиваются к земле: машина может взлететь на трамплине и опрокинуться в быстром повороте. Выключено - как в оригинале: колёса лёгких машин и машин на дорожной резине тянутся к земле в пределах двух ходов подвески",
            "Wheels do not stick to the ground",
            "The wheels of your vehicle are not pulled to the ground: it can take off from a ramp and roll over in a fast corner. Off - as in the original: wheels of light vehicles and vehicles on road tyres are pulled to the ground within two suspension travels"),
    FlagRow(&GameplayValues::bmwTuning, [] { return &gCarUserSettings.bmwTuning; }, "Сцепление и прижим BMW как у других легковых",
            "Шины вашего BMW на асфальте держат так же, как у остальных лёгких машин, а прижим скоростью вдвое слабее. Выключено - как в оригинале: сцепление BMW выше, на скорости он сильнее прижат к дороге",
            "BMW grip and downforce like other cars",
            "The tyres of your BMW hold the asphalt as those of other light vehicles do, and the speed downforce is half. Off - as in the original: the BMW has more grip and is pressed to the road harder at speed"),
    FlagRow(&GameplayValues::trailerFraming, [] { return &gCameraSettings.trailerFraming; }, "Камера охватывает автопоезд", "С полуприцепом внешняя камера отходит за его конец и поднимается над крышей: дорогу впереди видно поверх прицепа. Выключено - как в оригинале: камера над серединой прицепа", "Chase camera frames the whole rig", "With a semitrailer the chase camera moves back past its end and rises over its roof: the road ahead shows over the trailer. Off - as in the original: the camera sits over the middle of the trailer"),
    NumberRow(&GameplayValues::trafficDensity, [] { return &gTrafficSettings.density; }, TrafficSettings::kMinDensity, TrafficSettings::kMaxDensity, "Плотность трафика", "Во сколько раз больше попутных машин может ездить вокруг игрока и во сколько раз чаще они появляются. 1 - как в оригинале. Частота появления меняется со следующей загрузки игры", "Traffic density", "How many times more traffic vehicles may drive around the player and how many times more often they appear. 1 - as in the original. The spawn rate changes from the next game load"),
    FlagRow(&GameplayValues::policeFairAim, [] { return &gTrafficSettings.policeFairAim; }, "Полиция стреляет не так метко",
            "Полицейские машины и вертолёты сначала несколько секунд стреляют предупредительными, а потом попадают тем реже, чем они дальше и чем быстрее едет игрок; промахи ложатся рядом с машиной. Выключено - как в оригинале: вертолёт добивает машину за полминуты",
            "Police aim less accurately",
            "Police cars and helicopters fire warning shots for the first few seconds, then hit less often the farther they are and the faster the player drives; misses land beside the vehicle. Off - as in the original: a helicopter finishes the vehicle in half a minute"),
    FlagRow(&GameplayValues::licenceMovieOnce, [] { return &gCareerSettings.licenceMovieOnce; }, "Ролик о лицензиях один раз", "Ролик, который идёт, когда за победу в соревновании выдают лицензии, показывается только в первый раз за прохождение. Выключено - как в оригинале: при каждой выдаче, с паузой на перезагрузку сцены после него", "Licence movie only once", "The movie played when a competition win grants licences is shown only the first time in a playthrough. Off - as in the original: at every grant, with a pause to reload the scene after it"),
    FlagRow(&GameplayValues::tyreSmoke, [] { return &gEffectsUserSettings.tyreSmoke; }, "Дым из-под шин при заносе и буксовании", "Шины дымят, когда колесо скользит по асфальту: в заносе, при развороте на месте, при пробуксовке и блокировке. Выключено - как в оригинале: дым только у передних колёс при нажатом на ходу тормозе, скользят они или нет", "Tyre smoke in slides and wheelspin", "Tyres smoke when a wheel slides on asphalt: in a slide, a donut, wheelspin or a locked wheel. Off - as in the original: smoke only at the front wheels while braking on the move, sliding or not"),
    FlagRow(&GameplayValues::fixedStep, [] { return &gSimulationSettings.fixedStep; }, "Расчёт мира с постоянным шагом",
            "Машины, физика и события считаются с постоянной частотой при любой частоте кадров, картинка между шагами сглаживается. Выключено - как в оригинале: шаг расчёта равен кадру, и на 30 и на 144 кадрах в секунду грузовик едет по-разному",
            "Fixed simulation step",
            "Vehicles, physics and events are computed at a constant rate at any frame rate, the picture is smoothed between steps. Off - as in the original: the simulation step equals the frame, and the truck drives differently at 30 and at 144 frames per second"),
});

// Кнопки сброса камеры стоят под первыми двумя ползунками и сбрасывают именно их
static_assert(kRows[0].number == &GameplayValues::chaseSmoothing && kRows[1].number == &GameplayValues::chaseRotateSpeed && kRows[2].flag);

} // namespace

std::span<const GameplayRow> GameplayRows() {
    return kRows;
}

GameplayValues GameplayValues::Current() {
    GameplayValues values;
    for (const GameplayRow& row : kRows) {
        if (row.number) {
            values.*row.number = *row.liveNumber();
        } else {
            values.*row.flag = *row.liveFlag();
        }
    }
    return values;
}

void GameplayValues::Apply() const {
    for (const GameplayRow& row : kRows) {
        if (row.number) {
            *row.liveNumber() = this->*row.number;
        } else {
            *row.liveFlag() = this->*row.flag;
        }
    }
}
