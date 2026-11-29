#pragma once
#include "math/Matrix.h"
#include "math/Vector3.h"

#include <vector>

class BlockSpace;
class ModelElement;

namespace dashdial {

// Элемент модуля кабин, нарисованный в кадре, пространство его модели и мировая матрица
struct DrawnElement {
    const ModelElement* element {};
    BlockSpace* space {};
    Matrix world {};
};

// Лицо циферблата в осях модели с пространством space, которое её ведёт (nullptr - модель стоит в мире вида кабины, как
// статичный меш без пространства, и оси - мировые): диск радиуса radius вокруг centre (середина
// слоя между стрелкой и лицом) и слой полутолщины halfDepth вдоль нормали лица
struct DialFace {
    BlockSpace* space {};
    Vector3 centre {};
    Vector3 normal {};
    float halfDepth {};
    float radius {};
};

// Лицо циферблата стрелки с осью поворота axis и точкой поворота pivot (мир вида кабины) по
// нарисованным элементам: ближайшая к точке поворота текстурированная грань, не сама стрелка;
// по её текстуре - центр и радиус диска. needleLength - длина стрелки, baseRadius - наименьший радиус диска. false - лица нет
bool Fit(const std::vector<DrawnElement>& drawn, const Vector3& pivot, const Vector3& axis, float needleLength, float baseRadius, DialFace& out);

} // namespace dashdial
