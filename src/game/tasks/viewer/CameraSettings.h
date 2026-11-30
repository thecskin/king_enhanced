#pragma once
#include "core/config/Section.h"

#include <algorithm>
#include <cmath>

// Камеры: группа camera файла config/settings.json
struct CameraSettings : config::Section<CameraSettings, config::Scope::User> {
    // Значения оригинала
    static constexpr double kOriginalChaseSmoothing   = 0.85;
    static constexpr double kOriginalChaseRotateSpeed = 1.0471975511965976;

    // Доля прошлой позы внешней камеры, остающаяся за 0.1 с; 1 и выше замораживает камеру
    CONFIG_FIELD(double, chaseSmoothing, 0.65, {.min = 0.0, .max = 0.99, .label = "Отставание внешней камеры", .tooltip = "Насколько внешняя камера отстаёт от машины: 0 - жёстко за машиной, больше - плавнее и дальше отстаёт. В оригинале 0.85", .format = "%.2f"})
    // Скорость поворота внешней камеры клавишами, рад/с
    CONFIG_FIELD(double, chaseRotateSpeed, 0.7, {.min = 0.0, .max = 10.0, .label = "Поворот внешней камеры, рад/с", .tooltip = "Скорость поворота внешней камеры клавишами. В оригинале 1.05 (60 градусов в секунду)", .format = "%.2f", .sliderMax = 3.0})

    // Угол обзора из кабины, градусы по горизонтали при кадре 4:3
    static constexpr int32 kMinCabFov = 40;
    static constexpr int32 kMaxCabFov = 120;
    // Свой угол, когда он задан: 90 - обзор внешних камер оригинала
    static constexpr int32 kDefaultCustomCabFov = 90;
    // Ширина пирамиды вида кабины оригинала на расстоянии 1 при кадре 4:3 (77 градусов)
    static constexpr float kOriginalCabViewScale = 1.6f;

    // 0 - как в оригинале: угол из truck.ini, клавиши обзора меняют только мир за окном
    CONFIG_FIELD(int32, cabFov, 0, {.min = 0, .max = kMaxCabFov, .label = "Угол обзора из кабины", .tooltip = "Поле зрения из кабины по горизонтали в градусах при кадре 4:3, на широком кадре шире. Кабина и мир за окном меняются вместе. 0 - как в оригинале"})
    // Глаз водителя высокой кабины - в точке наблюдателя из техданных; выключено - опущен
    // до 1 м ниже вместе с базовой матрицей зеркал
    // Зум клавишами в кабине меняет и обзор модели кабины, пределы - config/dev/cabview.json;
    // выключено - только мир за стеклом, пределы оригинала
    CONFIG_FIELD(bool, cabZoom, true, {.label = "Зум в кабине приближает и саму кабину", .tooltip = "Клавиши зума в кабине (Home и End) приближают и отдаляют кабину вместе с миром за стеклом, пределы шире. Выключено - как в оригинале: зум меняет только мир за стеклом"})
    CONFIG_FIELD(bool, highCabinEye, true, {.label = "Глаз в высокой кабине на месте водителя", .tooltip = "У высоких кабин вид из кабины - с высоты водителя из техданных машины. Выключено - как в оригинале: глаз опущен до 1 м ниже, вид слишком низкий"})
    // С полуприцепом внешняя камера отходит за его конец и поднимается над крышей; выключено -
    // поза оригинала на дистанции зума от кабины
    CONFIG_FIELD(bool, trailerFraming, true, {.label = "Камера охватывает автопоезд", .tooltip = "С полуприцепом внешняя камера отходит за его конец и поднимается над крышей, дорогу впереди видно поверх прицепа; дистанция зума своя без прицепа и с прицепом. Выключено - как в оригинале: камера на дистанции зума от кабины, над прицепом"})

    // Ненулевой угол из файла приводится к пределам ползунка
    void Sanitize() {
        if (cabFov != 0) {
            cabFov = std::clamp(cabFov, kMinCabFov, kMaxCabFov);
        }
    }
    bool CustomCabFov() const { return cabFov != 0; }
    // Ширина пирамиды вида на расстоянии 1 при кадре 4:3 (xpyramid) для угла degrees: 2 tg(угол / 2)
    static double CabViewScale(int32 degrees) { return 2.0 * std::tan(std::clamp(degrees, kMinCabFov, kMaxCabFov) * (3.14159265358979 / 360.0)); }
    double CabViewScale() const { return CabViewScale(cabFov); }
};

extern CameraSettings& gCameraSettings;
