#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (VSGMeshColor SCENE_MOTION=1), не править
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

layout(location = 5) in vec2 inUv1;
layout(location = 2) in vec4 inDiffuse;
layout(location = 0) in vec3 inPos;
layout(location = 4) in vec2 inUv0;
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
    vec3 normal;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        vec2 _388 = (inUv1 * 2.0) - vec2(1.0);
        float _389 = _388.x;
        float _394 = (1.0 - abs(_389)) - abs(_388.y);
        vec3 _381 = vec3(_389, _388.y, _394);
        if (_394 < 0.0)
        {
            float _382;
            if (_381.x >= 0.0)
            {
                _382 = 1.0;
            }
            else
            {
                _382 = -1.0;
            }
            float _383;
            if (_381.y >= 0.0)
            {
                _383 = 1.0;
            }
            else
            {
                _383 = -1.0;
            }
            vec2 _418 = (vec2(1.0) - abs(_381.yx)) * vec2(_382, _383);
            vec3 _834 = _381;
            _834.x = _418.x;
            _834.y = _418.y;
            _381 = _834;
        }
        normal = normalize(_381);
    }
    else
    {
        normal = vec3(0.0);
    }
    vec4 _441 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
    vec4 _445 = _441 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
    vec4 _750 = vec4(_445.x, _445.y * rhi.flipY, (2.0 * _445.z) - _445.w, _445.w);
    vec4 _758 = vec4(_445.xy - (SceneView_1.gViewMotion.xy * _445.w), _445.zw);
    vec4 _759 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
    vec4 _752 = vec4(((vec4(normal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz, 0.0);
    float _430;
    if ((SceneObject_1.gObjectFlags.w & 1) != 0)
    {
        _430 = 1.0;
    }
    else
    {
        _430 = 0.0;
    }
    vec4 _802 = _750;
    vec4 _803 = inDiffuse.zyxw;
    vec4 _804 = _752;
    vec4 _805 = vec4(_441.xyz, _430);
    vec2 _806 = vec2(0.0);
    vec2 _807 = vec2(0.0);
    vec2 _808 = vec2(0.0);
    vec4 _810 = _758;
    vec4 _811 = _759;
    vec2 _706;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _706 = inUv0;
    }
    else
    {
        _706 = vec2(0.0);
    }
    _806 = _706;
    vec2 _717;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _717 = inUv1;
    }
    else
    {
        _717 = vec2(0.0);
    }
    _807 = _717;
    vec2 _728;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _728 = inUv2;
    }
    else
    {
        _728 = vec2(0.0);
    }
    _808 = _728;
    vec2 _739;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _739 = inUv3;
    }
    else
    {
        _739 = vec2(0.0);
    }
    gl_Position = _802;
    vDiffuse = _803;
    vNormal = _804;
    vView = _805;
    vUv0 = _806;
    vUv1 = _807;
    vUv2 = _808;
    vUv3 = _739;
    vMotionCur = _810;
    vMotionPrev = _811;
}

