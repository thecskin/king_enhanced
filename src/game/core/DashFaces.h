#pragma once
#include "math/Vector3.h"

#include <vector>

class Material;
class ModelElement;

// Треугольник текстурированной грани модуля кабин в осях модели: по нему и текстуре находится
// лицо циферблата, когда его грани уже освобождены
struct DashFaceTriangle {
    Vector3 pos[3] {};
    float u[3] {};
    float v[3] {};
    const Material* material {};
};

namespace dashfaces {

// Сборка элемента модуля кабин, пока его грани не освобождены: текстурированные треугольники в mDashFaces
void Scan(ModelElement& element, const Material* materials);

} // namespace dashfaces
