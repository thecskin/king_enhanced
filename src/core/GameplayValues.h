#pragma once

#include "game/tasks/viewer/CameraSettings.h"
#include "game/vehicle/TrafficSettings.h"

// Вкладка "Геймплей" окна при запуске и окна настроек: копии групп настроек, которые она
// показывает. Вкладка рисует поля групп по их Meta (ui/DisplayOptions), поэтому новое поле
// группы появляется на вкладке без правок: флажок для bool, ползунок для double с конечными
// краями (min и max или sliderMin и sliderMax), прочие типы остаются в файле. Новая группа -
// поле здесь и строка в Visit
struct GameplayValues {
    CameraSettings camera;
    TrafficSettings traffic;

    // f(копия, живая группа) для каждой группы вкладки
    template <class F>
    void ForEach(F&& f) {
        Visit(*this, f);
    }
    template <class F>
    void ForEach(F&& f) const {
        Visit(*this, f);
    }

    // Копии текущих настроек игры
    static GameplayValues Current();
    // Копии становятся настройками игры
    void Apply() const;

private:
    // Список групп вкладки; Self - GameplayValues с const или без
    template <class Self, class F>
    static void Visit(Self& self, F& f) {
        f(self.camera, gCameraSettings);
        f(self.traffic, gTrafficSettings);
    }
};
