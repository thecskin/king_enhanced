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
            highp vec2 _951;
            if (S0_UV == 1)
            {
                _951 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _951 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _951 = vUv3;
                    }
                    else
                    {
                        _951 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _951);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _951);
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
            highp vec2 _971;
            if (S1_UV == 1)
            {
                _971 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _971 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _971 = vUv3;
                    }
                    else
                    {
                        _971 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _991;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1010 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1013 = cos(_1010) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1015 = sin(_1010) * SceneMaterial_1.gStageBump.data[0].x;
                        _991 = vec4(_1013, _1015, -_1015, _1013);
                    }
                    else
                    {
                        _991 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1027 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1029 = _1027.x;
                    highp float _1032 = _1027.y;
                    uv = _971 + vec2((_991.x * _1029) + (_991.z * _1032), (_991.y * _1029) + (_991.w * _1032));
                }
                else
                {
                    uv = _971;
                }
            }
            else
            {
                uv = _971;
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
                highp vec4 _1042;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1042 = sampled_2;
                        break;
                    }
                    float _1053 = sampled_2.w;
                    bool _1054 = _1053 > 0.5;
                    highp vec3 _1043;
                    if (_1054)
                    {
                        _1043 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
                    }
                    else
                    {
                        _1043 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
                    }
                    highp vec3 _1074 = _1043;
                    highp vec3 _1075 = sampled_2.xyz * _1074;
                    highp float _1081 = max(max(_1075.x, _1075.y), max(_1075.z, 0.001000000047497451305389404296875));
                    highp vec3 _1088 = _1075 * ((0.800000011920928955078125 * (1.0 - exp(_1081 * (-1.25)))) / _1081);
                    if (!_1054)
                    {
                        _1043 = _1088 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _1053) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _1043 = _1088;
                    }
                    _1042 = vec4(_1043 * SceneEnvironment_1.gDialTint.w, _1053);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1042;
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
    bool _449 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_449)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1115;
            if (S2_UV == 1)
            {
                _1115 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1115 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1115 = vUv3;
                    }
                    else
                    {
                        _1115 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1135;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1154 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1157 = cos(_1154) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1159 = sin(_1154) * SceneMaterial_1.gStageBump.data[1].x;
                        _1135 = vec4(_1157, _1159, -_1159, _1157);
                    }
                    else
                    {
                        _1135 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1171 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1173 = _1171.x;
                    highp float _1176 = _1171.y;
                    uv = _1115 + vec2((_1135.x * _1173) + (_1135.z * _1176), (_1135.y * _1173) + (_1135.w * _1176));
                }
                else
                {
                    uv = _1115;
                }
            }
            else
            {
                uv = _1115;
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
    bool _500 = STAGES > 3;
    vec4 t3;
    if (_500)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1185;
            if (S3_UV == 1)
            {
                _1185 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1185 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1185 = vUv3;
                    }
                    else
                    {
                        _1185 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1205;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1224 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1227 = cos(_1224) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1229 = sin(_1224) * SceneMaterial_1.gStageBump.data[2].x;
                        _1205 = vec4(_1227, _1229, -_1229, _1227);
                    }
                    else
                    {
                        _1205 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1241 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1243 = _1241.x;
                    highp float _1246 = _1241.y;
                    uv = _1185 + vec2((_1205.x * _1243) + (_1205.z * _1246), (_1205.y * _1243) + (_1205.w * _1246));
                }
                else
                {
                    uv = _1185;
                }
            }
            else
            {
                uv = _1185;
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
    highp vec4 _1257 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_127)
    {
        if (S0_TEX == 2)
        {
            highp float _557 = _1257.x;
            highp float _1259;
            do
            {
                if (_557 < 0.0009765625)
                {
                    highp float _1260;
                    if (t0.w >= 0.5)
                    {
                        _1260 = 1.0;
                    }
                    else
                    {
                        _1260 = 0.0;
                    }
                    _1259 = _1260;
                    break;
                }
                _1259 = clamp(((t0.w - 0.5) / _557) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1259);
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
            highp float _596 = _1257.y;
            highp float _1278;
            do
            {
                if (_596 < 0.0009765625)
                {
                    highp float _1279;
                    if (t1.w >= 0.5)
                    {
                        _1279 = 1.0;
                    }
                    else
                    {
                        _1279 = 0.0;
                    }
                    _1278 = _1279;
                    break;
                }
                _1278 = clamp(((t1.w - 0.5) / _596) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1278);
        }
    }
    if (_449)
    {
        if (S2_TEX == 2)
        {
            highp float _607 = _1257.z;
            highp float _1297;
            do
            {
                if (_607 < 0.0009765625)
                {
                    highp float _1298;
                    if (t2.w >= 0.5)
                    {
                        _1298 = 1.0;
                    }
                    else
                    {
                        _1298 = 0.0;
                    }
                    _1297 = _1298;
                    break;
                }
                _1297 = clamp(((t2.w - 0.5) / _607) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1297);
        }
    }
    if (_500)
    {
        if (S3_TEX == 2)
        {
            highp float _618 = _1257.w;
            highp float _1316;
            do
            {
                if (_618 < 0.0009765625)
                {
                    highp float _1317;
                    if (t3.w >= 0.5)
                    {
                        _1317 = 1.0;
                    }
                    else
                    {
                        _1317 = 0.0;
                    }
                    _1316 = _1317;
                    break;
                }
                _1316 = clamp(((t3.w - 0.5) / _618) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1316);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_127)
    {
        int _1348 = S0_COLOR_ARG1 & 15;
        highp vec4 _1345;
        if (_1348 == 0)
        {
            _1345 = vDiffuse;
        }
        else
        {
            if (_1348 == 2)
            {
                _1345 = t0;
            }
            else
            {
                if (_1348 == 3)
                {
                    _1345 = r_3;
                }
                else
                {
                    _1345 = current;
                }
            }
        }
        int _1365 = S0_COLOR_ARG2 & 15;
        highp vec4 _1362;
        if (_1365 == 0)
        {
            _1362 = vDiffuse;
        }
        else
        {
            if (_1365 == 2)
            {
                _1362 = t0;
            }
            else
            {
                if (_1365 == 3)
                {
                    _1362 = r_3;
                }
                else
                {
                    _1362 = current;
                }
            }
        }
        highp vec4 _1379;
        if (S0_COLOR_OP == 2)
        {
            _1379 = _1345;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1379 = _1362;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1379 = _1345 * _1362;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1379 = (_1345 * _1362) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1379 = _1345 + _1362;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1379 = mix(_1362, _1345, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1379 = mix(_1362, _1345, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1379 = mix(_1362, _1345, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1379 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1431 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1428;
        if (_1431 == 0)
        {
            _1428 = vDiffuse;
        }
        else
        {
            if (_1431 == 2)
            {
                _1428 = t0;
            }
            else
            {
                if (_1431 == 3)
                {
                    _1428 = r_3;
                }
                else
                {
                    _1428 = current;
                }
            }
        }
        int _1448 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1445;
        if (_1448 == 0)
        {
            _1445 = vDiffuse;
        }
        else
        {
            if (_1448 == 2)
            {
                _1445 = t0;
            }
            else
            {
                if (_1448 == 3)
                {
                    _1445 = r_3;
                }
                else
                {
                    _1445 = current;
                }
            }
        }
        highp vec4 _1462;
        if (S0_ALPHA_OP == 2)
        {
            _1462 = _1428;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1462 = _1445;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1462 = _1428 * _1445;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1462 = (_1428 * _1445) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1462 = _1428 + _1445;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1462 = mix(_1445, _1428, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1462 = mix(_1445, _1428, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1462 = mix(_1445, _1428, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1462 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1379.xyz, _1462.w);
    }
    if (_210)
    {
        int _1525 = S1_COLOR_ARG1 & 15;
        highp vec4 _1522;
        if (_1525 == 0)
        {
            _1522 = vDiffuse;
        }
        else
        {
            if (_1525 == 2)
            {
                _1522 = t1;
            }
            else
            {
                if (_1525 == 3)
                {
                    _1522 = r_3;
                }
                else
                {
                    _1522 = current;
                }
            }
        }
        int _1542 = S1_COLOR_ARG2 & 15;
        highp vec4 _1539;
        if (_1542 == 0)
        {
            _1539 = vDiffuse;
        }
        else
        {
            if (_1542 == 2)
            {
                _1539 = t1;
            }
            else
            {
                if (_1542 == 3)
                {
                    _1539 = r_3;
                }
                else
                {
                    _1539 = current;
                }
            }
        }
        highp vec4 _1556;
        if (S1_COLOR_OP == 2)
        {
            _1556 = _1522;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1556 = _1539;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1556 = _1522 * _1539;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1556 = (_1522 * _1539) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1556 = _1522 + _1539;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1556 = mix(_1539, _1522, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1556 = mix(_1539, _1522, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1556 = mix(_1539, _1522, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1556 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1608 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1605;
        if (_1608 == 0)
        {
            _1605 = vDiffuse;
        }
        else
        {
            if (_1608 == 2)
            {
                _1605 = t1;
            }
            else
            {
                if (_1608 == 3)
                {
                    _1605 = r_3;
                }
                else
                {
                    _1605 = current;
                }
            }
        }
        int _1625 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1622;
        if (_1625 == 0)
        {
            _1622 = vDiffuse;
        }
        else
        {
            if (_1625 == 2)
            {
                _1622 = t1;
            }
            else
            {
                if (_1625 == 3)
                {
                    _1622 = r_3;
                }
                else
                {
                    _1622 = current;
                }
            }
        }
        highp vec4 _1639;
        if (S1_ALPHA_OP == 2)
        {
            _1639 = _1605;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1639 = _1622;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1639 = _1605 * _1622;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1639 = (_1605 * _1622) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1639 = _1605 + _1622;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1639 = mix(_1622, _1605, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1639 = mix(_1622, _1605, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1639 = mix(_1622, _1605, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1639 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1556.xyz, _1639.w);
    }
    if (_449)
    {
        int _1702 = S2_COLOR_ARG1 & 15;
        highp vec4 _1699;
        if (_1702 == 0)
        {
            _1699 = vDiffuse;
        }
        else
        {
            if (_1702 == 2)
            {
                _1699 = t2;
            }
            else
            {
                if (_1702 == 3)
                {
                    _1699 = r_3;
                }
                else
                {
                    _1699 = current;
                }
            }
        }
        int _1719 = S2_COLOR_ARG2 & 15;
        highp vec4 _1716;
        if (_1719 == 0)
        {
            _1716 = vDiffuse;
        }
        else
        {
            if (_1719 == 2)
            {
                _1716 = t2;
            }
            else
            {
                if (_1719 == 3)
                {
                    _1716 = r_3;
                }
                else
                {
                    _1716 = current;
                }
            }
        }
        highp vec4 _1733;
        if (S2_COLOR_OP == 2)
        {
            _1733 = _1699;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1733 = _1716;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1733 = _1699 * _1716;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1733 = (_1699 * _1716) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1733 = _1699 + _1716;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1733 = mix(_1716, _1699, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1733 = mix(_1716, _1699, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1733 = mix(_1716, _1699, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1733 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1785 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1782;
        if (_1785 == 0)
        {
            _1782 = vDiffuse;
        }
        else
        {
            if (_1785 == 2)
            {
                _1782 = t2;
            }
            else
            {
                if (_1785 == 3)
                {
                    _1782 = r_3;
                }
                else
                {
                    _1782 = current;
                }
            }
        }
        int _1802 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1799;
        if (_1802 == 0)
        {
            _1799 = vDiffuse;
        }
        else
        {
            if (_1802 == 2)
            {
                _1799 = t2;
            }
            else
            {
                if (_1802 == 3)
                {
                    _1799 = r_3;
                }
                else
                {
                    _1799 = current;
                }
            }
        }
        highp vec4 _1816;
        if (S2_ALPHA_OP == 2)
        {
            _1816 = _1782;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1816 = _1799;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1816 = _1782 * _1799;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1816 = (_1782 * _1799) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1816 = _1782 + _1799;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1816 = mix(_1799, _1782, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1816 = mix(_1799, _1782, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1816 = mix(_1799, _1782, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1816 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1733.xyz, _1816.w);
    }
    if (_500)
    {
        int _1879 = S3_COLOR_ARG1 & 15;
        highp vec4 _1876;
        if (_1879 == 0)
        {
            _1876 = vDiffuse;
        }
        else
        {
            if (_1879 == 2)
            {
                _1876 = t3;
            }
            else
            {
                if (_1879 == 3)
                {
                    _1876 = r_3;
                }
                else
                {
                    _1876 = current;
                }
            }
        }
        int _1896 = S3_COLOR_ARG2 & 15;
        highp vec4 _1893;
        if (_1896 == 0)
        {
            _1893 = vDiffuse;
        }
        else
        {
            if (_1896 == 2)
            {
                _1893 = t3;
            }
            else
            {
                if (_1896 == 3)
                {
                    _1893 = r_3;
                }
                else
                {
                    _1893 = current;
                }
            }
        }
        highp vec4 _1910;
        if (S3_COLOR_OP == 2)
        {
            _1910 = _1876;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1910 = _1893;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1910 = _1876 * _1893;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1910 = (_1876 * _1893) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1910 = _1876 + _1893;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1910 = mix(_1893, _1876, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1910 = mix(_1893, _1876, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1910 = mix(_1893, _1876, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1910 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1962 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1959;
        if (_1962 == 0)
        {
            _1959 = vDiffuse;
        }
        else
        {
            if (_1962 == 2)
            {
                _1959 = t3;
            }
            else
            {
                if (_1962 == 3)
                {
                    _1959 = r_3;
                }
                else
                {
                    _1959 = current;
                }
            }
        }
        int _1979 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1976;
        if (_1979 == 0)
        {
            _1976 = vDiffuse;
        }
        else
        {
            if (_1979 == 2)
            {
                _1976 = t3;
            }
            else
            {
                if (_1979 == 3)
                {
                    _1976 = r_3;
                }
                else
                {
                    _1976 = current;
                }
            }
        }
        highp vec4 _1993;
        if (S3_ALPHA_OP == 2)
        {
            _1993 = _1959;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1993 = _1976;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1993 = _1959 * _1976;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1993 = (_1959 * _1976) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1993 = _1959 + _1976;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1993 = mix(_1976, _1959, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1993 = mix(_1976, _1959, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1993 = mix(_1976, _1959, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1993 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1910.xyz, _1993.w);
    }
    highp float _2044 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _2046;
        do
        {
            if (_2044 < 0.0009765625)
            {
                highp float _2047;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _2047 = 1.0;
                }
                else
                {
                    _2047 = 0.0;
                }
                _2046 = _2047;
                break;
            }
            _2046 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _2044) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _2046);
    }
    highp vec4 _2077 = current;
    _2077.w = coverage;
    current = _2077;
    if (SPECULAR != 0)
    {
        highp vec4 _889 = current;
        highp vec3 _2069 = clamp(_889.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2086 = _889;
        _2086.x = _2069.x;
        _2086.y = _2069.y;
        _2086.z = _2069.z;
        current = _2086;
    }
    else
    {
        highp vec4 _870 = current;
        highp vec3 _2066 = clamp(_870.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2080 = _870;
        _2080.x = _2066.x;
        _2080.y = _2066.y;
        _2080.z = _2066.z;
        current = _2080;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _911 = current;
        highp vec3 _915 = mix(r_4, _911.xyz, vec3(vFog));
        highp vec4 _2092 = _911;
        _2092.x = _915.x;
        _2092.y = _915.y;
        _2092.z = _915.z;
        current = _2092;
    }
    rhi_FragColor = current;
}

