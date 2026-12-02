#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_A2C=1 SCENE_DISCARD=1), не править
precision mediump float;
precision highp int;

#ifndef SPIRV_CROSS_CONSTANT_ID_0
#define SPIRV_CROSS_CONSTANT_ID_0 0
#endif
const int STAGES = SPIRV_CROSS_CONSTANT_ID_0;
#ifndef SPIRV_CROSS_CONSTANT_ID_11
#define SPIRV_CROSS_CONSTANT_ID_11 0
#endif
const int S0_TEX = SPIRV_CROSS_CONSTANT_ID_11;
#ifndef SPIRV_CROSS_CONSTANT_ID_10
#define SPIRV_CROSS_CONSTANT_ID_10 0
#endif
const int S0_UV = SPIRV_CROSS_CONSTANT_ID_10;
#ifndef SPIRV_CROSS_CONSTANT_ID_4
#define SPIRV_CROSS_CONSTANT_ID_4 0
#endif
const int S0_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_4;
#ifndef SPIRV_CROSS_CONSTANT_ID_19
#define SPIRV_CROSS_CONSTANT_ID_19 0
#endif
const int S1_TEX = SPIRV_CROSS_CONSTANT_ID_19;
#ifndef SPIRV_CROSS_CONSTANT_ID_18
#define SPIRV_CROSS_CONSTANT_ID_18 0
#endif
const int S1_UV = SPIRV_CROSS_CONSTANT_ID_18;

struct _Array_std140_vector_int_4_4
{
    ivec4 data[4];
};

