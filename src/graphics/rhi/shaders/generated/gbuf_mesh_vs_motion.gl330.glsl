#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (VSGMesh SCENE_MOTION=1), не править
invariant gl_Position;

struct _MatrixStorage_float4x4_ColMajorstd140
{
    vec4 data[4];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

layout(std140) uniform SceneObject
{
    _MatrixStorage_float4x4_ColMajorstd140 gWorld;
    ivec4 gObjectFlags;
    _Array_std140_vector_float_4_4 gEnvMatrix;
    vec4 gEnvCamera;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevWorld;
    vec4 gObjectMotion;
} SceneObject_1;

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    vec4 gViewMotion;
} SceneView_1;

struct RhiConstants_std140
{
    float flipY;
};

uniform RhiConstants_std140 rhi;

layout(location = 0) in vec3 inPos;
layout(location = 1) in vec3 inNormal;
layout(location = 4) in vec2 inUv0;
layout(location = 5) in vec2 inUv1;
layout(location = 6) in vec2 inUv2;
layout(location = 7) in vec2 inUv3;
out vec4 vDiffuse;
out vec4 vNormal;
out vec4 vView;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out vec4 vMotionCur;
out vec4 vMotionPrev;

void main()
{
    vec4 _290 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _294 = _290 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _599 = vec4(_294.x, _294.y * rhi.flipY, (2.0 * _294.z) - _294.w, _294.w);
    vec4 _607 = vec4(_294.xy - (SceneView_1.gViewMotion.xy * _294.w), _294.zw);
    vec4 _608 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    vec4 _601 = vec4(((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz, 0.0);
    float _279;
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _279 = 1.0;
    }
    else
    {
        _279 = 0.0;
    }
    vec4 _651 = _599;
    vec4 _652 = vec4(1.0);
    vec4 _653 = _601;
    vec4 _654 = vec4(_290.xyz, _279);
    vec2 _655 = vec2(0.0);
    vec2 _656 = vec2(0.0);
    vec2 _657 = vec2(0.0);
    vec4 _659 = _607;
    vec4 _660 = _608;
    vec2 _555;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _555 = inUv0;
    }
    else
    {
        _555 = vec2(0.0);
    }
    _655 = _555;
    vec2 _566;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _566 = inUv1;
    }
    else
    {
        _566 = vec2(0.0);
    }
    _656 = _566;
    vec2 _577;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _577 = inUv2;
    }
    else
    {
        _577 = vec2(0.0);
    }
    _657 = _577;
    vec2 _588;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _588 = inUv3;
    }
    else
    {
        _588 = vec2(0.0);
    }
    gl_Position = _651;
    vDiffuse = _652;
    vNormal = _653;
    vView = _654;
    vUv0 = _655;
    vUv1 = _656;
    vUv2 = _657;
    vUv3 = _588;
    vMotionCur = _659;
    vMotionPrev = _660;
}

