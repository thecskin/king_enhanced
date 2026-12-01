#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshColor SCENE_DISCARD=0), не править

struct _MatrixStorage_float4x4_ColMajorstd140
{
    vec4 data[4];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

struct Light_std140
{
    vec4 diffuse;
    vec4 specular;
    vec4 ambient;
    vec4 position;
    vec4 direction;
    vec4 attenuation;
    vec4 spot;
};

struct _Array_std140_Light8
{
    Light_std140 data[8];
};

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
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

layout(std140) uniform SceneEnvironment
{
    vec4 gAmbient;
    vec4 gFogColor;
    vec4 gFogRange;
    ivec4 gLightCount;
    _Array_std140_Light8 gLights;
    vec4 gCabDimming;
    _Array_std140_vector_float_4_6 gDials;
    vec4 gDialTint;
    _MatrixStorage_float4x4_ColMajorstd140 gDialClipToWorld;
    vec4 gDialViewport;
} SceneEnvironment_1;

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
layout(location = 2) in vec4 inDiffuse;
layout(location = 4) in vec2 inUv0;
layout(location = 5) in vec2 inUv1;
layout(location = 6) in vec2 inUv2;
layout(location = 7) in vec2 inUv3;
out vec4 vDiffuse;
out vec4 vSpecular;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out float vFog;

void main()
{
    vec4 _490 = inDiffuse.zyxw;
    if (SceneEnvironment_1.gCabDimming.x != 0.0)
    {
        vec4 _289 = _490;
        vec3 _294 = _289.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
        vec4 _557 = _289;
        _557.x = _294.x;
        _557.y = _294.y;
        _557.z = _294.z;
        _490 = _557;
    }
    vec4 _491 = vec4(0.0);
    vec2 _492 = vec2(0.0);
    vec2 _493 = vec2(0.0);
    vec2 _494 = vec2(0.0);
    float _496 = 1.0;
    vec4 _316 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _320 = _316 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _489 = vec4(_320.x, _320.y * rhi.flipY, (2.0 * _320.z) - _320.w, _320.w);
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _496 = clamp((SceneEnvironment_1.gFogRange.y - abs(_316.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    vec4 _531 = _489;
    vec4 _532 = _490;
    vec4 _533 = _491;
    vec2 _534 = _492;
    vec2 _535 = _493;
    vec2 _536 = _494;
    float _538 = _496;
    vec2 _445;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _445 = inUv0;
    }
    else
    {
        _445 = vec2(0.0);
    }
    _534 = _445;
    vec2 _456;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _456 = inUv1;
    }
    else
    {
        _456 = vec2(0.0);
    }
    _535 = _456;
    vec2 _467;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _467 = inUv2;
    }
    else
    {
        _467 = vec2(0.0);
    }
    _536 = _467;
    vec2 _478;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _478 = inUv3;
    }
    else
    {
        _478 = vec2(0.0);
    }
    gl_Position = _531;
    vDiffuse = _532;
    vSpecular = _533;
    vUv0 = _534;
    vUv1 = _535;
    vUv2 = _536;
    vUv3 = _478;
    vFog = _538;
    gl_PointSize = 1.0;
}

