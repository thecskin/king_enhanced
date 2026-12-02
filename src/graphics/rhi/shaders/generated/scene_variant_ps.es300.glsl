#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=0), не править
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
    bool _105 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_105)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _804;
            if (S0_UV == 1)
            {
                _804 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _804 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _804 = vUv3;
                    }
                    else
                    {
                        _804 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _804);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _804);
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
    bool _188 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_188)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _824;
            if (S1_UV == 1)
            {
                _824 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _824 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _824 = vUv3;
                    }
                    else
                    {
                        _824 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _844;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _863 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _866 = cos(_863) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _868 = sin(_863) * SceneMaterial_1.gStageBump.data[0].x;
                        _844 = vec4(_866, _868, -_868, _866);
                    }
                    else
                    {
                        _844 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _880 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _882 = _880.x;
                    highp float _885 = _880.y;
                    uv = _824 + vec2((_844.x * _882) + (_844.z * _885), (_844.y * _882) + (_844.w * _885));
                }
                else
                {
                    uv = _824;
                }
            }
            else
            {
                uv = _824;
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
                highp vec4 _895;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _895 = sampled_2;
                        break;
                    }
                    float _906 = sampled_2.w;
                    bool _907 = _906 > 0.5;
                    highp vec3 _896;
                    if (_907)
                    {
                        _896 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
                    }
                    else
                    {
                        _896 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
                    }
                    highp vec3 _927 = _896;
                    highp vec3 _928 = sampled_2.xyz * _927;
                    highp float _934 = max(max(_928.x, _928.y), max(_928.z, 0.001000000047497451305389404296875));
                    highp vec3 _941 = _928 * ((0.800000011920928955078125 * (1.0 - exp(_934 * (-1.25)))) / _934);
                    if (!_907)
                    {
                        _896 = _941 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _906) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _896 = _941;
                    }
                    _895 = vec4(_896 * SceneEnvironment_1.gDialTint.w, _906);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _895;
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
    bool _427 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_427)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _968;
            if (S2_UV == 1)
            {
                _968 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _968 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _968 = vUv3;
                    }
                    else
                    {
                        _968 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _988;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1007 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1010 = cos(_1007) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1012 = sin(_1007) * SceneMaterial_1.gStageBump.data[1].x;
                        _988 = vec4(_1010, _1012, -_1012, _1010);
                    }
                    else
                    {
                        _988 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1024 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1026 = _1024.x;
                    highp float _1029 = _1024.y;
                    uv = _968 + vec2((_988.x * _1026) + (_988.z * _1029), (_988.y * _1026) + (_988.w * _1029));
                }
                else
                {
                    uv = _968;
                }
            }
            else
            {
                uv = _968;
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
    bool _478 = STAGES > 3;
    vec4 t3;
    if (_478)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1038;
            if (S3_UV == 1)
            {
                _1038 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1038 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1038 = vUv3;
                    }
                    else
                    {
                        _1038 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1058;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1077 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1080 = cos(_1077) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1082 = sin(_1077) * SceneMaterial_1.gStageBump.data[2].x;
                        _1058 = vec4(_1080, _1082, -_1082, _1080);
                    }
                    else
                    {
                        _1058 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1094 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1096 = _1094.x;
                    highp float _1099 = _1094.y;
                    uv = _1038 + vec2((_1058.x * _1096) + (_1058.z * _1099), (_1058.y * _1096) + (_1058.w * _1099));
                }
                else
                {
                    uv = _1038;
                }
            }
            else
            {
                uv = _1038;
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
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_105)
    {
        int _1122 = S0_COLOR_ARG1 & 15;
        highp vec4 _1119;
        if (_1122 == 0)
        {
            _1119 = vDiffuse;
        }
        else
        {
            if (_1122 == 2)
            {
                _1119 = t0;
            }
            else
            {
                if (_1122 == 3)
                {
                    _1119 = r_3;
                }
                else
                {
                    _1119 = current;
                }
            }
        }
        int _1139 = S0_COLOR_ARG2 & 15;
        highp vec4 _1136;
        if (_1139 == 0)
        {
            _1136 = vDiffuse;
        }
        else
        {
            if (_1139 == 2)
            {
                _1136 = t0;
            }
            else
            {
                if (_1139 == 3)
                {
                    _1136 = r_3;
                }
                else
                {
                    _1136 = current;
                }
            }
        }
        highp vec4 _1153;
        if (S0_COLOR_OP == 2)
        {
            _1153 = _1119;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1153 = _1136;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1153 = _1119 * _1136;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1153 = (_1119 * _1136) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1153 = _1119 + _1136;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1153 = mix(_1136, _1119, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1153 = mix(_1136, _1119, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1153 = mix(_1136, _1119, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1153 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1205 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1202;
        if (_1205 == 0)
        {
            _1202 = vDiffuse;
        }
        else
        {
            if (_1205 == 2)
            {
                _1202 = t0;
            }
            else
            {
                if (_1205 == 3)
                {
                    _1202 = r_3;
                }
                else
                {
                    _1202 = current;
                }
            }
        }
        int _1222 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1219;
        if (_1222 == 0)
        {
            _1219 = vDiffuse;
        }
        else
        {
            if (_1222 == 2)
            {
                _1219 = t0;
            }
            else
            {
                if (_1222 == 3)
                {
                    _1219 = r_3;
                }
                else
                {
                    _1219 = current;
                }
            }
        }
        highp vec4 _1236;
        if (S0_ALPHA_OP == 2)
        {
            _1236 = _1202;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1236 = _1219;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1236 = _1202 * _1219;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1236 = (_1202 * _1219) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1236 = _1202 + _1219;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1236 = mix(_1219, _1202, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1236 = mix(_1219, _1202, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1236 = mix(_1219, _1202, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1236 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1153.xyz, _1236.w);
    }
    if (_188)
    {
        int _1299 = S1_COLOR_ARG1 & 15;
        highp vec4 _1296;
        if (_1299 == 0)
        {
            _1296 = vDiffuse;
        }
        else
        {
            if (_1299 == 2)
            {
                _1296 = t1;
            }
            else
            {
                if (_1299 == 3)
                {
                    _1296 = r_3;
                }
                else
                {
                    _1296 = current;
                }
            }
        }
        int _1316 = S1_COLOR_ARG2 & 15;
        highp vec4 _1313;
        if (_1316 == 0)
        {
            _1313 = vDiffuse;
        }
        else
        {
            if (_1316 == 2)
            {
                _1313 = t1;
            }
            else
            {
                if (_1316 == 3)
                {
                    _1313 = r_3;
                }
                else
                {
                    _1313 = current;
                }
            }
        }
        highp vec4 _1330;
        if (S1_COLOR_OP == 2)
        {
            _1330 = _1296;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1330 = _1313;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1330 = _1296 * _1313;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1330 = (_1296 * _1313) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1330 = _1296 + _1313;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1330 = mix(_1313, _1296, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1330 = mix(_1313, _1296, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1330 = mix(_1313, _1296, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1330 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1382 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1379;
        if (_1382 == 0)
        {
            _1379 = vDiffuse;
        }
        else
        {
            if (_1382 == 2)
            {
                _1379 = t1;
            }
            else
            {
                if (_1382 == 3)
                {
                    _1379 = r_3;
                }
                else
                {
                    _1379 = current;
                }
            }
        }
        int _1399 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1396;
        if (_1399 == 0)
        {
            _1396 = vDiffuse;
        }
        else
        {
            if (_1399 == 2)
            {
                _1396 = t1;
            }
            else
            {
                if (_1399 == 3)
                {
                    _1396 = r_3;
                }
                else
                {
                    _1396 = current;
                }
            }
        }
        highp vec4 _1413;
        if (S1_ALPHA_OP == 2)
        {
            _1413 = _1379;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1413 = _1396;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1413 = _1379 * _1396;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1413 = (_1379 * _1396) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1413 = _1379 + _1396;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1413 = mix(_1396, _1379, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1413 = mix(_1396, _1379, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1413 = mix(_1396, _1379, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1413 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1330.xyz, _1413.w);
    }
    if (_427)
    {
        int _1476 = S2_COLOR_ARG1 & 15;
        highp vec4 _1473;
        if (_1476 == 0)
        {
            _1473 = vDiffuse;
        }
        else
        {
            if (_1476 == 2)
            {
                _1473 = t2;
            }
            else
            {
                if (_1476 == 3)
                {
                    _1473 = r_3;
                }
                else
                {
                    _1473 = current;
                }
            }
        }
        int _1493 = S2_COLOR_ARG2 & 15;
        highp vec4 _1490;
        if (_1493 == 0)
        {
            _1490 = vDiffuse;
        }
        else
        {
            if (_1493 == 2)
            {
                _1490 = t2;
            }
            else
            {
                if (_1493 == 3)
                {
                    _1490 = r_3;
                }
                else
                {
                    _1490 = current;
                }
            }
        }
        highp vec4 _1507;
        if (S2_COLOR_OP == 2)
        {
            _1507 = _1473;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1507 = _1490;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1507 = _1473 * _1490;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1507 = (_1473 * _1490) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1507 = _1473 + _1490;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1507 = mix(_1490, _1473, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1507 = mix(_1490, _1473, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1507 = mix(_1490, _1473, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1507 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1559 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1556;
        if (_1559 == 0)
        {
            _1556 = vDiffuse;
        }
        else
        {
            if (_1559 == 2)
            {
                _1556 = t2;
            }
            else
            {
                if (_1559 == 3)
                {
                    _1556 = r_3;
                }
                else
                {
                    _1556 = current;
                }
            }
        }
        int _1576 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1573;
        if (_1576 == 0)
        {
            _1573 = vDiffuse;
        }
        else
        {
            if (_1576 == 2)
            {
                _1573 = t2;
            }
            else
            {
                if (_1576 == 3)
                {
                    _1573 = r_3;
                }
                else
                {
                    _1573 = current;
                }
            }
        }
        highp vec4 _1590;
        if (S2_ALPHA_OP == 2)
        {
            _1590 = _1556;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1590 = _1573;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1590 = _1556 * _1573;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1590 = (_1556 * _1573) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1590 = _1556 + _1573;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1590 = mix(_1573, _1556, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1590 = mix(_1573, _1556, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1590 = mix(_1573, _1556, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1590 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1507.xyz, _1590.w);
    }
    if (_478)
    {
        int _1653 = S3_COLOR_ARG1 & 15;
        highp vec4 _1650;
        if (_1653 == 0)
        {
            _1650 = vDiffuse;
        }
        else
        {
            if (_1653 == 2)
            {
                _1650 = t3;
            }
            else
            {
                if (_1653 == 3)
                {
                    _1650 = r_3;
                }
                else
                {
                    _1650 = current;
                }
            }
        }
        int _1670 = S3_COLOR_ARG2 & 15;
        highp vec4 _1667;
        if (_1670 == 0)
        {
            _1667 = vDiffuse;
        }
        else
        {
            if (_1670 == 2)
            {
                _1667 = t3;
            }
            else
            {
                if (_1670 == 3)
                {
                    _1667 = r_3;
                }
                else
                {
                    _1667 = current;
                }
            }
        }
        highp vec4 _1684;
        if (S3_COLOR_OP == 2)
        {
            _1684 = _1650;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1684 = _1667;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1684 = _1650 * _1667;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1684 = (_1650 * _1667) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1684 = _1650 + _1667;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1684 = mix(_1667, _1650, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1684 = mix(_1667, _1650, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1684 = mix(_1667, _1650, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1684 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1736 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1733;
        if (_1736 == 0)
        {
            _1733 = vDiffuse;
        }
        else
        {
            if (_1736 == 2)
            {
                _1733 = t3;
            }
            else
            {
                if (_1736 == 3)
                {
                    _1733 = r_3;
                }
                else
                {
                    _1733 = current;
                }
            }
        }
        int _1753 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1750;
        if (_1753 == 0)
        {
            _1750 = vDiffuse;
        }
        else
        {
            if (_1753 == 2)
            {
                _1750 = t3;
            }
            else
            {
                if (_1753 == 3)
                {
                    _1750 = r_3;
                }
                else
                {
                    _1750 = current;
                }
            }
        }
        highp vec4 _1767;
        if (S3_ALPHA_OP == 2)
        {
            _1767 = _1733;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1767 = _1750;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1767 = _1733 * _1750;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1767 = (_1733 * _1750) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1767 = _1733 + _1750;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1767 = mix(_1750, _1733, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1767 = mix(_1750, _1733, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1767 = mix(_1750, _1733, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1767 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1684.xyz, _1767.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _747 = current;
        highp vec3 _1821 = clamp(_747.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1836 = _747;
        _1836.x = _1821.x;
        _1836.y = _1821.y;
        _1836.z = _1821.z;
        current = _1836;
    }
    else
    {
        highp vec4 _726 = current;
        highp vec3 _1818 = clamp(_726.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1830 = _726;
        _1830.x = _1818.x;
        _1830.y = _1818.y;
        _1830.z = _1818.z;
        current = _1830;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _769 = current;
        highp vec3 _773 = mix(r_4, _769.xyz, vec3(vFog));
        highp vec4 _1842 = _769;
        _1842.x = _773.x;
        _1842.y = _773.y;
        _1842.z = _773.z;
        current = _1842;
    }
    rhi_FragColor = current;
}

