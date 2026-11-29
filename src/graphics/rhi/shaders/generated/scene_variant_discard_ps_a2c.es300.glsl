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
            highp vec2 _850;
            if (S0_UV == 1)
            {
                _850 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _850 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _850 = vUv3;
                    }
                    else
                    {
                        _850 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _850);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _850);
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
    vec4 t1;
    highp vec2 uv;
    if (_210)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _870;
            if (S1_UV == 1)
            {
                _870 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _870 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _870 = vUv3;
                    }
                    else
                    {
                        _870 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _890;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _909 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _912 = cos(_909) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _914 = sin(_909) * SceneMaterial_1.gStageBump.data[0].x;
                        _890 = vec4(_912, _914, -_914, _912);
                    }
                    else
                    {
                        _890 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _926 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _928 = _926.x;
                    highp float _931 = _926.y;
                    uv = _870 + vec2((_890.x * _928) + (_890.z * _931), (_890.y * _928) + (_890.w * _931));
                }
                else
                {
                    uv = _870;
                }
            }
            else
            {
                uv = _870;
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
                full1 = vec4(1.0);
                t1 = texture(tex1, uv);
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
    bool _343 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_343)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _940;
            if (S2_UV == 1)
            {
                _940 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _940 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _940 = vUv3;
                    }
                    else
                    {
                        _940 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _960;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _979 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _982 = cos(_979) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _984 = sin(_979) * SceneMaterial_1.gStageBump.data[1].x;
                        _960 = vec4(_982, _984, -_984, _982);
                    }
                    else
                    {
                        _960 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _996 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _998 = _996.x;
                    highp float _1001 = _996.y;
                    uv = _940 + vec2((_960.x * _998) + (_960.z * _1001), (_960.y * _998) + (_960.w * _1001));
                }
                else
                {
                    uv = _940;
                }
            }
            else
            {
                uv = _940;
            }
            if (S2_COLOR_OP == 22)
            {
                highp vec4 sampled_2 = texture(tex2Full, uv);
                vec4 r_2 = sampled_2;
                full2 = sampled_2;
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
    bool _394 = STAGES > 3;
    vec4 t3;
    if (_394)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1010;
            if (S3_UV == 1)
            {
                _1010 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1010 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1010 = vUv3;
                    }
                    else
                    {
                        _1010 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1030;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1049 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1052 = cos(_1049) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1054 = sin(_1049) * SceneMaterial_1.gStageBump.data[2].x;
                        _1030 = vec4(_1052, _1054, -_1054, _1052);
                    }
                    else
                    {
                        _1030 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1066 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1068 = _1066.x;
                    highp float _1071 = _1066.y;
                    uv = _1010 + vec2((_1030.x * _1068) + (_1030.z * _1071), (_1030.y * _1068) + (_1030.w * _1071));
                }
                else
                {
                    uv = _1010;
                }
            }
            else
            {
                uv = _1010;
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
    vec4 _1082 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_127)
    {
        if (S0_TEX == 2)
        {
            float _451 = _1082.x;
            highp float _1084;
            do
            {
                if (_451 < 0.0009765625)
                {
                    highp float _1085;
                    if (t0.w >= 0.5)
                    {
                        _1085 = 1.0;
                    }
                    else
                    {
                        _1085 = 0.0;
                    }
                    _1084 = _1085;
                    break;
                }
                _1084 = clamp(((t0.w - 0.5) / _451) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1084);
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
            float _491 = _1082.y;
            highp float _1103;
            do
            {
                if (_491 < 0.0009765625)
                {
                    highp float _1104;
                    if (t1.w >= 0.5)
                    {
                        _1104 = 1.0;
                    }
                    else
                    {
                        _1104 = 0.0;
                    }
                    _1103 = _1104;
                    break;
                }
                _1103 = clamp(((t1.w - 0.5) / _491) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1103);
        }
    }
    if (_343)
    {
        if (S2_TEX == 2)
        {
            float _502 = _1082.z;
            highp float _1122;
            do
            {
                if (_502 < 0.0009765625)
                {
                    highp float _1123;
                    if (t2.w >= 0.5)
                    {
                        _1123 = 1.0;
                    }
                    else
                    {
                        _1123 = 0.0;
                    }
                    _1122 = _1123;
                    break;
                }
                _1122 = clamp(((t2.w - 0.5) / _502) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1122);
        }
    }
    if (_394)
    {
        if (S3_TEX == 2)
        {
            float _513 = _1082.w;
            highp float _1141;
            do
            {
                if (_513 < 0.0009765625)
                {
                    highp float _1142;
                    if (t3.w >= 0.5)
                    {
                        _1142 = 1.0;
                    }
                    else
                    {
                        _1142 = 0.0;
                    }
                    _1141 = _1142;
                    break;
                }
                _1141 = clamp(((t3.w - 0.5) / _513) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1141);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_127)
    {
        int _1173 = S0_COLOR_ARG1 & 15;
        highp vec4 _1170;
        if (_1173 == 0)
        {
            _1170 = vDiffuse;
        }
        else
        {
            if (_1173 == 2)
            {
                _1170 = t0;
            }
            else
            {
                if (_1173 == 3)
                {
                    _1170 = r_3;
                }
                else
                {
                    _1170 = current;
                }
            }
        }
        int _1190 = S0_COLOR_ARG2 & 15;
        highp vec4 _1187;
        if (_1190 == 0)
        {
            _1187 = vDiffuse;
        }
        else
        {
            if (_1190 == 2)
            {
                _1187 = t0;
            }
            else
            {
                if (_1190 == 3)
                {
                    _1187 = r_3;
                }
                else
                {
                    _1187 = current;
                }
            }
        }
        highp vec4 _1204;
        if (S0_COLOR_OP == 2)
        {
            _1204 = _1170;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1204 = _1187;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1204 = _1170 * _1187;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1204 = (_1170 * _1187) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1204 = _1170 + _1187;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1204 = mix(_1187, _1170, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1204 = mix(_1187, _1170, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1204 = mix(_1187, _1170, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1204 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1256 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1253;
        if (_1256 == 0)
        {
            _1253 = vDiffuse;
        }
        else
        {
            if (_1256 == 2)
            {
                _1253 = t0;
            }
            else
            {
                if (_1256 == 3)
                {
                    _1253 = r_3;
                }
                else
                {
                    _1253 = current;
                }
            }
        }
        int _1273 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1270;
        if (_1273 == 0)
        {
            _1270 = vDiffuse;
        }
        else
        {
            if (_1273 == 2)
            {
                _1270 = t0;
            }
            else
            {
                if (_1273 == 3)
                {
                    _1270 = r_3;
                }
                else
                {
                    _1270 = current;
                }
            }
        }
        highp vec4 _1287;
        if (S0_ALPHA_OP == 2)
        {
            _1287 = _1253;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1287 = _1270;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1287 = _1253 * _1270;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1287 = (_1253 * _1270) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1287 = _1253 + _1270;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1287 = mix(_1270, _1253, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1287 = mix(_1270, _1253, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1287 = mix(_1270, _1253, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1287 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1204.xyz, _1287.w);
    }
    if (_210)
    {
        int _1350 = S1_COLOR_ARG1 & 15;
        highp vec4 _1347;
        if (_1350 == 0)
        {
            _1347 = vDiffuse;
        }
        else
        {
            if (_1350 == 2)
            {
                _1347 = t1;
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
        int _1367 = S1_COLOR_ARG2 & 15;
        highp vec4 _1364;
        if (_1367 == 0)
        {
            _1364 = vDiffuse;
        }
        else
        {
            if (_1367 == 2)
            {
                _1364 = t1;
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
        if (S1_COLOR_OP == 2)
        {
            _1381 = _1347;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1381 = _1364;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1381 = _1347 * _1364;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1381 = (_1347 * _1364) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1381 = _1347 + _1364;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1381 = mix(_1364, _1347, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1381 = mix(_1364, _1347, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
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
        int _1433 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1430;
        if (_1433 == 0)
        {
            _1430 = vDiffuse;
        }
        else
        {
            if (_1433 == 2)
            {
                _1430 = t1;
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
        int _1450 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1447;
        if (_1450 == 0)
        {
            _1447 = vDiffuse;
        }
        else
        {
            if (_1450 == 2)
            {
                _1447 = t1;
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
        if (S1_ALPHA_OP == 2)
        {
            _1464 = _1430;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1464 = _1447;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1464 = _1430 * _1447;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1464 = (_1430 * _1447) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1464 = _1430 + _1447;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1464 = mix(_1447, _1430, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1464 = mix(_1447, _1430, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
    if (_343)
    {
        int _1527 = S2_COLOR_ARG1 & 15;
        highp vec4 _1524;
        if (_1527 == 0)
        {
            _1524 = vDiffuse;
        }
        else
        {
            if (_1527 == 2)
            {
                _1524 = t2;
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
        int _1544 = S2_COLOR_ARG2 & 15;
        highp vec4 _1541;
        if (_1544 == 0)
        {
            _1541 = vDiffuse;
        }
        else
        {
            if (_1544 == 2)
            {
                _1541 = t2;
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
        if (S2_COLOR_OP == 2)
        {
            _1558 = _1524;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1558 = _1541;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1558 = _1524 * _1541;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1558 = (_1524 * _1541) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1558 = _1524 + _1541;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1558 = mix(_1541, _1524, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1558 = mix(_1541, _1524, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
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
        int _1610 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1607;
        if (_1610 == 0)
        {
            _1607 = vDiffuse;
        }
        else
        {
            if (_1610 == 2)
            {
                _1607 = t2;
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
        int _1627 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1624;
        if (_1627 == 0)
        {
            _1624 = vDiffuse;
        }
        else
        {
            if (_1627 == 2)
            {
                _1624 = t2;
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
        if (S2_ALPHA_OP == 2)
        {
            _1641 = _1607;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1641 = _1624;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1641 = _1607 * _1624;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1641 = (_1607 * _1624) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1641 = _1607 + _1624;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1641 = mix(_1624, _1607, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1641 = mix(_1624, _1607, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
    if (_394)
    {
        int _1704 = S3_COLOR_ARG1 & 15;
        highp vec4 _1701;
        if (_1704 == 0)
        {
            _1701 = vDiffuse;
        }
        else
        {
            if (_1704 == 2)
            {
                _1701 = t3;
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
        int _1721 = S3_COLOR_ARG2 & 15;
        highp vec4 _1718;
        if (_1721 == 0)
        {
            _1718 = vDiffuse;
        }
        else
        {
            if (_1721 == 2)
            {
                _1718 = t3;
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
        if (S3_COLOR_OP == 2)
        {
            _1735 = _1701;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1735 = _1718;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1735 = _1701 * _1718;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1735 = (_1701 * _1718) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1735 = _1701 + _1718;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1735 = mix(_1718, _1701, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1735 = mix(_1718, _1701, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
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
        int _1787 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1784;
        if (_1787 == 0)
        {
            _1784 = vDiffuse;
        }
        else
        {
            if (_1787 == 2)
            {
                _1784 = t3;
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
        int _1804 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1801;
        if (_1804 == 0)
        {
            _1801 = vDiffuse;
        }
        else
        {
            if (_1804 == 2)
            {
                _1801 = t3;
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
        if (S3_ALPHA_OP == 2)
        {
            _1818 = _1784;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1818 = _1801;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1818 = _1784 * _1801;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1818 = (_1784 * _1801) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1818 = _1784 + _1801;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1818 = mix(_1801, _1784, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1818 = mix(_1801, _1784, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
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
    highp float _1869 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _1871;
        do
        {
            if (_1869 < 0.0009765625)
            {
                highp float _1872;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _1872 = 1.0;
                }
                else
                {
                    _1872 = 0.0;
                }
                _1871 = _1872;
                break;
            }
            _1871 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _1869) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _1871);
    }
    highp vec4 _1901 = current;
    _1901.w = coverage;
    current = _1901;
    if (SPECULAR != 0)
    {
        highp vec4 _786 = current;
        highp vec3 _1895 = clamp(_786.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1910 = _786;
        _1910.x = _1895.x;
        _1910.y = _1895.y;
        _1910.z = _1895.z;
        current = _1910;
    }
    else
    {
        highp vec4 _767 = current;
        highp vec3 _1892 = clamp(_767.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1904 = _767;
        _1904.x = _1892.x;
        _1904.y = _1892.y;
        _1904.z = _1892.z;
        current = _1904;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _815 = current;
        highp vec3 _819 = mix(r_4, _815.xyz, vec3(vFog));
        highp vec4 _1916 = _815;
        _1916.x = _819.x;
        _1916.y = _819.y;
        _1916.z = _819.z;
        current = _1916;
    }
    rhi_FragColor = current;
}

