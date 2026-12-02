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
    vec4 _3871;
    vec4 _3872;
    vec4 _3873;
    vec2 _3874;
    vec2 _3875;
    vec2 _3876;
    float _3878;
    do
    {
        vec2 _3907 = vec2(0.0);
        vec2 _3908 = vec2(0.0);
        vec2 _3909 = vec2(0.0);
        float _3911 = 1.0;
        vec4 _1297 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1301 = _1297 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _3904 = vec4(_1301.x, _1301.y * rhi.flipY, (2.0 * _1301.z) - _1301.w, _1301.w);
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _3911 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1297.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _3905;
        vec4 _3906;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _3905 = vec4(1.0);
            _3906 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1331 = _3905;
                vec3 _1336 = _1331.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _3981 = _1331;
                _3981.x = _1336.x;
                _3981.y = _1336.y;
                _3981.z = _1336.z;
                _3905 = _3981;
            }
            _3871 = _3904;
            _3872 = _3905;
            _3873 = _3906;
            _3874 = _3907;
            _3875 = _3908;
            _3876 = _3909;
            _3878 = _3911;
            break;
        }
        vec3 _1271;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1271 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1271 = vec3(0.0);
        }
        vec4 _1805;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1805 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1805 = vec4(0.0);
                break;
            }
            _1805 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1818;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1818 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1818 = vec4(0.0);
                break;
            }
            _1818 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1831;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1831 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1831 = vec4(0.0);
                break;
            }
            _1831 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1844;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1844 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1844 = vec4(0.0);
                break;
            }
            _1844 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1275 = 0;
        vec3 _1272 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1273 = vec3(0.0);
        vec3 _1274 = vec3(0.0);
        vec3 _1399 = _1297.xyz;
        vec3 _1276;
        float _1277;
        bool _1278;
        vec3 _1279;
        float _1280;
        for (;;)
        {
            if (!(_1275 < 8))
            {
                break;
            }
            if (_1275 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1415 = _1275;
            int _1421 = int(SceneEnvironment_1.gLights.data[_1415].attenuation.w);
            bool _1424 = SceneEnvironment_1.gLights.data[_1415].spot.z != 0.0;
            if (_1424)
            {
                _1276 = SceneEnvironment_1.gLights.data[_1415].direction.xyz;
            }
            else
            {
                _1276 = (vec4(SceneEnvironment_1.gLights.data[_1415].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1421 == 3)
            {
                _1279 = -normalize(_1276);
                _1280 = 1.0;
            }
            else
            {
                if (_1424)
                {
                    _1279 = SceneEnvironment_1.gLights.data[_1415].position.xyz;
                }
                else
                {
                    _1279 = (vec4(SceneEnvironment_1.gLights.data[_1415].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1452 = _1279 - _1399;
                float _1454 = max(length(_1452), 9.9999999747524270787835121154785e-07);
                vec3 _1456 = _1452 / vec3(_1454);
                if (_1454 > SceneEnvironment_1.gLights.data[_1415].position.w)
                {
                    _1277 = 0.0;
                }
                else
                {
                    _1277 = 1.0 / max((SceneEnvironment_1.gLights.data[_1415].attenuation.x + (SceneEnvironment_1.gLights.data[_1415].attenuation.y * _1454)) + ((SceneEnvironment_1.gLights.data[_1415].attenuation.z * _1454) * _1454), 9.9999999747524270787835121154785e-07);
                }
                if (_1421 == 2)
                {
                    float _1480 = dot(-_1456, normalize(_1276));
                    if (_1480 <= SceneEnvironment_1.gLights.data[_1415].spot.y)
                    {
                        _1280 = 0.0;
                    }
                    else
                    {
                        if (_1480 < SceneEnvironment_1.gLights.data[_1415].spot.x)
                        {
                            _1280 = _1277 * pow(max((_1480 - SceneEnvironment_1.gLights.data[_1415].spot.y) / max(SceneEnvironment_1.gLights.data[_1415].spot.x - SceneEnvironment_1.gLights.data[_1415].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1415].direction.w);
                        }
                        else
                        {
                            _1280 = _1277;
                        }
                    }
                }
                else
                {
                    _1280 = _1277;
                }
                _1279 = _1456;
            }
            float _1511 = max(dot(_1271, _1279), 0.0);
            if (_54)
            {
                _1278 = _1511 > 0.0;
            }
            else
            {
                _1278 = false;
            }
            if (_1278)
            {
                _1274 += ((SceneEnvironment_1.gLights.data[_1415].specular.xyz * pow(max(dot(_1271, normalize(_1279 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1280);
            }
            _1275++;
            _1272 += (SceneEnvironment_1.gLights.data[_1415].ambient.xyz * _1280);
            _1273 += ((SceneEnvironment_1.gLights.data[_1415].diffuse.xyz * _1511) * _1280);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1278 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1278 = false;
        }
        if (_1278)
        {
            vec3 _1928 = clamp((_1831.xyz + (_1818.xyz * _1272)) + (_1805.xyz * _1273), vec3(0.0), vec3(1.0));
            vec4 _3992 = _3905;
            _3992.x = _1928.x;
            _3992.y = _1928.y;
            _3992.z = _1928.z;
            _3905 = _3992;
        }
        else
        {
            vec3 _1581 = min(clamp(((_1831.xyz + (_1818.xyz * _1272)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1805.xyz * _1273), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _3986 = _3905;
            _3986.x = _1581.x;
            _3986.y = _1581.y;
            _3986.z = _1581.z;
            _3905 = _3986;
        }
        vec4 _3998 = _3905;
        _3998.w = _1805.w;
        _3905 = _3998;
        if (fade >= 0)
        {
            _1278 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1278 = false;
        }
        if (_1278)
        {
            float _1614 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1614 > 0.9900000095367431640625)
            {
                _1277 = 1.0;
            }
            else
            {
                _1277 = _1614;
            }
            vec4 _4000 = _3905;
            _4000.w = _1277;
            _3905 = _4000;
        }
        vec3 _1931 = clamp(_1844.xyz * _1274, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.x != 0.0)
        {
            _1278 = true;
        }
        else
        {
            _1278 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_1278)
        {
            _1276 = min(_1931, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _3905.xyz, vec3(0.0)));
        }
        else
        {
            _1276 = _1931;
        }
        vec4 _1647 = vec4(_1276, 0.0);
        _3906 = _1647;
        _3871 = _3904;
        _3872 = _3905;
        _3873 = _1647;
        _3874 = _3907;
        _3875 = _3908;
        _3876 = _3909;
        _3878 = _3911;
        break;
    } while(false);
    vec4 _3955 = _3871;
    vec4 _3956 = _3872;
    vec4 _3957 = _3873;
    vec2 _3958 = _3874;
    vec2 _3959 = _3875;
    vec2 _3960 = _3876;
    float _3962 = _3878;
    vec2 _1946;
    do
    {
        vec2 _1947 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _1946 = _1947;
            break;
        }
        bool _1975 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _1977 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _1948;
        float _1949;
        if (_1977)
        {
            float _1981 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _1948 = sin(_1981);
            _1949 = cos(_1981);
        }
        else
        {
            _1948 = 0.0;
            _1949 = 1.0;
        }
        bool _1986 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _1950;
        if (_1986)
        {
            if (_1975)
            {
                _1950 = _1977;
            }
            else
            {
                _1950 = false;
            }
            _1950 = !_1950;
        }
        else
        {
            _1950 = false;
        }
        vec2 _1951;
        if (_1950)
        {
            vec2 _1999 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _1951 = _1999 - trunc(_1999);
        }
        else
        {
            _1951 = vec2(0.0);
        }
        bool _2004 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_2004)
        {
            float _2006 = SceneFrame_1.gFrameTime.x * 4.5;
            _1948 = sin(_2006);
            _1949 = cos(_2006);
        }
        int _2010 = SceneMaterial_1.gUvMode.x >> 8;
        if (_1975)
        {
            if (_1986)
            {
                _1947 += _1951;
            }
            else
            {
                if (_1977)
                {
                    vec2 _2023 = _1947 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _2024 = _2023.y;
                    float _2027 = _2023.x;
                    _1947 = vec2(((_2024 * _1948) + (_1949 * _2027)) + SceneMaterial_1.gUvParams.data[0].x, ((_2024 * _1949) - (_1948 * _2027)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2125;
                        do
                        {
                            vec3 _2126 = inPos;
                            bool _2133 = _2010 == 3;
                            if (_2133)
                            {
                                _2126 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2139 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2144 = _2139.z;
                                _2126 = vec3(-_2139.x, -_2139.y, _2144);
                                if (abs(_2144) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4006 = _2126;
                                    _4006.z = 0.001000000047497451305389404296875;
                                    _2126 = _4006;
                                }
                                else
                                {
                                    if (_2126.z > 1.0)
                                    {
                                        vec3 _4004 = _2126;
                                        _4004.z = 1.0;
                                        _2126 = _4004;
                                    }
                                    else
                                    {
                                        if (_2126.z < (-1.0))
                                        {
                                            vec3 _4002 = _2126;
                                            _4002.z = -1.0;
                                            _2126 = _4002;
                                        }
                                    }
                                }
                                vec3 _2166 = _2126;
                                _2166.x = clamp(_2166.x, -1.0, 1.0);
                                _2126 = _2166;
                            }
                            if (_2010 == 0)
                            {
                                if (_2126.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4010 = _2126;
                                    _4010.z = 9.9999997473787516355514526367188e-06;
                                    _2126 = _4010;
                                }
                                float _2204 = abs(_2126.z);
                                _2125 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2126.x) * 0.5) / _2204) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2126.y) * 0.5) / _2204) + 0.5);
                                break;
                            }
                            bool _2221 = _2010 == 1;
                            bool _2127;
                            if (_2221)
                            {
                                _2127 = true;
                            }
                            else
                            {
                                _2127 = _2010 == 2;
                            }
                            if (_2127)
                            {
                                float _2128;
                                if (_2221)
                                {
                                    _2128 = acos(_2126.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2128 = 1.0 - (_2126.z * 0.5);
                                }
                                float _2241 = acos(_2126.x);
                                float _2129;
                                if (_2126.y < 0.0)
                                {
                                    _2129 = 6.28318500518798828125 - _2241;
                                }
                                else
                                {
                                    _2129 = _2241;
                                }
                                _2125 = vec2(_2129 * 0.15915493667125701904296875, _2128);
                                break;
                            }
                            if (_2133)
                            {
                                _2125 = vec2((_2126.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2126.z * 0.25));
                                break;
                            }
                            _2125 = _1947;
                            break;
                        } while(false);
                        _1947 = _2125;
                    }
                }
            }
            _1946 = _1947;
            break;
        }
        if (_1986)
        {
            _1947 += _1951;
        }
        if (_1977)
        {
            vec2 _2057 = _1947 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2058 = _2057.y;
            float _2061 = _2057.x;
            _1947 = vec2(((_2058 * _1948) + (_1949 * _2061)) + SceneMaterial_1.gUvParams.data[0].x, ((_2058 * _1949) - (_1948 * _2061)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2077 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2077)
        {
            vec2 _2268;
            do
            {
                vec3 _2269 = inPos;
                bool _2276 = _2010 == 3;
                if (_2276)
                {
                    _2269 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2282 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2287 = _2282.z;
                    _2269 = vec3(-_2282.x, -_2282.y, _2287);
                    if (abs(_2287) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4016 = _2269;
                        _4016.z = 9.9999997473787516355514526367188e-06;
                        _2269 = _4016;
                    }
                    else
                    {
                        if (_2269.z > 1.0)
                        {
                            vec3 _4014 = _2269;
                            _4014.z = 1.0;
                            _2269 = _4014;
                        }
                        else
                        {
                            if (_2269.z < (-1.0))
                            {
                                vec3 _4012 = _2269;
                                _4012.z = -1.0;
                                _2269 = _4012;
                            }
                        }
                    }
                    vec3 _2309 = _2269;
                    _2309.x = clamp(_2309.x, -1.0, 1.0);
                    _2269 = _2309;
                }
                if (_2010 == 0)
                {
                    if (_2269.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4020 = _2269;
                        _4020.z = 9.9999997473787516355514526367188e-06;
                        _2269 = _4020;
                    }
                    float _2347 = abs(_2269.z);
                    _2268 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2269.x) * 0.5) / _2347) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2269.y) * 0.5) / _2347) + 0.5);
                    break;
                }
                bool _2364 = _2010 == 1;
                bool _2270;
                if (_2364)
                {
                    _2270 = true;
                }
                else
                {
                    _2270 = _2010 == 2;
                }
                if (_2270)
                {
                    float _2271;
                    if (_2364)
                    {
                        _2271 = acos(_2269.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2271 = 1.0 - (_2269.z * 0.5);
                    }
                    float _2384 = acos(_2269.x);
                    float _2272;
                    if (_2269.y < 0.0)
                    {
                        _2272 = 6.28318500518798828125 - _2384;
                    }
                    else
                    {
                        _2272 = _2384;
                    }
                    _2268 = vec2(_2272 * 0.15915493667125701904296875, _2271);
                    break;
                }
                if (_2276)
                {
                    _2268 = vec2((_2269.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2269.z * 0.25));
                    break;
                }
                _2268 = _1947;
                break;
            } while(false);
            _1947 = _2268;
        }
        if (_2004)
        {
            float _2089 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2096 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _1952;
            if (_2077)
            {
                _1952 = 0.00124999997206032276153564453125;
            }
            else
            {
                _1952 = 0.00999999977648258209228515625;
            }
            vec2 _4022 = _1947;
            _4022.y = _4022.y + (((_2096 * _1949) - (_2089 * _1948)) * _1952);
            _4022.x = _4022.x + (((_2089 * _1949) + (_2096 * _1948)) * _1952);
            _1947 = _4022;
        }
        _1946 = _1947;
        break;
    } while(false);
    vec2 _2410;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2410 = _1946;
    }
    else
    {
        _2410 = vec2(0.0);
    }
    _3958 = _2410;
    vec2 _2422;
    do
    {
        vec2 _2423 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2422 = _2423;
            break;
        }
        bool _2451 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2453 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2424;
        float _2425;
        if (_2453)
        {
            float _2457 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2424 = sin(_2457);
            _2425 = cos(_2457);
        }
        else
        {
            _2424 = 0.0;
            _2425 = 1.0;
        }
        bool _2462 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2426;
        if (_2462)
        {
            if (_2451)
            {
                _2426 = _2453;
            }
            else
            {
                _2426 = false;
            }
            _2426 = !_2426;
        }
        else
        {
            _2426 = false;
        }
        vec2 _2427;
        if (_2426)
        {
            vec2 _2475 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2427 = _2475 - trunc(_2475);
        }
        else
        {
            _2427 = vec2(0.0);
        }
        bool _2480 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2480)
        {
            float _2482 = SceneFrame_1.gFrameTime.x * 4.5;
            _2424 = sin(_2482);
            _2425 = cos(_2482);
        }
        int _2486 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2451)
        {
            if (_2462)
            {
                _2423 += _2427;
            }
            else
            {
                if (_2453)
                {
                    vec2 _2499 = _2423 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2500 = _2499.y;
                    float _2503 = _2499.x;
                    _2423 = vec2(((_2500 * _2424) + (_2425 * _2503)) + SceneMaterial_1.gUvParams.data[1].x, ((_2500 * _2425) - (_2424 * _2503)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2601;
                        do
                        {
                            vec3 _2602 = inPos;
                            bool _2609 = _2486 == 3;
                            if (_2609)
                            {
                                _2602 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2615 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2620 = _2615.z;
                                _2602 = vec3(-_2615.x, -_2615.y, _2620);
                                if (abs(_2620) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4032 = _2602;
                                    _4032.z = 0.001000000047497451305389404296875;
                                    _2602 = _4032;
                                }
                                else
                                {
                                    if (_2602.z > 1.0)
                                    {
                                        vec3 _4030 = _2602;
                                        _4030.z = 1.0;
                                        _2602 = _4030;
                                    }
                                    else
                                    {
                                        if (_2602.z < (-1.0))
                                        {
                                            vec3 _4028 = _2602;
                                            _4028.z = -1.0;
                                            _2602 = _4028;
                                        }
                                    }
                                }
                                vec3 _2642 = _2602;
                                _2642.x = clamp(_2642.x, -1.0, 1.0);
                                _2602 = _2642;
                            }
                            if (_2486 == 0)
                            {
                                if (_2602.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4036 = _2602;
                                    _4036.z = 9.9999997473787516355514526367188e-06;
                                    _2602 = _4036;
                                }
                                float _2680 = abs(_2602.z);
                                _2601 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2602.x) * 0.5) / _2680) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2602.y) * 0.5) / _2680) + 0.5);
                                break;
                            }
                            bool _2697 = _2486 == 1;
                            bool _2603;
                            if (_2697)
                            {
                                _2603 = true;
                            }
                            else
                            {
                                _2603 = _2486 == 2;
                            }
                            if (_2603)
                            {
                                float _2604;
                                if (_2697)
                                {
                                    _2604 = acos(_2602.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2604 = 1.0 - (_2602.z * 0.5);
                                }
                                float _2717 = acos(_2602.x);
                                float _2605;
                                if (_2602.y < 0.0)
                                {
                                    _2605 = 6.28318500518798828125 - _2717;
                                }
                                else
                                {
                                    _2605 = _2717;
                                }
                                _2601 = vec2(_2605 * 0.15915493667125701904296875, _2604);
                                break;
                            }
                            if (_2609)
                            {
                                _2601 = vec2((_2602.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2602.z * 0.25));
                                break;
                            }
                            _2601 = _2423;
                            break;
                        } while(false);
                        _2423 = _2601;
                    }
                }
            }
            _2422 = _2423;
            break;
        }
        if (_2462)
        {
            _2423 += _2427;
        }
        if (_2453)
        {
            vec2 _2533 = _2423 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2534 = _2533.y;
            float _2537 = _2533.x;
            _2423 = vec2(((_2534 * _2424) + (_2425 * _2537)) + SceneMaterial_1.gUvParams.data[1].x, ((_2534 * _2425) - (_2424 * _2537)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2553 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2553)
        {
            vec2 _2744;
            do
            {
                vec3 _2745 = inPos;
                bool _2752 = _2486 == 3;
                if (_2752)
                {
                    _2745 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2758 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2763 = _2758.z;
                    _2745 = vec3(-_2758.x, -_2758.y, _2763);
                    if (abs(_2763) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4042 = _2745;
                        _4042.z = 9.9999997473787516355514526367188e-06;
                        _2745 = _4042;
                    }
                    else
                    {
                        if (_2745.z > 1.0)
                        {
                            vec3 _4040 = _2745;
                            _4040.z = 1.0;
                            _2745 = _4040;
                        }
                        else
                        {
                            if (_2745.z < (-1.0))
                            {
                                vec3 _4038 = _2745;
                                _4038.z = -1.0;
                                _2745 = _4038;
                            }
                        }
                    }
                    vec3 _2785 = _2745;
                    _2785.x = clamp(_2785.x, -1.0, 1.0);
                    _2745 = _2785;
                }
                if (_2486 == 0)
                {
                    if (_2745.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4046 = _2745;
                        _4046.z = 9.9999997473787516355514526367188e-06;
                        _2745 = _4046;
                    }
                    float _2823 = abs(_2745.z);
                    _2744 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2745.x) * 0.5) / _2823) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2745.y) * 0.5) / _2823) + 0.5);
                    break;
                }
                bool _2840 = _2486 == 1;
                bool _2746;
                if (_2840)
                {
                    _2746 = true;
                }
                else
                {
                    _2746 = _2486 == 2;
                }
                if (_2746)
                {
                    float _2747;
                    if (_2840)
                    {
                        _2747 = acos(_2745.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2747 = 1.0 - (_2745.z * 0.5);
                    }
                    float _2860 = acos(_2745.x);
                    float _2748;
                    if (_2745.y < 0.0)
                    {
                        _2748 = 6.28318500518798828125 - _2860;
                    }
                    else
                    {
                        _2748 = _2860;
                    }
                    _2744 = vec2(_2748 * 0.15915493667125701904296875, _2747);
                    break;
                }
                if (_2752)
                {
                    _2744 = vec2((_2745.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2745.z * 0.25));
                    break;
                }
                _2744 = _2423;
                break;
            } while(false);
            _2423 = _2744;
        }
        if (_2480)
        {
            float _2565 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2572 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2428;
            if (_2553)
            {
                _2428 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2428 = 0.00999999977648258209228515625;
            }
            vec2 _4048 = _2423;
            _4048.y = _4048.y + (((_2572 * _2425) - (_2565 * _2424)) * _2428);
            _4048.x = _4048.x + (((_2565 * _2425) + (_2572 * _2424)) * _2428);
            _2423 = _4048;
        }
        _2422 = _2423;
        break;
    } while(false);
    vec2 _2886;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _2886 = _2422;
    }
    else
    {
        _2886 = vec2(0.0);
    }
    _3959 = _2886;
    vec2 _2898;
    do
    {
        vec2 _2899 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _2898 = _2899;
            break;
        }
        bool _2927 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _2929 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _2900;
        float _2901;
        if (_2929)
        {
            float _2933 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _2900 = sin(_2933);
            _2901 = cos(_2933);
        }
        else
        {
            _2900 = 0.0;
            _2901 = 1.0;
        }
        bool _2938 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _2902;
        if (_2938)
        {
            if (_2927)
            {
                _2902 = _2929;
            }
            else
            {
                _2902 = false;
            }
            _2902 = !_2902;
        }
        else
        {
            _2902 = false;
        }
        vec2 _2903;
        if (_2902)
        {
            vec2 _2951 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _2903 = _2951 - trunc(_2951);
        }
        else
        {
            _2903 = vec2(0.0);
        }
        bool _2956 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_2956)
        {
            float _2958 = SceneFrame_1.gFrameTime.x * 4.5;
            _2900 = sin(_2958);
            _2901 = cos(_2958);
        }
        int _2962 = SceneMaterial_1.gUvMode.z >> 8;
        if (_2927)
        {
            if (_2938)
            {
                _2899 += _2903;
            }
            else
            {
                if (_2929)
                {
                    vec2 _2975 = _2899 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _2976 = _2975.y;
                    float _2979 = _2975.x;
                    _2899 = vec2(((_2976 * _2900) + (_2901 * _2979)) + SceneMaterial_1.gUvParams.data[2].x, ((_2976 * _2901) - (_2900 * _2979)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3077;
                        do
                        {
                            vec3 _3078 = inPos;
                            bool _3085 = _2962 == 3;
                            if (_3085)
                            {
                                _3078 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3091 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3096 = _3091.z;
                                _3078 = vec3(-_3091.x, -_3091.y, _3096);
                                if (abs(_3096) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4058 = _3078;
                                    _4058.z = 0.001000000047497451305389404296875;
                                    _3078 = _4058;
                                }
                                else
                                {
                                    if (_3078.z > 1.0)
                                    {
                                        vec3 _4056 = _3078;
                                        _4056.z = 1.0;
                                        _3078 = _4056;
                                    }
                                    else
                                    {
                                        if (_3078.z < (-1.0))
                                        {
                                            vec3 _4054 = _3078;
                                            _4054.z = -1.0;
                                            _3078 = _4054;
                                        }
                                    }
                                }
                                vec3 _3118 = _3078;
                                _3118.x = clamp(_3118.x, -1.0, 1.0);
                                _3078 = _3118;
                            }
                            if (_2962 == 0)
                            {
                                if (_3078.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4062 = _3078;
                                    _4062.z = 9.9999997473787516355514526367188e-06;
                                    _3078 = _4062;
                                }
                                float _3156 = abs(_3078.z);
                                _3077 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3078.x) * 0.5) / _3156) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3078.y) * 0.5) / _3156) + 0.5);
                                break;
                            }
                            bool _3173 = _2962 == 1;
                            bool _3079;
                            if (_3173)
                            {
                                _3079 = true;
                            }
                            else
                            {
                                _3079 = _2962 == 2;
                            }
                            if (_3079)
                            {
                                float _3080;
                                if (_3173)
                                {
                                    _3080 = acos(_3078.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3080 = 1.0 - (_3078.z * 0.5);
                                }
                                float _3193 = acos(_3078.x);
                                float _3081;
                                if (_3078.y < 0.0)
                                {
                                    _3081 = 6.28318500518798828125 - _3193;
                                }
                                else
                                {
                                    _3081 = _3193;
                                }
                                _3077 = vec2(_3081 * 0.15915493667125701904296875, _3080);
                                break;
                            }
                            if (_3085)
                            {
                                _3077 = vec2((_3078.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3078.z * 0.25));
                                break;
                            }
                            _3077 = _2899;
                            break;
                        } while(false);
                        _2899 = _3077;
                    }
                }
            }
            _2898 = _2899;
            break;
        }
        if (_2938)
        {
            _2899 += _2903;
        }
        if (_2929)
        {
            vec2 _3009 = _2899 - SceneMaterial_1.gUvParams.data[2].xy;
            float _3010 = _3009.y;
            float _3013 = _3009.x;
            _2899 = vec2(((_3010 * _2900) + (_2901 * _3013)) + SceneMaterial_1.gUvParams.data[2].x, ((_3010 * _2901) - (_2900 * _3013)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _3029 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_3029)
        {
            vec2 _3220;
            do
            {
                vec3 _3221 = inPos;
                bool _3228 = _2962 == 3;
                if (_3228)
                {
                    _3221 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3234 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3239 = _3234.z;
                    _3221 = vec3(-_3234.x, -_3234.y, _3239);
                    if (abs(_3239) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4068 = _3221;
                        _4068.z = 9.9999997473787516355514526367188e-06;
                        _3221 = _4068;
                    }
                    else
                    {
                        if (_3221.z > 1.0)
                        {
                            vec3 _4066 = _3221;
                            _4066.z = 1.0;
                            _3221 = _4066;
                        }
                        else
                        {
                            if (_3221.z < (-1.0))
                            {
                                vec3 _4064 = _3221;
                                _4064.z = -1.0;
                                _3221 = _4064;
                            }
                        }
                    }
                    vec3 _3261 = _3221;
                    _3261.x = clamp(_3261.x, -1.0, 1.0);
                    _3221 = _3261;
                }
                if (_2962 == 0)
                {
                    if (_3221.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4072 = _3221;
                        _4072.z = 9.9999997473787516355514526367188e-06;
                        _3221 = _4072;
                    }
                    float _3299 = abs(_3221.z);
                    _3220 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3221.x) * 0.5) / _3299) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3221.y) * 0.5) / _3299) + 0.5);
                    break;
                }
                bool _3316 = _2962 == 1;
                bool _3222;
                if (_3316)
                {
                    _3222 = true;
                }
                else
                {
                    _3222 = _2962 == 2;
                }
                if (_3222)
                {
                    float _3223;
                    if (_3316)
                    {
                        _3223 = acos(_3221.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3223 = 1.0 - (_3221.z * 0.5);
                    }
                    float _3336 = acos(_3221.x);
                    float _3224;
                    if (_3221.y < 0.0)
                    {
                        _3224 = 6.28318500518798828125 - _3336;
                    }
                    else
                    {
                        _3224 = _3336;
                    }
                    _3220 = vec2(_3224 * 0.15915493667125701904296875, _3223);
                    break;
                }
                if (_3228)
                {
                    _3220 = vec2((_3221.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3221.z * 0.25));
                    break;
                }
                _3220 = _2899;
                break;
            } while(false);
            _2899 = _3220;
        }
        if (_2956)
        {
            float _3041 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3048 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2904;
            if (_3029)
            {
                _2904 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2904 = 0.00999999977648258209228515625;
            }
            vec2 _4074 = _2899;
            _4074.y = _4074.y + (((_3048 * _2901) - (_3041 * _2900)) * _2904);
            _4074.x = _4074.x + (((_3041 * _2901) + (_3048 * _2900)) * _2904);
            _2899 = _4074;
        }
        _2898 = _2899;
        break;
    } while(false);
    vec2 _3362;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3362 = _2898;
    }
    else
    {
        _3362 = vec2(0.0);
    }
    _3960 = _3362;
    vec2 _3374;
    do
    {
        vec2 _3375 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3374 = _3375;
            break;
        }
        bool _3403 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3405 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3376;
        float _3377;
        if (_3405)
        {
            float _3409 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3376 = sin(_3409);
            _3377 = cos(_3409);
        }
        else
        {
            _3376 = 0.0;
            _3377 = 1.0;
        }
        bool _3414 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3378;
        if (_3414)
        {
            if (_3403)
            {
                _3378 = _3405;
            }
            else
            {
                _3378 = false;
            }
            _3378 = !_3378;
        }
        else
        {
            _3378 = false;
        }
        vec2 _3379;
        if (_3378)
        {
            vec2 _3427 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3379 = _3427 - trunc(_3427);
        }
        else
        {
            _3379 = vec2(0.0);
        }
        bool _3432 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3432)
        {
            float _3434 = SceneFrame_1.gFrameTime.x * 4.5;
            _3376 = sin(_3434);
            _3377 = cos(_3434);
        }
        int _3438 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3403)
        {
            if (_3414)
            {
                _3375 += _3379;
            }
            else
            {
                if (_3405)
                {
                    vec2 _3451 = _3375 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3452 = _3451.y;
                    float _3455 = _3451.x;
                    _3375 = vec2(((_3452 * _3376) + (_3377 * _3455)) + SceneMaterial_1.gUvParams.data[3].x, ((_3452 * _3377) - (_3376 * _3455)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3553;
                        do
                        {
                            vec3 _3554 = inPos;
                            bool _3561 = _3438 == 3;
                            if (_3561)
                            {
                                _3554 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3567 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3572 = _3567.z;
                                _3554 = vec3(-_3567.x, -_3567.y, _3572);
                                if (abs(_3572) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4084 = _3554;
                                    _4084.z = 0.001000000047497451305389404296875;
                                    _3554 = _4084;
                                }
                                else
                                {
                                    if (_3554.z > 1.0)
                                    {
                                        vec3 _4082 = _3554;
                                        _4082.z = 1.0;
                                        _3554 = _4082;
                                    }
                                    else
                                    {
                                        if (_3554.z < (-1.0))
                                        {
                                            vec3 _4080 = _3554;
                                            _4080.z = -1.0;
                                            _3554 = _4080;
                                        }
                                    }
                                }
                                vec3 _3594 = _3554;
                                _3594.x = clamp(_3594.x, -1.0, 1.0);
                                _3554 = _3594;
                            }
                            if (_3438 == 0)
                            {
                                if (_3554.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4088 = _3554;
                                    _4088.z = 9.9999997473787516355514526367188e-06;
                                    _3554 = _4088;
                                }
                                float _3632 = abs(_3554.z);
                                _3553 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3554.x) * 0.5) / _3632) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3554.y) * 0.5) / _3632) + 0.5);
                                break;
                            }
                            bool _3649 = _3438 == 1;
                            bool _3555;
                            if (_3649)
                            {
                                _3555 = true;
                            }
                            else
                            {
                                _3555 = _3438 == 2;
                            }
                            if (_3555)
                            {
                                float _3556;
                                if (_3649)
                                {
                                    _3556 = acos(_3554.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3556 = 1.0 - (_3554.z * 0.5);
                                }
                                float _3669 = acos(_3554.x);
                                float _3557;
                                if (_3554.y < 0.0)
                                {
                                    _3557 = 6.28318500518798828125 - _3669;
                                }
                                else
                                {
                                    _3557 = _3669;
                                }
                                _3553 = vec2(_3557 * 0.15915493667125701904296875, _3556);
                                break;
                            }
                            if (_3561)
                            {
                                _3553 = vec2((_3554.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3554.z * 0.25));
                                break;
                            }
                            _3553 = _3375;
                            break;
                        } while(false);
                        _3375 = _3553;
                    }
                }
            }
            _3374 = _3375;
            break;
        }
        if (_3414)
        {
            _3375 += _3379;
        }
        if (_3405)
        {
            vec2 _3485 = _3375 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3486 = _3485.y;
            float _3489 = _3485.x;
            _3375 = vec2(((_3486 * _3376) + (_3377 * _3489)) + SceneMaterial_1.gUvParams.data[3].x, ((_3486 * _3377) - (_3376 * _3489)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3505 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3505)
        {
            vec2 _3696;
            do
            {
                vec3 _3697 = inPos;
                bool _3704 = _3438 == 3;
                if (_3704)
                {
                    _3697 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3710 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3715 = _3710.z;
                    _3697 = vec3(-_3710.x, -_3710.y, _3715);
                    if (abs(_3715) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4094 = _3697;
                        _4094.z = 9.9999997473787516355514526367188e-06;
                        _3697 = _4094;
                    }
                    else
                    {
                        if (_3697.z > 1.0)
                        {
                            vec3 _4092 = _3697;
                            _4092.z = 1.0;
                            _3697 = _4092;
                        }
                        else
                        {
                            if (_3697.z < (-1.0))
                            {
                                vec3 _4090 = _3697;
                                _4090.z = -1.0;
                                _3697 = _4090;
                            }
                        }
                    }
                    vec3 _3737 = _3697;
                    _3737.x = clamp(_3737.x, -1.0, 1.0);
                    _3697 = _3737;
                }
                if (_3438 == 0)
                {
                    if (_3697.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4098 = _3697;
                        _4098.z = 9.9999997473787516355514526367188e-06;
                        _3697 = _4098;
                    }
                    float _3775 = abs(_3697.z);
                    _3696 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3697.x) * 0.5) / _3775) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3697.y) * 0.5) / _3775) + 0.5);
                    break;
                }
                bool _3792 = _3438 == 1;
                bool _3698;
                if (_3792)
                {
                    _3698 = true;
                }
                else
                {
                    _3698 = _3438 == 2;
                }
                if (_3698)
                {
                    float _3699;
                    if (_3792)
                    {
                        _3699 = acos(_3697.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3699 = 1.0 - (_3697.z * 0.5);
                    }
                    float _3812 = acos(_3697.x);
                    float _3700;
                    if (_3697.y < 0.0)
                    {
                        _3700 = 6.28318500518798828125 - _3812;
                    }
                    else
                    {
                        _3700 = _3812;
                    }
                    _3696 = vec2(_3700 * 0.15915493667125701904296875, _3699);
                    break;
                }
                if (_3704)
                {
                    _3696 = vec2((_3697.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3697.z * 0.25));
                    break;
                }
                _3696 = _3375;
                break;
            } while(false);
            _3375 = _3696;
        }
        if (_3432)
        {
            float _3517 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3524 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3380;
            if (_3505)
            {
                _3380 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3380 = 0.00999999977648258209228515625;
            }
            vec2 _4100 = _3375;
            _4100.y = _4100.y + (((_3524 * _3377) - (_3517 * _3376)) * _3380);
            _4100.x = _4100.x + (((_3517 * _3377) + (_3524 * _3376)) * _3380);
            _3375 = _4100;
        }
        _3374 = _3375;
        break;
    } while(false);
    vec2 _3838;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3838 = _3374;
    }
    else
    {
        _3838 = vec2(0.0);
    }
    gl_Position = _3955;
    vDiffuse = _3956;
    vSpecular = _3957;
    vUv0 = _3958;
    vUv1 = _3959;
    vUv2 = _3960;
    vUv3 = _3838;
    vFog = _3962;
    gl_PointSize = 1.0;
}

