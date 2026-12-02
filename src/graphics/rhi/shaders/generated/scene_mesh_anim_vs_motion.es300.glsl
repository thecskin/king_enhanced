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
    vec4 gDialTint;
    vec4 gDialParams;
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
    vec4 _3992;
    vec4 _3993;
    vec4 _3994;
    vec2 _3995;
    vec2 _3996;
    vec2 _3997;
    float _3999;
    vec4 _4000;
    vec4 _4001;
    do
    {
        vec2 _4036 = vec2(0.0);
        vec2 _4037 = vec2(0.0);
        vec2 _4038 = vec2(0.0);
        float _4040 = 1.0;
        vec4 _1336 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1340 = _1336 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _4033 = vec4(_1340.x, _1340.y * rhi.flipY, (2.0 * _1340.z) - _1340.w, _1340.w);
        vec4 _4041 = vec4(_1340.xy - (SceneView_1.gViewMotion.xy * _1340.w), _1340.zw);
        vec4 _4042 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _4040 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1336.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _4034;
        vec4 _4035;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _4034 = vec4(1.0);
            _4035 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1374 = _4034;
                vec3 _1379 = _1374.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _4128 = _1374;
                _4128.x = _1379.x;
                _4128.y = _1379.y;
                _4128.z = _1379.z;
                _4034 = _4128;
            }
            _3992 = _4033;
            _3993 = _4034;
            _3994 = _4035;
            _3995 = _4036;
            _3996 = _4037;
            _3997 = _4038;
            _3999 = _4040;
            _4000 = _4041;
            _4001 = _4042;
            break;
        }
        vec3 _1310;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1310 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1310 = vec3(0.0);
        }
        vec4 _1926;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1926 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1926 = vec4(0.0);
                break;
            }
            _1926 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1939;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1939 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1939 = vec4(0.0);
                break;
            }
            _1939 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1952;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1952 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1952 = vec4(0.0);
                break;
            }
            _1952 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1965;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1965 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1965 = vec4(0.0);
                break;
            }
            _1965 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1314 = 0;
        vec3 _1311 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1312 = vec3(0.0);
        vec3 _1313 = vec3(0.0);
        vec3 _1442 = _1336.xyz;
        vec3 _1315;
        float _1316;
        bool _1317;
        vec3 _1318;
        float _1319;
        for (;;)
        {
            if (!(_1314 < 8))
            {
                break;
            }
            if (_1314 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1458 = _1314;
            int _1464 = int(SceneEnvironment_1.gLights.data[_1458].attenuation.w);
            bool _1467 = SceneEnvironment_1.gLights.data[_1458].spot.z != 0.0;
            if (_1467)
            {
                _1315 = SceneEnvironment_1.gLights.data[_1458].direction.xyz;
            }
            else
            {
                _1315 = (vec4(SceneEnvironment_1.gLights.data[_1458].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1464 == 3)
            {
                _1318 = -normalize(_1315);
                _1319 = 1.0;
            }
            else
            {
                if (_1467)
                {
                    _1318 = SceneEnvironment_1.gLights.data[_1458].position.xyz;
                }
                else
                {
                    _1318 = (vec4(SceneEnvironment_1.gLights.data[_1458].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1495 = _1318 - _1442;
                float _1497 = max(length(_1495), 9.9999999747524270787835121154785e-07);
                vec3 _1499 = _1495 / vec3(_1497);
                if (_1497 > SceneEnvironment_1.gLights.data[_1458].position.w)
                {
                    _1316 = 0.0;
                }
                else
                {
                    _1316 = 1.0 / max((SceneEnvironment_1.gLights.data[_1458].attenuation.x + (SceneEnvironment_1.gLights.data[_1458].attenuation.y * _1497)) + ((SceneEnvironment_1.gLights.data[_1458].attenuation.z * _1497) * _1497), 9.9999999747524270787835121154785e-07);
                }
                if (_1464 == 2)
                {
                    float _1523 = dot(-_1499, normalize(_1315));
                    if (_1523 <= SceneEnvironment_1.gLights.data[_1458].spot.y)
                    {
                        _1319 = 0.0;
                    }
                    else
                    {
                        if (_1523 < SceneEnvironment_1.gLights.data[_1458].spot.x)
                        {
                            _1319 = _1316 * pow(max((_1523 - SceneEnvironment_1.gLights.data[_1458].spot.y) / max(SceneEnvironment_1.gLights.data[_1458].spot.x - SceneEnvironment_1.gLights.data[_1458].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1458].direction.w);
                        }
                        else
                        {
                            _1319 = _1316;
                        }
                    }
                }
                else
                {
                    _1319 = _1316;
                }
                _1318 = _1499;
            }
            float _1554 = max(dot(_1310, _1318), 0.0);
            if (_54)
            {
                _1317 = _1554 > 0.0;
            }
            else
            {
                _1317 = false;
            }
            if (_1317)
            {
                _1313 += ((SceneEnvironment_1.gLights.data[_1458].specular.xyz * pow(max(dot(_1310, normalize(_1318 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1319);
            }
            _1314++;
            _1311 += (SceneEnvironment_1.gLights.data[_1458].ambient.xyz * _1319);
            _1312 += ((SceneEnvironment_1.gLights.data[_1458].diffuse.xyz * _1554) * _1319);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1317 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1317 = false;
        }
        if (_1317)
        {
            vec3 _2049 = clamp((_1952.xyz + (_1939.xyz * _1311)) + (_1926.xyz * _1312), vec3(0.0), vec3(1.0));
            vec4 _4139 = _4034;
            _4139.x = _2049.x;
            _4139.y = _2049.y;
            _4139.z = _2049.z;
            _4034 = _4139;
        }
        else
        {
            vec3 _1624 = min(clamp(((_1952.xyz + (_1939.xyz * _1311)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1926.xyz * _1312), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _4133 = _4034;
            _4133.x = _1624.x;
            _4133.y = _1624.y;
            _4133.z = _1624.z;
            _4034 = _4133;
        }
        vec4 _4145 = _4034;
        _4145.w = _1926.w;
        _4034 = _4145;
        if (fade >= 0)
        {
            _1317 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1317 = false;
        }
        if (_1317)
        {
            float _1657 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1657 > 0.9900000095367431640625)
            {
                _1316 = 1.0;
            }
            else
            {
                _1316 = _1657;
            }
            vec4 _4147 = _4034;
            _4147.w = _1316;
            _4034 = _4147;
        }
        vec3 _2052 = clamp(_1965.xyz * _1313, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _1317 = true;
        }
        else
        {
            _1317 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_1317)
        {
            _1315 = min(_2052, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _4034.xyz, vec3(0.0)));
        }
        else
        {
            _1315 = _2052;
        }
        vec4 _1690 = vec4(_1315, 0.0);
        _4035 = _1690;
        _3992 = _4033;
        _3993 = _4034;
        _3994 = _1690;
        _3995 = _4036;
        _3996 = _4037;
        _3997 = _4038;
        _3999 = _4040;
        _4000 = _4041;
        _4001 = _4042;
        break;
    } while(false);
    vec4 _4096 = _3992;
    vec4 _4097 = _3993;
    vec4 _4098 = _3994;
    vec2 _4099 = _3995;
    vec2 _4100 = _3996;
    vec2 _4101 = _3997;
    float _4103 = _3999;
    vec4 _4104 = _4000;
    vec4 _4105 = _4001;
    vec2 _2067;
    do
    {
        vec2 _2068 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _2067 = _2068;
            break;
        }
        bool _2096 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _2098 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _2069;
        float _2070;
        if (_2098)
        {
            float _2102 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _2069 = sin(_2102);
            _2070 = cos(_2102);
        }
        else
        {
            _2069 = 0.0;
            _2070 = 1.0;
        }
        bool _2107 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _2071;
        if (_2107)
        {
            if (_2096)
            {
                _2071 = _2098;
            }
            else
            {
                _2071 = false;
            }
            _2071 = !_2071;
        }
        else
        {
            _2071 = false;
        }
        vec2 _2072;
        if (_2071)
        {
            vec2 _2120 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _2072 = _2120 - trunc(_2120);
        }
        else
        {
            _2072 = vec2(0.0);
        }
        bool _2125 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_2125)
        {
            float _2127 = SceneFrame_1.gFrameTime.x * 4.5;
            _2069 = sin(_2127);
            _2070 = cos(_2127);
        }
        int _2131 = SceneMaterial_1.gUvMode.x >> 8;
        if (_2096)
        {
            if (_2107)
            {
                _2068 += _2072;
            }
            else
            {
                if (_2098)
                {
                    vec2 _2144 = _2068 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _2145 = _2144.y;
                    float _2148 = _2144.x;
                    _2068 = vec2(((_2145 * _2069) + (_2070 * _2148)) + SceneMaterial_1.gUvParams.data[0].x, ((_2145 * _2070) - (_2069 * _2148)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2246;
                        do
                        {
                            vec3 _2247 = inPos;
                            bool _2254 = _2131 == 3;
                            if (_2254)
                            {
                                _2247 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2260 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2265 = _2260.z;
                                _2247 = vec3(-_2260.x, -_2260.y, _2265);
                                if (abs(_2265) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4153 = _2247;
                                    _4153.z = 0.001000000047497451305389404296875;
                                    _2247 = _4153;
                                }
                                else
                                {
                                    if (_2247.z > 1.0)
                                    {
                                        vec3 _4151 = _2247;
                                        _4151.z = 1.0;
                                        _2247 = _4151;
                                    }
                                    else
                                    {
                                        if (_2247.z < (-1.0))
                                        {
                                            vec3 _4149 = _2247;
                                            _4149.z = -1.0;
                                            _2247 = _4149;
                                        }
                                    }
                                }
                                vec3 _2287 = _2247;
                                _2287.x = clamp(_2287.x, -1.0, 1.0);
                                _2247 = _2287;
                            }
                            if (_2131 == 0)
                            {
                                if (_2247.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4157 = _2247;
                                    _4157.z = 9.9999997473787516355514526367188e-06;
                                    _2247 = _4157;
                                }
                                float _2325 = abs(_2247.z);
                                _2246 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2247.x) * 0.5) / _2325) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2247.y) * 0.5) / _2325) + 0.5);
                                break;
                            }
                            bool _2342 = _2131 == 1;
                            bool _2248;
                            if (_2342)
                            {
                                _2248 = true;
                            }
                            else
                            {
                                _2248 = _2131 == 2;
                            }
                            if (_2248)
                            {
                                float _2249;
                                if (_2342)
                                {
                                    _2249 = acos(_2247.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2249 = 1.0 - (_2247.z * 0.5);
                                }
                                float _2362 = acos(_2247.x);
                                float _2250;
                                if (_2247.y < 0.0)
                                {
                                    _2250 = 6.28318500518798828125 - _2362;
                                }
                                else
                                {
                                    _2250 = _2362;
                                }
                                _2246 = vec2(_2250 * 0.15915493667125701904296875, _2249);
                                break;
                            }
                            if (_2254)
                            {
                                _2246 = vec2((_2247.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2247.z * 0.25));
                                break;
                            }
                            _2246 = _2068;
                            break;
                        } while(false);
                        _2068 = _2246;
                    }
                }
            }
            _2067 = _2068;
            break;
        }
        if (_2107)
        {
            _2068 += _2072;
        }
        if (_2098)
        {
            vec2 _2178 = _2068 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2179 = _2178.y;
            float _2182 = _2178.x;
            _2068 = vec2(((_2179 * _2069) + (_2070 * _2182)) + SceneMaterial_1.gUvParams.data[0].x, ((_2179 * _2070) - (_2069 * _2182)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2198 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2198)
        {
            vec2 _2389;
            do
            {
                vec3 _2390 = inPos;
                bool _2397 = _2131 == 3;
                if (_2397)
                {
                    _2390 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2403 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2408 = _2403.z;
                    _2390 = vec3(-_2403.x, -_2403.y, _2408);
                    if (abs(_2408) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4163 = _2390;
                        _4163.z = 9.9999997473787516355514526367188e-06;
                        _2390 = _4163;
                    }
                    else
                    {
                        if (_2390.z > 1.0)
                        {
                            vec3 _4161 = _2390;
                            _4161.z = 1.0;
                            _2390 = _4161;
                        }
                        else
                        {
                            if (_2390.z < (-1.0))
                            {
                                vec3 _4159 = _2390;
                                _4159.z = -1.0;
                                _2390 = _4159;
                            }
                        }
                    }
                    vec3 _2430 = _2390;
                    _2430.x = clamp(_2430.x, -1.0, 1.0);
                    _2390 = _2430;
                }
                if (_2131 == 0)
                {
                    if (_2390.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4167 = _2390;
                        _4167.z = 9.9999997473787516355514526367188e-06;
                        _2390 = _4167;
                    }
                    float _2468 = abs(_2390.z);
                    _2389 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2390.x) * 0.5) / _2468) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2390.y) * 0.5) / _2468) + 0.5);
                    break;
                }
                bool _2485 = _2131 == 1;
                bool _2391;
                if (_2485)
                {
                    _2391 = true;
                }
                else
                {
                    _2391 = _2131 == 2;
                }
                if (_2391)
                {
                    float _2392;
                    if (_2485)
                    {
                        _2392 = acos(_2390.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2392 = 1.0 - (_2390.z * 0.5);
                    }
                    float _2505 = acos(_2390.x);
                    float _2393;
                    if (_2390.y < 0.0)
                    {
                        _2393 = 6.28318500518798828125 - _2505;
                    }
                    else
                    {
                        _2393 = _2505;
                    }
                    _2389 = vec2(_2393 * 0.15915493667125701904296875, _2392);
                    break;
                }
                if (_2397)
                {
                    _2389 = vec2((_2390.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2390.z * 0.25));
                    break;
                }
                _2389 = _2068;
                break;
            } while(false);
            _2068 = _2389;
        }
        if (_2125)
        {
            float _2210 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2217 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2073;
            if (_2198)
            {
                _2073 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2073 = 0.00999999977648258209228515625;
            }
            vec2 _4169 = _2068;
            _4169.y = _4169.y + (((_2217 * _2070) - (_2210 * _2069)) * _2073);
            _4169.x = _4169.x + (((_2210 * _2070) + (_2217 * _2069)) * _2073);
            _2068 = _4169;
        }
        _2067 = _2068;
        break;
    } while(false);
    vec2 _2531;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2531 = _2067;
    }
    else
    {
        _2531 = vec2(0.0);
    }
    _4099 = _2531;
    vec2 _2543;
    do
    {
        vec2 _2544 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2543 = _2544;
            break;
        }
        bool _2572 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2574 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2545;
        float _2546;
        if (_2574)
        {
            float _2578 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2545 = sin(_2578);
            _2546 = cos(_2578);
        }
        else
        {
            _2545 = 0.0;
            _2546 = 1.0;
        }
        bool _2583 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2547;
        if (_2583)
        {
            if (_2572)
            {
                _2547 = _2574;
            }
            else
            {
                _2547 = false;
            }
            _2547 = !_2547;
        }
        else
        {
            _2547 = false;
        }
        vec2 _2548;
        if (_2547)
        {
            vec2 _2596 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2548 = _2596 - trunc(_2596);
        }
        else
        {
            _2548 = vec2(0.0);
        }
        bool _2601 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2601)
        {
            float _2603 = SceneFrame_1.gFrameTime.x * 4.5;
            _2545 = sin(_2603);
            _2546 = cos(_2603);
        }
        int _2607 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2572)
        {
            if (_2583)
            {
                _2544 += _2548;
            }
            else
            {
                if (_2574)
                {
                    vec2 _2620 = _2544 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2621 = _2620.y;
                    float _2624 = _2620.x;
                    _2544 = vec2(((_2621 * _2545) + (_2546 * _2624)) + SceneMaterial_1.gUvParams.data[1].x, ((_2621 * _2546) - (_2545 * _2624)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2722;
                        do
                        {
                            vec3 _2723 = inPos;
                            bool _2730 = _2607 == 3;
                            if (_2730)
                            {
                                _2723 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2736 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2741 = _2736.z;
                                _2723 = vec3(-_2736.x, -_2736.y, _2741);
                                if (abs(_2741) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4179 = _2723;
                                    _4179.z = 0.001000000047497451305389404296875;
                                    _2723 = _4179;
                                }
                                else
                                {
                                    if (_2723.z > 1.0)
                                    {
                                        vec3 _4177 = _2723;
                                        _4177.z = 1.0;
                                        _2723 = _4177;
                                    }
                                    else
                                    {
                                        if (_2723.z < (-1.0))
                                        {
                                            vec3 _4175 = _2723;
                                            _4175.z = -1.0;
                                            _2723 = _4175;
                                        }
                                    }
                                }
                                vec3 _2763 = _2723;
                                _2763.x = clamp(_2763.x, -1.0, 1.0);
                                _2723 = _2763;
                            }
                            if (_2607 == 0)
                            {
                                if (_2723.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4183 = _2723;
                                    _4183.z = 9.9999997473787516355514526367188e-06;
                                    _2723 = _4183;
                                }
                                float _2801 = abs(_2723.z);
                                _2722 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2723.x) * 0.5) / _2801) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2723.y) * 0.5) / _2801) + 0.5);
                                break;
                            }
                            bool _2818 = _2607 == 1;
                            bool _2724;
                            if (_2818)
                            {
                                _2724 = true;
                            }
                            else
                            {
                                _2724 = _2607 == 2;
                            }
                            if (_2724)
                            {
                                float _2725;
                                if (_2818)
                                {
                                    _2725 = acos(_2723.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2725 = 1.0 - (_2723.z * 0.5);
                                }
                                float _2838 = acos(_2723.x);
                                float _2726;
                                if (_2723.y < 0.0)
                                {
                                    _2726 = 6.28318500518798828125 - _2838;
                                }
                                else
                                {
                                    _2726 = _2838;
                                }
                                _2722 = vec2(_2726 * 0.15915493667125701904296875, _2725);
                                break;
                            }
                            if (_2730)
                            {
                                _2722 = vec2((_2723.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2723.z * 0.25));
                                break;
                            }
                            _2722 = _2544;
                            break;
                        } while(false);
                        _2544 = _2722;
                    }
                }
            }
            _2543 = _2544;
            break;
        }
        if (_2583)
        {
            _2544 += _2548;
        }
        if (_2574)
        {
            vec2 _2654 = _2544 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2655 = _2654.y;
            float _2658 = _2654.x;
            _2544 = vec2(((_2655 * _2545) + (_2546 * _2658)) + SceneMaterial_1.gUvParams.data[1].x, ((_2655 * _2546) - (_2545 * _2658)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2674 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2674)
        {
            vec2 _2865;
            do
            {
                vec3 _2866 = inPos;
                bool _2873 = _2607 == 3;
                if (_2873)
                {
                    _2866 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2879 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2884 = _2879.z;
                    _2866 = vec3(-_2879.x, -_2879.y, _2884);
                    if (abs(_2884) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4189 = _2866;
                        _4189.z = 9.9999997473787516355514526367188e-06;
                        _2866 = _4189;
                    }
                    else
                    {
                        if (_2866.z > 1.0)
                        {
                            vec3 _4187 = _2866;
                            _4187.z = 1.0;
                            _2866 = _4187;
                        }
                        else
                        {
                            if (_2866.z < (-1.0))
                            {
                                vec3 _4185 = _2866;
                                _4185.z = -1.0;
                                _2866 = _4185;
                            }
                        }
                    }
                    vec3 _2906 = _2866;
                    _2906.x = clamp(_2906.x, -1.0, 1.0);
                    _2866 = _2906;
                }
                if (_2607 == 0)
                {
                    if (_2866.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4193 = _2866;
                        _4193.z = 9.9999997473787516355514526367188e-06;
                        _2866 = _4193;
                    }
                    float _2944 = abs(_2866.z);
                    _2865 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2866.x) * 0.5) / _2944) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2866.y) * 0.5) / _2944) + 0.5);
                    break;
                }
                bool _2961 = _2607 == 1;
                bool _2867;
                if (_2961)
                {
                    _2867 = true;
                }
                else
                {
                    _2867 = _2607 == 2;
                }
                if (_2867)
                {
                    float _2868;
                    if (_2961)
                    {
                        _2868 = acos(_2866.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2868 = 1.0 - (_2866.z * 0.5);
                    }
                    float _2981 = acos(_2866.x);
                    float _2869;
                    if (_2866.y < 0.0)
                    {
                        _2869 = 6.28318500518798828125 - _2981;
                    }
                    else
                    {
                        _2869 = _2981;
                    }
                    _2865 = vec2(_2869 * 0.15915493667125701904296875, _2868);
                    break;
                }
                if (_2873)
                {
                    _2865 = vec2((_2866.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2866.z * 0.25));
                    break;
                }
                _2865 = _2544;
                break;
            } while(false);
            _2544 = _2865;
        }
        if (_2601)
        {
            float _2686 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2693 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2549;
            if (_2674)
            {
                _2549 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2549 = 0.00999999977648258209228515625;
            }
            vec2 _4195 = _2544;
            _4195.y = _4195.y + (((_2693 * _2546) - (_2686 * _2545)) * _2549);
            _4195.x = _4195.x + (((_2686 * _2546) + (_2693 * _2545)) * _2549);
            _2544 = _4195;
        }
        _2543 = _2544;
        break;
    } while(false);
    vec2 _3007;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _3007 = _2543;
    }
    else
    {
        _3007 = vec2(0.0);
    }
    _4100 = _3007;
    vec2 _3019;
    do
    {
        vec2 _3020 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _3019 = _3020;
            break;
        }
        bool _3048 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _3050 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _3021;
        float _3022;
        if (_3050)
        {
            float _3054 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _3021 = sin(_3054);
            _3022 = cos(_3054);
        }
        else
        {
            _3021 = 0.0;
            _3022 = 1.0;
        }
        bool _3059 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _3023;
        if (_3059)
        {
            if (_3048)
            {
                _3023 = _3050;
            }
            else
            {
                _3023 = false;
            }
            _3023 = !_3023;
        }
        else
        {
            _3023 = false;
        }
        vec2 _3024;
        if (_3023)
        {
            vec2 _3072 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _3024 = _3072 - trunc(_3072);
        }
        else
        {
            _3024 = vec2(0.0);
        }
        bool _3077 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_3077)
        {
            float _3079 = SceneFrame_1.gFrameTime.x * 4.5;
            _3021 = sin(_3079);
            _3022 = cos(_3079);
        }
        int _3083 = SceneMaterial_1.gUvMode.z >> 8;
        if (_3048)
        {
            if (_3059)
            {
                _3020 += _3024;
            }
            else
            {
                if (_3050)
                {
                    vec2 _3096 = _3020 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _3097 = _3096.y;
                    float _3100 = _3096.x;
                    _3020 = vec2(((_3097 * _3021) + (_3022 * _3100)) + SceneMaterial_1.gUvParams.data[2].x, ((_3097 * _3022) - (_3021 * _3100)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3198;
                        do
                        {
                            vec3 _3199 = inPos;
                            bool _3206 = _3083 == 3;
                            if (_3206)
                            {
                                _3199 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3212 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3217 = _3212.z;
                                _3199 = vec3(-_3212.x, -_3212.y, _3217);
                                if (abs(_3217) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4205 = _3199;
                                    _4205.z = 0.001000000047497451305389404296875;
                                    _3199 = _4205;
                                }
                                else
                                {
                                    if (_3199.z > 1.0)
                                    {
                                        vec3 _4203 = _3199;
                                        _4203.z = 1.0;
                                        _3199 = _4203;
                                    }
                                    else
                                    {
                                        if (_3199.z < (-1.0))
                                        {
                                            vec3 _4201 = _3199;
                                            _4201.z = -1.0;
                                            _3199 = _4201;
                                        }
                                    }
                                }
                                vec3 _3239 = _3199;
                                _3239.x = clamp(_3239.x, -1.0, 1.0);
                                _3199 = _3239;
                            }
                            if (_3083 == 0)
                            {
                                if (_3199.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4209 = _3199;
                                    _4209.z = 9.9999997473787516355514526367188e-06;
                                    _3199 = _4209;
                                }
                                float _3277 = abs(_3199.z);
                                _3198 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3199.x) * 0.5) / _3277) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3199.y) * 0.5) / _3277) + 0.5);
                                break;
                            }
                            bool _3294 = _3083 == 1;
                            bool _3200;
                            if (_3294)
                            {
                                _3200 = true;
                            }
                            else
                            {
                                _3200 = _3083 == 2;
                            }
                            if (_3200)
                            {
                                float _3201;
                                if (_3294)
                                {
                                    _3201 = acos(_3199.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3201 = 1.0 - (_3199.z * 0.5);
                                }
                                float _3314 = acos(_3199.x);
                                float _3202;
                                if (_3199.y < 0.0)
                                {
                                    _3202 = 6.28318500518798828125 - _3314;
                                }
                                else
                                {
                                    _3202 = _3314;
                                }
                                _3198 = vec2(_3202 * 0.15915493667125701904296875, _3201);
                                break;
                            }
                            if (_3206)
                            {
                                _3198 = vec2((_3199.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3199.z * 0.25));
                                break;
                            }
                            _3198 = _3020;
                            break;
                        } while(false);
                        _3020 = _3198;
                    }
                }
            }
            _3019 = _3020;
            break;
        }
        if (_3059)
        {
            _3020 += _3024;
        }
        if (_3050)
        {
            vec2 _3130 = _3020 - SceneMaterial_1.gUvParams.data[2].xy;
            float _3131 = _3130.y;
            float _3134 = _3130.x;
            _3020 = vec2(((_3131 * _3021) + (_3022 * _3134)) + SceneMaterial_1.gUvParams.data[2].x, ((_3131 * _3022) - (_3021 * _3134)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _3150 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_3150)
        {
            vec2 _3341;
            do
            {
                vec3 _3342 = inPos;
                bool _3349 = _3083 == 3;
                if (_3349)
                {
                    _3342 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3355 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3360 = _3355.z;
                    _3342 = vec3(-_3355.x, -_3355.y, _3360);
                    if (abs(_3360) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4215 = _3342;
                        _4215.z = 9.9999997473787516355514526367188e-06;
                        _3342 = _4215;
                    }
                    else
                    {
                        if (_3342.z > 1.0)
                        {
                            vec3 _4213 = _3342;
                            _4213.z = 1.0;
                            _3342 = _4213;
                        }
                        else
                        {
                            if (_3342.z < (-1.0))
                            {
                                vec3 _4211 = _3342;
                                _4211.z = -1.0;
                                _3342 = _4211;
                            }
                        }
                    }
                    vec3 _3382 = _3342;
                    _3382.x = clamp(_3382.x, -1.0, 1.0);
                    _3342 = _3382;
                }
                if (_3083 == 0)
                {
                    if (_3342.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4219 = _3342;
                        _4219.z = 9.9999997473787516355514526367188e-06;
                        _3342 = _4219;
                    }
                    float _3420 = abs(_3342.z);
                    _3341 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3342.x) * 0.5) / _3420) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3342.y) * 0.5) / _3420) + 0.5);
                    break;
                }
                bool _3437 = _3083 == 1;
                bool _3343;
                if (_3437)
                {
                    _3343 = true;
                }
                else
                {
                    _3343 = _3083 == 2;
                }
                if (_3343)
                {
                    float _3344;
                    if (_3437)
                    {
                        _3344 = acos(_3342.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3344 = 1.0 - (_3342.z * 0.5);
                    }
                    float _3457 = acos(_3342.x);
                    float _3345;
                    if (_3342.y < 0.0)
                    {
                        _3345 = 6.28318500518798828125 - _3457;
                    }
                    else
                    {
                        _3345 = _3457;
                    }
                    _3341 = vec2(_3345 * 0.15915493667125701904296875, _3344);
                    break;
                }
                if (_3349)
                {
                    _3341 = vec2((_3342.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3342.z * 0.25));
                    break;
                }
                _3341 = _3020;
                break;
            } while(false);
            _3020 = _3341;
        }
        if (_3077)
        {
            float _3162 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3169 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3025;
            if (_3150)
            {
                _3025 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3025 = 0.00999999977648258209228515625;
            }
            vec2 _4221 = _3020;
            _4221.y = _4221.y + (((_3169 * _3022) - (_3162 * _3021)) * _3025);
            _4221.x = _4221.x + (((_3162 * _3022) + (_3169 * _3021)) * _3025);
            _3020 = _4221;
        }
        _3019 = _3020;
        break;
    } while(false);
    vec2 _3483;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3483 = _3019;
    }
    else
    {
        _3483 = vec2(0.0);
    }
    _4101 = _3483;
    vec2 _3495;
    do
    {
        vec2 _3496 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3495 = _3496;
            break;
        }
        bool _3524 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3526 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3497;
        float _3498;
        if (_3526)
        {
            float _3530 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3497 = sin(_3530);
            _3498 = cos(_3530);
        }
        else
        {
            _3497 = 0.0;
            _3498 = 1.0;
        }
        bool _3535 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3499;
        if (_3535)
        {
            if (_3524)
            {
                _3499 = _3526;
            }
            else
            {
                _3499 = false;
            }
            _3499 = !_3499;
        }
        else
        {
            _3499 = false;
        }
        vec2 _3500;
        if (_3499)
        {
            vec2 _3548 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3500 = _3548 - trunc(_3548);
        }
        else
        {
            _3500 = vec2(0.0);
        }
        bool _3553 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3553)
        {
            float _3555 = SceneFrame_1.gFrameTime.x * 4.5;
            _3497 = sin(_3555);
            _3498 = cos(_3555);
        }
        int _3559 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3524)
        {
            if (_3535)
            {
                _3496 += _3500;
            }
            else
            {
                if (_3526)
                {
                    vec2 _3572 = _3496 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3573 = _3572.y;
                    float _3576 = _3572.x;
                    _3496 = vec2(((_3573 * _3497) + (_3498 * _3576)) + SceneMaterial_1.gUvParams.data[3].x, ((_3573 * _3498) - (_3497 * _3576)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3674;
                        do
                        {
                            vec3 _3675 = inPos;
                            bool _3682 = _3559 == 3;
                            if (_3682)
                            {
                                _3675 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3688 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3693 = _3688.z;
                                _3675 = vec3(-_3688.x, -_3688.y, _3693);
                                if (abs(_3693) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4231 = _3675;
                                    _4231.z = 0.001000000047497451305389404296875;
                                    _3675 = _4231;
                                }
                                else
                                {
                                    if (_3675.z > 1.0)
                                    {
                                        vec3 _4229 = _3675;
                                        _4229.z = 1.0;
                                        _3675 = _4229;
                                    }
                                    else
                                    {
                                        if (_3675.z < (-1.0))
                                        {
                                            vec3 _4227 = _3675;
                                            _4227.z = -1.0;
                                            _3675 = _4227;
                                        }
                                    }
                                }
                                vec3 _3715 = _3675;
                                _3715.x = clamp(_3715.x, -1.0, 1.0);
                                _3675 = _3715;
                            }
                            if (_3559 == 0)
                            {
                                if (_3675.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4235 = _3675;
                                    _4235.z = 9.9999997473787516355514526367188e-06;
                                    _3675 = _4235;
                                }
                                float _3753 = abs(_3675.z);
                                _3674 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3675.x) * 0.5) / _3753) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3675.y) * 0.5) / _3753) + 0.5);
                                break;
                            }
                            bool _3770 = _3559 == 1;
                            bool _3676;
                            if (_3770)
                            {
                                _3676 = true;
                            }
                            else
                            {
                                _3676 = _3559 == 2;
                            }
                            if (_3676)
                            {
                                float _3677;
                                if (_3770)
                                {
                                    _3677 = acos(_3675.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3677 = 1.0 - (_3675.z * 0.5);
                                }
                                float _3790 = acos(_3675.x);
                                float _3678;
                                if (_3675.y < 0.0)
                                {
                                    _3678 = 6.28318500518798828125 - _3790;
                                }
                                else
                                {
                                    _3678 = _3790;
                                }
                                _3674 = vec2(_3678 * 0.15915493667125701904296875, _3677);
                                break;
                            }
                            if (_3682)
                            {
                                _3674 = vec2((_3675.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3675.z * 0.25));
                                break;
                            }
                            _3674 = _3496;
                            break;
                        } while(false);
                        _3496 = _3674;
                    }
                }
            }
            _3495 = _3496;
            break;
        }
        if (_3535)
        {
            _3496 += _3500;
        }
        if (_3526)
        {
            vec2 _3606 = _3496 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3607 = _3606.y;
            float _3610 = _3606.x;
            _3496 = vec2(((_3607 * _3497) + (_3498 * _3610)) + SceneMaterial_1.gUvParams.data[3].x, ((_3607 * _3498) - (_3497 * _3610)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3626 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3626)
        {
            vec2 _3817;
            do
            {
                vec3 _3818 = inPos;
                bool _3825 = _3559 == 3;
                if (_3825)
                {
                    _3818 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3831 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3836 = _3831.z;
                    _3818 = vec3(-_3831.x, -_3831.y, _3836);
                    if (abs(_3836) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4241 = _3818;
                        _4241.z = 9.9999997473787516355514526367188e-06;
                        _3818 = _4241;
                    }
                    else
                    {
                        if (_3818.z > 1.0)
                        {
                            vec3 _4239 = _3818;
                            _4239.z = 1.0;
                            _3818 = _4239;
                        }
                        else
                        {
                            if (_3818.z < (-1.0))
                            {
                                vec3 _4237 = _3818;
                                _4237.z = -1.0;
                                _3818 = _4237;
                            }
                        }
                    }
                    vec3 _3858 = _3818;
                    _3858.x = clamp(_3858.x, -1.0, 1.0);
                    _3818 = _3858;
                }
                if (_3559 == 0)
                {
                    if (_3818.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4245 = _3818;
                        _4245.z = 9.9999997473787516355514526367188e-06;
                        _3818 = _4245;
                    }
                    float _3896 = abs(_3818.z);
                    _3817 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3818.x) * 0.5) / _3896) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3818.y) * 0.5) / _3896) + 0.5);
                    break;
                }
                bool _3913 = _3559 == 1;
                bool _3819;
                if (_3913)
                {
                    _3819 = true;
                }
                else
                {
                    _3819 = _3559 == 2;
                }
                if (_3819)
                {
                    float _3820;
                    if (_3913)
                    {
                        _3820 = acos(_3818.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3820 = 1.0 - (_3818.z * 0.5);
                    }
                    float _3933 = acos(_3818.x);
                    float _3821;
                    if (_3818.y < 0.0)
                    {
                        _3821 = 6.28318500518798828125 - _3933;
                    }
                    else
                    {
                        _3821 = _3933;
                    }
                    _3817 = vec2(_3821 * 0.15915493667125701904296875, _3820);
                    break;
                }
                if (_3825)
                {
                    _3817 = vec2((_3818.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3818.z * 0.25));
                    break;
                }
                _3817 = _3496;
                break;
            } while(false);
            _3496 = _3817;
        }
        if (_3553)
        {
            float _3638 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3645 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3501;
            if (_3626)
            {
                _3501 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3501 = 0.00999999977648258209228515625;
            }
            vec2 _4247 = _3496;
            _4247.y = _4247.y + (((_3645 * _3498) - (_3638 * _3497)) * _3501);
            _4247.x = _4247.x + (((_3638 * _3498) + (_3645 * _3497)) * _3501);
            _3496 = _4247;
        }
        _3495 = _3496;
        break;
    } while(false);
    vec2 _3959;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3959 = _3495;
    }
    else
    {
        _3959 = vec2(0.0);
    }
    gl_Position = _4096;
    vDiffuse = _4097;
    vSpecular = _4098;
    vUv0 = _4099;
    vUv1 = _4100;
    vUv2 = _4101;
    vUv3 = _3959;
    vFog = _4103;
    vMotionCur = _4104;
    vMotionPrev = _4105;
    gl_PointSize = 1.0;
}

