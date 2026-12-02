#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=1), не править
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
    bool _133 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_133)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _885;
            if (S0_UV == 1)
            {
                _885 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _885 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _885 = vUv3;
                    }
                    else
                    {
                        _885 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _885);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _885);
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
    bool _216 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_216)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _905;
            if (S1_UV == 1)
            {
                _905 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _905 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _905 = vUv3;
                    }
                    else
                    {
                        _905 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _925;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _944 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _947 = cos(_944) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _949 = sin(_944) * SceneMaterial_1.gStageBump.data[0].x;
                        _925 = vec4(_947, _949, -_949, _947);
                    }
                    else
                    {
                        _925 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _961 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _963 = _961.x;
                    highp float _966 = _961.y;
                    uv = _905 + vec2((_925.x * _963) + (_925.z * _966), (_925.y * _963) + (_925.w * _966));
                }
                else
                {
                    uv = _905;
                }
            }
            else
            {
                uv = _905;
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
                highp vec4 _976;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _976 = sampled_2;
                        break;
                    }
                    float _987 = sampled_2.w;
                    bool _988 = _987 > 0.5;
                    highp vec3 _977;
                    if (_988)
                    {
                        _977 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _977 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _1008 = _977;
                    highp vec3 _1009 = sampled_2.xyz * _1008;
                    highp float _1015 = max(max(_1009.x, _1009.y), max(_1009.z, 0.001000000047497451305389404296875));
                    highp vec3 _1022 = _1009 * ((0.800000011920928955078125 * (1.0 - exp(_1015 * (-1.25)))) / _1015);
                    if (!_988)
                    {
                        _977 = _1022 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _987) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _977 = _1022;
                    }
                    _976 = vec4(_977 * SceneEnvironment_1.gDialTint.w, _987);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _976;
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
    bool _457 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_457)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1050;
            if (S2_UV == 1)
            {
                _1050 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1050 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1050 = vUv3;
                    }
                    else
                    {
                        _1050 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1070;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1089 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1092 = cos(_1089) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1094 = sin(_1089) * SceneMaterial_1.gStageBump.data[1].x;
                        _1070 = vec4(_1092, _1094, -_1094, _1092);
                    }
                    else
                    {
                        _1070 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1106 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1108 = _1106.x;
                    highp float _1111 = _1106.y;
                    uv = _1050 + vec2((_1070.x * _1108) + (_1070.z * _1111), (_1070.y * _1108) + (_1070.w * _1111));
                }
                else
                {
                    uv = _1050;
                }
            }
            else
            {
                uv = _1050;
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
    bool _508 = STAGES > 3;
    vec4 t3;
    if (_508)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1120;
            if (S3_UV == 1)
            {
                _1120 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1120 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1120 = vUv3;
                    }
                    else
                    {
                        _1120 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1140;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1159 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1162 = cos(_1159) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1164 = sin(_1159) * SceneMaterial_1.gStageBump.data[2].x;
                        _1140 = vec4(_1162, _1164, -_1164, _1162);
                    }
                    else
                    {
                        _1140 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1176 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1178 = _1176.x;
                    highp float _1181 = _1176.y;
                    uv = _1120 + vec2((_1140.x * _1178) + (_1140.z * _1181), (_1140.y * _1178) + (_1140.w * _1181));
                }
                else
                {
                    uv = _1120;
                }
            }
            else
            {
                uv = _1120;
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
    if (_133)
    {
        if (S0_TEX == 2)
        {
            if (t0.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_216)
    {
        if (S1_TEX == 2)
        {
            if (t1.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_457)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_508)
    {
        if (S3_TEX == 2)
        {
            if (t3.w < 0.5)
            {
                discard;
            }
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_133)
    {
        int _1204 = S0_COLOR_ARG1 & 15;
        highp vec4 _1201;
        if (_1204 == 0)
        {
            _1201 = vDiffuse;
        }
        else
        {
            if (_1204 == 2)
            {
                _1201 = t0;
            }
            else
            {
                if (_1204 == 3)
                {
                    _1201 = r_3;
                }
                else
                {
                    _1201 = current;
                }
            }
        }
        int _1221 = S0_COLOR_ARG2 & 15;
        highp vec4 _1218;
        if (_1221 == 0)
        {
            _1218 = vDiffuse;
        }
        else
        {
            if (_1221 == 2)
            {
                _1218 = t0;
            }
            else
            {
                if (_1221 == 3)
                {
                    _1218 = r_3;
                }
                else
                {
                    _1218 = current;
                }
            }
        }
        highp vec4 _1235;
        if (S0_COLOR_OP == 2)
        {
            _1235 = _1201;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1235 = _1218;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1235 = _1201 * _1218;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1235 = (_1201 * _1218) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1235 = _1201 + _1218;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1235 = mix(_1218, _1201, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1235 = mix(_1218, _1201, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1235 = mix(_1218, _1201, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1235 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1287 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1284;
        if (_1287 == 0)
        {
            _1284 = vDiffuse;
        }
        else
        {
            if (_1287 == 2)
            {
                _1284 = t0;
            }
            else
            {
                if (_1287 == 3)
                {
                    _1284 = r_3;
                }
                else
                {
                    _1284 = current;
                }
            }
        }
        int _1304 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1301;
        if (_1304 == 0)
        {
            _1301 = vDiffuse;
        }
        else
        {
            if (_1304 == 2)
            {
                _1301 = t0;
            }
            else
            {
                if (_1304 == 3)
                {
                    _1301 = r_3;
                }
                else
                {
                    _1301 = current;
                }
            }
        }
        highp vec4 _1318;
        if (S0_ALPHA_OP == 2)
        {
            _1318 = _1284;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1318 = _1301;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1318 = _1284 * _1301;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1318 = (_1284 * _1301) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1318 = _1284 + _1301;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1318 = mix(_1301, _1284, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1318 = mix(_1301, _1284, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1318 = mix(_1301, _1284, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1318 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1235.xyz, _1318.w);
    }
    if (_216)
    {
        int _1381 = S1_COLOR_ARG1 & 15;
        highp vec4 _1378;
        if (_1381 == 0)
        {
            _1378 = vDiffuse;
        }
        else
        {
            if (_1381 == 2)
            {
                _1378 = t1;
            }
            else
            {
                if (_1381 == 3)
                {
                    _1378 = r_3;
                }
                else
                {
                    _1378 = current;
                }
            }
        }
        int _1398 = S1_COLOR_ARG2 & 15;
        highp vec4 _1395;
        if (_1398 == 0)
        {
            _1395 = vDiffuse;
        }
        else
        {
            if (_1398 == 2)
            {
                _1395 = t1;
            }
            else
            {
                if (_1398 == 3)
                {
                    _1395 = r_3;
                }
                else
                {
                    _1395 = current;
                }
            }
        }
        highp vec4 _1412;
        if (S1_COLOR_OP == 2)
        {
            _1412 = _1378;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1412 = _1395;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1412 = _1378 * _1395;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1412 = (_1378 * _1395) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1412 = _1378 + _1395;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1412 = mix(_1395, _1378, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1412 = mix(_1395, _1378, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1412 = mix(_1395, _1378, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1412 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1464 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1461;
        if (_1464 == 0)
        {
            _1461 = vDiffuse;
        }
        else
        {
            if (_1464 == 2)
            {
                _1461 = t1;
            }
            else
            {
                if (_1464 == 3)
                {
                    _1461 = r_3;
                }
                else
                {
                    _1461 = current;
                }
            }
        }
        int _1481 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1478;
        if (_1481 == 0)
        {
            _1478 = vDiffuse;
        }
        else
        {
            if (_1481 == 2)
            {
                _1478 = t1;
            }
            else
            {
                if (_1481 == 3)
                {
                    _1478 = r_3;
                }
                else
                {
                    _1478 = current;
                }
            }
        }
        highp vec4 _1495;
        if (S1_ALPHA_OP == 2)
        {
            _1495 = _1461;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1495 = _1478;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1495 = _1461 * _1478;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1495 = (_1461 * _1478) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1495 = _1461 + _1478;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1495 = mix(_1478, _1461, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1495 = mix(_1478, _1461, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1495 = mix(_1478, _1461, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1495 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1412.xyz, _1495.w);
    }
    if (_457)
    {
        int _1558 = S2_COLOR_ARG1 & 15;
        highp vec4 _1555;
        if (_1558 == 0)
        {
            _1555 = vDiffuse;
        }
        else
        {
            if (_1558 == 2)
            {
                _1555 = t2;
            }
            else
            {
                if (_1558 == 3)
                {
                    _1555 = r_3;
                }
                else
                {
                    _1555 = current;
                }
            }
        }
        int _1575 = S2_COLOR_ARG2 & 15;
        highp vec4 _1572;
        if (_1575 == 0)
        {
            _1572 = vDiffuse;
        }
        else
        {
            if (_1575 == 2)
            {
                _1572 = t2;
            }
            else
            {
                if (_1575 == 3)
                {
                    _1572 = r_3;
                }
                else
                {
                    _1572 = current;
                }
            }
        }
        highp vec4 _1589;
        if (S2_COLOR_OP == 2)
        {
            _1589 = _1555;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1589 = _1572;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1589 = _1555 * _1572;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1589 = (_1555 * _1572) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1589 = _1555 + _1572;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1589 = mix(_1572, _1555, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1589 = mix(_1572, _1555, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1589 = mix(_1572, _1555, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1589 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1641 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1638;
        if (_1641 == 0)
        {
            _1638 = vDiffuse;
        }
        else
        {
            if (_1641 == 2)
            {
                _1638 = t2;
            }
            else
            {
                if (_1641 == 3)
                {
                    _1638 = r_3;
                }
                else
                {
                    _1638 = current;
                }
            }
        }
        int _1658 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1655;
        if (_1658 == 0)
        {
            _1655 = vDiffuse;
        }
        else
        {
            if (_1658 == 2)
            {
                _1655 = t2;
            }
            else
            {
                if (_1658 == 3)
                {
                    _1655 = r_3;
                }
                else
                {
                    _1655 = current;
                }
            }
        }
        highp vec4 _1672;
        if (S2_ALPHA_OP == 2)
        {
            _1672 = _1638;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1672 = _1655;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1672 = _1638 * _1655;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1672 = (_1638 * _1655) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1672 = _1638 + _1655;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1672 = mix(_1655, _1638, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1672 = mix(_1655, _1638, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1672 = mix(_1655, _1638, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1672 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1589.xyz, _1672.w);
    }
    if (_508)
    {
        int _1735 = S3_COLOR_ARG1 & 15;
        highp vec4 _1732;
        if (_1735 == 0)
        {
            _1732 = vDiffuse;
        }
        else
        {
            if (_1735 == 2)
            {
                _1732 = t3;
            }
            else
            {
                if (_1735 == 3)
                {
                    _1732 = r_3;
                }
                else
                {
                    _1732 = current;
                }
            }
        }
        int _1752 = S3_COLOR_ARG2 & 15;
        highp vec4 _1749;
        if (_1752 == 0)
        {
            _1749 = vDiffuse;
        }
        else
        {
            if (_1752 == 2)
            {
                _1749 = t3;
            }
            else
            {
                if (_1752 == 3)
                {
                    _1749 = r_3;
                }
                else
                {
                    _1749 = current;
                }
            }
        }
        highp vec4 _1766;
        if (S3_COLOR_OP == 2)
        {
            _1766 = _1732;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1766 = _1749;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1766 = _1732 * _1749;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1766 = (_1732 * _1749) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1766 = _1732 + _1749;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1766 = mix(_1749, _1732, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1766 = mix(_1749, _1732, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1766 = mix(_1749, _1732, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1766 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1818 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1815;
        if (_1818 == 0)
        {
            _1815 = vDiffuse;
        }
        else
        {
            if (_1818 == 2)
            {
                _1815 = t3;
            }
            else
            {
                if (_1818 == 3)
                {
                    _1815 = r_3;
                }
                else
                {
                    _1815 = current;
                }
            }
        }
        int _1835 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1832;
        if (_1835 == 0)
        {
            _1832 = vDiffuse;
        }
        else
        {
            if (_1835 == 2)
            {
                _1832 = t3;
            }
            else
            {
                if (_1835 == 3)
                {
                    _1832 = r_3;
                }
                else
                {
                    _1832 = current;
                }
            }
        }
        highp vec4 _1849;
        if (S3_ALPHA_OP == 2)
        {
            _1849 = _1815;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1849 = _1832;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1849 = _1815 * _1832;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1849 = (_1815 * _1832) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1849 = _1815 + _1832;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1849 = mix(_1832, _1815, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1849 = mix(_1832, _1815, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1849 = mix(_1832, _1815, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1849 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1766.xyz, _1849.w);
    }
    if (ALPHA_TEST != 0)
    {
        if (current.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    if (SPECULAR != 0)
    {
        highp vec4 _828 = current;
        highp vec3 _1903 = clamp(_828.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1918 = _828;
        _1918.x = _1903.x;
        _1918.y = _1903.y;
        _1918.z = _1903.z;
        current = _1918;
    }
    else
    {
        highp vec4 _807 = current;
        highp vec3 _1900 = clamp(_807.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1912 = _807;
        _1912.x = _1900.x;
        _1912.y = _1900.y;
        _1912.z = _1900.z;
        current = _1912;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _850 = current;
        highp vec3 _854 = mix(r_4, _850.xyz, vec3(vFog));
        highp vec4 _1924 = _850;
        _1924.x = _854.x;
        _1924.y = _854.y;
        _1924.z = _854.z;
        current = _1924;
    }
    rhi_FragColor = current;
}

