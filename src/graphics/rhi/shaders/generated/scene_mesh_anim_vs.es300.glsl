#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (VSMeshAnimated SCENE_DISCARD=0), не править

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
    vec4 _3873;
    vec4 _3874;
    vec4 _3875;
    vec2 _3876;
    vec2 _3877;
    vec2 _3878;
    float _3880;
    do
    {
        vec2 _3909 = vec2(0.0);
        vec2 _3910 = vec2(0.0);
        vec2 _3911 = vec2(0.0);
        float _3913 = 1.0;
        vec4 _1299 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1303 = _1299 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _3906 = vec4(_1303.x, _1303.y * rhi.flipY, (2.0 * _1303.z) - _1303.w, _1303.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _3913 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1299.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _3907;
        vec4 _3908;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _3907 = vec4(1.0);
            _3908 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1333 = _3907;
                vec3 _1338 = _1333.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _3983 = _1333;
                _3983.x = _1338.x;
                _3983.y = _1338.y;
                _3983.z = _1338.z;
                _3907 = _3983;
            }
            _3873 = _3906;
            _3874 = _3907;
            _3875 = _3908;
            _3876 = _3909;
            _3877 = _3910;
            _3878 = _3911;
            _3880 = _3913;
            break;
        }
        vec3 _1273;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1273 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1273 = vec3(0.0);
        }
        vec4 _1807;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1807 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1807 = vec4(0.0);
                break;
            }
            _1807 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1820;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1820 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1820 = vec4(0.0);
                break;
            }
            _1820 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1833;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1833 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1833 = vec4(0.0);
                break;
            }
            _1833 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1846;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1846 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1846 = vec4(0.0);
                break;
            }
            _1846 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1277 = 0;
        vec3 _1274 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1275 = vec3(0.0);
        vec3 _1276 = vec3(0.0);
        vec3 _1401 = _1299.xyz;
        vec3 _1278;
        float _1279;
        bool _1280;
        vec3 _1281;
        float _1282;
        for (;;)
        {
            if (!(_1277 < 8))
            {
                break;
            }
            if (_1277 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1417 = _1277;
            int _1423 = int(SceneEnvironment_1.gLights.data[_1417].attenuation.w);
            bool _1426 = SceneEnvironment_1.gLights.data[_1417].spot.z != 0.0;
            if (_1426)
            {
                _1278 = SceneEnvironment_1.gLights.data[_1417].direction.xyz;
            }
            else
            {
                _1278 = (vec4(SceneEnvironment_1.gLights.data[_1417].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1423 == 3)
            {
                _1281 = -normalize(_1278);
                _1282 = 1.0;
            }
            else
            {
                if (_1426)
                {
                    _1281 = SceneEnvironment_1.gLights.data[_1417].position.xyz;
                }
                else
                {
                    _1281 = (vec4(SceneEnvironment_1.gLights.data[_1417].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1454 = _1281 - _1401;
                float _1456 = max(length(_1454), 9.9999999747524270787835121154785e-07);
                vec3 _1458 = _1454 / vec3(_1456);
                if (_1456 > SceneEnvironment_1.gLights.data[_1417].position.w)
                {
                    _1279 = 0.0;
                }
                else
                {
                    _1279 = 1.0 / max((SceneEnvironment_1.gLights.data[_1417].attenuation.x + (SceneEnvironment_1.gLights.data[_1417].attenuation.y * _1456)) + ((SceneEnvironment_1.gLights.data[_1417].attenuation.z * _1456) * _1456), 9.9999999747524270787835121154785e-07);
                }
                if (_1423 == 2)
                {
                    float _1482 = dot(-_1458, normalize(_1278));
                    if (_1482 <= SceneEnvironment_1.gLights.data[_1417].spot.y)
                    {
                        _1282 = 0.0;
                    }
                    else
                    {
                        if (_1482 < SceneEnvironment_1.gLights.data[_1417].spot.x)
                        {
                            _1282 = _1279 * pow(max((_1482 - SceneEnvironment_1.gLights.data[_1417].spot.y) / max(SceneEnvironment_1.gLights.data[_1417].spot.x - SceneEnvironment_1.gLights.data[_1417].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1417].direction.w);
                        }
                        else
                        {
                            _1282 = _1279;
                        }
                    }
                }
                else
                {
                    _1282 = _1279;
                }
                _1281 = _1458;
            }
            float _1513 = max(dot(_1273, _1281), 0.0);
            if (_54)
            {
                _1280 = _1513 > 0.0;
            }
            else
            {
                _1280 = false;
            }
            if (_1280)
            {
                _1276 += ((SceneEnvironment_1.gLights.data[_1417].specular.xyz * pow(max(dot(_1273, normalize(_1281 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1282);
            }
            _1277++;
            _1274 += (SceneEnvironment_1.gLights.data[_1417].ambient.xyz * _1282);
            _1275 += ((SceneEnvironment_1.gLights.data[_1417].diffuse.xyz * _1513) * _1282);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1280 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1280 = false;
        }
        if (_1280)
        {
            vec3 _1930 = clamp((_1833.xyz + (_1820.xyz * _1274)) + (_1807.xyz * _1275), vec3(0.0), vec3(1.0));
            vec4 _3994 = _3907;
            _3994.x = _1930.x;
            _3994.y = _1930.y;
            _3994.z = _1930.z;
            _3907 = _3994;
        }
        else
        {
            vec3 _1583 = min(clamp(((_1833.xyz + (_1820.xyz * _1274)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1807.xyz * _1275), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _3988 = _3907;
            _3988.x = _1583.x;
            _3988.y = _1583.y;
            _3988.z = _1583.z;
            _3907 = _3988;
        }
        vec4 _4000 = _3907;
        _4000.w = _1807.w;
        _3907 = _4000;
        if (fade >= 0)
        {
            _1280 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1280 = false;
        }
        if (_1280)
        {
            float _1616 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1616 > 0.9900000095367431640625)
            {
                _1279 = 1.0;
            }
            else
            {
                _1279 = _1616;
            }
            vec4 _4002 = _3907;
            _4002.w = _1279;
            _3907 = _4002;
        }
        vec3 _1933 = clamp(_1846.xyz * _1276, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _1280 = true;
        }
        else
        {
            _1280 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_1280)
        {
            _1278 = min(_1933, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _3907.xyz, vec3(0.0)));
        }
        else
        {
            _1278 = _1933;
        }
        vec4 _1649 = vec4(_1278, 0.0);
        _3908 = _1649;
        _3873 = _3906;
        _3874 = _3907;
        _3875 = _1649;
        _3876 = _3909;
        _3877 = _3910;
        _3878 = _3911;
        _3880 = _3913;
        break;
    } while(false);
    vec4 _3957 = _3873;
    vec4 _3958 = _3874;
    vec4 _3959 = _3875;
    vec2 _3960 = _3876;
    vec2 _3961 = _3877;
    vec2 _3962 = _3878;
    float _3964 = _3880;
    vec2 _1948;
    do
    {
        vec2 _1949 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1948 = _1949;
            break;
        }
        bool _1977 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1979 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1950;
        float _1951;
        if (_1979)
        {
            float _1983 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1950 = sin(_1983);
            _1951 = cos(_1983);
        }
        else
        {
            _1950 = 0.0;
            _1951 = 1.0;
        }
        bool _1988 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1952;
        if (_1988)
        {
            if (_1977)
            {
                _1952 = _1979;
            }
            else
            {
                _1952 = false;
            }
            _1952 = !_1952;
        }
        else
        {
            _1952 = false;
        }
        vec2 _1953;
        if (_1952)
        {
            vec2 _2001 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1953 = _2001 - trunc(_2001);
        }
        else
        {
            _1953 = vec2(0.0);
        }
        bool _2006 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_2006)
        {
            float _2008 = SceneFrame_1.gFrameTime.x * 4.5;
            _1950 = sin(_2008);
            _1951 = cos(_2008);
        }
        int _2012 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1977)
        {
            if (_1988)
            {
                _1949 += _1953;
            }
            else
            {
                if (_1979)
                {
                    vec2 _2025 = _1949 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _2026 = _2025.y;
                    float _2029 = _2025.x;
                    _1949 = vec2(((_2026 * _1950) + (_1951 * _2029)) + SceneMaterial_1.gUvParams.data[0].x, ((_2026 * _1951) - (_1950 * _2029)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2127;
                        do
                        {
                            vec3 _2128 = inPos;
                            bool _2135 = _2012 == 3;
                            if (_2135)
                            {
                                _2128 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2141 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2146 = _2141.z;
                                _2128 = vec3(-_2141.x, -_2141.y, _2146);
                                if (abs(_2146) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4008 = _2128;
                                    _4008.z = 0.001000000047497451305389404296875;
                                    _2128 = _4008;
                                }
                                else
                                {
                                    if (_2128.z > 1.0)
                                    {
                                        vec3 _4006 = _2128;
                                        _4006.z = 1.0;
                                        _2128 = _4006;
                                    }
                                    else
                                    {
                                        if (_2128.z < (-1.0))
                                        {
                                            vec3 _4004 = _2128;
                                            _4004.z = -1.0;
                                            _2128 = _4004;
                                        }
                                    }
                                }
                                vec3 _2168 = _2128;
                                _2168.x = clamp(_2168.x, -1.0, 1.0);
                                _2128 = _2168;
                            }
                            if (_2012 == 0)
                            {
                                if (_2128.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4012 = _2128;
                                    _4012.z = 9.9999997473787516355514526367188e-06;
                                    _2128 = _4012;
                                }
                                float _2206 = abs(_2128.z);
                                _2127 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2128.x) * 0.5) / _2206) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2128.y) * 0.5) / _2206) + 0.5);
                                break;
                            }
                            bool _2223 = _2012 == 1;
                            bool _2129;
                            if (_2223)
                            {
                                _2129 = true;
                            }
                            else
                            {
                                _2129 = _2012 == 2;
                            }
                            if (_2129)
                            {
                                float _2130;
                                if (_2223)
                                {
                                    _2130 = acos(_2128.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2130 = 1.0 - (_2128.z * 0.5);
                                }
                                float _2243 = acos(_2128.x);
                                float _2131;
                                if (_2128.y < 0.0)
                                {
                                    _2131 = 6.28318500518798828125 - _2243;
                                }
                                else
                                {
                                    _2131 = _2243;
                                }
                                _2127 = vec2(_2131 * 0.15915493667125701904296875, _2130);
                                break;
                            }
                            if (_2135)
                            {
                                _2127 = vec2((_2128.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2128.z * 0.25));
                                break;
                            }
                            _2127 = _1949;
                            break;
                        } while(false);
                        _1949 = _2127;
                    }
                }
            }
            _1948 = _1949;
            break;
        }
        if (_1988)
        {
            _1949 += _1953;
        }
        if (_1979)
        {
            vec2 _2059 = _1949 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2060 = _2059.y;
            float _2063 = _2059.x;
            _1949 = vec2(((_2060 * _1950) + (_1951 * _2063)) + SceneMaterial_1.gUvParams.data[0].x, ((_2060 * _1951) - (_1950 * _2063)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2079 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2079)
        {
            vec2 _2270;
            do
            {
                vec3 _2271 = inPos;
                bool _2278 = _2012 == 3;
                if (_2278)
                {
                    _2271 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2284 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2289 = _2284.z;
                    _2271 = vec3(-_2284.x, -_2284.y, _2289);
                    if (abs(_2289) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4018 = _2271;
                        _4018.z = 9.9999997473787516355514526367188e-06;
                        _2271 = _4018;
                    }
                    else
                    {
                        if (_2271.z > 1.0)
                        {
                            vec3 _4016 = _2271;
                            _4016.z = 1.0;
                            _2271 = _4016;
                        }
                        else
                        {
                            if (_2271.z < (-1.0))
                            {
                                vec3 _4014 = _2271;
                                _4014.z = -1.0;
                                _2271 = _4014;
                            }
                        }
                    }
                    vec3 _2311 = _2271;
                    _2311.x = clamp(_2311.x, -1.0, 1.0);
                    _2271 = _2311;
                }
                if (_2012 == 0)
                {
                    if (_2271.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4022 = _2271;
                        _4022.z = 9.9999997473787516355514526367188e-06;
                        _2271 = _4022;
                    }
                    float _2349 = abs(_2271.z);
                    _2270 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2271.x) * 0.5) / _2349) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2271.y) * 0.5) / _2349) + 0.5);
                    break;
                }
                bool _2366 = _2012 == 1;
                bool _2272;
                if (_2366)
                {
                    _2272 = true;
                }
                else
                {
                    _2272 = _2012 == 2;
                }
                if (_2272)
                {
                    float _2273;
                    if (_2366)
                    {
                        _2273 = acos(_2271.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2273 = 1.0 - (_2271.z * 0.5);
                    }
                    float _2386 = acos(_2271.x);
                    float _2274;
                    if (_2271.y < 0.0)
                    {
                        _2274 = 6.28318500518798828125 - _2386;
                    }
                    else
                    {
                        _2274 = _2386;
                    }
                    _2270 = vec2(_2274 * 0.15915493667125701904296875, _2273);
                    break;
                }
                if (_2278)
                {
                    _2270 = vec2((_2271.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2271.z * 0.25));
                    break;
                }
                _2270 = _1949;
                break;
            } while(false);
            _1949 = _2270;
        }
        if (_2006)
        {
            float _2091 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2098 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1954;
            if (_2079)
            {
                _1954 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1954 = 0.00999999977648258209228515625;
            }
            vec2 _4024 = _1949;
            _4024.y = _4024.y + (((_2098 * _1951) - (_2091 * _1950)) * _1954);
            _4024.x = _4024.x + (((_2091 * _1951) + (_2098 * _1950)) * _1954);
            _1949 = _4024;
        }
        _1948 = _1949;
        break;
    } while(false);
    vec2 _2412;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2412 = _1948;
    }
    else
    {
        _2412 = vec2(0.0);
    }
    _3960 = _2412;
    vec2 _2424;
    do
    {
        vec2 _2425 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2424 = _2425;
            break;
        }
        bool _2453 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2455 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2426;
        float _2427;
        if (_2455)
        {
            float _2459 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2426 = sin(_2459);
            _2427 = cos(_2459);
        }
        else
        {
            _2426 = 0.0;
            _2427 = 1.0;
        }
        bool _2464 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2428;
        if (_2464)
        {
            if (_2453)
            {
                _2428 = _2455;
            }
            else
            {
                _2428 = false;
            }
            _2428 = !_2428;
        }
        else
        {
            _2428 = false;
        }
        vec2 _2429;
        if (_2428)
        {
            vec2 _2477 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2429 = _2477 - trunc(_2477);
        }
        else
        {
            _2429 = vec2(0.0);
        }
        bool _2482 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2482)
        {
            float _2484 = SceneFrame_1.gFrameTime.x * 4.5;
            _2426 = sin(_2484);
            _2427 = cos(_2484);
        }
        int _2488 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2453)
        {
            if (_2464)
            {
                _2425 += _2429;
            }
            else
            {
                if (_2455)
                {
                    vec2 _2501 = _2425 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2502 = _2501.y;
                    float _2505 = _2501.x;
                    _2425 = vec2(((_2502 * _2426) + (_2427 * _2505)) + SceneMaterial_1.gUvParams.data[1].x, ((_2502 * _2427) - (_2426 * _2505)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2603;
                        do
                        {
                            vec3 _2604 = inPos;
                            bool _2611 = _2488 == 3;
                            if (_2611)
                            {
                                _2604 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2617 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2622 = _2617.z;
                                _2604 = vec3(-_2617.x, -_2617.y, _2622);
                                if (abs(_2622) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4034 = _2604;
                                    _4034.z = 0.001000000047497451305389404296875;
                                    _2604 = _4034;
                                }
                                else
                                {
                                    if (_2604.z > 1.0)
                                    {
                                        vec3 _4032 = _2604;
                                        _4032.z = 1.0;
                                        _2604 = _4032;
                                    }
                                    else
                                    {
                                        if (_2604.z < (-1.0))
                                        {
                                            vec3 _4030 = _2604;
                                            _4030.z = -1.0;
                                            _2604 = _4030;
                                        }
                                    }
                                }
                                vec3 _2644 = _2604;
                                _2644.x = clamp(_2644.x, -1.0, 1.0);
                                _2604 = _2644;
                            }
                            if (_2488 == 0)
                            {
                                if (_2604.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4038 = _2604;
                                    _4038.z = 9.9999997473787516355514526367188e-06;
                                    _2604 = _4038;
                                }
                                float _2682 = abs(_2604.z);
                                _2603 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2604.x) * 0.5) / _2682) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2604.y) * 0.5) / _2682) + 0.5);
                                break;
                            }
                            bool _2699 = _2488 == 1;
                            bool _2605;
                            if (_2699)
                            {
                                _2605 = true;
                            }
                            else
                            {
                                _2605 = _2488 == 2;
                            }
                            if (_2605)
                            {
                                float _2606;
                                if (_2699)
                                {
                                    _2606 = acos(_2604.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2606 = 1.0 - (_2604.z * 0.5);
                                }
                                float _2719 = acos(_2604.x);
                                float _2607;
                                if (_2604.y < 0.0)
                                {
                                    _2607 = 6.28318500518798828125 - _2719;
                                }
                                else
                                {
                                    _2607 = _2719;
                                }
                                _2603 = vec2(_2607 * 0.15915493667125701904296875, _2606);
                                break;
                            }
                            if (_2611)
                            {
                                _2603 = vec2((_2604.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2604.z * 0.25));
                                break;
                            }
                            _2603 = _2425;
                            break;
                        } while(false);
                        _2425 = _2603;
                    }
                }
            }
            _2424 = _2425;
            break;
        }
        if (_2464)
        {
            _2425 += _2429;
        }
        if (_2455)
        {
            vec2 _2535 = _2425 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2536 = _2535.y;
            float _2539 = _2535.x;
            _2425 = vec2(((_2536 * _2426) + (_2427 * _2539)) + SceneMaterial_1.gUvParams.data[1].x, ((_2536 * _2427) - (_2426 * _2539)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2555 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2555)
        {
            vec2 _2746;
            do
            {
                vec3 _2747 = inPos;
                bool _2754 = _2488 == 3;
                if (_2754)
                {
                    _2747 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2760 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2765 = _2760.z;
                    _2747 = vec3(-_2760.x, -_2760.y, _2765);
                    if (abs(_2765) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4044 = _2747;
                        _4044.z = 9.9999997473787516355514526367188e-06;
                        _2747 = _4044;
                    }
                    else
                    {
                        if (_2747.z > 1.0)
                        {
                            vec3 _4042 = _2747;
                            _4042.z = 1.0;
                            _2747 = _4042;
                        }
                        else
                        {
                            if (_2747.z < (-1.0))
                            {
                                vec3 _4040 = _2747;
                                _4040.z = -1.0;
                                _2747 = _4040;
                            }
                        }
                    }
                    vec3 _2787 = _2747;
                    _2787.x = clamp(_2787.x, -1.0, 1.0);
                    _2747 = _2787;
                }
                if (_2488 == 0)
                {
                    if (_2747.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4048 = _2747;
                        _4048.z = 9.9999997473787516355514526367188e-06;
                        _2747 = _4048;
                    }
                    float _2825 = abs(_2747.z);
                    _2746 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2747.x) * 0.5) / _2825) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2747.y) * 0.5) / _2825) + 0.5);
                    break;
                }
                bool _2842 = _2488 == 1;
                bool _2748;
                if (_2842)
                {
                    _2748 = true;
                }
                else
                {
                    _2748 = _2488 == 2;
                }
                if (_2748)
                {
                    float _2749;
                    if (_2842)
                    {
                        _2749 = acos(_2747.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2749 = 1.0 - (_2747.z * 0.5);
                    }
                    float _2862 = acos(_2747.x);
                    float _2750;
                    if (_2747.y < 0.0)
                    {
                        _2750 = 6.28318500518798828125 - _2862;
                    }
                    else
                    {
                        _2750 = _2862;
                    }
                    _2746 = vec2(_2750 * 0.15915493667125701904296875, _2749);
                    break;
                }
                if (_2754)
                {
                    _2746 = vec2((_2747.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2747.z * 0.25));
                    break;
                }
                _2746 = _2425;
                break;
            } while(false);
            _2425 = _2746;
        }
        if (_2482)
        {
            float _2567 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2574 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2430;
            if (_2555)
            {
                _2430 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2430 = 0.00999999977648258209228515625;
            }
            vec2 _4050 = _2425;
            _4050.y = _4050.y + (((_2574 * _2427) - (_2567 * _2426)) * _2430);
            _4050.x = _4050.x + (((_2567 * _2427) + (_2574 * _2426)) * _2430);
            _2425 = _4050;
        }
        _2424 = _2425;
        break;
    } while(false);
    vec2 _2888;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _2888 = _2424;
    }
    else
    {
        _2888 = vec2(0.0);
    }
    _3961 = _2888;
    vec2 _2900;
    do
    {
        vec2 _2901 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2900 = _2901;
            break;
        }
        bool _2929 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2931 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2902;
        float _2903;
        if (_2931)
        {
            float _2935 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2902 = sin(_2935);
            _2903 = cos(_2935);
        }
        else
        {
            _2902 = 0.0;
            _2903 = 1.0;
        }
        bool _2940 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2904;
        if (_2940)
        {
            if (_2929)
            {
                _2904 = _2931;
            }
            else
            {
                _2904 = false;
            }
            _2904 = !_2904;
        }
        else
        {
            _2904 = false;
        }
        vec2 _2905;
        if (_2904)
        {
            vec2 _2953 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2905 = _2953 - trunc(_2953);
        }
        else
        {
            _2905 = vec2(0.0);
        }
        bool _2958 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2958)
        {
            float _2960 = SceneFrame_1.gFrameTime.x * 4.5;
            _2902 = sin(_2960);
            _2903 = cos(_2960);
        }
        int _2964 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2929)
        {
            if (_2940)
            {
                _2901 += _2905;
            }
            else
            {
                if (_2931)
                {
                    vec2 _2977 = _2901 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2978 = _2977.y;
                    float _2981 = _2977.x;
                    _2901 = vec2(((_2978 * _2902) + (_2903 * _2981)) + SceneMaterial_1.gUvParams.data[2].x, ((_2978 * _2903) - (_2902 * _2981)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3079;
                        do
                        {
                            vec3 _3080 = inPos;
                            bool _3087 = _2964 == 3;
                            if (_3087)
                            {
                                _3080 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3093 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3098 = _3093.z;
                                _3080 = vec3(-_3093.x, -_3093.y, _3098);
                                if (abs(_3098) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4060 = _3080;
                                    _4060.z = 0.001000000047497451305389404296875;
                                    _3080 = _4060;
                                }
                                else
                                {
                                    if (_3080.z > 1.0)
                                    {
                                        vec3 _4058 = _3080;
                                        _4058.z = 1.0;
                                        _3080 = _4058;
                                    }
                                    else
                                    {
                                        if (_3080.z < (-1.0))
                                        {
                                            vec3 _4056 = _3080;
                                            _4056.z = -1.0;
                                            _3080 = _4056;
                                        }
                                    }
                                }
                                vec3 _3120 = _3080;
                                _3120.x = clamp(_3120.x, -1.0, 1.0);
                                _3080 = _3120;
                            }
                            if (_2964 == 0)
                            {
                                if (_3080.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4064 = _3080;
                                    _4064.z = 9.9999997473787516355514526367188e-06;
                                    _3080 = _4064;
                                }
                                float _3158 = abs(_3080.z);
                                _3079 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3080.x) * 0.5) / _3158) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3080.y) * 0.5) / _3158) + 0.5);
                                break;
                            }
                            bool _3175 = _2964 == 1;
                            bool _3081;
                            if (_3175)
                            {
                                _3081 = true;
                            }
                            else
                            {
                                _3081 = _2964 == 2;
                            }
                            if (_3081)
                            {
                                float _3082;
                                if (_3175)
                                {
                                    _3082 = acos(_3080.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3082 = 1.0 - (_3080.z * 0.5);
                                }
                                float _3195 = acos(_3080.x);
                                float _3083;
                                if (_3080.y < 0.0)
                                {
                                    _3083 = 6.28318500518798828125 - _3195;
                                }
                                else
                                {
                                    _3083 = _3195;
                                }
                                _3079 = vec2(_3083 * 0.15915493667125701904296875, _3082);
                                break;
                            }
                            if (_3087)
                            {
                                _3079 = vec2((_3080.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3080.z * 0.25));
                                break;
                            }
                            _3079 = _2901;
                            break;
                        } while(false);
                        _2901 = _3079;
                    }
                }
            }
            _2900 = _2901;
            break;
        }
        if (_2940)
        {
            _2901 += _2905;
        }
        if (_2931)
        {
            vec2 _3011 = _2901 - SceneMaterial_1.gUvParams.data[2].xy;
            float _3012 = _3011.y;
            float _3015 = _3011.x;
            _2901 = vec2(((_3012 * _2902) + (_2903 * _3015)) + SceneMaterial_1.gUvParams.data[2].x, ((_3012 * _2903) - (_2902 * _3015)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _3031 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_3031)
        {
            vec2 _3222;
            do
            {
                vec3 _3223 = inPos;
                bool _3230 = _2964 == 3;
                if (_3230)
                {
                    _3223 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3236 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3241 = _3236.z;
                    _3223 = vec3(-_3236.x, -_3236.y, _3241);
                    if (abs(_3241) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4070 = _3223;
                        _4070.z = 9.9999997473787516355514526367188e-06;
                        _3223 = _4070;
                    }
                    else
                    {
                        if (_3223.z > 1.0)
                        {
                            vec3 _4068 = _3223;
                            _4068.z = 1.0;
                            _3223 = _4068;
                        }
                        else
                        {
                            if (_3223.z < (-1.0))
                            {
                                vec3 _4066 = _3223;
                                _4066.z = -1.0;
                                _3223 = _4066;
                            }
                        }
                    }
                    vec3 _3263 = _3223;
                    _3263.x = clamp(_3263.x, -1.0, 1.0);
                    _3223 = _3263;
                }
                if (_2964 == 0)
                {
                    if (_3223.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4074 = _3223;
                        _4074.z = 9.9999997473787516355514526367188e-06;
                        _3223 = _4074;
                    }
                    float _3301 = abs(_3223.z);
                    _3222 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3223.x) * 0.5) / _3301) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3223.y) * 0.5) / _3301) + 0.5);
                    break;
                }
                bool _3318 = _2964 == 1;
                bool _3224;
                if (_3318)
                {
                    _3224 = true;
                }
                else
                {
                    _3224 = _2964 == 2;
                }
                if (_3224)
                {
                    float _3225;
                    if (_3318)
                    {
                        _3225 = acos(_3223.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3225 = 1.0 - (_3223.z * 0.5);
                    }
                    float _3338 = acos(_3223.x);
                    float _3226;
                    if (_3223.y < 0.0)
                    {
                        _3226 = 6.28318500518798828125 - _3338;
                    }
                    else
                    {
                        _3226 = _3338;
                    }
                    _3222 = vec2(_3226 * 0.15915493667125701904296875, _3225);
                    break;
                }
                if (_3230)
                {
                    _3222 = vec2((_3223.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3223.z * 0.25));
                    break;
                }
                _3222 = _2901;
                break;
            } while(false);
            _2901 = _3222;
        }
        if (_2958)
        {
            float _3043 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3050 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2906;
            if (_3031)
            {
                _2906 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2906 = 0.00999999977648258209228515625;
            }
            vec2 _4076 = _2901;
            _4076.y = _4076.y + (((_3050 * _2903) - (_3043 * _2902)) * _2906);
            _4076.x = _4076.x + (((_3043 * _2903) + (_3050 * _2902)) * _2906);
            _2901 = _4076;
        }
        _2900 = _2901;
        break;
    } while(false);
    vec2 _3364;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3364 = _2900;
    }
    else
    {
        _3364 = vec2(0.0);
    }
    _3962 = _3364;
    vec2 _3376;
    do
    {
        vec2 _3377 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3376 = _3377;
            break;
        }
        bool _3405 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3407 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3378;
        float _3379;
        if (_3407)
        {
            float _3411 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3378 = sin(_3411);
            _3379 = cos(_3411);
        }
        else
        {
            _3378 = 0.0;
            _3379 = 1.0;
        }
        bool _3416 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3380;
        if (_3416)
        {
            if (_3405)
            {
                _3380 = _3407;
            }
            else
            {
                _3380 = false;
            }
            _3380 = !_3380;
        }
        else
        {
            _3380 = false;
        }
        vec2 _3381;
        if (_3380)
        {
            vec2 _3429 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3381 = _3429 - trunc(_3429);
        }
        else
        {
            _3381 = vec2(0.0);
        }
        bool _3434 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3434)
        {
            float _3436 = SceneFrame_1.gFrameTime.x * 4.5;
            _3378 = sin(_3436);
            _3379 = cos(_3436);
        }
        int _3440 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3405)
        {
            if (_3416)
            {
                _3377 += _3381;
            }
            else
            {
                if (_3407)
                {
                    vec2 _3453 = _3377 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3454 = _3453.y;
                    float _3457 = _3453.x;
                    _3377 = vec2(((_3454 * _3378) + (_3379 * _3457)) + SceneMaterial_1.gUvParams.data[3].x, ((_3454 * _3379) - (_3378 * _3457)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3555;
                        do
                        {
                            vec3 _3556 = inPos;
                            bool _3563 = _3440 == 3;
                            if (_3563)
                            {
                                _3556 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3569 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3574 = _3569.z;
                                _3556 = vec3(-_3569.x, -_3569.y, _3574);
                                if (abs(_3574) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4086 = _3556;
                                    _4086.z = 0.001000000047497451305389404296875;
                                    _3556 = _4086;
                                }
                                else
                                {
                                    if (_3556.z > 1.0)
                                    {
                                        vec3 _4084 = _3556;
                                        _4084.z = 1.0;
                                        _3556 = _4084;
                                    }
                                    else
                                    {
                                        if (_3556.z < (-1.0))
                                        {
                                            vec3 _4082 = _3556;
                                            _4082.z = -1.0;
                                            _3556 = _4082;
                                        }
                                    }
                                }
                                vec3 _3596 = _3556;
                                _3596.x = clamp(_3596.x, -1.0, 1.0);
                                _3556 = _3596;
                            }
                            if (_3440 == 0)
                            {
                                if (_3556.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4090 = _3556;
                                    _4090.z = 9.9999997473787516355514526367188e-06;
                                    _3556 = _4090;
                                }
                                float _3634 = abs(_3556.z);
                                _3555 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3556.x) * 0.5) / _3634) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3556.y) * 0.5) / _3634) + 0.5);
                                break;
                            }
                            bool _3651 = _3440 == 1;
                            bool _3557;
                            if (_3651)
                            {
                                _3557 = true;
                            }
                            else
                            {
                                _3557 = _3440 == 2;
                            }
                            if (_3557)
                            {
                                float _3558;
                                if (_3651)
                                {
                                    _3558 = acos(_3556.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3558 = 1.0 - (_3556.z * 0.5);
                                }
                                float _3671 = acos(_3556.x);
                                float _3559;
                                if (_3556.y < 0.0)
                                {
                                    _3559 = 6.28318500518798828125 - _3671;
                                }
                                else
                                {
                                    _3559 = _3671;
                                }
                                _3555 = vec2(_3559 * 0.15915493667125701904296875, _3558);
                                break;
                            }
                            if (_3563)
                            {
                                _3555 = vec2((_3556.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3556.z * 0.25));
                                break;
                            }
                            _3555 = _3377;
                            break;
                        } while(false);
                        _3377 = _3555;
                    }
                }
            }
            _3376 = _3377;
            break;
        }
        if (_3416)
        {
            _3377 += _3381;
        }
        if (_3407)
        {
            vec2 _3487 = _3377 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3488 = _3487.y;
            float _3491 = _3487.x;
            _3377 = vec2(((_3488 * _3378) + (_3379 * _3491)) + SceneMaterial_1.gUvParams.data[3].x, ((_3488 * _3379) - (_3378 * _3491)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3507 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3507)
        {
            vec2 _3698;
            do
            {
                vec3 _3699 = inPos;
                bool _3706 = _3440 == 3;
                if (_3706)
                {
                    _3699 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3712 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3717 = _3712.z;
                    _3699 = vec3(-_3712.x, -_3712.y, _3717);
                    if (abs(_3717) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4096 = _3699;
                        _4096.z = 9.9999997473787516355514526367188e-06;
                        _3699 = _4096;
                    }
                    else
                    {
                        if (_3699.z > 1.0)
                        {
                            vec3 _4094 = _3699;
                            _4094.z = 1.0;
                            _3699 = _4094;
                        }
                        else
                        {
                            if (_3699.z < (-1.0))
                            {
                                vec3 _4092 = _3699;
                                _4092.z = -1.0;
                                _3699 = _4092;
                            }
                        }
                    }
                    vec3 _3739 = _3699;
                    _3739.x = clamp(_3739.x, -1.0, 1.0);
                    _3699 = _3739;
                }
                if (_3440 == 0)
                {
                    if (_3699.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4100 = _3699;
                        _4100.z = 9.9999997473787516355514526367188e-06;
                        _3699 = _4100;
                    }
                    float _3777 = abs(_3699.z);
                    _3698 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3699.x) * 0.5) / _3777) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3699.y) * 0.5) / _3777) + 0.5);
                    break;
                }
                bool _3794 = _3440 == 1;
                bool _3700;
                if (_3794)
                {
                    _3700 = true;
                }
                else
                {
                    _3700 = _3440 == 2;
                }
                if (_3700)
                {
                    float _3701;
                    if (_3794)
                    {
                        _3701 = acos(_3699.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3701 = 1.0 - (_3699.z * 0.5);
                    }
                    float _3814 = acos(_3699.x);
                    float _3702;
                    if (_3699.y < 0.0)
                    {
                        _3702 = 6.28318500518798828125 - _3814;
                    }
                    else
                    {
                        _3702 = _3814;
                    }
                    _3698 = vec2(_3702 * 0.15915493667125701904296875, _3701);
                    break;
                }
                if (_3706)
                {
                    _3698 = vec2((_3699.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3699.z * 0.25));
                    break;
                }
                _3698 = _3377;
                break;
            } while(false);
            _3377 = _3698;
        }
        if (_3434)
        {
            float _3519 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3526 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3382;
            if (_3507)
            {
                _3382 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3382 = 0.00999999977648258209228515625;
            }
            vec2 _4102 = _3377;
            _4102.y = _4102.y + (((_3526 * _3379) - (_3519 * _3378)) * _3382);
            _4102.x = _4102.x + (((_3519 * _3379) + (_3526 * _3378)) * _3382);
            _3377 = _4102;
        }
        _3376 = _3377;
        break;
    } while(false);
    vec2 _3840;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3840 = _3376;
    }
    else
    {
        _3840 = vec2(0.0);
    }
    gl_Position = _3957;
    vDiffuse = _3958;
    vSpecular = _3959;
    vUv0 = _3960;
    vUv1 = _3961;
    vUv2 = _3962;
    vUv3 = _3840;
    vFog = _3964;
    gl_PointSize = 1.0;
}

