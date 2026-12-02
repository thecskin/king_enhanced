#pragma once
#include "graphics/rhi/SceneShaderKey.h"

#include <cstddef>

// Байткод DXBC стадии: файл из shaders/generated, вшитый в exe
struct ShaderStageD3D11 {
    const void* mCode {};
    size_t mSize {};
};

struct ShaderSourceD3D11 {
    ShaderStageD3D11 mVertex;
    ShaderStageD3D11 mPixel;
};

// Пустые mCode - файла нет в exe
ShaderSourceD3D11 GetShaderSourceD3D11(rhi::ProgramId id);
// Программа Scene3D* с пиксельной стадией варианта поверхности; motion - вариант с
// вектором движения, coverage - прямая программа с долей выборок вместо discard
// (rhi::kSceneAlphaCoverage)
ShaderSourceD3D11 GetSceneShaderSourceD3D11(rhi::ProgramId id, rhi::SceneSurface surface, bool motion, bool coverage);