struct _Array_std140_vector_float_4_4
{
    highp vec4 data[4];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_12
#define SPIRV_CROSS_CONSTANT_ID_12 0
#endif
const int S1_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_12;

struct Light_std140
{
    highp vec4 diffuse;
    highp vec4 specular;
    highp vec4 ambient;
    highp vec4 position;
    highp vec4 direction;
    highp vec4 attenuation;
    highp vec4 spot;
};

struct _Array_std140_Light8
{
    Light_std140 data[8];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_27
#define SPIRV_CROSS_CONSTANT_ID_27 0
#endif
const int S2_TEX = SPIRV_CROSS_CONSTANT_ID_27;
#ifndef SPIRV_CROSS_CONSTANT_ID_26
#define SPIRV_CROSS_CONSTANT_ID_26 0
#endif
const int S2_UV = SPIRV_CROSS_CONSTANT_ID_26;
#ifndef SPIRV_CROSS_CONSTANT_ID_20
#define SPIRV_CROSS_CONSTANT_ID_20 0
#endif
const int S2_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_20;
#ifndef SPIRV_CROSS_CONSTANT_ID_35
#define SPIRV_CROSS_CONSTANT_ID_35 0
#endif
const int S3_TEX = SPIRV_CROSS_CONSTANT_ID_35;
#ifndef SPIRV_CROSS_CONSTANT_ID_34
#define SPIRV_CROSS_CONSTANT_ID_34 0
#endif
const int S3_UV = SPIRV_CROSS_CONSTANT_ID_34;
#ifndef SPIRV_CROSS_CONSTANT_ID_5
#define SPIRV_CROSS_CONSTANT_ID_5 0
#endif
const int S0_COLOR_ARG1 = SPIRV_CROSS_CONSTANT_ID_5;
#ifndef SPIRV_CROSS_CONSTANT_ID_6
#define SPIRV_CROSS_CONSTANT_ID_6 0
#endif
const int S0_COLOR_ARG2 = SPIRV_CROSS_CONSTANT_ID_6;
#ifndef SPIRV_CROSS_CONSTANT_ID_7
#define SPIRV_CROSS_CONSTANT_ID_7 0
#endif
const int S0_ALPHA_OP = SPIRV_CROSS_CONSTANT_ID_7;
#ifndef SPIRV_CROSS_CONSTANT_ID_8
#define SPIRV_CROSS_CONSTANT_ID_8 0
#endif
const int S0_ALPHA_ARG1 = SPIRV_CROSS_CONSTANT_ID_8;
#ifndef SPIRV_CROSS_CONSTANT_ID_9
#define SPIRV_CROSS_CONSTANT_ID_9 0
#endif
const int S0_ALPHA_ARG2 = SPIRV_CROSS_CONSTANT_ID_9;
#ifndef SPIRV_CROSS_CONSTANT_ID_13
#define SPIRV_CROSS_CONSTANT_ID_13 0
#endif
const int S1_COLOR_ARG1 = SPIRV_CROSS_CONSTANT_ID_13;
#ifndef SPIRV_CROSS_CONSTANT_ID_14
#define SPIRV_CROSS_CONSTANT_ID_14 0
#endif
const int S1_COLOR_ARG2 = SPIRV_CROSS_CONSTANT_ID_14;
#ifndef SPIRV_CROSS_CONSTANT_ID_15
#define SPIRV_CROSS_CONSTANT_ID_15 0
#endif
const int S1_ALPHA_OP = SPIRV_CROSS_CONSTANT_ID_15;
#ifndef SPIRV_CROSS_CONSTANT_ID_16
#define SPIRV_CROSS_CONSTANT_ID_16 0
#endif
const int S1_ALPHA_ARG1 = SPIRV_CROSS_CONSTANT_ID_16;
#ifndef SPIRV_CROSS_CONSTANT_ID_17
#define SPIRV_CROSS_CONSTANT_ID_17 0
#endif
const int S1_ALPHA_ARG2 = SPIRV_CROSS_CONSTANT_ID_17;
#ifndef SPIRV_CROSS_CONSTANT_ID_21
#define SPIRV_CROSS_CONSTANT_ID_21 0
#endif
const int S2_COLOR_ARG1 = SPIRV_CROSS_CONSTANT_ID_21;
#ifndef SPIRV_CROSS_CONSTANT_ID_22
#define SPIRV_CROSS_CONSTANT_ID_22 0
#endif
const int S2_COLOR_ARG2 = SPIRV_CROSS_CONSTANT_ID_22;
#ifndef SPIRV_CROSS_CONSTANT_ID_23
#define SPIRV_CROSS_CONSTANT_ID_23 0
#endif
const int S2_ALPHA_OP = SPIRV_CROSS_CONSTANT_ID_23;
#ifndef SPIRV_CROSS_CONSTANT_ID_24
#define SPIRV_CROSS_CONSTANT_ID_24 0
#endif
const int S2_ALPHA_ARG1 = SPIRV_CROSS_CONSTANT_ID_24;
#ifndef SPIRV_CROSS_CONSTANT_ID_25
#define SPIRV_CROSS_CONSTANT_ID_25 0
#endif
const int S2_ALPHA_ARG2 = SPIRV_CROSS_CONSTANT_ID_25;
#ifndef SPIRV_CROSS_CONSTANT_ID_28
#define SPIRV_CROSS_CONSTANT_ID_28 0
#endif
const int S3_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_28;
#ifndef SPIRV_CROSS_CONSTANT_ID_29
#define SPIRV_CROSS_CONSTANT_ID_29 0
#endif
const int S3_COLOR_ARG1 = SPIRV_CROSS_CONSTANT_ID_29;
#ifndef SPIRV_CROSS_CONSTANT_ID_30
#define SPIRV_CROSS_CONSTANT_ID_30 0
#endif
const int S3_COLOR_ARG2 = SPIRV_CROSS_CONSTANT_ID_30;
#ifndef SPIRV_CROSS_CONSTANT_ID_31
#define SPIRV_CROSS_CONSTANT_ID_31 0
#endif
const int S3_ALPHA_OP = SPIRV_CROSS_CONSTANT_ID_31;
#ifndef SPIRV_CROSS_CONSTANT_ID_32
#define SPIRV_CROSS_CONSTANT_ID_32 0
#endif
const int S3_ALPHA_ARG1 = SPIRV_CROSS_CONSTANT_ID_32;
#ifndef SPIRV_CROSS_CONSTANT_ID_33
#define SPIRV_CROSS_CONSTANT_ID_33 0
#endif
const int S3_ALPHA_ARG2 = SPIRV_CROSS_CONSTANT_ID_33;
#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
const int ALPHA_TEST = SPIRV_CROSS_CONSTANT_ID_1;
#ifndef SPIRV_CROSS_CONSTANT_ID_3
#define SPIRV_CROSS_CONSTANT_ID_3 0
#endif
const int SPECULAR = SPIRV_CROSS_CONSTANT_ID_3;
#ifndef SPIRV_CROSS_CONSTANT_ID_2
#define SPIRV_CROSS_CONSTANT_ID_2 0
#endif
const int FOG = SPIRV_CROSS_CONSTANT_ID_2;

layout(std140) uniform SceneMaterial
{
    highp vec4 gTextureFactor;
    highp vec4 gAlphaRef;
    _Array_std140_vector_int_4_4 gStageOp;
    _Array_std140_vector_int_4_4 gStageArg;
    _Array_std140_vector_float_4_4 gStageBump;
    highp vec4 gMatDiffuse;
    highp vec4 gMatAmbient;
    highp vec4 gMatSpecular;
    highp vec4 gMatEmissive;
    highp vec4 gMatParams;
    ivec4 gMatSources;
    ivec4 gMatFlags;
    ivec4 gUvMode;
    _Array_std140_vector_float_4_4 gUvMove;
    _Array_std140_vector_float_4_4 gUvParams;
} SceneMaterial_1;

layout(std140) uniform SceneFrame
{
    highp vec4 gFrameTime;
} SceneFrame_1;

layout(std140) uniform SceneEnvironment
{
    highp vec4 gAmbient;
    highp vec4 gFogColor;
    highp vec4 gFogRange;
    ivec4 gLightCount;
    _Array_std140_Light8 gLights;
    highp vec4 gCabDimming;
    highp vec4 gDialTint;
    highp vec4 gDialParams;
} SceneEnvironment_1;

uniform mediump sampler2D tex0;
uniform highp sampler2D tex0Full;
uniform mediump sampler2D tex1;
uniform highp sampler2D tex1Full;
uniform mediump sampler2D tex2;
uniform highp sampler2D tex2Full;
uniform mediump sampler2D tex3;

in vec4 vDiffuse;
in vec4 vSpecular;
in highp vec2 vUv0;
in highp vec2 vUv1;
in highp vec2 vUv2;
in highp vec2 vUv3;
in float vFog;
layout(location = 0) out highp vec4 rhi_FragColor;

void main()
{
    bool _127 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_127)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _952;
            if (S0_UV == 1)
            {
                _952 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _952 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _952 = vUv3;
                    }
                    else
                    {
                        _952 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _952);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _952);
            }
        }
        else
        {
            full0 = vec4(1.0);
            t0 = vec4(1.0);
        }
    }
    else
    {
        full0 = vec4(1.0);
        t0 = vec4(1.0);
    }
    bool _210 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_210)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _972;
            if (S1_UV == 1)
            {
                _972 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _972 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _972 = vUv3;
                    }
                    else
                    {
                        _972 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _992;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1011 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1014 = cos(_1011) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1016 = sin(_1011) * SceneMaterial_1.gStageBump.data[0].x;
                        _992 = vec4(_1014, _1016, -_1016, _1014);
                    }
                    else
                    {
                        _992 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1028 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1030 = _1028.x;
                    highp float _1033 = _1028.y;
                    uv = _972 + vec2((_992.x * _1030) + (_992.z * _1033), (_992.y * _1030) + (_992.w * _1033));
                }
                else
                {
                    uv = _972;
                }
            }
            else
            {
                uv = _972;
            }
            if (S1_COLOR_OP == 22)
            {
                highp vec4 sampled_1 = texture(tex1Full, uv);
                vec4 r_1 = sampled_1;
                full1 = sampled_1;
                t1 = r_1;
            }
            else
            {
                vec4 sampled_2 = texture(tex1, uv);
                highp vec4 _1043;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1043 = sampled_2;
                        break;
                    }
                    float _1054 = sampled_2.w;
                    bool _1055 = _1054 > 0.5;
                    highp vec3 _1044;
                    if (_1055)
                    {
                        _1044 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _1044 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _1075 = _1044;
                    highp vec3 _1076 = sampled_2.xyz * _1075;
                    highp float _1082 = max(max(_1076.x, _1076.y), max(_1076.z, 0.001000000047497451305389404296875));
                    highp vec3 _1089 = _1076 * ((0.800000011920928955078125 * (1.0 - exp(_1082 * (-1.25)))) / _1082);
                    if (!_1055)
                    {
                        _1044 = _1089 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _1054) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _1044 = _1089;
                    }
                    _1043 = vec4(_1044 * SceneEnvironment_1.gDialTint.w, _1054);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1043;
            }
        }
        else
        {
            full1 = vec4(1.0);
            t1 = vec4(1.0);
        }
    }
    else
    {
        full1 = vec4(1.0);
        t1 = vec4(1.0);
    }
    bool _451 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_451)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1117;
            if (S2_UV == 1)
            {
                _1117 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1117 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1117 = vUv3;
                    }
                    else
                    {
                        _1117 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1137;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1156 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1159 = cos(_1156) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1161 = sin(_1156) * SceneMaterial_1.gStageBump.data[1].x;
                        _1137 = vec4(_1159, _1161, -_1161, _1159);
                    }
                    else
                    {
                        _1137 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1173 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1175 = _1173.x;
                    highp float _1178 = _1173.y;
                    uv = _1117 + vec2((_1137.x * _1175) + (_1137.z * _1178), (_1137.y * _1175) + (_1137.w * _1178));
                }
                else
                {
                    uv = _1117;
                }
            }
            else
            {
                uv = _1117;
            }
            if (S2_COLOR_OP == 22)
            {
                highp vec4 sampled_3 = texture(tex2Full, uv);
                vec4 r_2 = sampled_3;
                full2 = sampled_3;
                t2 = r_2;
            }
            else
            {
                full2 = vec4(1.0);
                t2 = texture(tex2, uv);
            }
        }
        else
        {
            full2 = vec4(1.0);
            t2 = vec4(1.0);
        }
    }
    else
    {
        full2 = vec4(1.0);
        t2 = vec4(1.0);
    }
    bool _502 = STAGES > 3;
    vec4 t3;
    if (_502)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1187;
            if (S3_UV == 1)
            {
                _1187 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1187 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1187 = vUv3;
                    }
                    else
                    {
                        _1187 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1207;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1226 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1229 = cos(_1226) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1231 = sin(_1226) * SceneMaterial_1.gStageBump.data[2].x;
                        _1207 = vec4(_1229, _1231, -_1231, _1229);
                    }
                    else
                    {
                        _1207 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1243 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1245 = _1243.x;
                    highp float _1248 = _1243.y;
                    uv = _1187 + vec2((_1207.x * _1245) + (_1207.z * _1248), (_1207.y * _1245) + (_1207.w * _1248));
                }
                else
                {
                    uv = _1187;
                }
            }
            else
            {
                uv = _1187;
            }
            t3 = texture(tex3, uv);
        }
        else
        {
            t3 = vec4(1.0);
        }
    }
    else
    {
        t3 = vec4(1.0);
    }
    highp vec4 _1259 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_127)
    {
        if (S0_TEX == 2)
        {
            highp float _559 = _1259.x;
            highp float _1261;
            do
            {
                if (_559 < 0.0009765625)
                {
                    highp float _1262;
                    if (t0.w >= 0.5)
                    {
                        _1262 = 1.0;
                    }
                    else
                    {
                        _1262 = 0.0;
                    }
                    _1261 = _1262;
                    break;
                }
                _1261 = clamp(((t0.w - 0.5) / _559) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1261);
        }
        else
        {
            coverage = 1.0;
        }
    }
    else
    {
        coverage = 1.0;
    }
    if (_210)
    {
        if (S1_TEX == 2)
        {
            highp float _598 = _1259.y;
            highp float _1280;
            do
            {
                if (_598 < 0.0009765625)
                {
                    highp float _1281;
                    if (t1.w >= 0.5)
                    {
                        _1281 = 1.0;
                    }
                    else
                    {
                        _1281 = 0.0;
                    }
                    _1280 = _1281;
                    break;
                }
                _1280 = clamp(((t1.w - 0.5) / _598) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1280);
        }
    }
    if (_451)
    {
        if (S2_TEX == 2)
        {
            highp float _609 = _1259.z;
            highp float _1299;
            do
            {
                if (_609 < 0.0009765625)
                {
                    highp float _1300;
                    if (t2.w >= 0.5)
                    {
                        _1300 = 1.0;
                    }
                    else
                    {
                        _1300 = 0.0;
                    }
                    _1299 = _1300;
                    break;
                }
                _1299 = clamp(((t2.w - 0.5) / _609) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1299);
        }
    }
    if (_502)
    {
        if (S3_TEX == 2)
        {
            highp float _620 = _1259.w;
            highp float _1318;
            do
            {
                if (_620 < 0.0009765625)
                {
                    highp float _1319;
                    if (t3.w >= 0.5)
                    {
                        _1319 = 1.0;
                    }
                    else
                    {
                        _1319 = 0.0;
                    }
                    _1318 = _1319;
                    break;
                }
                _1318 = clamp(((t3.w - 0.5) / _620) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1318);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_127)
    {
        int _1350 = S0_COLOR_ARG1 & 15;
        highp vec4 _1347;
        if (_1350 == 0)
        {
            _1347 = vDiffuse;
        }
        else
        {
            if (_1350 == 2)
            {
                _1347 = t0;
            }
            else
            {
                if (_1350 == 3)
                {
                    _1347 = r_3;
                }
                else
                {
                    _1347 = current;
                }
            }
        }
        int _1367 = S0_COLOR_ARG2 & 15;
        highp vec4 _1364;
        if (_1367 == 0)
        {
            _1364 = vDiffuse;
        }
        else
        {
            if (_1367 == 2)
            {
                _1364 = t0;
            }
            else
            {
                if (_1367 == 3)
                {
                    _1364 = r_3;
                }
                else
                {
                    _1364 = current;
                }
            }
        }
        highp vec4 _1381;
        if (S0_COLOR_OP == 2)
        {
            _1381 = _1347;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1381 = _1364;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1381 = _1347 * _1364;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1381 = (_1347 * _1364) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1381 = _1347 + _1364;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1381 = mix(_1364, _1347, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1381 = mix(_1364, _1347, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1381 = mix(_1364, _1347, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1381 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1433 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1430;
        if (_1433 == 0)
        {
            _1430 = vDiffuse;
        }
        else
        {
            if (_1433 == 2)
            {
                _1430 = t0;
            }
            else
            {
                if (_1433 == 3)
                {
                    _1430 = r_3;
                }
                else
                {
                    _1430 = current;
                }
            }
        }
        int _1450 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1447;
        if (_1450 == 0)
        {
            _1447 = vDiffuse;
        }
        else
        {
            if (_1450 == 2)
            {
                _1447 = t0;
            }
            else
            {
                if (_1450 == 3)
                {
                    _1447 = r_3;
                }
                else
                {
                    _1447 = current;
                }
            }
        }
        highp vec4 _1464;
        if (S0_ALPHA_OP == 2)
        {
            _1464 = _1430;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1464 = _1447;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1464 = _1430 * _1447;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1464 = (_1430 * _1447) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1464 = _1430 + _1447;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1464 = mix(_1447, _1430, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1464 = mix(_1447, _1430, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1464 = mix(_1447, _1430, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1464 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1381.xyz, _1464.w);
    }
    if (_210)
    {
        int _1527 = S1_COLOR_ARG1 & 15;
        highp vec4 _1524;
        if (_1527 == 0)
        {
            _1524 = vDiffuse;
        }
        else
        {
            if (_1527 == 2)
            {
                _1524 = t1;
            }
            else
            {
                if (_1527 == 3)
                {
                    _1524 = r_3;
                }
                else
                {
                    _1524 = current;
                }
            }
        }
        int _1544 = S1_COLOR_ARG2 & 15;
        highp vec4 _1541;
        if (_1544 == 0)
        {
            _1541 = vDiffuse;
        }
        else
        {
            if (_1544 == 2)
            {
                _1541 = t1;
            }
            else
            {
                if (_1544 == 3)
                {
                    _1541 = r_3;
                }
                else
                {
                    _1541 = current;
                }
            }
        }
        highp vec4 _1558;
        if (S1_COLOR_OP == 2)
        {
            _1558 = _1524;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1558 = _1541;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1558 = _1524 * _1541;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1558 = (_1524 * _1541) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1558 = _1524 + _1541;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1558 = mix(_1541, _1524, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1558 = mix(_1541, _1524, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1558 = mix(_1541, _1524, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1558 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1610 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1607;
        if (_1610 == 0)
        {
            _1607 = vDiffuse;
        }
        else
        {
            if (_1610 == 2)
            {
                _1607 = t1;
            }
            else
            {
                if (_1610 == 3)
                {
                    _1607 = r_3;
                }
                else
                {
                    _1607 = current;
                }
            }
        }
        int _1627 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1624;
        if (_1627 == 0)
        {
            _1624 = vDiffuse;
        }
        else
        {
            if (_1627 == 2)
            {
                _1624 = t1;
            }
            else
            {
                if (_1627 == 3)
                {
                    _1624 = r_3;
                }
                else
                {
                    _1624 = current;
                }
            }
        }
        highp vec4 _1641;
        if (S1_ALPHA_OP == 2)
        {
            _1641 = _1607;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1641 = _1624;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1641 = _1607 * _1624;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1641 = (_1607 * _1624) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1641 = _1607 + _1624;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1641 = mix(_1624, _1607, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1641 = mix(_1624, _1607, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1641 = mix(_1624, _1607, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1641 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1558.xyz, _1641.w);
    }
    if (_451)
    {
        int _1704 = S2_COLOR_ARG1 & 15;
        highp vec4 _1701;
        if (_1704 == 0)
        {
            _1701 = vDiffuse;
        }
        else
        {
            if (_1704 == 2)
            {
                _1701 = t2;
            }
            else
            {
                if (_1704 == 3)
                {
                    _1701 = r_3;
                }
                else
                {
                    _1701 = current;
                }
            }
        }
        int _1721 = S2_COLOR_ARG2 & 15;
        highp vec4 _1718;
        if (_1721 == 0)
        {
            _1718 = vDiffuse;
        }
        else
        {
            if (_1721 == 2)
            {
                _1718 = t2;
            }
            else
            {
                if (_1721 == 3)
                {
                    _1718 = r_3;
                }
                else
                {
                    _1718 = current;
                }
            }
        }
        highp vec4 _1735;
        if (S2_COLOR_OP == 2)
        {
            _1735 = _1701;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1735 = _1718;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1735 = _1701 * _1718;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1735 = (_1701 * _1718) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1735 = _1701 + _1718;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1735 = mix(_1718, _1701, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1735 = mix(_1718, _1701, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1735 = mix(_1718, _1701, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1735 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1787 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1784;
        if (_1787 == 0)
        {
            _1784 = vDiffuse;
        }
        else
        {
            if (_1787 == 2)
            {
                _1784 = t2;
            }
            else
            {
                if (_1787 == 3)
                {
                    _1784 = r_3;
                }
                else
                {
                    _1784 = current;
                }
            }
        }
        int _1804 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1801;
        if (_1804 == 0)
        {
            _1801 = vDiffuse;
        }
        else
        {
            if (_1804 == 2)
            {
                _1801 = t2;
            }
            else
            {
                if (_1804 == 3)
                {
                    _1801 = r_3;
                }
                else
                {
                    _1801 = current;
                }
            }
        }
        highp vec4 _1818;
        if (S2_ALPHA_OP == 2)
        {
            _1818 = _1784;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1818 = _1801;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1818 = _1784 * _1801;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1818 = (_1784 * _1801) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1818 = _1784 + _1801;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1818 = mix(_1801, _1784, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1818 = mix(_1801, _1784, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1818 = mix(_1801, _1784, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1818 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1735.xyz, _1818.w);
    }
    if (_502)
    {
        int _1881 = S3_COLOR_ARG1 & 15;
        highp vec4 _1878;
        if (_1881 == 0)
        {
            _1878 = vDiffuse;
        }
        else
        {
            if (_1881 == 2)
            {
                _1878 = t3;
            }
            else
            {
                if (_1881 == 3)
                {
                    _1878 = r_3;
                }
                else
                {
                    _1878 = current;
                }
            }
        }
        int _1898 = S3_COLOR_ARG2 & 15;
        highp vec4 _1895;
        if (_1898 == 0)
        {
            _1895 = vDiffuse;
        }
        else
        {
            if (_1898 == 2)
            {
                _1895 = t3;
            }
            else
            {
                if (_1898 == 3)
                {
                    _1895 = r_3;
                }
                else
                {
                    _1895 = current;
                }
            }
        }
        highp vec4 _1912;
        if (S3_COLOR_OP == 2)
        {
            _1912 = _1878;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1912 = _1895;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1912 = _1878 * _1895;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1912 = (_1878 * _1895) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1912 = _1878 + _1895;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1912 = mix(_1895, _1878, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1912 = mix(_1895, _1878, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1912 = mix(_1895, _1878, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1912 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1964 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1961;
        if (_1964 == 0)
        {
            _1961 = vDiffuse;
        }
        else
        {
            if (_1964 == 2)
            {
                _1961 = t3;
            }
            else
            {
                if (_1964 == 3)
                {
                    _1961 = r_3;
                }
                else
                {
                    _1961 = current;
                }
            }
        }
        int _1981 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1978;
        if (_1981 == 0)
        {
            _1978 = vDiffuse;
        }
        else
        {
            if (_1981 == 2)
            {
                _1978 = t3;
            }
            else
            {
                if (_1981 == 3)
                {
                    _1978 = r_3;
                }
                else
                {
                    _1978 = current;
                }
            }
        }
        highp vec4 _1995;
        if (S3_ALPHA_OP == 2)
        {
            _1995 = _1961;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1995 = _1978;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1995 = _1961 * _1978;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1995 = (_1961 * _1978) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1995 = _1961 + _1978;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1995 = mix(_1978, _1961, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1995 = mix(_1978, _1961, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1995 = mix(_1978, _1961, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1995 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1912.xyz, _1995.w);
    }
    highp float _2046 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _2048;
        do
        {
            if (_2046 < 0.0009765625)
            {
                highp float _2049;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _2049 = 1.0;
                }
                else
                {
                    _2049 = 0.0;
                }
                _2048 = _2049;
                break;
            }
            _2048 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _2046) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _2048);
    }
    highp vec4 _2079 = current;
    _2079.w = coverage;
    current = _2079;
    if (SPECULAR != 0)
    {
        highp vec4 _890 = current;
        highp vec3 _2071 = clamp(_890.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2088 = _890;
        _2088.x = _2071.x;
        _2088.y = _2071.y;
        _2088.z = _2071.z;
        current = _2088;
    }
    else
    {
        highp vec4 _871 = current;
        highp vec3 _2068 = clamp(_871.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2082 = _871;
        _2082.x = _2068.x;
        _2082.y = _2068.y;
        _2082.z = _2068.z;
        current = _2082;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _912 = current;
        highp vec3 _916 = mix(r_4, _912.xyz, vec3(vFog));
        highp vec4 _2094 = _912;
        _2094.x = _916.x;
        _2094.y = _916.y;
        _2094.z = _916.z;
        current = _2094;
    }
    rhi_FragColor = current;
}

