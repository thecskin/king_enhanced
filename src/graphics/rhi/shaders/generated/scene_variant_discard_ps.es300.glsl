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
            highp vec2 _851;
            if (S0_UV == 1)
            {
                _851 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _851 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _851 = vUv3;
                    }
                    else
                    {
                        _851 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _851);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _851);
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
            highp vec2 _871;
            if (S1_UV == 1)
            {
                _871 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _871 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _871 = vUv3;
                    }
                    else
                    {
                        _871 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _891;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _910 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _913 = cos(_910) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _915 = sin(_910) * SceneMaterial_1.gStageBump.data[0].x;
                        _891 = vec4(_913, _915, -_915, _913);
                    }
                    else
                    {
                        _891 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _927 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _929 = _927.x;
                    highp float _932 = _927.y;
                    uv = _871 + vec2((_891.x * _929) + (_891.z * _932), (_891.y * _929) + (_891.w * _932));
                }
                else
                {
                    uv = _871;
                }
            }
            else
            {
                uv = _871;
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
                highp vec4 _942;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _942 = sampled_2;
                        break;
                    }
                    highp vec3 _960 = (sampled_2.xyz * SceneEnvironment_1.gDialParams.z) * SceneEnvironment_1.gDialTint.xyz;
                    highp float _966 = max(max(_960.x, _960.y), max(_960.z, 0.001000000047497451305389404296875));
                    float _980 = sampled_2.w;
                    _942 = vec4(((_960 * ((0.800000011920928955078125 * (1.0 - exp(_966 * (-1.25)))) / _966)) + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.y * _980) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))))) * SceneEnvironment_1.gDialTint.w, _980);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _942;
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
    bool _421 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_421)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _993;
            if (S2_UV == 1)
            {
                _993 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _993 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _993 = vUv3;
                    }
                    else
                    {
                        _993 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1013;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1032 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1035 = cos(_1032) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1037 = sin(_1032) * SceneMaterial_1.gStageBump.data[1].x;
                        _1013 = vec4(_1035, _1037, -_1037, _1035);
                    }
                    else
                    {
                        _1013 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1049 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1051 = _1049.x;
                    highp float _1054 = _1049.y;
                    uv = _993 + vec2((_1013.x * _1051) + (_1013.z * _1054), (_1013.y * _1051) + (_1013.w * _1054));
                }
                else
                {
                    uv = _993;
                }
            }
            else
            {
                uv = _993;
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
    bool _472 = STAGES > 3;
    vec4 t3;
    if (_472)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1063;
            if (S3_UV == 1)
            {
                _1063 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1063 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1063 = vUv3;
                    }
                    else
                    {
                        _1063 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1083;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1102 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1105 = cos(_1102) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1107 = sin(_1102) * SceneMaterial_1.gStageBump.data[2].x;
                        _1083 = vec4(_1105, _1107, -_1107, _1105);
                    }
                    else
                    {
                        _1083 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1119 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1121 = _1119.x;
                    highp float _1124 = _1119.y;
                    uv = _1063 + vec2((_1083.x * _1121) + (_1083.z * _1124), (_1083.y * _1121) + (_1083.w * _1124));
                }
                else
                {
                    uv = _1063;
                }
            }
            else
            {
                uv = _1063;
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
    if (_421)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_472)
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
        int _1147 = S0_COLOR_ARG1 & 15;
        highp vec4 _1144;
        if (_1147 == 0)
        {
            _1144 = vDiffuse;
        }
        else
        {
            if (_1147 == 2)
            {
                _1144 = t0;
            }
            else
            {
                if (_1147 == 3)
                {
                    _1144 = r_3;
                }
                else
                {
                    _1144 = current;
                }
            }
        }
        int _1164 = S0_COLOR_ARG2 & 15;
        highp vec4 _1161;
        if (_1164 == 0)
        {
            _1161 = vDiffuse;
        }
        else
        {
            if (_1164 == 2)
            {
                _1161 = t0;
            }
            else
            {
                if (_1164 == 3)
                {
                    _1161 = r_3;
                }
                else
                {
                    _1161 = current;
                }
            }
        }
        highp vec4 _1178;
        if (S0_COLOR_OP == 2)
        {
            _1178 = _1144;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1178 = _1161;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1178 = _1144 * _1161;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1178 = (_1144 * _1161) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1178 = _1144 + _1161;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1178 = mix(_1161, _1144, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1178 = mix(_1161, _1144, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1178 = mix(_1161, _1144, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1178 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1230 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1227;
        if (_1230 == 0)
        {
            _1227 = vDiffuse;
        }
        else
        {
            if (_1230 == 2)
            {
                _1227 = t0;
            }
            else
            {
                if (_1230 == 3)
                {
                    _1227 = r_3;
                }
                else
                {
                    _1227 = current;
                }
            }
        }
        int _1247 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1244;
        if (_1247 == 0)
        {
            _1244 = vDiffuse;
        }
        else
        {
            if (_1247 == 2)
            {
                _1244 = t0;
            }
            else
            {
                if (_1247 == 3)
                {
                    _1244 = r_3;
                }
                else
                {
                    _1244 = current;
                }
            }
        }
        highp vec4 _1261;
        if (S0_ALPHA_OP == 2)
        {
            _1261 = _1227;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1261 = _1244;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1261 = _1227 * _1244;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1261 = (_1227 * _1244) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1261 = _1227 + _1244;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1261 = mix(_1244, _1227, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1261 = mix(_1244, _1227, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1261 = mix(_1244, _1227, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1261 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1178.xyz, _1261.w);
    }
    if (_216)
    {
        int _1324 = S1_COLOR_ARG1 & 15;
        highp vec4 _1321;
        if (_1324 == 0)
        {
            _1321 = vDiffuse;
        }
        else
        {
            if (_1324 == 2)
            {
                _1321 = t1;
            }
            else
            {
                if (_1324 == 3)
                {
                    _1321 = r_3;
                }
                else
                {
                    _1321 = current;
                }
            }
        }
        int _1341 = S1_COLOR_ARG2 & 15;
        highp vec4 _1338;
        if (_1341 == 0)
        {
            _1338 = vDiffuse;
        }
        else
        {
            if (_1341 == 2)
            {
                _1338 = t1;
            }
            else
            {
                if (_1341 == 3)
                {
                    _1338 = r_3;
                }
                else
                {
                    _1338 = current;
                }
            }
        }
        highp vec4 _1355;
        if (S1_COLOR_OP == 2)
        {
            _1355 = _1321;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1355 = _1338;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1355 = _1321 * _1338;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1355 = (_1321 * _1338) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1355 = _1321 + _1338;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1355 = mix(_1338, _1321, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1355 = mix(_1338, _1321, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1355 = mix(_1338, _1321, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1355 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1407 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1404;
        if (_1407 == 0)
        {
            _1404 = vDiffuse;
        }
        else
        {
            if (_1407 == 2)
            {
                _1404 = t1;
            }
            else
            {
                if (_1407 == 3)
                {
                    _1404 = r_3;
                }
                else
                {
                    _1404 = current;
                }
            }
        }
        int _1424 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1421;
        if (_1424 == 0)
        {
            _1421 = vDiffuse;
        }
        else
        {
            if (_1424 == 2)
            {
                _1421 = t1;
            }
            else
            {
                if (_1424 == 3)
                {
                    _1421 = r_3;
                }
                else
                {
                    _1421 = current;
                }
            }
        }
        highp vec4 _1438;
        if (S1_ALPHA_OP == 2)
        {
            _1438 = _1404;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1438 = _1421;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1438 = _1404 * _1421;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1438 = (_1404 * _1421) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1438 = _1404 + _1421;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1438 = mix(_1421, _1404, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1438 = mix(_1421, _1404, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1438 = mix(_1421, _1404, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1438 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1355.xyz, _1438.w);
    }
    if (_421)
    {
        int _1501 = S2_COLOR_ARG1 & 15;
        highp vec4 _1498;
        if (_1501 == 0)
        {
            _1498 = vDiffuse;
        }
        else
        {
            if (_1501 == 2)
            {
                _1498 = t2;
            }
            else
            {
                if (_1501 == 3)
                {
                    _1498 = r_3;
                }
                else
                {
                    _1498 = current;
                }
            }
        }
        int _1518 = S2_COLOR_ARG2 & 15;
        highp vec4 _1515;
        if (_1518 == 0)
        {
            _1515 = vDiffuse;
        }
        else
        {
            if (_1518 == 2)
            {
                _1515 = t2;
            }
            else
            {
                if (_1518 == 3)
                {
                    _1515 = r_3;
                }
                else
                {
                    _1515 = current;
                }
            }
        }
        highp vec4 _1532;
        if (S2_COLOR_OP == 2)
        {
            _1532 = _1498;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1532 = _1515;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1532 = _1498 * _1515;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1532 = (_1498 * _1515) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1532 = _1498 + _1515;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1532 = mix(_1515, _1498, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1532 = mix(_1515, _1498, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1532 = mix(_1515, _1498, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1532 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1584 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1581;
        if (_1584 == 0)
        {
            _1581 = vDiffuse;
        }
        else
        {
            if (_1584 == 2)
            {
                _1581 = t2;
            }
            else
            {
                if (_1584 == 3)
                {
                    _1581 = r_3;
                }
                else
                {
                    _1581 = current;
                }
            }
        }
        int _1601 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1598;
        if (_1601 == 0)
        {
            _1598 = vDiffuse;
        }
        else
        {
            if (_1601 == 2)
            {
                _1598 = t2;
            }
            else
            {
                if (_1601 == 3)
                {
                    _1598 = r_3;
                }
                else
                {
                    _1598 = current;
                }
            }
        }
        highp vec4 _1615;
        if (S2_ALPHA_OP == 2)
        {
            _1615 = _1581;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1615 = _1598;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1615 = _1581 * _1598;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1615 = (_1581 * _1598) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1615 = _1581 + _1598;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1615 = mix(_1598, _1581, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1615 = mix(_1598, _1581, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1615 = mix(_1598, _1581, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1615 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1532.xyz, _1615.w);
    }
    if (_472)
    {
        int _1678 = S3_COLOR_ARG1 & 15;
        highp vec4 _1675;
        if (_1678 == 0)
        {
            _1675 = vDiffuse;
        }
        else
        {
            if (_1678 == 2)
            {
                _1675 = t3;
            }
            else
            {
                if (_1678 == 3)
                {
                    _1675 = r_3;
                }
                else
                {
                    _1675 = current;
                }
            }
        }
        int _1695 = S3_COLOR_ARG2 & 15;
        highp vec4 _1692;
        if (_1695 == 0)
        {
            _1692 = vDiffuse;
        }
        else
        {
            if (_1695 == 2)
            {
                _1692 = t3;
            }
            else
            {
                if (_1695 == 3)
                {
                    _1692 = r_3;
                }
                else
                {
                    _1692 = current;
                }
            }
        }
        highp vec4 _1709;
        if (S3_COLOR_OP == 2)
        {
            _1709 = _1675;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1709 = _1692;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1709 = _1675 * _1692;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1709 = (_1675 * _1692) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1709 = _1675 + _1692;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1709 = mix(_1692, _1675, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1709 = mix(_1692, _1675, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1709 = mix(_1692, _1675, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1709 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1761 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1758;
        if (_1761 == 0)
        {
            _1758 = vDiffuse;
        }
        else
        {
            if (_1761 == 2)
            {
                _1758 = t3;
            }
            else
            {
                if (_1761 == 3)
                {
                    _1758 = r_3;
                }
                else
                {
                    _1758 = current;
                }
            }
        }
        int _1778 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1775;
        if (_1778 == 0)
        {
            _1775 = vDiffuse;
        }
        else
        {
            if (_1778 == 2)
            {
                _1775 = t3;
            }
            else
            {
                if (_1778 == 3)
                {
                    _1775 = r_3;
                }
                else
                {
                    _1775 = current;
                }
            }
        }
        highp vec4 _1792;
        if (S3_ALPHA_OP == 2)
        {
            _1792 = _1758;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1792 = _1775;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1792 = _1758 * _1775;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1792 = (_1758 * _1775) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1792 = _1758 + _1775;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1792 = mix(_1775, _1758, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1792 = mix(_1775, _1758, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1792 = mix(_1775, _1758, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1792 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1709.xyz, _1792.w);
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
        highp vec4 _794 = current;
        highp vec3 _1847 = clamp(_794.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1862 = _794;
        _1862.x = _1847.x;
        _1862.y = _1847.y;
        _1862.z = _1847.z;
        current = _1862;
    }
    else
    {
        highp vec4 _773 = current;
        highp vec3 _1844 = clamp(_773.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1856 = _773;
        _1856.x = _1844.x;
        _1856.y = _1844.y;
        _1856.z = _1844.z;
        current = _1856;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _816 = current;
        highp vec3 _820 = mix(r_4, _816.xyz, vec3(vFog));
        highp vec4 _1868 = _816;
        _1868.x = _820.x;
        _1868.y = _820.y;
        _1868.z = _820.z;
        current = _1868;
    }
    rhi_FragColor = current;
}

