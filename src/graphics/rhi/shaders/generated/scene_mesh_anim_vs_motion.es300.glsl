#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshAnimated SCENE_DISCARD=0 SCENE_MOTION=1), не править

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

struct _Array_std140_vector_int_4_4
{
    ivec4 data[4];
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

layout(std140) uniform SceneMaterial
{
    vec4 gTextureFactor;
    vec4 gAlphaRef;
    _Array_std140_vector_int_4_4 gStageOp;
    _Array_std140_vector_int_4_4 gStageArg;
    _Array_std140_vector_float_4_4 gStageBump;
    vec4 gMatDiffuse;
    vec4 gMatAmbient;
    vec4 gMatSpecular;
    vec4 gMatEmissive;
    vec4 gMatParams;
    ivec4 gMatSources;
    ivec4 gMatFlags;
    ivec4 gUvMode;
    _Array_std140_vector_float_4_4 gUvMove;
    _Array_std140_vector_float_4_4 gUvParams;
} SceneMaterial_1;

layout(std140) uniform SceneFrame
{
    vec4 gFrameTime;
} SceneFrame_1;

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
out vec4 vSpecular;
out vec2 vUv0;
out vec2 vUv1;
out vec2 vUv2;
out vec2 vUv3;
out float vFog;
out vec4 vMotionCur;
out vec4 vMotionPrev;

void main()
{
    int fade;
    if ((SceneObject_1.gObjectFlags.w & 4) != 0)
    {
        fade = (SceneObject_1.gObjectFlags.w >> 8) & 255;
    }
    else
    {
        fade = -1;
    }
    bool _54 = (SceneObject_1.gObjectFlags.w & 2) != 0;
    vec4 _3994;
    vec4 _3995;
    vec4 _3996;
    vec2 _3997;
    vec2 _3998;
    vec2 _3999;
    float _4001;
    vec4 _4002;
    vec4 _4003;
    do
    {
        vec2 _4038 = vec2(0.0);
        vec2 _4039 = vec2(0.0);
        vec2 _4040 = vec2(0.0);
        float _4042 = 1.0;
        vec4 _1338 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1342 = _1338 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _4035 = vec4(_1342.x, _1342.y * rhi.flipY, (2.0 * _1342.z) - _1342.w, _1342.w);
        vec4 _4043 = vec4(_1342.xy - (SceneView_1.gViewMotion.xy * _1342.w), _1342.zw);
        vec4 _4044 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _4042 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1338.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _4036;
        vec4 _4037;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _4036 = vec4(1.0);
            _4037 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1376 = _4036;
                vec3 _1381 = _1376.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _4130 = _1376;
                _4130.x = _1381.x;
                _4130.y = _1381.y;
                _4130.z = _1381.z;
                _4036 = _4130;
            }
            _3994 = _4035;
            _3995 = _4036;
            _3996 = _4037;
            _3997 = _4038;
            _3998 = _4039;
            _3999 = _4040;
            _4001 = _4042;
            _4002 = _4043;
            _4003 = _4044;
            break;
        }
        vec3 _1312;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1312 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1312 = vec3(0.0);
        }
        vec4 _1928;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1928 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1928 = vec4(0.0);
                break;
            }
            _1928 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1941;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1941 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1941 = vec4(0.0);
                break;
            }
            _1941 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1954;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1954 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1954 = vec4(0.0);
                break;
            }
            _1954 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1967;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1967 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1967 = vec4(0.0);
                break;
            }
            _1967 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1316 = 0;
        vec3 _1313 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1314 = vec3(0.0);
        vec3 _1315 = vec3(0.0);
        vec3 _1444 = _1338.xyz;
        vec3 _1317;
        float _1318;
        bool _1319;
        vec3 _1320;
        float _1321;
        for (;;)
        {
            if (!(_1316 < 8))
            {
                break;
            }
            if (_1316 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1460 = _1316;
            int _1466 = int(SceneEnvironment_1.gLights.data[_1460].attenuation.w);
            bool _1469 = SceneEnvironment_1.gLights.data[_1460].spot.z != 0.0;
            if (_1469)
            {
                _1317 = SceneEnvironment_1.gLights.data[_1460].direction.xyz;
            }
            else
            {
                _1317 = (vec4(SceneEnvironment_1.gLights.data[_1460].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1466 == 3)
            {
                _1320 = -normalize(_1317);
                _1321 = 1.0;
            }
            else
            {
                if (_1469)
                {
                    _1320 = SceneEnvironment_1.gLights.data[_1460].position.xyz;
                }
                else
                {
                    _1320 = (vec4(SceneEnvironment_1.gLights.data[_1460].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1497 = _1320 - _1444;
                float _1499 = max(length(_1497), 9.9999999747524270787835121154785e-07);
                vec3 _1501 = _1497 / vec3(_1499);
                if (_1499 > SceneEnvironment_1.gLights.data[_1460].position.w)
                {
                    _1318 = 0.0;
                }
                else
                {
                    _1318 = 1.0 / max((SceneEnvironment_1.gLights.data[_1460].attenuation.x + (SceneEnvironment_1.gLights.data[_1460].attenuation.y * _1499)) + ((SceneEnvironment_1.gLights.data[_1460].attenuation.z * _1499) * _1499), 9.9999999747524270787835121154785e-07);
                }
                if (_1466 == 2)
                {
                    float _1525 = dot(-_1501, normalize(_1317));
                    if (_1525 <= SceneEnvironment_1.gLights.data[_1460].spot.y)
                    {
                        _1321 = 0.0;
                    }
                    else
                    {
                        if (_1525 < SceneEnvironment_1.gLights.data[_1460].spot.x)
                        {
                            _1321 = _1318 * pow(max((_1525 - SceneEnvironment_1.gLights.data[_1460].spot.y) / max(SceneEnvironment_1.gLights.data[_1460].spot.x - SceneEnvironment_1.gLights.data[_1460].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1460].direction.w);
                        }
                        else
                        {
                            _1321 = _1318;
                        }
                    }
                }
                else
                {
                    _1321 = _1318;
                }
                _1320 = _1501;
            }
            float _1556 = max(dot(_1312, _1320), 0.0);
            if (_54)
            {
                _1319 = _1556 > 0.0;
            }
            else
            {
                _1319 = false;
            }
            if (_1319)
            {
                _1315 += ((SceneEnvironment_1.gLights.data[_1460].specular.xyz * pow(max(dot(_1312, normalize(_1320 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1321);
            }
            _1316++;
            _1313 += (SceneEnvironment_1.gLights.data[_1460].ambient.xyz * _1321);
            _1314 += ((SceneEnvironment_1.gLights.data[_1460].diffuse.xyz * _1556) * _1321);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1319 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1319 = false;
        }
        if (_1319)
        {
            vec3 _2051 = clamp((_1954.xyz + (_1941.xyz * _1313)) + (_1928.xyz * _1314), vec3(0.0), vec3(1.0));
            vec4 _4141 = _4036;
            _4141.x = _2051.x;
            _4141.y = _2051.y;
            _4141.z = _2051.z;
            _4036 = _4141;
        }
        else
        {
            vec3 _1626 = min(clamp(((_1954.xyz + (_1941.xyz * _1313)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1928.xyz * _1314), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _4135 = _4036;
            _4135.x = _1626.x;
            _4135.y = _1626.y;
            _4135.z = _1626.z;
            _4036 = _4135;
        }
        vec4 _4147 = _4036;
        _4147.w = _1928.w;
        _4036 = _4147;
        if (fade >= 0)
        {
            _1319 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1319 = false;
        }
        if (_1319)
        {
            float _1659 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1659 > 0.9900000095367431640625)
            {
                _1318 = 1.0;
            }
            else
            {
                _1318 = _1659;
            }
            vec4 _4149 = _4036;
            _4149.w = _1318;
            _4036 = _4149;
        }
        vec3 _2054 = clamp(_1967.xyz * _1315, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _1319 = true;
        }
        else
        {
            _1319 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_1319)
        {
            _1317 = min(_2054, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _4036.xyz, vec3(0.0)));
        }
        else
        {
            _1317 = _2054;
        }
        vec4 _1692 = vec4(_1317, 0.0);
        _4037 = _1692;
        _3994 = _4035;
        _3995 = _4036;
        _3996 = _1692;
        _3997 = _4038;
        _3998 = _4039;
        _3999 = _4040;
        _4001 = _4042;
        _4002 = _4043;
        _4003 = _4044;
        break;
    } while(false);
    vec4 _4098 = _3994;
    vec4 _4099 = _3995;
    vec4 _4100 = _3996;
    vec2 _4101 = _3997;
    vec2 _4102 = _3998;
    vec2 _4103 = _3999;
    float _4105 = _4001;
    vec4 _4106 = _4002;
    vec4 _4107 = _4003;
    vec2 _2069;
    do
    {
        vec2 _2070 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _2069 = _2070;
            break;
        }
        bool _2098 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _2100 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _2071;
        float _2072;
        if (_2100)
        {
            float _2104 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _2071 = sin(_2104);
            _2072 = cos(_2104);
        }
        else
        {
            _2071 = 0.0;
            _2072 = 1.0;
        }
        bool _2109 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _2073;
        if (_2109)
        {
            if (_2098)
            {
                _2073 = _2100;
            }
            else
            {
                _2073 = false;
            }
            _2073 = !_2073;
        }
        else
        {
            _2073 = false;
        }
        vec2 _2074;
        if (_2073)
        {
            vec2 _2122 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _2074 = _2122 - trunc(_2122);
        }
        else
        {
            _2074 = vec2(0.0);
        }
        bool _2127 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_2127)
        {
            float _2129 = SceneFrame_1.gFrameTime.x * 4.5;
            _2071 = sin(_2129);
            _2072 = cos(_2129);
        }
        int _2133 = SceneMaterial_1.gUvMode.x >> 8;
        if (_2098)
        {
            if (_2109)
            {
                _2070 += _2074;
            }
            else
            {
                if (_2100)
                {
                    vec2 _2146 = _2070 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _2147 = _2146.y;
                    float _2150 = _2146.x;
                    _2070 = vec2(((_2147 * _2071) + (_2072 * _2150)) + SceneMaterial_1.gUvParams.data[0].x, ((_2147 * _2072) - (_2071 * _2150)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2248;
                        do
                        {
                            vec3 _2249 = inPos;
                            bool _2256 = _2133 == 3;
                            if (_2256)
                            {
                                _2249 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2262 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2267 = _2262.z;
                                _2249 = vec3(-_2262.x, -_2262.y, _2267);
                                if (abs(_2267) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4155 = _2249;
                                    _4155.z = 0.001000000047497451305389404296875;
                                    _2249 = _4155;
                                }
                                else
                                {
                                    if (_2249.z > 1.0)
                                    {
                                        vec3 _4153 = _2249;
                                        _4153.z = 1.0;
                                        _2249 = _4153;
                                    }
                                    else
                                    {
                                        if (_2249.z < (-1.0))
                                        {
                                            vec3 _4151 = _2249;
                                            _4151.z = -1.0;
                                            _2249 = _4151;
                                        }
                                    }
                                }
                                vec3 _2289 = _2249;
                                _2289.x = clamp(_2289.x, -1.0, 1.0);
                                _2249 = _2289;
                            }
                            if (_2133 == 0)
                            {
                                if (_2249.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4159 = _2249;
                                    _4159.z = 9.9999997473787516355514526367188e-06;
                                    _2249 = _4159;
                                }
                                float _2327 = abs(_2249.z);
                                _2248 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2249.x) * 0.5) / _2327) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2249.y) * 0.5) / _2327) + 0.5);
                                break;
                            }
                            bool _2344 = _2133 == 1;
                            bool _2250;
                            if (_2344)
                            {
                                _2250 = true;
                            }
                            else
                            {
                                _2250 = _2133 == 2;
                            }
                            if (_2250)
                            {
                                float _2251;
                                if (_2344)
                                {
                                    _2251 = acos(_2249.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2251 = 1.0 - (_2249.z * 0.5);
                                }
                                float _2364 = acos(_2249.x);
                                float _2252;
                                if (_2249.y < 0.0)
                                {
                                    _2252 = 6.28318500518798828125 - _2364;
                                }
                                else
                                {
                                    _2252 = _2364;
                                }
                                _2248 = vec2(_2252 * 0.15915493667125701904296875, _2251);
                                break;
                            }
                            if (_2256)
                            {
                                _2248 = vec2((_2249.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2249.z * 0.25));
                                break;
                            }
                            _2248 = _2070;
                            break;
                        } while(false);
                        _2070 = _2248;
                    }
                }
            }
            _2069 = _2070;
            break;
        }
        if (_2109)
        {
            _2070 += _2074;
        }
        if (_2100)
        {
            vec2 _2180 = _2070 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2181 = _2180.y;
            float _2184 = _2180.x;
            _2070 = vec2(((_2181 * _2071) + (_2072 * _2184)) + SceneMaterial_1.gUvParams.data[0].x, ((_2181 * _2072) - (_2071 * _2184)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2200 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2200)
        {
            vec2 _2391;
            do
            {
                vec3 _2392 = inPos;
                bool _2399 = _2133 == 3;
                if (_2399)
                {
                    _2392 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2405 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2410 = _2405.z;
                    _2392 = vec3(-_2405.x, -_2405.y, _2410);
                    if (abs(_2410) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4165 = _2392;
                        _4165.z = 9.9999997473787516355514526367188e-06;
                        _2392 = _4165;
                    }
                    else
                    {
                        if (_2392.z > 1.0)
                        {
                            vec3 _4163 = _2392;
                            _4163.z = 1.0;
                            _2392 = _4163;
                        }
                        else
                        {
                            if (_2392.z < (-1.0))
                            {
                                vec3 _4161 = _2392;
                                _4161.z = -1.0;
                                _2392 = _4161;
                            }
                        }
                    }
                    vec3 _2432 = _2392;
                    _2432.x = clamp(_2432.x, -1.0, 1.0);
                    _2392 = _2432;
                }
                if (_2133 == 0)
                {
                    if (_2392.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4169 = _2392;
                        _4169.z = 9.9999997473787516355514526367188e-06;
                        _2392 = _4169;
                    }
                    float _2470 = abs(_2392.z);
                    _2391 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2392.x) * 0.5) / _2470) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2392.y) * 0.5) / _2470) + 0.5);
                    break;
                }
                bool _2487 = _2133 == 1;
                bool _2393;
                if (_2487)
                {
                    _2393 = true;
                }
                else
                {
                    _2393 = _2133 == 2;
                }
                if (_2393)
                {
                    float _2394;
                    if (_2487)
                    {
                        _2394 = acos(_2392.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2394 = 1.0 - (_2392.z * 0.5);
                    }
                    float _2507 = acos(_2392.x);
                    float _2395;
                    if (_2392.y < 0.0)
                    {
                        _2395 = 6.28318500518798828125 - _2507;
                    }
                    else
                    {
                        _2395 = _2507;
                    }
                    _2391 = vec2(_2395 * 0.15915493667125701904296875, _2394);
                    break;
                }
                if (_2399)
                {
                    _2391 = vec2((_2392.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2392.z * 0.25));
                    break;
                }
                _2391 = _2070;
                break;
            } while(false);
            _2070 = _2391;
        }
        if (_2127)
        {
            float _2212 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2219 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2075;
            if (_2200)
            {
                _2075 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2075 = 0.00999999977648258209228515625;
            }
            vec2 _4171 = _2070;
            _4171.y = _4171.y + (((_2219 * _2072) - (_2212 * _2071)) * _2075);
            _4171.x = _4171.x + (((_2212 * _2072) + (_2219 * _2071)) * _2075);
            _2070 = _4171;
        }
        _2069 = _2070;
        break;
    } while(false);
    vec2 _2533;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2533 = _2069;
    }
    else
    {
        _2533 = vec2(0.0);
    }
    _4101 = _2533;
    vec2 _2545;
    do
    {
        vec2 _2546 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2545 = _2546;
            break;
        }
        bool _2574 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2576 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2547;
        float _2548;
        if (_2576)
        {
            float _2580 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2547 = sin(_2580);
            _2548 = cos(_2580);
        }
        else
        {
            _2547 = 0.0;
            _2548 = 1.0;
        }
        bool _2585 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2549;
        if (_2585)
        {
            if (_2574)
            {
                _2549 = _2576;
            }
            else
            {
                _2549 = false;
            }
            _2549 = !_2549;
        }
        else
        {
            _2549 = false;
        }
        vec2 _2550;
        if (_2549)
        {
            vec2 _2598 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2550 = _2598 - trunc(_2598);
        }
        else
        {
            _2550 = vec2(0.0);
        }
        bool _2603 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2603)
        {
            float _2605 = SceneFrame_1.gFrameTime.x * 4.5;
            _2547 = sin(_2605);
            _2548 = cos(_2605);
        }
        int _2609 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2574)
        {
            if (_2585)
            {
                _2546 += _2550;
            }
            else
            {
                if (_2576)
                {
                    vec2 _2622 = _2546 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2623 = _2622.y;
                    float _2626 = _2622.x;
                    _2546 = vec2(((_2623 * _2547) + (_2548 * _2626)) + SceneMaterial_1.gUvParams.data[1].x, ((_2623 * _2548) - (_2547 * _2626)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2724;
                        do
                        {
                            vec3 _2725 = inPos;
                            bool _2732 = _2609 == 3;
                            if (_2732)
                            {
                                _2725 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2738 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2743 = _2738.z;
                                _2725 = vec3(-_2738.x, -_2738.y, _2743);
                                if (abs(_2743) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4181 = _2725;
                                    _4181.z = 0.001000000047497451305389404296875;
                                    _2725 = _4181;
                                }
                                else
                                {
                                    if (_2725.z > 1.0)
                                    {
                                        vec3 _4179 = _2725;
                                        _4179.z = 1.0;
                                        _2725 = _4179;
                                    }
                                    else
                                    {
                                        if (_2725.z < (-1.0))
                                        {
                                            vec3 _4177 = _2725;
                                            _4177.z = -1.0;
                                            _2725 = _4177;
                                        }
                                    }
                                }
                                vec3 _2765 = _2725;
                                _2765.x = clamp(_2765.x, -1.0, 1.0);
                                _2725 = _2765;
                            }
                            if (_2609 == 0)
                            {
                                if (_2725.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4185 = _2725;
                                    _4185.z = 9.9999997473787516355514526367188e-06;
                                    _2725 = _4185;
                                }
                                float _2803 = abs(_2725.z);
                                _2724 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2725.x) * 0.5) / _2803) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2725.y) * 0.5) / _2803) + 0.5);
                                break;
                            }
                            bool _2820 = _2609 == 1;
                            bool _2726;
                            if (_2820)
                            {
                                _2726 = true;
                            }
                            else
                            {
                                _2726 = _2609 == 2;
                            }
                            if (_2726)
                            {
                                float _2727;
                                if (_2820)
                                {
                                    _2727 = acos(_2725.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2727 = 1.0 - (_2725.z * 0.5);
                                }
                                float _2840 = acos(_2725.x);
                                float _2728;
                                if (_2725.y < 0.0)
                                {
                                    _2728 = 6.28318500518798828125 - _2840;
                                }
                                else
                                {
                                    _2728 = _2840;
                                }
                                _2724 = vec2(_2728 * 0.15915493667125701904296875, _2727);
                                break;
                            }
                            if (_2732)
                            {
                                _2724 = vec2((_2725.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2725.z * 0.25));
                                break;
                            }
                            _2724 = _2546;
                            break;
                        } while(false);
                        _2546 = _2724;
                    }
                }
            }
            _2545 = _2546;
            break;
        }
        if (_2585)
        {
            _2546 += _2550;
        }
        if (_2576)
        {
            vec2 _2656 = _2546 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2657 = _2656.y;
            float _2660 = _2656.x;
            _2546 = vec2(((_2657 * _2547) + (_2548 * _2660)) + SceneMaterial_1.gUvParams.data[1].x, ((_2657 * _2548) - (_2547 * _2660)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2676 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2676)
        {
            vec2 _2867;
            do
            {
                vec3 _2868 = inPos;
                bool _2875 = _2609 == 3;
                if (_2875)
                {
                    _2868 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2881 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2886 = _2881.z;
                    _2868 = vec3(-_2881.x, -_2881.y, _2886);
                    if (abs(_2886) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4191 = _2868;
                        _4191.z = 9.9999997473787516355514526367188e-06;
                        _2868 = _4191;
                    }
                    else
                    {
                        if (_2868.z > 1.0)
                        {
                            vec3 _4189 = _2868;
                            _4189.z = 1.0;
                            _2868 = _4189;
                        }
                        else
                        {
                            if (_2868.z < (-1.0))
                            {
                                vec3 _4187 = _2868;
                                _4187.z = -1.0;
                                _2868 = _4187;
                            }
                        }
                    }
                    vec3 _2908 = _2868;
                    _2908.x = clamp(_2908.x, -1.0, 1.0);
                    _2868 = _2908;
                }
                if (_2609 == 0)
                {
                    if (_2868.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4195 = _2868;
                        _4195.z = 9.9999997473787516355514526367188e-06;
                        _2868 = _4195;
                    }
                    float _2946 = abs(_2868.z);
                    _2867 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2868.x) * 0.5) / _2946) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2868.y) * 0.5) / _2946) + 0.5);
                    break;
                }
                bool _2963 = _2609 == 1;
                bool _2869;
                if (_2963)
                {
                    _2869 = true;
                }
                else
                {
                    _2869 = _2609 == 2;
                }
                if (_2869)
                {
                    float _2870;
                    if (_2963)
                    {
                        _2870 = acos(_2868.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2870 = 1.0 - (_2868.z * 0.5);
                    }
                    float _2983 = acos(_2868.x);
                    float _2871;
                    if (_2868.y < 0.0)
                    {
                        _2871 = 6.28318500518798828125 - _2983;
                    }
                    else
                    {
                        _2871 = _2983;
                    }
                    _2867 = vec2(_2871 * 0.15915493667125701904296875, _2870);
                    break;
                }
                if (_2875)
                {
                    _2867 = vec2((_2868.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2868.z * 0.25));
                    break;
                }
                _2867 = _2546;
                break;
            } while(false);
            _2546 = _2867;
        }
        if (_2603)
        {
            float _2688 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2695 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2551;
            if (_2676)
            {
                _2551 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2551 = 0.00999999977648258209228515625;
            }
            vec2 _4197 = _2546;
            _4197.y = _4197.y + (((_2695 * _2548) - (_2688 * _2547)) * _2551);
            _4197.x = _4197.x + (((_2688 * _2548) + (_2695 * _2547)) * _2551);
            _2546 = _4197;
        }
        _2545 = _2546;
        break;
    } while(false);
    vec2 _3009;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _3009 = _2545;
    }
    else
    {
        _3009 = vec2(0.0);
    }
    _4102 = _3009;
    vec2 _3021;
    do
    {
        vec2 _3022 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _3021 = _3022;
            break;
        }
        bool _3050 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _3052 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _3023;
        float _3024;
        if (_3052)
        {
            float _3056 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _3023 = sin(_3056);
            _3024 = cos(_3056);
        }
        else
        {
            _3023 = 0.0;
            _3024 = 1.0;
        }
        bool _3061 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _3025;
        if (_3061)
        {
            if (_3050)
            {
                _3025 = _3052;
            }
            else
            {
                _3025 = false;
            }
            _3025 = !_3025;
        }
        else
        {
            _3025 = false;
        }
        vec2 _3026;
        if (_3025)
        {
            vec2 _3074 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _3026 = _3074 - trunc(_3074);
        }
        else
        {
            _3026 = vec2(0.0);
        }
        bool _3079 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_3079)
        {
            float _3081 = SceneFrame_1.gFrameTime.x * 4.5;
            _3023 = sin(_3081);
            _3024 = cos(_3081);
        }
        int _3085 = SceneMaterial_1.gUvMode.z >> 8;
        if (_3050)
        {
            if (_3061)
            {
                _3022 += _3026;
            }
            else
            {
                if (_3052)
                {
                    vec2 _3098 = _3022 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _3099 = _3098.y;
                    float _3102 = _3098.x;
                    _3022 = vec2(((_3099 * _3023) + (_3024 * _3102)) + SceneMaterial_1.gUvParams.data[2].x, ((_3099 * _3024) - (_3023 * _3102)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3200;
                        do
                        {
                            vec3 _3201 = inPos;
                            bool _3208 = _3085 == 3;
                            if (_3208)
                            {
                                _3201 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3214 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3219 = _3214.z;
                                _3201 = vec3(-_3214.x, -_3214.y, _3219);
                                if (abs(_3219) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4207 = _3201;
                                    _4207.z = 0.001000000047497451305389404296875;
                                    _3201 = _4207;
                                }
                                else
                                {
                                    if (_3201.z > 1.0)
                                    {
                                        vec3 _4205 = _3201;
                                        _4205.z = 1.0;
                                        _3201 = _4205;
                                    }
                                    else
                                    {
                                        if (_3201.z < (-1.0))
                                        {
                                            vec3 _4203 = _3201;
                                            _4203.z = -1.0;
                                            _3201 = _4203;
                                        }
                                    }
                                }
                                vec3 _3241 = _3201;
                                _3241.x = clamp(_3241.x, -1.0, 1.0);
                                _3201 = _3241;
                            }
                            if (_3085 == 0)
                            {
                                if (_3201.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4211 = _3201;
                                    _4211.z = 9.9999997473787516355514526367188e-06;
                                    _3201 = _4211;
                                }
                                float _3279 = abs(_3201.z);
                                _3200 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3201.x) * 0.5) / _3279) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3201.y) * 0.5) / _3279) + 0.5);
                                break;
                            }
                            bool _3296 = _3085 == 1;
                            bool _3202;
                            if (_3296)
                            {
                                _3202 = true;
                            }
                            else
                            {
                                _3202 = _3085 == 2;
                            }
                            if (_3202)
                            {
                                float _3203;
                                if (_3296)
                                {
                                    _3203 = acos(_3201.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3203 = 1.0 - (_3201.z * 0.5);
                                }
                                float _3316 = acos(_3201.x);
                                float _3204;
                                if (_3201.y < 0.0)
                                {
                                    _3204 = 6.28318500518798828125 - _3316;
                                }
                                else
                                {
                                    _3204 = _3316;
                                }
                                _3200 = vec2(_3204 * 0.15915493667125701904296875, _3203);
                                break;
                            }
                            if (_3208)
                            {
                                _3200 = vec2((_3201.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3201.z * 0.25));
                                break;
                            }
                            _3200 = _3022;
                            break;
                        } while(false);
                        _3022 = _3200;
                    }
                }
            }
            _3021 = _3022;
            break;
        }
        if (_3061)
        {
            _3022 += _3026;
        }
        if (_3052)
        {
            vec2 _3132 = _3022 - SceneMaterial_1.gUvParams.data[2].xy;
            float _3133 = _3132.y;
            float _3136 = _3132.x;
            _3022 = vec2(((_3133 * _3023) + (_3024 * _3136)) + SceneMaterial_1.gUvParams.data[2].x, ((_3133 * _3024) - (_3023 * _3136)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _3152 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_3152)
        {
            vec2 _3343;
            do
            {
                vec3 _3344 = inPos;
                bool _3351 = _3085 == 3;
                if (_3351)
                {
                    _3344 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3357 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3362 = _3357.z;
                    _3344 = vec3(-_3357.x, -_3357.y, _3362);
                    if (abs(_3362) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4217 = _3344;
                        _4217.z = 9.9999997473787516355514526367188e-06;
                        _3344 = _4217;
                    }
                    else
                    {
                        if (_3344.z > 1.0)
                        {
                            vec3 _4215 = _3344;
                            _4215.z = 1.0;
                            _3344 = _4215;
                        }
                        else
                        {
                            if (_3344.z < (-1.0))
                            {
                                vec3 _4213 = _3344;
                                _4213.z = -1.0;
                                _3344 = _4213;
                            }
                        }
                    }
                    vec3 _3384 = _3344;
                    _3384.x = clamp(_3384.x, -1.0, 1.0);
                    _3344 = _3384;
                }
                if (_3085 == 0)
                {
                    if (_3344.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4221 = _3344;
                        _4221.z = 9.9999997473787516355514526367188e-06;
                        _3344 = _4221;
                    }
                    float _3422 = abs(_3344.z);
                    _3343 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3344.x) * 0.5) / _3422) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3344.y) * 0.5) / _3422) + 0.5);
                    break;
                }
                bool _3439 = _3085 == 1;
                bool _3345;
                if (_3439)
                {
                    _3345 = true;
                }
                else
                {
                    _3345 = _3085 == 2;
                }
                if (_3345)
                {
                    float _3346;
                    if (_3439)
                    {
                        _3346 = acos(_3344.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3346 = 1.0 - (_3344.z * 0.5);
                    }
                    float _3459 = acos(_3344.x);
                    float _3347;
                    if (_3344.y < 0.0)
                    {
                        _3347 = 6.28318500518798828125 - _3459;
                    }
                    else
                    {
                        _3347 = _3459;
                    }
                    _3343 = vec2(_3347 * 0.15915493667125701904296875, _3346);
                    break;
                }
                if (_3351)
                {
                    _3343 = vec2((_3344.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3344.z * 0.25));
                    break;
                }
                _3343 = _3022;
                break;
            } while(false);
            _3022 = _3343;
        }
        if (_3079)
        {
            float _3164 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3171 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3027;
            if (_3152)
            {
                _3027 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3027 = 0.00999999977648258209228515625;
            }
            vec2 _4223 = _3022;
            _4223.y = _4223.y + (((_3171 * _3024) - (_3164 * _3023)) * _3027);
            _4223.x = _4223.x + (((_3164 * _3024) + (_3171 * _3023)) * _3027);
            _3022 = _4223;
        }
        _3021 = _3022;
        break;
    } while(false);
    vec2 _3485;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3485 = _3021;
    }
    else
    {
        _3485 = vec2(0.0);
    }
    _4103 = _3485;
    vec2 _3497;
    do
    {
        vec2 _3498 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3497 = _3498;
            break;
        }
        bool _3526 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3528 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3499;
        float _3500;
        if (_3528)
        {
            float _3532 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3499 = sin(_3532);
            _3500 = cos(_3532);
        }
        else
        {
            _3499 = 0.0;
            _3500 = 1.0;
        }
        bool _3537 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3501;
        if (_3537)
        {
            if (_3526)
            {
                _3501 = _3528;
            }
            else
            {
                _3501 = false;
            }
            _3501 = !_3501;
        }
        else
        {
            _3501 = false;
        }
        vec2 _3502;
        if (_3501)
        {
            vec2 _3550 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3502 = _3550 - trunc(_3550);
        }
        else
        {
            _3502 = vec2(0.0);
        }
        bool _3555 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3555)
        {
            float _3557 = SceneFrame_1.gFrameTime.x * 4.5;
            _3499 = sin(_3557);
            _3500 = cos(_3557);
        }
        int _3561 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3526)
        {
            if (_3537)
            {
                _3498 += _3502;
            }
            else
            {
                if (_3528)
                {
                    vec2 _3574 = _3498 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3575 = _3574.y;
                    float _3578 = _3574.x;
                    _3498 = vec2(((_3575 * _3499) + (_3500 * _3578)) + SceneMaterial_1.gUvParams.data[3].x, ((_3575 * _3500) - (_3499 * _3578)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3676;
                        do
                        {
                            vec3 _3677 = inPos;
                            bool _3684 = _3561 == 3;
                            if (_3684)
                            {
                                _3677 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3690 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3695 = _3690.z;
                                _3677 = vec3(-_3690.x, -_3690.y, _3695);
                                if (abs(_3695) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4233 = _3677;
                                    _4233.z = 0.001000000047497451305389404296875;
                                    _3677 = _4233;
                                }
                                else
                                {
                                    if (_3677.z > 1.0)
                                    {
                                        vec3 _4231 = _3677;
                                        _4231.z = 1.0;
                                        _3677 = _4231;
                                    }
                                    else
                                    {
                                        if (_3677.z < (-1.0))
                                        {
                                            vec3 _4229 = _3677;
                                            _4229.z = -1.0;
                                            _3677 = _4229;
                                        }
                                    }
                                }
                                vec3 _3717 = _3677;
                                _3717.x = clamp(_3717.x, -1.0, 1.0);
                                _3677 = _3717;
                            }
                            if (_3561 == 0)
                            {
                                if (_3677.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4237 = _3677;
                                    _4237.z = 9.9999997473787516355514526367188e-06;
                                    _3677 = _4237;
                                }
                                float _3755 = abs(_3677.z);
                                _3676 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3677.x) * 0.5) / _3755) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3677.y) * 0.5) / _3755) + 0.5);
                                break;
                            }
                            bool _3772 = _3561 == 1;
                            bool _3678;
                            if (_3772)
                            {
                                _3678 = true;
                            }
                            else
                            {
                                _3678 = _3561 == 2;
                            }
                            if (_3678)
                            {
                                float _3679;
                                if (_3772)
                                {
                                    _3679 = acos(_3677.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3679 = 1.0 - (_3677.z * 0.5);
                                }
                                float _3792 = acos(_3677.x);
                                float _3680;
                                if (_3677.y < 0.0)
                                {
                                    _3680 = 6.28318500518798828125 - _3792;
                                }
                                else
                                {
                                    _3680 = _3792;
                                }
                                _3676 = vec2(_3680 * 0.15915493667125701904296875, _3679);
                                break;
                            }
                            if (_3684)
                            {
                                _3676 = vec2((_3677.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3677.z * 0.25));
                                break;
                            }
                            _3676 = _3498;
                            break;
                        } while(false);
                        _3498 = _3676;
                    }
                }
            }
            _3497 = _3498;
            break;
        }
        if (_3537)
        {
            _3498 += _3502;
        }
        if (_3528)
        {
            vec2 _3608 = _3498 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3609 = _3608.y;
            float _3612 = _3608.x;
            _3498 = vec2(((_3609 * _3499) + (_3500 * _3612)) + SceneMaterial_1.gUvParams.data[3].x, ((_3609 * _3500) - (_3499 * _3612)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3628 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3628)
        {
            vec2 _3819;
            do
            {
                vec3 _3820 = inPos;
                bool _3827 = _3561 == 3;
                if (_3827)
                {
                    _3820 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3833 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3838 = _3833.z;
                    _3820 = vec3(-_3833.x, -_3833.y, _3838);
                    if (abs(_3838) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4243 = _3820;
                        _4243.z = 9.9999997473787516355514526367188e-06;
                        _3820 = _4243;
                    }
                    else
                    {
                        if (_3820.z > 1.0)
                        {
                            vec3 _4241 = _3820;
                            _4241.z = 1.0;
                            _3820 = _4241;
                        }
                        else
                        {
                            if (_3820.z < (-1.0))
                            {
                                vec3 _4239 = _3820;
                                _4239.z = -1.0;
                                _3820 = _4239;
                            }
                        }
                    }
                    vec3 _3860 = _3820;
                    _3860.x = clamp(_3860.x, -1.0, 1.0);
                    _3820 = _3860;
                }
                if (_3561 == 0)
                {
                    if (_3820.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4247 = _3820;
                        _4247.z = 9.9999997473787516355514526367188e-06;
                        _3820 = _4247;
                    }
                    float _3898 = abs(_3820.z);
                    _3819 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3820.x) * 0.5) / _3898) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3820.y) * 0.5) / _3898) + 0.5);
                    break;
                }
                bool _3915 = _3561 == 1;
                bool _3821;
                if (_3915)
                {
                    _3821 = true;
                }
                else
                {
                    _3821 = _3561 == 2;
                }
                if (_3821)
                {
                    float _3822;
                    if (_3915)
                    {
                        _3822 = acos(_3820.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3822 = 1.0 - (_3820.z * 0.5);
                    }
                    float _3935 = acos(_3820.x);
                    float _3823;
                    if (_3820.y < 0.0)
                    {
                        _3823 = 6.28318500518798828125 - _3935;
                    }
                    else
                    {
                        _3823 = _3935;
                    }
                    _3819 = vec2(_3823 * 0.15915493667125701904296875, _3822);
                    break;
                }
                if (_3827)
                {
                    _3819 = vec2((_3820.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3820.z * 0.25));
                    break;
                }
                _3819 = _3498;
                break;
            } while(false);
            _3498 = _3819;
        }
        if (_3555)
        {
            float _3640 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3647 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3503;
            if (_3628)
            {
                _3503 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3503 = 0.00999999977648258209228515625;
            }
            vec2 _4249 = _3498;
            _4249.y = _4249.y + (((_3647 * _3500) - (_3640 * _3499)) * _3503);
            _4249.x = _4249.x + (((_3640 * _3500) + (_3647 * _3499)) * _3503);
            _3498 = _4249;
        }
        _3497 = _3498;
        break;
    } while(false);
    vec2 _3961;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3961 = _3497;
    }
    else
    {
        _3961 = vec2(0.0);
    }
    gl_Position = _4098;
    vDiffuse = _4099;
    vSpecular = _4100;
    vUv0 = _4101;
    vUv1 = _4102;
    vUv2 = _4103;
    vUv3 = _3961;
    vFog = _4105;
    vMotionCur = _4106;
    vMotionPrev = _4107;
    gl_PointSize = 1.0;
}

