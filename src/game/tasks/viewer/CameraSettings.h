#pragma once
#include "core/config/Section.h"

// Камеры: группа camera файла config/settings.json
struct CameraSettings : config::Section<CameraSettings, config::Scope::User> {
    // Значения оригинала
    static constexpr double kOriginalChaseSmoothing   = 0.85;
    static constexpr double kOriginalChaseRotateSpeed = 1.0471975511965976;

    // Доля прошлой позы внешней камеры, остающаяся за 0.1 с; 1 и выше замораживает камеру
    CONFIG_FIELD(double, chaseSmoothing, 0.65, {.min = 0.0, .max = 0.99, .label = "Отставание камеры", .tooltip = "Насколько внешняя камера отстаёт от машины: 0 - жёстко за машиной, больше - плавнее и дальше. В оригинале 0.85", .labelEn = "Camera lag", .tooltipEn = "How far the chase camera lags behind the vehicle: 0 - rigidly behind, more - smoother and farther. Original: 0.85", .format = "%.2f", .sliderMax = 0.95, .original = kOriginalChaseSmoothing})
    // Скорость поворота внешней камеры клавишами, рад/с
    CONFIG_FIELD(double, chaseRotateSpeed, 0.7, {.min = 0.0, .max = 10.0, .label = "Поворот камеры", .tooltip = "Скорость поворота внешней камеры клавишами, радиан в секунду. В оригинале 1.05 (60 градусов в секунду)", .labelEn = "Camera turn", .tooltipEn = "Chase camera turn speed with keys, radians per second. Original: 1.05 (60 degrees per second)", .format = "%.2f", .sliderMin = 0.1, .sliderMax = 3.0, .original = kOriginalChaseRotateSpeed})
    // Глаз водителя высокой кабины - в точке наблюдателя из техданных; выключено - опущен
    // до 1 м ниже вместе с базовой матрицей зеркал
    CONFIG_FIELD(bool, highCabinEye, true, {.label = "Глаз в высокой кабине на месте водителя", .tooltip = "У высоких кабин вид из кабины - с высоты водителя из техданных машины. Выключено - как в оригинале: глаз опущен до 1 м ниже, вид слишком низкий", .labelEn = "Driver eye height in tall cabs", .tooltipEn = "In tall cabs the cab view is at the driver eye height from vehicle data. Off - as in the original: the eye is lowered by up to 1 m", .original = 0})
    // Зум клавишами в кабине меняет и обзор модели кабины, пределы - config/dev/cabview.json;
    // выключено - только мир за стеклом, пределы оригинала
    CONFIG_FIELD(bool, cabZoom, true, {.label = "Зум в кабине приближает и саму кабину", .tooltip = "Клавиши зума в кабине (Home и End) приближают и отдаляют кабину вместе с миром за стеклом, пределы шире. Выключено - как в оригинале: зум меняет только мир за стеклом", .labelEn = "Cab zoom also zooms the cab", .tooltipEn = "Zoom keys in the cab (Home and End) zoom the cab together with the world outside, with wider limits. Off - as in the original: zoom changes only the world outside", .original = 0})
};

extern CameraSettings& gCameraSettings;
