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
    vec4 _4011;
    vec4 _4012;
    vec4 _4013;
    vec2 _4014;
    vec2 _4015;
    vec2 _4016;
    float _4018;
    vec4 _4019;
    vec4 _4020;
    do
    {
        vec2 _4055 = vec2(0.0);
        vec2 _4056 = vec2(0.0);
        vec2 _4057 = vec2(0.0);
        float _4059 = 1.0;
        vec4 _1348 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w));
        vec4 _1352 = _1348 * mat4(vec4(SceneView_1.gProj.data[0].x, SceneView_1.gProj.data[1].x, SceneView_1.gProj.data[2].x, SceneView_1.gProj.data[3].x), vec4(SceneView_1.gProj.data[0].y, SceneView_1.gProj.data[1].y, SceneView_1.gProj.data[2].y, SceneView_1.gProj.data[3].y), vec4(SceneView_1.gProj.data[0].z, SceneView_1.gProj.data[1].z, SceneView_1.gProj.data[2].z, SceneView_1.gProj.data[3].z), vec4(SceneView_1.gProj.data[0].w, SceneView_1.gProj.data[1].w, SceneView_1.gProj.data[2].w, SceneView_1.gProj.data[3].w));
        vec4 _4052 = vec4(_1352.x, _1352.y * rhi.flipY, (2.0 * _1352.z) - _1352.w, _1352.w);
        vec4 _4060 = vec4(_1352.xy - (SceneView_1.gViewMotion.xy * _1352.w), _1352.zw);
        vec4 _4061 = (vec4(inPos, 1.0) * mat4(vec4(SceneObject_1.gPrevWorld.data[0].x, SceneObject_1.gPrevWorld.data[1].x, SceneObject_1.gPrevWorld.data[2].x, SceneObject_1.gPrevWorld.data[3].x), vec4(SceneObject_1.gPrevWorld.data[0].y, SceneObject_1.gPrevWorld.data[1].y, SceneObject_1.gPrevWorld.data[2].y, SceneObject_1.gPrevWorld.data[3].y), vec4(SceneObject_1.gPrevWorld.data[0].z, SceneObject_1.gPrevWorld.data[1].z, SceneObject_1.gPrevWorld.data[2].z, SceneObject_1.gPrevWorld.data[3].z), vec4(SceneObject_1.gPrevWorld.data[0].w, SceneObject_1.gPrevWorld.data[1].w, SceneObject_1.gPrevWorld.data[2].w, SceneObject_1.gPrevWorld.data[3].w))) * mat4(vec4(SceneView_1.gPrevViewProj.data[0].x, SceneView_1.gPrevViewProj.data[1].x, SceneView_1.gPrevViewProj.data[2].x, SceneView_1.gPrevViewProj.data[3].x), vec4(SceneView_1.gPrevViewProj.data[0].y, SceneView_1.gPrevViewProj.data[1].y, SceneView_1.gPrevViewProj.data[2].y, SceneView_1.gPrevViewProj.data[3].y), vec4(SceneView_1.gPrevViewProj.data[0].z, SceneView_1.gPrevViewProj.data[1].z, SceneView_1.gPrevViewProj.data[2].z, SceneView_1.gPrevViewProj.data[3].z), vec4(SceneView_1.gPrevViewProj.data[0].w, SceneView_1.gPrevViewProj.data[1].w, SceneView_1.gPrevViewProj.data[2].w, SceneView_1.gPrevViewProj.data[3].w));
        if ((SceneObject_1.gObjectFlags.w & 1) != 0)
        {
            _4059 = clamp((SceneEnvironment_1.gFogRange.y - abs(_1348.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        vec4 _4053;
        vec4 _4054;
        if (SceneMaterial_1.gMatFlags.x == 0)
        {
            _4053 = vec4(1.0);
            _4054 = vec4(0.0);
            if (SceneEnvironment_1.gCabDimming.x != 0.0)
            {
                vec4 _1386 = _4053;
                vec3 _1391 = _1386.xyz * (1.0 - SceneEnvironment_1.gCabDimming.x);
                vec4 _4147 = _1386;
                _4147.x = _1391.x;
                _4147.y = _1391.y;
                _4147.z = _1391.z;
                _4053 = _4147;
            }
            _4011 = _4052;
            _4012 = _4053;
            _4013 = _4054;
            _4014 = _4055;
            _4015 = _4056;
            _4016 = _4057;
            _4018 = _4059;
            _4019 = _4060;
            _4020 = _4061;
            break;
        }
        vec3 _1322;
        if (SceneObject_1.gObjectFlags.y != 0)
        {
            _1322 = ((vec4(inNormal, 0.0) * mat4(vec4(SceneObject_1.gWorld.data[0].x, SceneObject_1.gWorld.data[1].x, SceneObject_1.gWorld.data[2].x, SceneObject_1.gWorld.data[3].x), vec4(SceneObject_1.gWorld.data[0].y, SceneObject_1.gWorld.data[1].y, SceneObject_1.gWorld.data[2].y, SceneObject_1.gWorld.data[3].y), vec4(SceneObject_1.gWorld.data[0].z, SceneObject_1.gWorld.data[1].z, SceneObject_1.gWorld.data[2].z, SceneObject_1.gWorld.data[3].z), vec4(SceneObject_1.gWorld.data[0].w, SceneObject_1.gWorld.data[1].w, SceneObject_1.gWorld.data[2].w, SceneObject_1.gWorld.data[3].w))) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        }
        else
        {
            _1322 = vec3(0.0);
        }
        vec4 _1945;
        do
        {
            if (SceneMaterial_1.gMatSources.x == 1)
            {
                _1945 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.x == 2)
            {
                _1945 = vec4(0.0);
                break;
            }
            _1945 = SceneMaterial_1.gMatDiffuse;
            break;
        } while(false);
        vec4 _1958;
        do
        {
            if (SceneMaterial_1.gMatSources.y == 1)
            {
                _1958 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.y == 2)
            {
                _1958 = vec4(0.0);
                break;
            }
            _1958 = SceneMaterial_1.gMatAmbient;
            break;
        } while(false);
        vec4 _1971;
        do
        {
            if (SceneMaterial_1.gMatSources.z == 1)
            {
                _1971 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.z == 2)
            {
                _1971 = vec4(0.0);
                break;
            }
            _1971 = SceneMaterial_1.gMatEmissive;
            break;
        } while(false);
        vec4 _1984;
        do
        {
            if (SceneMaterial_1.gMatSources.w == 1)
            {
                _1984 = vec4(1.0);
                break;
            }
            if (SceneMaterial_1.gMatSources.w == 2)
            {
                _1984 = vec4(0.0);
                break;
            }
            _1984 = SceneMaterial_1.gMatSpecular;
            break;
        } while(false);
        int _1326 = 0;
        vec3 _1323 = SceneEnvironment_1.gAmbient.xyz;
        vec3 _1324 = vec3(0.0);
        vec3 _1325 = vec3(0.0);
        vec3 _1454 = _1348.xyz;
        vec3 _1327;
        float _1328;
        bool _1329;
        vec3 _1330;
        float _1331;
        for (;;)
        {
            if (!(_1326 < 8))
            {
                break;
            }
            if (_1326 >= SceneEnvironment_1.gLightCount.x)
            {
                break;
            }
            int _1470 = _1326;
            int _1476 = int(SceneEnvironment_1.gLights.data[_1470].attenuation.w);
            bool _1479 = SceneEnvironment_1.gLights.data[_1470].spot.z != 0.0;
            if (_1479)
            {
                _1327 = SceneEnvironment_1.gLights.data[_1470].direction.xyz;
            }
            else
            {
                _1327 = (vec4(SceneEnvironment_1.gLights.data[_1470].direction.xyz, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
            }
            if (_1476 == 3)
            {
                _1330 = -normalize(_1327);
                _1331 = 1.0;
            }
            else
            {
                if (_1479)
                {
                    _1330 = SceneEnvironment_1.gLights.data[_1470].position.xyz;
                }
                else
                {
                    _1330 = (vec4(SceneEnvironment_1.gLights.data[_1470].position.xyz, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                }
                vec3 _1507 = _1330 - _1454;
                float _1509 = max(length(_1507), 9.9999999747524270787835121154785e-07);
                vec3 _1511 = _1507 / vec3(_1509);
                if (_1509 > SceneEnvironment_1.gLights.data[_1470].position.w)
                {
                    _1328 = 0.0;
                }
                else
                {
                    _1328 = 1.0 / max((SceneEnvironment_1.gLights.data[_1470].attenuation.x + (SceneEnvironment_1.gLights.data[_1470].attenuation.y * _1509)) + ((SceneEnvironment_1.gLights.data[_1470].attenuation.z * _1509) * _1509), 9.9999999747524270787835121154785e-07);
                }
                if (_1476 == 2)
                {
                    float _1535 = dot(-_1511, normalize(_1327));
                    if (_1535 <= SceneEnvironment_1.gLights.data[_1470].spot.y)
                    {
                        _1331 = 0.0;
                    }
                    else
                    {
                        if (_1535 < SceneEnvironment_1.gLights.data[_1470].spot.x)
                        {
                            _1331 = _1328 * pow(max((_1535 - SceneEnvironment_1.gLights.data[_1470].spot.y) / max(SceneEnvironment_1.gLights.data[_1470].spot.x - SceneEnvironment_1.gLights.data[_1470].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneEnvironment_1.gLights.data[_1470].direction.w);
                        }
                        else
                        {
                            _1331 = _1328;
                        }
                    }
                }
                else
                {
                    _1331 = _1328;
                }
                _1330 = _1511;
            }
            float _1566 = max(dot(_1322, _1330), 0.0);
            if (_54)
            {
                _1329 = _1566 > 0.0;
            }
            else
            {
                _1329 = false;
            }
            if (_1329)
            {
                _1325 += ((SceneEnvironment_1.gLights.data[_1470].specular.xyz * pow(max(dot(_1322, normalize(_1330 + vec3(0.0, 0.0, -1.0))), 0.0), max(SceneMaterial_1.gMatParams.x, 9.9999997473787516355514526367188e-05))) * _1331);
            }
            _1326++;
            _1323 += (SceneEnvironment_1.gLights.data[_1470].ambient.xyz * _1331);
            _1324 += ((SceneEnvironment_1.gLights.data[_1470].diffuse.xyz * _1566) * _1331);
            continue;
        }
        if (SceneEnvironment_1.gCabDimming.x == 0.0)
        {
            _1329 = SceneEnvironment_1.gCabDimming.y == 0.0;
        }
        else
        {
            _1329 = false;
        }
        if (_1329)
        {
            vec3 _2068 = clamp((_1971.xyz + (_1958.xyz * _1323)) + (_1945.xyz * _1324), vec3(0.0), vec3(1.0));
            vec4 _4158 = _4053;
            _4158.x = _2068.x;
            _4158.y = _2068.y;
            _4158.z = _2068.z;
            _4053 = _4158;
        }
        else
        {
            vec3 _1636 = min(clamp(((_1971.xyz + (_1958.xyz * _1323)) * (1.0 - SceneEnvironment_1.gCabDimming.x)) + (_1945.xyz * _1324), vec3(0.0), vec3(1.0)), vec3(1.0 - SceneEnvironment_1.gCabDimming.y));
            vec4 _4152 = _4053;
            _4152.x = _1636.x;
            _4152.y = _1636.y;
            _4152.z = _1636.z;
            _4053 = _4152;
        }
        vec4 _4164 = _4053;
        _4164.w = _1945.w;
        _4053 = _4164;
        if (fade >= 0)
        {
            _1329 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _1329 = false;
        }
        if (_1329)
        {
            float _1669 = (SceneMaterial_1.gMatParams.z * float(fade)) * 0.0039215688593685626983642578125;
            if (_1669 > 0.9900000095367431640625)
            {
                _1328 = 1.0;
            }
            else
            {
                _1328 = _1669;
            }
            vec4 _4166 = _4053;
            _4166.w = _1328;
            _4053 = _4166;
        }
        vec3 _2071 = clamp(_1984.xyz * _1325, vec3(0.0), vec3(1.0));
        if (SceneEnvironment_1.gCabDimming.z != 0.0)
        {
            _1329 = true;
        }
        else
        {
            _1329 = SceneEnvironment_1.gCabDimming.x != 0.0;
        }
        if (_1329)
        {
            _1329 = true;
        }
        else
        {
            _1329 = SceneEnvironment_1.gCabDimming.y != 0.0;
        }
        if (_1329)
        {
            _1327 = min(_2071, max((vec3(1.0) - vec3(SceneEnvironment_1.gCabDimming.y)) - _4053.xyz, vec3(0.0)));
        }
        else
        {
            _1327 = _2071;
        }
        vec4 _1709 = vec4(_1327, 0.0);
        _4054 = _1709;
        _4011 = _4052;
        _4012 = _4053;
        _4013 = _1709;
        _4014 = _4055;
        _4015 = _4056;
        _4016 = _4057;
        _4018 = _4059;
        _4019 = _4060;
        _4020 = _4061;
        break;
    } while(false);
    vec4 _4115 = _4011;
    vec4 _4116 = _4012;
    vec4 _4117 = _4013;
    vec2 _4118 = _4014;
    vec2 _4119 = _4015;
    vec2 _4120 = _4016;
    float _4122 = _4018;
    vec4 _4123 = _4019;
    vec4 _4124 = _4020;
    vec2 _2086;
    do
    {
        vec2 _2087 = inUv0;
        if (SceneMaterial_1.gUvMode.x == 0)
        {
            _2086 = _2087;
            break;
        }
        bool _2115 = (SceneMaterial_1.gUvMode.x & 16) != 0;
        bool _2117 = (SceneMaterial_1.gUvMode.x & 2) != 0;
        float _2088;
        float _2089;
        if (_2117)
        {
            float _2121 = SceneMaterial_1.gUvMove.data[0].z * SceneFrame_1.gFrameTime.x;
            _2088 = sin(_2121);
            _2089 = cos(_2121);
        }
        else
        {
            _2088 = 0.0;
            _2089 = 1.0;
        }
        bool _2126 = (SceneMaterial_1.gUvMode.x & 1) != 0;
        bool _2090;
        if (_2126)
        {
            if (_2115)
            {
                _2090 = _2117;
            }
            else
            {
                _2090 = false;
            }
            _2090 = !_2090;
        }
        else
        {
            _2090 = false;
        }
        vec2 _2091;
        if (_2090)
        {
            vec2 _2139 = SceneMaterial_1.gUvMove.data[0].xy * SceneFrame_1.gFrameTime.x;
            _2091 = _2139 - trunc(_2139);
        }
        else
        {
            _2091 = vec2(0.0);
        }
        bool _2144 = (SceneMaterial_1.gUvMode.x & 8) != 0;
        if (_2144)
        {
            float _2146 = SceneFrame_1.gFrameTime.x * 4.5;
            _2088 = sin(_2146);
            _2089 = cos(_2146);
        }
        int _2150 = SceneMaterial_1.gUvMode.x >> 8;
        if (_2115)
        {
            if (_2126)
            {
                _2087 += _2091;
            }
            else
            {
                if (_2117)
                {
                    vec2 _2163 = _2087 - SceneMaterial_1.gUvParams.data[0].xy;
                    float _2164 = _2163.y;
                    float _2167 = _2163.x;
                    _2087 = vec2(((_2164 * _2088) + (_2089 * _2167)) + SceneMaterial_1.gUvParams.data[0].x, ((_2164 * _2089) - (_2088 * _2167)) + SceneMaterial_1.gUvParams.data[0].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.x & 4) != 0)
                    {
                        vec2 _2265;
                        do
                        {
                            vec3 _2266 = inPos;
                            bool _2273 = _2150 == 3;
                            if (_2273)
                            {
                                _2266 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2279 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2284 = _2279.z;
                                _2266 = vec3(-_2279.x, -_2279.y, _2284);
                                if (abs(_2284) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4172 = _2266;
                                    _4172.z = 0.001000000047497451305389404296875;
                                    _2266 = _4172;
                                }
                                else
                                {
                                    if (_2266.z > 1.0)
                                    {
                                        vec3 _4170 = _2266;
                                        _4170.z = 1.0;
                                        _2266 = _4170;
                                    }
                                    else
                                    {
                                        if (_2266.z < (-1.0))
                                        {
                                            vec3 _4168 = _2266;
                                            _4168.z = -1.0;
                                            _2266 = _4168;
                                        }
                                    }
                                }
                                vec3 _2306 = _2266;
                                _2306.x = clamp(_2306.x, -1.0, 1.0);
                                _2266 = _2306;
                            }
                            if (_2150 == 0)
                            {
                                if (_2266.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4176 = _2266;
                                    _4176.z = 9.9999997473787516355514526367188e-06;
                                    _2266 = _4176;
                                }
                                float _2344 = abs(_2266.z);
                                _2265 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2266.x) * 0.5) / _2344) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2266.y) * 0.5) / _2344) + 0.5);
                                break;
                            }
                            bool _2361 = _2150 == 1;
                            bool _2267;
                            if (_2361)
                            {
                                _2267 = true;
                            }
                            else
                            {
                                _2267 = _2150 == 2;
                            }
                            if (_2267)
                            {
                                float _2268;
                                if (_2361)
                                {
                                    _2268 = acos(_2266.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2268 = 1.0 - (_2266.z * 0.5);
                                }
                                float _2381 = acos(_2266.x);
                                float _2269;
                                if (_2266.y < 0.0)
                                {
                                    _2269 = 6.28318500518798828125 - _2381;
                                }
                                else
                                {
                                    _2269 = _2381;
                                }
                                _2265 = vec2(_2269 * 0.15915493667125701904296875, _2268);
                                break;
                            }
                            if (_2273)
                            {
                                _2265 = vec2((_2266.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2266.z * 0.25));
                                break;
                            }
                            _2265 = _2087;
                            break;
                        } while(false);
                        _2087 = _2265;
                    }
                }
            }
            _2086 = _2087;
            break;
        }
        if (_2126)
        {
            _2087 += _2091;
        }
        if (_2117)
        {
            vec2 _2197 = _2087 - SceneMaterial_1.gUvParams.data[0].xy;
            float _2198 = _2197.y;
            float _2201 = _2197.x;
            _2087 = vec2(((_2198 * _2088) + (_2089 * _2201)) + SceneMaterial_1.gUvParams.data[0].x, ((_2198 * _2089) - (_2088 * _2201)) + SceneMaterial_1.gUvParams.data[0].y);
        }
        bool _2217 = (SceneMaterial_1.gUvMode.x & 4) != 0;
        if (_2217)
        {
            vec2 _2408;
            do
            {
                vec3 _2409 = inPos;
                bool _2416 = _2150 == 3;
                if (_2416)
                {
                    _2409 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2422 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2427 = _2422.z;
                    _2409 = vec3(-_2422.x, -_2422.y, _2427);
                    if (abs(_2427) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4182 = _2409;
                        _4182.z = 9.9999997473787516355514526367188e-06;
                        _2409 = _4182;
                    }
                    else
                    {
                        if (_2409.z > 1.0)
                        {
                            vec3 _4180 = _2409;
                            _4180.z = 1.0;
                            _2409 = _4180;
                        }
                        else
                        {
                            if (_2409.z < (-1.0))
                            {
                                vec3 _4178 = _2409;
                                _4178.z = -1.0;
                                _2409 = _4178;
                            }
                        }
                    }
                    vec3 _2449 = _2409;
                    _2449.x = clamp(_2449.x, -1.0, 1.0);
                    _2409 = _2449;
                }
                if (_2150 == 0)
                {
                    if (_2409.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4186 = _2409;
                        _4186.z = 9.9999997473787516355514526367188e-06;
                        _2409 = _4186;
                    }
                    float _2487 = abs(_2409.z);
                    _2408 = vec2((((SceneMaterial_1.gUvParams.data[0].z * _2409.x) * 0.5) / _2487) + 0.5, (((SceneMaterial_1.gUvParams.data[0].w * _2409.y) * 0.5) / _2487) + 0.5);
                    break;
                }
                bool _2504 = _2150 == 1;
                bool _2410;
                if (_2504)
                {
                    _2410 = true;
                }
                else
                {
                    _2410 = _2150 == 2;
                }
                if (_2410)
                {
                    float _2411;
                    if (_2504)
                    {
                        _2411 = acos(_2409.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2411 = 1.0 - (_2409.z * 0.5);
                    }
                    float _2524 = acos(_2409.x);
                    float _2412;
                    if (_2409.y < 0.0)
                    {
                        _2412 = 6.28318500518798828125 - _2524;
                    }
                    else
                    {
                        _2412 = _2524;
                    }
                    _2408 = vec2(_2412 * 0.15915493667125701904296875, _2411);
                    break;
                }
                if (_2416)
                {
                    _2408 = vec2((_2409.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2409.z * 0.25));
                    break;
                }
                _2408 = _2087;
                break;
            } while(false);
            _2087 = _2408;
        }
        if (_2144)
        {
            float _2229 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2236 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2092;
            if (_2217)
            {
                _2092 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2092 = 0.00999999977648258209228515625;
            }
            vec2 _4188 = _2087;
            _4188.y = _4188.y + (((_2236 * _2089) - (_2229 * _2088)) * _2092);
            _4188.x = _4188.x + (((_2229 * _2089) + (_2236 * _2088)) * _2092);
            _2087 = _4188;
        }
        _2086 = _2087;
        break;
    } while(false);
    vec2 _2550;
    if (0 < SceneObject_1.gObjectFlags.z)
    {
        _2550 = _2086;
    }
    else
    {
        _2550 = vec2(0.0);
    }
    _4118 = _2550;
    vec2 _2562;
    do
    {
        vec2 _2563 = inUv1;
        if (SceneMaterial_1.gUvMode.y == 0)
        {
            _2562 = _2563;
            break;
        }
        bool _2591 = (SceneMaterial_1.gUvMode.y & 16) != 0;
        bool _2593 = (SceneMaterial_1.gUvMode.y & 2) != 0;
        float _2564;
        float _2565;
        if (_2593)
        {
            float _2597 = SceneMaterial_1.gUvMove.data[1].z * SceneFrame_1.gFrameTime.x;
            _2564 = sin(_2597);
            _2565 = cos(_2597);
        }
        else
        {
            _2564 = 0.0;
            _2565 = 1.0;
        }
        bool _2602 = (SceneMaterial_1.gUvMode.y & 1) != 0;
        bool _2566;
        if (_2602)
        {
            if (_2591)
            {
                _2566 = _2593;
            }
            else
            {
                _2566 = false;
            }
            _2566 = !_2566;
        }
        else
        {
            _2566 = false;
        }
        vec2 _2567;
        if (_2566)
        {
            vec2 _2615 = SceneMaterial_1.gUvMove.data[1].xy * SceneFrame_1.gFrameTime.x;
            _2567 = _2615 - trunc(_2615);
        }
        else
        {
            _2567 = vec2(0.0);
        }
        bool _2620 = (SceneMaterial_1.gUvMode.y & 8) != 0;
        if (_2620)
        {
            float _2622 = SceneFrame_1.gFrameTime.x * 4.5;
            _2564 = sin(_2622);
            _2565 = cos(_2622);
        }
        int _2626 = SceneMaterial_1.gUvMode.y >> 8;
        if (_2591)
        {
            if (_2602)
            {
                _2563 += _2567;
            }
            else
            {
                if (_2593)
                {
                    vec2 _2639 = _2563 - SceneMaterial_1.gUvParams.data[1].xy;
                    float _2640 = _2639.y;
                    float _2643 = _2639.x;
                    _2563 = vec2(((_2640 * _2564) + (_2565 * _2643)) + SceneMaterial_1.gUvParams.data[1].x, ((_2640 * _2565) - (_2564 * _2643)) + SceneMaterial_1.gUvParams.data[1].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.y & 4) != 0)
                    {
                        vec2 _2741;
                        do
                        {
                            vec3 _2742 = inPos;
                            bool _2749 = _2626 == 3;
                            if (_2749)
                            {
                                _2742 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _2755 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _2760 = _2755.z;
                                _2742 = vec3(-_2755.x, -_2755.y, _2760);
                                if (abs(_2760) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4198 = _2742;
                                    _4198.z = 0.001000000047497451305389404296875;
                                    _2742 = _4198;
                                }
                                else
                                {
                                    if (_2742.z > 1.0)
                                    {
                                        vec3 _4196 = _2742;
                                        _4196.z = 1.0;
                                        _2742 = _4196;
                                    }
                                    else
                                    {
                                        if (_2742.z < (-1.0))
                                        {
                                            vec3 _4194 = _2742;
                                            _4194.z = -1.0;
                                            _2742 = _4194;
                                        }
                                    }
                                }
                                vec3 _2782 = _2742;
                                _2782.x = clamp(_2782.x, -1.0, 1.0);
                                _2742 = _2782;
                            }
                            if (_2626 == 0)
                            {
                                if (_2742.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4202 = _2742;
                                    _4202.z = 9.9999997473787516355514526367188e-06;
                                    _2742 = _4202;
                                }
                                float _2820 = abs(_2742.z);
                                _2741 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2742.x) * 0.5) / _2820) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2742.y) * 0.5) / _2820) + 0.5);
                                break;
                            }
                            bool _2837 = _2626 == 1;
                            bool _2743;
                            if (_2837)
                            {
                                _2743 = true;
                            }
                            else
                            {
                                _2743 = _2626 == 2;
                            }
                            if (_2743)
                            {
                                float _2744;
                                if (_2837)
                                {
                                    _2744 = acos(_2742.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _2744 = 1.0 - (_2742.z * 0.5);
                                }
                                float _2857 = acos(_2742.x);
                                float _2745;
                                if (_2742.y < 0.0)
                                {
                                    _2745 = 6.28318500518798828125 - _2857;
                                }
                                else
                                {
                                    _2745 = _2857;
                                }
                                _2741 = vec2(_2745 * 0.15915493667125701904296875, _2744);
                                break;
                            }
                            if (_2749)
                            {
                                _2741 = vec2((_2742.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2742.z * 0.25));
                                break;
                            }
                            _2741 = _2563;
                            break;
                        } while(false);
                        _2563 = _2741;
                    }
                }
            }
            _2562 = _2563;
            break;
        }
        if (_2602)
        {
            _2563 += _2567;
        }
        if (_2593)
        {
            vec2 _2673 = _2563 - SceneMaterial_1.gUvParams.data[1].xy;
            float _2674 = _2673.y;
            float _2677 = _2673.x;
            _2563 = vec2(((_2674 * _2564) + (_2565 * _2677)) + SceneMaterial_1.gUvParams.data[1].x, ((_2674 * _2565) - (_2564 * _2677)) + SceneMaterial_1.gUvParams.data[1].y);
        }
        bool _2693 = (SceneMaterial_1.gUvMode.y & 4) != 0;
        if (_2693)
        {
            vec2 _2884;
            do
            {
                vec3 _2885 = inPos;
                bool _2892 = _2626 == 3;
                if (_2892)
                {
                    _2885 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _2898 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _2903 = _2898.z;
                    _2885 = vec3(-_2898.x, -_2898.y, _2903);
                    if (abs(_2903) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4208 = _2885;
                        _4208.z = 9.9999997473787516355514526367188e-06;
                        _2885 = _4208;
                    }
                    else
                    {
                        if (_2885.z > 1.0)
                        {
                            vec3 _4206 = _2885;
                            _4206.z = 1.0;
                            _2885 = _4206;
                        }
                        else
                        {
                            if (_2885.z < (-1.0))
                            {
                                vec3 _4204 = _2885;
                                _4204.z = -1.0;
                                _2885 = _4204;
                            }
                        }
                    }
                    vec3 _2925 = _2885;
                    _2925.x = clamp(_2925.x, -1.0, 1.0);
                    _2885 = _2925;
                }
                if (_2626 == 0)
                {
                    if (_2885.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4212 = _2885;
                        _4212.z = 9.9999997473787516355514526367188e-06;
                        _2885 = _4212;
                    }
                    float _2963 = abs(_2885.z);
                    _2884 = vec2((((SceneMaterial_1.gUvParams.data[1].z * _2885.x) * 0.5) / _2963) + 0.5, (((SceneMaterial_1.gUvParams.data[1].w * _2885.y) * 0.5) / _2963) + 0.5);
                    break;
                }
                bool _2980 = _2626 == 1;
                bool _2886;
                if (_2980)
                {
                    _2886 = true;
                }
                else
                {
                    _2886 = _2626 == 2;
                }
                if (_2886)
                {
                    float _2887;
                    if (_2980)
                    {
                        _2887 = acos(_2885.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _2887 = 1.0 - (_2885.z * 0.5);
                    }
                    float _3000 = acos(_2885.x);
                    float _2888;
                    if (_2885.y < 0.0)
                    {
                        _2888 = 6.28318500518798828125 - _3000;
                    }
                    else
                    {
                        _2888 = _3000;
                    }
                    _2884 = vec2(_2888 * 0.15915493667125701904296875, _2887);
                    break;
                }
                if (_2892)
                {
                    _2884 = vec2((_2885.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_2885.z * 0.25));
                    break;
                }
                _2884 = _2563;
                break;
            } while(false);
            _2563 = _2884;
        }
        if (_2620)
        {
            float _2705 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _2712 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _2568;
            if (_2693)
            {
                _2568 = 0.00124999997206032276153564453125;
            }
            else
            {
                _2568 = 0.00999999977648258209228515625;
            }
            vec2 _4214 = _2563;
            _4214.y = _4214.y + (((_2712 * _2565) - (_2705 * _2564)) * _2568);
            _4214.x = _4214.x + (((_2705 * _2565) + (_2712 * _2564)) * _2568);
            _2563 = _4214;
        }
        _2562 = _2563;
        break;
    } while(false);
    vec2 _3026;
    if (1 < SceneObject_1.gObjectFlags.z)
    {
        _3026 = _2562;
    }
    else
    {
        _3026 = vec2(0.0);
    }
    _4119 = _3026;
    vec2 _3038;
    do
    {
        vec2 _3039 = inUv2;
        if (SceneMaterial_1.gUvMode.z == 0)
        {
            _3038 = _3039;
            break;
        }
        bool _3067 = (SceneMaterial_1.gUvMode.z & 16) != 0;
        bool _3069 = (SceneMaterial_1.gUvMode.z & 2) != 0;
        float _3040;
        float _3041;
        if (_3069)
        {
            float _3073 = SceneMaterial_1.gUvMove.data[2].z * SceneFrame_1.gFrameTime.x;
            _3040 = sin(_3073);
            _3041 = cos(_3073);
        }
        else
        {
            _3040 = 0.0;
            _3041 = 1.0;
        }
        bool _3078 = (SceneMaterial_1.gUvMode.z & 1) != 0;
        bool _3042;
        if (_3078)
        {
            if (_3067)
            {
                _3042 = _3069;
            }
            else
            {
                _3042 = false;
            }
            _3042 = !_3042;
        }
        else
        {
            _3042 = false;
        }
        vec2 _3043;
        if (_3042)
        {
            vec2 _3091 = SceneMaterial_1.gUvMove.data[2].xy * SceneFrame_1.gFrameTime.x;
            _3043 = _3091 - trunc(_3091);
        }
        else
        {
            _3043 = vec2(0.0);
        }
        bool _3096 = (SceneMaterial_1.gUvMode.z & 8) != 0;
        if (_3096)
        {
            float _3098 = SceneFrame_1.gFrameTime.x * 4.5;
            _3040 = sin(_3098);
            _3041 = cos(_3098);
        }
        int _3102 = SceneMaterial_1.gUvMode.z >> 8;
        if (_3067)
        {
            if (_3078)
            {
                _3039 += _3043;
            }
            else
            {
                if (_3069)
                {
                    vec2 _3115 = _3039 - SceneMaterial_1.gUvParams.data[2].xy;
                    float _3116 = _3115.y;
                    float _3119 = _3115.x;
                    _3039 = vec2(((_3116 * _3040) + (_3041 * _3119)) + SceneMaterial_1.gUvParams.data[2].x, ((_3116 * _3041) - (_3040 * _3119)) + SceneMaterial_1.gUvParams.data[2].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.z & 4) != 0)
                    {
                        vec2 _3217;
                        do
                        {
                            vec3 _3218 = inPos;
                            bool _3225 = _3102 == 3;
                            if (_3225)
                            {
                                _3218 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3231 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3236 = _3231.z;
                                _3218 = vec3(-_3231.x, -_3231.y, _3236);
                                if (abs(_3236) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4224 = _3218;
                                    _4224.z = 0.001000000047497451305389404296875;
                                    _3218 = _4224;
                                }
                                else
                                {
                                    if (_3218.z > 1.0)
                                    {
                                        vec3 _4222 = _3218;
                                        _4222.z = 1.0;
                                        _3218 = _4222;
                                    }
                                    else
                                    {
                                        if (_3218.z < (-1.0))
                                        {
                                            vec3 _4220 = _3218;
                                            _4220.z = -1.0;
                                            _3218 = _4220;
                                        }
                                    }
                                }
                                vec3 _3258 = _3218;
                                _3258.x = clamp(_3258.x, -1.0, 1.0);
                                _3218 = _3258;
                            }
                            if (_3102 == 0)
                            {
                                if (_3218.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4228 = _3218;
                                    _4228.z = 9.9999997473787516355514526367188e-06;
                                    _3218 = _4228;
                                }
                                float _3296 = abs(_3218.z);
                                _3217 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3218.x) * 0.5) / _3296) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3218.y) * 0.5) / _3296) + 0.5);
                                break;
                            }
                            bool _3313 = _3102 == 1;
                            bool _3219;
                            if (_3313)
                            {
                                _3219 = true;
                            }
                            else
                            {
                                _3219 = _3102 == 2;
                            }
                            if (_3219)
                            {
                                float _3220;
                                if (_3313)
                                {
                                    _3220 = acos(_3218.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3220 = 1.0 - (_3218.z * 0.5);
                                }
                                float _3333 = acos(_3218.x);
                                float _3221;
                                if (_3218.y < 0.0)
                                {
                                    _3221 = 6.28318500518798828125 - _3333;
                                }
                                else
                                {
                                    _3221 = _3333;
                                }
                                _3217 = vec2(_3221 * 0.15915493667125701904296875, _3220);
                                break;
                            }
                            if (_3225)
                            {
                                _3217 = vec2((_3218.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3218.z * 0.25));
                                break;
                            }
                            _3217 = _3039;
                            break;
                        } while(false);
                        _3039 = _3217;
                    }
                }
            }
            _3038 = _3039;
            break;
        }
        if (_3078)
        {
            _3039 += _3043;
        }
        if (_3069)
        {
            vec2 _3149 = _3039 - SceneMaterial_1.gUvParams.data[2].xy;
            float _3150 = _3149.y;
            float _3153 = _3149.x;
            _3039 = vec2(((_3150 * _3040) + (_3041 * _3153)) + SceneMaterial_1.gUvParams.data[2].x, ((_3150 * _3041) - (_3040 * _3153)) + SceneMaterial_1.gUvParams.data[2].y);
        }
        bool _3169 = (SceneMaterial_1.gUvMode.z & 4) != 0;
        if (_3169)
        {
            vec2 _3360;
            do
            {
                vec3 _3361 = inPos;
                bool _3368 = _3102 == 3;
                if (_3368)
                {
                    _3361 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3374 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3379 = _3374.z;
                    _3361 = vec3(-_3374.x, -_3374.y, _3379);
                    if (abs(_3379) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4234 = _3361;
                        _4234.z = 9.9999997473787516355514526367188e-06;
                        _3361 = _4234;
                    }
                    else
                    {
                        if (_3361.z > 1.0)
                        {
                            vec3 _4232 = _3361;
                            _4232.z = 1.0;
                            _3361 = _4232;
                        }
                        else
                        {
                            if (_3361.z < (-1.0))
                            {
                                vec3 _4230 = _3361;
                                _4230.z = -1.0;
                                _3361 = _4230;
                            }
                        }
                    }
                    vec3 _3401 = _3361;
                    _3401.x = clamp(_3401.x, -1.0, 1.0);
                    _3361 = _3401;
                }
                if (_3102 == 0)
                {
                    if (_3361.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4238 = _3361;
                        _4238.z = 9.9999997473787516355514526367188e-06;
                        _3361 = _4238;
                    }
                    float _3439 = abs(_3361.z);
                    _3360 = vec2((((SceneMaterial_1.gUvParams.data[2].z * _3361.x) * 0.5) / _3439) + 0.5, (((SceneMaterial_1.gUvParams.data[2].w * _3361.y) * 0.5) / _3439) + 0.5);
                    break;
                }
                bool _3456 = _3102 == 1;
                bool _3362;
                if (_3456)
                {
                    _3362 = true;
                }
                else
                {
                    _3362 = _3102 == 2;
                }
                if (_3362)
                {
                    float _3363;
                    if (_3456)
                    {
                        _3363 = acos(_3361.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3363 = 1.0 - (_3361.z * 0.5);
                    }
                    float _3476 = acos(_3361.x);
                    float _3364;
                    if (_3361.y < 0.0)
                    {
                        _3364 = 6.28318500518798828125 - _3476;
                    }
                    else
                    {
                        _3364 = _3476;
                    }
                    _3360 = vec2(_3364 * 0.15915493667125701904296875, _3363);
                    break;
                }
                if (_3368)
                {
                    _3360 = vec2((_3361.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3361.z * 0.25));
                    break;
                }
                _3360 = _3039;
                break;
            } while(false);
            _3039 = _3360;
        }
        if (_3096)
        {
            float _3181 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3188 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3044;
            if (_3169)
            {
                _3044 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3044 = 0.00999999977648258209228515625;
            }
            vec2 _4240 = _3039;
            _4240.y = _4240.y + (((_3188 * _3041) - (_3181 * _3040)) * _3044);
            _4240.x = _4240.x + (((_3181 * _3041) + (_3188 * _3040)) * _3044);
            _3039 = _4240;
        }
        _3038 = _3039;
        break;
    } while(false);
    vec2 _3502;
    if (2 < SceneObject_1.gObjectFlags.z)
    {
        _3502 = _3038;
    }
    else
    {
        _3502 = vec2(0.0);
    }
    _4120 = _3502;
    vec2 _3514;
    do
    {
        vec2 _3515 = inUv3;
        if (SceneMaterial_1.gUvMode.w == 0)
        {
            _3514 = _3515;
            break;
        }
        bool _3543 = (SceneMaterial_1.gUvMode.w & 16) != 0;
        bool _3545 = (SceneMaterial_1.gUvMode.w & 2) != 0;
        float _3516;
        float _3517;
        if (_3545)
        {
            float _3549 = SceneMaterial_1.gUvMove.data[3].z * SceneFrame_1.gFrameTime.x;
            _3516 = sin(_3549);
            _3517 = cos(_3549);
        }
        else
        {
            _3516 = 0.0;
            _3517 = 1.0;
        }
        bool _3554 = (SceneMaterial_1.gUvMode.w & 1) != 0;
        bool _3518;
        if (_3554)
        {
            if (_3543)
            {
                _3518 = _3545;
            }
            else
            {
                _3518 = false;
            }
            _3518 = !_3518;
        }
        else
        {
            _3518 = false;
        }
        vec2 _3519;
        if (_3518)
        {
            vec2 _3567 = SceneMaterial_1.gUvMove.data[3].xy * SceneFrame_1.gFrameTime.x;
            _3519 = _3567 - trunc(_3567);
        }
        else
        {
            _3519 = vec2(0.0);
        }
        bool _3572 = (SceneMaterial_1.gUvMode.w & 8) != 0;
        if (_3572)
        {
            float _3574 = SceneFrame_1.gFrameTime.x * 4.5;
            _3516 = sin(_3574);
            _3517 = cos(_3574);
        }
        int _3578 = SceneMaterial_1.gUvMode.w >> 8;
        if (_3543)
        {
            if (_3554)
            {
                _3515 += _3519;
            }
            else
            {
                if (_3545)
                {
                    vec2 _3591 = _3515 - SceneMaterial_1.gUvParams.data[3].xy;
                    float _3592 = _3591.y;
                    float _3595 = _3591.x;
                    _3515 = vec2(((_3592 * _3516) + (_3517 * _3595)) + SceneMaterial_1.gUvParams.data[3].x, ((_3592 * _3517) - (_3516 * _3595)) + SceneMaterial_1.gUvParams.data[3].y);
                }
                else
                {
                    if ((SceneMaterial_1.gUvMode.w & 4) != 0)
                    {
                        vec2 _3693;
                        do
                        {
                            vec3 _3694 = inPos;
                            bool _3701 = _3578 == 3;
                            if (_3701)
                            {
                                _3694 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                            }
                            else
                            {
                                vec3 _3707 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                                float _3712 = _3707.z;
                                _3694 = vec3(-_3707.x, -_3707.y, _3712);
                                if (abs(_3712) < 0.001000000047497451305389404296875)
                                {
                                    vec3 _4250 = _3694;
                                    _4250.z = 0.001000000047497451305389404296875;
                                    _3694 = _4250;
                                }
                                else
                                {
                                    if (_3694.z > 1.0)
                                    {
                                        vec3 _4248 = _3694;
                                        _4248.z = 1.0;
                                        _3694 = _4248;
                                    }
                                    else
                                    {
                                        if (_3694.z < (-1.0))
                                        {
                                            vec3 _4246 = _3694;
                                            _4246.z = -1.0;
                                            _3694 = _4246;
                                        }
                                    }
                                }
                                vec3 _3734 = _3694;
                                _3734.x = clamp(_3734.x, -1.0, 1.0);
                                _3694 = _3734;
                            }
                            if (_3578 == 0)
                            {
                                if (_3694.z < 9.9999997473787516355514526367188e-06)
                                {
                                    vec3 _4254 = _3694;
                                    _4254.z = 9.9999997473787516355514526367188e-06;
                                    _3694 = _4254;
                                }
                                float _3772 = abs(_3694.z);
                                _3693 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3694.x) * 0.5) / _3772) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3694.y) * 0.5) / _3772) + 0.5);
                                break;
                            }
                            bool _3789 = _3578 == 1;
                            bool _3695;
                            if (_3789)
                            {
                                _3695 = true;
                            }
                            else
                            {
                                _3695 = _3578 == 2;
                            }
                            if (_3695)
                            {
                                float _3696;
                                if (_3789)
                                {
                                    _3696 = acos(_3694.z) * 0.6366198062896728515625;
                                }
                                else
                                {
                                    _3696 = 1.0 - (_3694.z * 0.5);
                                }
                                float _3809 = acos(_3694.x);
                                float _3697;
                                if (_3694.y < 0.0)
                                {
                                    _3697 = 6.28318500518798828125 - _3809;
                                }
                                else
                                {
                                    _3697 = _3809;
                                }
                                _3693 = vec2(_3697 * 0.15915493667125701904296875, _3696);
                                break;
                            }
                            if (_3701)
                            {
                                _3693 = vec2((_3694.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3694.z * 0.25));
                                break;
                            }
                            _3693 = _3515;
                            break;
                        } while(false);
                        _3515 = _3693;
                    }
                }
            }
            _3514 = _3515;
            break;
        }
        if (_3554)
        {
            _3515 += _3519;
        }
        if (_3545)
        {
            vec2 _3625 = _3515 - SceneMaterial_1.gUvParams.data[3].xy;
            float _3626 = _3625.y;
            float _3629 = _3625.x;
            _3515 = vec2(((_3626 * _3516) + (_3517 * _3629)) + SceneMaterial_1.gUvParams.data[3].x, ((_3626 * _3517) - (_3516 * _3629)) + SceneMaterial_1.gUvParams.data[3].y);
        }
        bool _3645 = (SceneMaterial_1.gUvMode.w & 4) != 0;
        if (_3645)
        {
            vec2 _3836;
            do
            {
                vec3 _3837 = inPos;
                bool _3844 = _3578 == 3;
                if (_3844)
                {
                    _3837 = (((SceneObject_1.gEnvMatrix.data[0].xyz * inPos.x) + (SceneObject_1.gEnvMatrix.data[1].xyz * inPos.y)) + (SceneObject_1.gEnvMatrix.data[2].xyz * inPos.z)) + SceneObject_1.gEnvMatrix.data[3].xyz;
                }
                else
                {
                    vec3 _3850 = normalize(SceneObject_1.gEnvCamera.xyz - inPos);
                    float _3855 = _3850.z;
                    _3837 = vec3(-_3850.x, -_3850.y, _3855);
                    if (abs(_3855) < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4260 = _3837;
                        _4260.z = 9.9999997473787516355514526367188e-06;
                        _3837 = _4260;
                    }
                    else
                    {
                        if (_3837.z > 1.0)
                        {
                            vec3 _4258 = _3837;
                            _4258.z = 1.0;
                            _3837 = _4258;
                        }
                        else
                        {
                            if (_3837.z < (-1.0))
                            {
                                vec3 _4256 = _3837;
                                _4256.z = -1.0;
                                _3837 = _4256;
                            }
                        }
                    }
                    vec3 _3877 = _3837;
                    _3877.x = clamp(_3877.x, -1.0, 1.0);
                    _3837 = _3877;
                }
                if (_3578 == 0)
                {
                    if (_3837.z < 9.9999997473787516355514526367188e-06)
                    {
                        vec3 _4264 = _3837;
                        _4264.z = 9.9999997473787516355514526367188e-06;
                        _3837 = _4264;
                    }
                    float _3915 = abs(_3837.z);
                    _3836 = vec2((((SceneMaterial_1.gUvParams.data[3].z * _3837.x) * 0.5) / _3915) + 0.5, (((SceneMaterial_1.gUvParams.data[3].w * _3837.y) * 0.5) / _3915) + 0.5);
                    break;
                }
                bool _3932 = _3578 == 1;
                bool _3838;
                if (_3932)
                {
                    _3838 = true;
                }
                else
                {
                    _3838 = _3578 == 2;
                }
                if (_3838)
                {
                    float _3839;
                    if (_3932)
                    {
                        _3839 = acos(_3837.z) * 0.6366198062896728515625;
                    }
                    else
                    {
                        _3839 = 1.0 - (_3837.z * 0.5);
                    }
                    float _3952 = acos(_3837.x);
                    float _3840;
                    if (_3837.y < 0.0)
                    {
                        _3840 = 6.28318500518798828125 - _3952;
                    }
                    else
                    {
                        _3840 = _3952;
                    }
                    _3836 = vec2(_3840 * 0.15915493667125701904296875, _3839);
                    break;
                }
                if (_3844)
                {
                    _3836 = vec2((_3837.x * 0.14285714924335479736328125) + 0.5, 0.60000002384185791015625 - (_3837.z * 0.25));
                    break;
                }
                _3836 = _3515;
                break;
            } while(false);
            _3515 = _3836;
        }
        if (_3572)
        {
            float _3657 = sin(inPos.x * 2.51327419281005859375) + cos(inPos.y * 2.19911479949951171875);
            float _3664 = cos((inPos.y + inPos.x) * 0.942477762699127197265625) + sin((inPos.x - inPos.y) * 1.256637096405029296875);
            float _3520;
            if (_3645)
            {
                _3520 = 0.00124999997206032276153564453125;
            }
            else
            {
                _3520 = 0.00999999977648258209228515625;
            }
            vec2 _4266 = _3515;
            _4266.y = _4266.y + (((_3664 * _3517) - (_3657 * _3516)) * _3520);
            _4266.x = _4266.x + (((_3657 * _3517) + (_3664 * _3516)) * _3520);
            _3515 = _4266;
        }
        _3514 = _3515;
        break;
    } while(false);
    vec2 _3978;
    if (3 < SceneObject_1.gObjectFlags.z)
    {
        _3978 = _3514;
    }
    else
    {
        _3978 = vec2(0.0);
    }
    gl_Position = _4115;
    vDiffuse = _4116;
    vSpecular = _4117;
    vUv0 = _4118;
    vUv1 = _4119;
    vUv2 = _4120;
    vUv3 = _3978;
    vFog = _4122;
    vMotionCur = _4123;
    vMotionPrev = _4124;
    gl_PointSize = 1.0;
}

