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
    bool _105 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_105)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _697;
            if (S0_UV == 1)
            {
                _697 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _697 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _697 = vUv3;
                    }
                    else
                    {
                        _697 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _697);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _697);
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
    vec4 t1;
    highp vec2 uv;
    if (_188)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _717;
            if (S1_UV == 1)
            {
                _717 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _717 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _717 = vUv3;
                    }
                    else
                    {
                        _717 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _737;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _756 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _759 = cos(_756) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _761 = sin(_756) * SceneMaterial_1.gStageBump.data[0].x;
                        _737 = vec4(_759, _761, -_761, _759);
                    }
                    else
                    {
                        _737 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _773 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _775 = _773.x;
                    highp float _778 = _773.y;
                    uv = _717 + vec2((_737.x * _775) + (_737.z * _778), (_737.y * _775) + (_737.w * _778));
                }
                else
                {
                    uv = _717;
                }
            }
            else
            {
                uv = _717;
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
    bool _321 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_321)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _787;
            if (S2_UV == 1)
            {
                _787 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _787 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _787 = vUv3;
                    }
                    else
                    {
                        _787 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _807;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _826 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _829 = cos(_826) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _831 = sin(_826) * SceneMaterial_1.gStageBump.data[1].x;
                        _807 = vec4(_829, _831, -_831, _829);
                    }
                    else
                    {
                        _807 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _843 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _845 = _843.x;
                    highp float _848 = _843.y;
                    uv = _787 + vec2((_807.x * _845) + (_807.z * _848), (_807.y * _845) + (_807.w * _848));
                }
                else
                {
                    uv = _787;
                }
            }
            else
            {
                uv = _787;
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
    bool _372 = STAGES > 3;
    vec4 t3;
    if (_372)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _857;
            if (S3_UV == 1)
            {
                _857 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _857 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _857 = vUv3;
                    }
                    else
                    {
                        _857 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _877;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _896 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _899 = cos(_896) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _901 = sin(_896) * SceneMaterial_1.gStageBump.data[2].x;
                        _877 = vec4(_899, _901, -_901, _899);
                    }
                    else
                    {
                        _877 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _913 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _915 = _913.x;
                    highp float _918 = _913.y;
                    uv = _857 + vec2((_877.x * _915) + (_877.z * _918), (_877.y * _915) + (_877.w * _918));
                }
                else
                {
                    uv = _857;
                }
            }
            else
            {
                uv = _857;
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
    vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_105)
    {
        int _941 = S0_COLOR_ARG1 & 15;
        vec4 _938;
        if (_941 == 0)
        {
            _938 = vDiffuse;
        }
        else
        {
            if (_941 == 2)
            {
                _938 = t0;
            }
            else
            {
                if (_941 == 3)
                {
                    _938 = r_3;
                }
                else
                {
                    _938 = current;
                }
            }
        }
        int _958 = S0_COLOR_ARG2 & 15;
        vec4 _955;
        if (_958 == 0)
        {
            _955 = vDiffuse;
        }
        else
        {
            if (_958 == 2)
            {
                _955 = t0;
            }
            else
            {
                if (_958 == 3)
                {
                    _955 = r_3;
                }
                else
                {
                    _955 = current;
                }
            }
        }
        vec4 _972;
        if (S0_COLOR_OP == 2)
        {
            _972 = _938;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _972 = _955;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _972 = _938 * _955;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _972 = (_938 * _955) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _972 = _938 + _955;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _972 = mix(_955, _938, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _972 = mix(_955, _938, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _972 = mix(_955, _938, vec4(current.w));
                                    }
                                    else
                                    {
                                        _972 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1024 = S0_ALPHA_ARG1 & 15;
        vec4 _1021;
        if (_1024 == 0)
        {
            _1021 = vDiffuse;
        }
        else
        {
            if (_1024 == 2)
            {
                _1021 = t0;
            }
            else
            {
                if (_1024 == 3)
                {
                    _1021 = r_3;
                }
                else
                {
                    _1021 = current;
                }
            }
        }
        int _1041 = S0_ALPHA_ARG2 & 15;
        vec4 _1038;
        if (_1041 == 0)
        {
            _1038 = vDiffuse;
        }
        else
        {
            if (_1041 == 2)
            {
                _1038 = t0;
            }
            else
            {
                if (_1041 == 3)
                {
                    _1038 = r_3;
                }
                else
                {
                    _1038 = current;
                }
            }
        }
        vec4 _1055;
        if (S0_ALPHA_OP == 2)
        {
            _1055 = _1021;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1055 = _1038;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1055 = _1021 * _1038;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1055 = (_1021 * _1038) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1055 = _1021 + _1038;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1055 = mix(_1038, _1021, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1055 = mix(_1038, _1021, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1055 = mix(_1038, _1021, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1055 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_972.xyz, _1055.w);
    }
    if (_188)
    {
        int _1118 = S1_COLOR_ARG1 & 15;
        vec4 _1115;
        if (_1118 == 0)
        {
            _1115 = vDiffuse;
        }
        else
        {
            if (_1118 == 2)
            {
                _1115 = t1;
            }
            else
            {
                if (_1118 == 3)
                {
                    _1115 = r_3;
                }
                else
                {
                    _1115 = current;
                }
            }
        }
        int _1135 = S1_COLOR_ARG2 & 15;
        vec4 _1132;
        if (_1135 == 0)
        {
            _1132 = vDiffuse;
        }
        else
        {
            if (_1135 == 2)
            {
                _1132 = t1;
            }
            else
            {
                if (_1135 == 3)
                {
                    _1132 = r_3;
                }
                else
                {
                    _1132 = current;
                }
            }
        }
        vec4 _1149;
        if (S1_COLOR_OP == 2)
        {
            _1149 = _1115;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1149 = _1132;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1149 = _1115 * _1132;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1149 = (_1115 * _1132) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1149 = _1115 + _1132;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1149 = mix(_1132, _1115, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1149 = mix(_1132, _1115, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1149 = mix(_1132, _1115, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1149 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1201 = S1_ALPHA_ARG1 & 15;
        vec4 _1198;
        if (_1201 == 0)
        {
            _1198 = vDiffuse;
        }
        else
        {
            if (_1201 == 2)
            {
                _1198 = t1;
            }
            else
            {
                if (_1201 == 3)
                {
                    _1198 = r_3;
                }
                else
                {
                    _1198 = current;
                }
            }
        }
        int _1218 = S1_ALPHA_ARG2 & 15;
        vec4 _1215;
        if (_1218 == 0)
        {
            _1215 = vDiffuse;
        }
        else
        {
            if (_1218 == 2)
            {
                _1215 = t1;
            }
            else
            {
                if (_1218 == 3)
                {
                    _1215 = r_3;
                }
                else
                {
                    _1215 = current;
                }
            }
        }
        vec4 _1232;
        if (S1_ALPHA_OP == 2)
        {
            _1232 = _1198;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1232 = _1215;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1232 = _1198 * _1215;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1232 = (_1198 * _1215) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1232 = _1198 + _1215;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1232 = mix(_1215, _1198, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1232 = mix(_1215, _1198, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1232 = mix(_1215, _1198, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1232 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1149.xyz, _1232.w);
    }
    if (_321)
    {
        int _1295 = S2_COLOR_ARG1 & 15;
        vec4 _1292;
        if (_1295 == 0)
        {
            _1292 = vDiffuse;
        }
        else
        {
            if (_1295 == 2)
            {
                _1292 = t2;
            }
            else
            {
                if (_1295 == 3)
                {
                    _1292 = r_3;
                }
                else
                {
                    _1292 = current;
                }
            }
        }
        int _1312 = S2_COLOR_ARG2 & 15;
        vec4 _1309;
        if (_1312 == 0)
        {
            _1309 = vDiffuse;
        }
        else
        {
            if (_1312 == 2)
            {
                _1309 = t2;
            }
            else
            {
                if (_1312 == 3)
                {
                    _1309 = r_3;
                }
                else
                {
                    _1309 = current;
                }
            }
        }
        vec4 _1326;
        if (S2_COLOR_OP == 2)
        {
            _1326 = _1292;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1326 = _1309;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1326 = _1292 * _1309;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1326 = (_1292 * _1309) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1326 = _1292 + _1309;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1326 = mix(_1309, _1292, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1326 = mix(_1309, _1292, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1326 = mix(_1309, _1292, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1326 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1378 = S2_ALPHA_ARG1 & 15;
        vec4 _1375;
        if (_1378 == 0)
        {
            _1375 = vDiffuse;
        }
        else
        {
            if (_1378 == 2)
            {
                _1375 = t2;
            }
            else
            {
                if (_1378 == 3)
                {
                    _1375 = r_3;
                }
                else
                {
                    _1375 = current;
                }
            }
        }
        int _1395 = S2_ALPHA_ARG2 & 15;
        vec4 _1392;
        if (_1395 == 0)
        {
            _1392 = vDiffuse;
        }
        else
        {
            if (_1395 == 2)
            {
                _1392 = t2;
            }
            else
            {
                if (_1395 == 3)
                {
                    _1392 = r_3;
                }
                else
                {
                    _1392 = current;
                }
            }
        }
        vec4 _1409;
        if (S2_ALPHA_OP == 2)
        {
            _1409 = _1375;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1409 = _1392;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1409 = _1375 * _1392;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1409 = (_1375 * _1392) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1409 = _1375 + _1392;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1409 = mix(_1392, _1375, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1409 = mix(_1392, _1375, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1409 = mix(_1392, _1375, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1409 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1326.xyz, _1409.w);
    }
    if (_372)
    {
        int _1472 = S3_COLOR_ARG1 & 15;
        vec4 _1469;
        if (_1472 == 0)
        {
            _1469 = vDiffuse;
        }
        else
        {
            if (_1472 == 2)
            {
                _1469 = t3;
            }
            else
            {
                if (_1472 == 3)
                {
                    _1469 = r_3;
                }
                else
                {
                    _1469 = current;
                }
            }
        }
        int _1489 = S3_COLOR_ARG2 & 15;
        vec4 _1486;
        if (_1489 == 0)
        {
            _1486 = vDiffuse;
        }
        else
        {
            if (_1489 == 2)
            {
                _1486 = t3;
            }
            else
            {
                if (_1489 == 3)
                {
                    _1486 = r_3;
                }
                else
                {
                    _1486 = current;
                }
            }
        }
        vec4 _1503;
        if (S3_COLOR_OP == 2)
        {
            _1503 = _1469;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1503 = _1486;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1503 = _1469 * _1486;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1503 = (_1469 * _1486) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1503 = _1469 + _1486;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1503 = mix(_1486, _1469, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1503 = mix(_1486, _1469, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1503 = mix(_1486, _1469, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1503 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1555 = S3_ALPHA_ARG1 & 15;
        vec4 _1552;
        if (_1555 == 0)
        {
            _1552 = vDiffuse;
        }
        else
        {
            if (_1555 == 2)
            {
                _1552 = t3;
            }
            else
            {
                if (_1555 == 3)
                {
                    _1552 = r_3;
                }
                else
                {
                    _1552 = current;
                }
            }
        }
        int _1572 = S3_ALPHA_ARG2 & 15;
        vec4 _1569;
        if (_1572 == 0)
        {
            _1569 = vDiffuse;
        }
        else
        {
            if (_1572 == 2)
            {
                _1569 = t3;
            }
            else
            {
                if (_1572 == 3)
                {
                    _1569 = r_3;
                }
                else
                {
                    _1569 = current;
                }
            }
        }
        vec4 _1586;
        if (S3_ALPHA_OP == 2)
        {
            _1586 = _1552;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1586 = _1569;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1586 = _1552 * _1569;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1586 = (_1552 * _1569) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1586 = _1552 + _1569;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1586 = mix(_1569, _1552, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1586 = mix(_1569, _1552, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1586 = mix(_1569, _1552, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1586 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1503.xyz, _1586.w);
    }
    if (SPECULAR != 0)
    {
        vec4 _643 = current;
        vec3 _1641 = clamp(_643.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        vec4 _1654 = _643;
        _1654.x = _1641.x;
        _1654.y = _1641.y;
        _1654.z = _1641.z;
        current = _1654;
    }
    else
    {
        vec4 _622 = current;
        vec3 _1638 = clamp(_622.xyz, vec3(0.0), vec3(1.0));
        vec4 _1648 = _622;
        _1648.x = _1638.x;
        _1648.y = _1638.y;
        _1648.z = _1638.z;
        current = _1648;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        vec4 _672 = current;
        vec3 _676 = mix(r_4, _672.xyz, vec3(vFog));
        vec4 _1660 = _672;
        _1660.x = _676.x;
        _1660.y = _676.y;
        _1660.z = _676.z;
        current = _1660;
    }
    rhi_FragColor = current;
}

