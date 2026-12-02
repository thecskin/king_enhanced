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
            highp vec2 _918;
            if (S0_UV == 1)
            {
                _918 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _918 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _918 = vUv3;
                    }
                    else
                    {
                        _918 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _918);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _918);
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
            highp vec2 _938;
            if (S1_UV == 1)
            {
                _938 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _938 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _938 = vUv3;
                    }
                    else
                    {
                        _938 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _958;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _977 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _980 = cos(_977) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _982 = sin(_977) * SceneMaterial_1.gStageBump.data[0].x;
                        _958 = vec4(_980, _982, -_982, _980);
                    }
                    else
                    {
                        _958 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _994 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _996 = _994.x;
                    highp float _999 = _994.y;
                    uv = _938 + vec2((_958.x * _996) + (_958.z * _999), (_958.y * _996) + (_958.w * _999));
                }
                else
                {
                    uv = _938;
                }
            }
            else
            {
                uv = _938;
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
                highp vec4 _1009;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1009 = sampled_2;
                        break;
                    }
                    highp vec3 _1027 = (sampled_2.xyz * SceneEnvironment_1.gDialParams.z) * SceneEnvironment_1.gDialTint.xyz;
                    highp float _1033 = max(max(_1027.x, _1027.y), max(_1027.z, 0.001000000047497451305389404296875));
                    float _1047 = sampled_2.w;
                    _1009 = vec4(((_1027 * ((0.800000011920928955078125 * (1.0 - exp(_1033 * (-1.25)))) / _1033)) + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.y * _1047) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))))) * SceneEnvironment_1.gDialTint.w, _1047);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1009;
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
    bool _415 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_415)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1060;
            if (S2_UV == 1)
            {
                _1060 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1060 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1060 = vUv3;
                    }
                    else
                    {
                        _1060 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1080;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1099 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1102 = cos(_1099) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1104 = sin(_1099) * SceneMaterial_1.gStageBump.data[1].x;
                        _1080 = vec4(_1102, _1104, -_1104, _1102);
                    }
                    else
                    {
                        _1080 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1116 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1118 = _1116.x;
                    highp float _1121 = _1116.y;
                    uv = _1060 + vec2((_1080.x * _1118) + (_1080.z * _1121), (_1080.y * _1118) + (_1080.w * _1121));
                }
                else
                {
                    uv = _1060;
                }
            }
            else
            {
                uv = _1060;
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
    bool _466 = STAGES > 3;
    vec4 t3;
    if (_466)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1130;
            if (S3_UV == 1)
            {
                _1130 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1130 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1130 = vUv3;
                    }
                    else
                    {
                        _1130 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1150;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1169 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1172 = cos(_1169) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1174 = sin(_1169) * SceneMaterial_1.gStageBump.data[2].x;
                        _1150 = vec4(_1172, _1174, -_1174, _1172);
                    }
                    else
                    {
                        _1150 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1186 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1188 = _1186.x;
                    highp float _1191 = _1186.y;
                    uv = _1130 + vec2((_1150.x * _1188) + (_1150.z * _1191), (_1150.y * _1188) + (_1150.w * _1191));
                }
                else
                {
                    uv = _1130;
                }
            }
            else
            {
                uv = _1130;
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
    highp vec4 _1202 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_127)
    {
        if (S0_TEX == 2)
        {
            highp float _523 = _1202.x;
            highp float _1204;
            do
            {
                if (_523 < 0.0009765625)
                {
                    highp float _1205;
                    if (t0.w >= 0.5)
                    {
                        _1205 = 1.0;
                    }
                    else
                    {
                        _1205 = 0.0;
                    }
                    _1204 = _1205;
                    break;
                }
                _1204 = clamp(((t0.w - 0.5) / _523) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1204);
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
            highp float _563 = _1202.y;
            highp float _1223;
            do
            {
                if (_563 < 0.0009765625)
                {
                    highp float _1224;
                    if (t1.w >= 0.5)
                    {
                        _1224 = 1.0;
                    }
                    else
                    {
                        _1224 = 0.0;
                    }
                    _1223 = _1224;
                    break;
                }
                _1223 = clamp(((t1.w - 0.5) / _563) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1223);
        }
    }
    if (_415)
    {
        if (S2_TEX == 2)
        {
            highp float _574 = _1202.z;
            highp float _1242;
            do
            {
                if (_574 < 0.0009765625)
                {
                    highp float _1243;
                    if (t2.w >= 0.5)
                    {
                        _1243 = 1.0;
                    }
                    else
                    {
                        _1243 = 0.0;
                    }
                    _1242 = _1243;
                    break;
                }
                _1242 = clamp(((t2.w - 0.5) / _574) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1242);
        }
    }
    if (_466)
    {
        if (S3_TEX == 2)
        {
            highp float _585 = _1202.w;
            highp float _1261;
            do
            {
                if (_585 < 0.0009765625)
                {
                    highp float _1262;
                    if (t3.w >= 0.5)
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
                _1261 = clamp(((t3.w - 0.5) / _585) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1261);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_127)
    {
        int _1293 = S0_COLOR_ARG1 & 15;
        highp vec4 _1290;
        if (_1293 == 0)
        {
            _1290 = vDiffuse;
        }
        else
        {
            if (_1293 == 2)
            {
                _1290 = t0;
            }
            else
            {
                if (_1293 == 3)
                {
                    _1290 = r_3;
                }
                else
                {
                    _1290 = current;
                }
            }
        }
        int _1310 = S0_COLOR_ARG2 & 15;
        highp vec4 _1307;
        if (_1310 == 0)
        {
            _1307 = vDiffuse;
        }
        else
        {
            if (_1310 == 2)
            {
                _1307 = t0;
            }
            else
            {
                if (_1310 == 3)
                {
                    _1307 = r_3;
                }
                else
                {
                    _1307 = current;
                }
            }
        }
        highp vec4 _1324;
        if (S0_COLOR_OP == 2)
        {
            _1324 = _1290;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1324 = _1307;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1324 = _1290 * _1307;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1324 = (_1290 * _1307) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1324 = _1290 + _1307;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1324 = mix(_1307, _1290, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1324 = mix(_1307, _1290, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1324 = mix(_1307, _1290, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1324 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1376 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1373;
        if (_1376 == 0)
        {
            _1373 = vDiffuse;
        }
        else
        {
            if (_1376 == 2)
            {
                _1373 = t0;
            }
            else
            {
                if (_1376 == 3)
                {
                    _1373 = r_3;
                }
                else
                {
                    _1373 = current;
                }
            }
        }
        int _1393 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1390;
        if (_1393 == 0)
        {
            _1390 = vDiffuse;
        }
        else
        {
            if (_1393 == 2)
            {
                _1390 = t0;
            }
            else
            {
                if (_1393 == 3)
                {
                    _1390 = r_3;
                }
                else
                {
                    _1390 = current;
                }
            }
        }
        highp vec4 _1407;
        if (S0_ALPHA_OP == 2)
        {
            _1407 = _1373;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1407 = _1390;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1407 = _1373 * _1390;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1407 = (_1373 * _1390) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1407 = _1373 + _1390;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1407 = mix(_1390, _1373, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1407 = mix(_1390, _1373, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1407 = mix(_1390, _1373, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1407 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1324.xyz, _1407.w);
    }
    if (_210)
    {
        int _1470 = S1_COLOR_ARG1 & 15;
        highp vec4 _1467;
        if (_1470 == 0)
        {
            _1467 = vDiffuse;
        }
        else
        {
            if (_1470 == 2)
            {
                _1467 = t1;
            }
            else
            {
                if (_1470 == 3)
                {
                    _1467 = r_3;
                }
                else
                {
                    _1467 = current;
                }
            }
        }
        int _1487 = S1_COLOR_ARG2 & 15;
        highp vec4 _1484;
        if (_1487 == 0)
        {
            _1484 = vDiffuse;
        }
        else
        {
            if (_1487 == 2)
            {
                _1484 = t1;
            }
            else
            {
                if (_1487 == 3)
                {
                    _1484 = r_3;
                }
                else
                {
                    _1484 = current;
                }
            }
        }
        highp vec4 _1501;
        if (S1_COLOR_OP == 2)
        {
            _1501 = _1467;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1501 = _1484;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1501 = _1467 * _1484;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1501 = (_1467 * _1484) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1501 = _1467 + _1484;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1501 = mix(_1484, _1467, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1501 = mix(_1484, _1467, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1501 = mix(_1484, _1467, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1501 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1553 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1550;
        if (_1553 == 0)
        {
            _1550 = vDiffuse;
        }
        else
        {
            if (_1553 == 2)
            {
                _1550 = t1;
            }
            else
            {
                if (_1553 == 3)
                {
                    _1550 = r_3;
                }
                else
                {
                    _1550 = current;
                }
            }
        }
        int _1570 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1567;
        if (_1570 == 0)
        {
            _1567 = vDiffuse;
        }
        else
        {
            if (_1570 == 2)
            {
                _1567 = t1;
            }
            else
            {
                if (_1570 == 3)
                {
                    _1567 = r_3;
                }
                else
                {
                    _1567 = current;
                }
            }
        }
        highp vec4 _1584;
        if (S1_ALPHA_OP == 2)
        {
            _1584 = _1550;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1584 = _1567;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1584 = _1550 * _1567;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1584 = (_1550 * _1567) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1584 = _1550 + _1567;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1584 = mix(_1567, _1550, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1584 = mix(_1567, _1550, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1584 = mix(_1567, _1550, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1584 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1501.xyz, _1584.w);
    }
    if (_415)
    {
        int _1647 = S2_COLOR_ARG1 & 15;
        highp vec4 _1644;
        if (_1647 == 0)
        {
            _1644 = vDiffuse;
        }
        else
        {
            if (_1647 == 2)
            {
                _1644 = t2;
            }
            else
            {
                if (_1647 == 3)
                {
                    _1644 = r_3;
                }
                else
                {
                    _1644 = current;
                }
            }
        }
        int _1664 = S2_COLOR_ARG2 & 15;
        highp vec4 _1661;
        if (_1664 == 0)
        {
            _1661 = vDiffuse;
        }
        else
        {
            if (_1664 == 2)
            {
                _1661 = t2;
            }
            else
            {
                if (_1664 == 3)
                {
                    _1661 = r_3;
                }
                else
                {
                    _1661 = current;
                }
            }
        }
        highp vec4 _1678;
        if (S2_COLOR_OP == 2)
        {
            _1678 = _1644;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1678 = _1661;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1678 = _1644 * _1661;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1678 = (_1644 * _1661) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1678 = _1644 + _1661;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1678 = mix(_1661, _1644, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1678 = mix(_1661, _1644, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1678 = mix(_1661, _1644, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1678 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1730 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1727;
        if (_1730 == 0)
        {
            _1727 = vDiffuse;
        }
        else
        {
            if (_1730 == 2)
            {
                _1727 = t2;
            }
            else
            {
                if (_1730 == 3)
                {
                    _1727 = r_3;
                }
                else
                {
                    _1727 = current;
                }
            }
        }
        int _1747 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1744;
        if (_1747 == 0)
        {
            _1744 = vDiffuse;
        }
        else
        {
            if (_1747 == 2)
            {
                _1744 = t2;
            }
            else
            {
                if (_1747 == 3)
                {
                    _1744 = r_3;
                }
                else
                {
                    _1744 = current;
                }
            }
        }
        highp vec4 _1761;
        if (S2_ALPHA_OP == 2)
        {
            _1761 = _1727;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1761 = _1744;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1761 = _1727 * _1744;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1761 = (_1727 * _1744) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1761 = _1727 + _1744;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1761 = mix(_1744, _1727, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1761 = mix(_1744, _1727, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1761 = mix(_1744, _1727, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1761 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1678.xyz, _1761.w);
    }
    if (_466)
    {
        int _1824 = S3_COLOR_ARG1 & 15;
        highp vec4 _1821;
        if (_1824 == 0)
        {
            _1821 = vDiffuse;
        }
        else
        {
            if (_1824 == 2)
            {
                _1821 = t3;
            }
            else
            {
                if (_1824 == 3)
                {
                    _1821 = r_3;
                }
                else
                {
                    _1821 = current;
                }
            }
        }
        int _1841 = S3_COLOR_ARG2 & 15;
        highp vec4 _1838;
        if (_1841 == 0)
        {
            _1838 = vDiffuse;
        }
        else
        {
            if (_1841 == 2)
            {
                _1838 = t3;
            }
            else
            {
                if (_1841 == 3)
                {
                    _1838 = r_3;
                }
                else
                {
                    _1838 = current;
                }
            }
        }
        highp vec4 _1855;
        if (S3_COLOR_OP == 2)
        {
            _1855 = _1821;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1855 = _1838;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1855 = _1821 * _1838;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1855 = (_1821 * _1838) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1855 = _1821 + _1838;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1855 = mix(_1838, _1821, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1855 = mix(_1838, _1821, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1855 = mix(_1838, _1821, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1855 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1907 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1904;
        if (_1907 == 0)
        {
            _1904 = vDiffuse;
        }
        else
        {
            if (_1907 == 2)
            {
                _1904 = t3;
            }
            else
            {
                if (_1907 == 3)
                {
                    _1904 = r_3;
                }
                else
                {
                    _1904 = current;
                }
            }
        }
        int _1924 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1921;
        if (_1924 == 0)
        {
            _1921 = vDiffuse;
        }
        else
        {
            if (_1924 == 2)
            {
                _1921 = t3;
            }
            else
            {
                if (_1924 == 3)
                {
                    _1921 = r_3;
                }
                else
                {
                    _1921 = current;
                }
            }
        }
        highp vec4 _1938;
        if (S3_ALPHA_OP == 2)
        {
            _1938 = _1904;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1938 = _1921;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1938 = _1904 * _1921;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1938 = (_1904 * _1921) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1938 = _1904 + _1921;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1938 = mix(_1921, _1904, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1938 = mix(_1921, _1904, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1938 = mix(_1921, _1904, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1938 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1855.xyz, _1938.w);
    }
    highp float _1989 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _1991;
        do
        {
            if (_1989 < 0.0009765625)
            {
                highp float _1992;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _1992 = 1.0;
                }
                else
                {
                    _1992 = 0.0;
                }
                _1991 = _1992;
                break;
            }
            _1991 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _1989) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _1991);
    }
    highp vec4 _2023 = current;
    _2023.w = coverage;
    current = _2023;
    if (SPECULAR != 0)
    {
        highp vec4 _856 = current;
        highp vec3 _2015 = clamp(_856.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2032 = _856;
        _2032.x = _2015.x;
        _2032.y = _2015.y;
        _2032.z = _2015.z;
        current = _2032;
    }
    else
    {
        highp vec4 _837 = current;
        highp vec3 _2012 = clamp(_837.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2026 = _837;
        _2026.x = _2012.x;
        _2026.y = _2012.y;
        _2026.z = _2012.z;
        current = _2026;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _878 = current;
        highp vec3 _882 = mix(r_4, _878.xyz, vec3(vFog));
        highp vec4 _2038 = _878;
        _2038.x = _882.x;
        _2038.y = _882.y;
        _2038.z = _882.z;
        current = _2038;
    }
    rhi_FragColor = current;
}

