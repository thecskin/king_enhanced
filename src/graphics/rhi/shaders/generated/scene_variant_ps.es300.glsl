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
            highp vec2 _798;
            if (S0_UV == 1)
            {
                _798 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _798 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _798 = vUv3;
                    }
                    else
                    {
                        _798 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _798);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _798);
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
            highp vec2 _818;
            if (S1_UV == 1)
            {
                _818 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _818 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _818 = vUv3;
                    }
                    else
                    {
                        _818 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _838;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _857 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _860 = cos(_857) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _862 = sin(_857) * SceneMaterial_1.gStageBump.data[0].x;
                        _838 = vec4(_860, _862, -_862, _860);
                    }
                    else
                    {
                        _838 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _874 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _876 = _874.x;
                    highp float _879 = _874.y;
                    uv = _818 + vec2((_838.x * _876) + (_838.z * _879), (_838.y * _876) + (_838.w * _879));
                }
                else
                {
                    uv = _818;
                }
            }
            else
            {
                uv = _818;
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
                highp vec4 _889;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _889 = sampled_2;
                        break;
                    }
                    float _900 = sampled_2.w;
                    bool _901 = _900 > 0.5;
                    highp vec3 _890;
                    if (_901)
                    {
                        _890 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _890 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _921 = _890;
                    highp vec3 _922 = sampled_2.xyz * _921;
                    highp float _928 = max(max(_922.x, _922.y), max(_922.z, 0.001000000047497451305389404296875));
                    highp vec3 _935 = _922 * ((0.800000011920928955078125 * (1.0 - exp(_928 * (-1.25)))) / _928);
                    if (!_901)
                    {
                        _890 = _935 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _900) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _890 = _935;
                    }
                    _889 = vec4(_890 * SceneEnvironment_1.gDialTint.w, _900);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _889;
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
    bool _429 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_429)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _963;
            if (S2_UV == 1)
            {
                _963 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _963 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _963 = vUv3;
                    }
                    else
                    {
                        _963 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _983;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1002 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1005 = cos(_1002) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1007 = sin(_1002) * SceneMaterial_1.gStageBump.data[1].x;
                        _983 = vec4(_1005, _1007, -_1007, _1005);
                    }
                    else
                    {
                        _983 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1019 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1021 = _1019.x;
                    highp float _1024 = _1019.y;
                    uv = _963 + vec2((_983.x * _1021) + (_983.z * _1024), (_983.y * _1021) + (_983.w * _1024));
                }
                else
                {
                    uv = _963;
                }
            }
            else
            {
                uv = _963;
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
    bool _480 = STAGES > 3;
    vec4 t3;
    if (_480)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1033;
            if (S3_UV == 1)
            {
                _1033 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1033 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1033 = vUv3;
                    }
                    else
                    {
                        _1033 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1053;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1072 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1075 = cos(_1072) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1077 = sin(_1072) * SceneMaterial_1.gStageBump.data[2].x;
                        _1053 = vec4(_1075, _1077, -_1077, _1075);
                    }
                    else
                    {
                        _1053 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1089 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1091 = _1089.x;
                    highp float _1094 = _1089.y;
                    uv = _1033 + vec2((_1053.x * _1091) + (_1053.z * _1094), (_1053.y * _1091) + (_1053.w * _1094));
                }
                else
                {
                    uv = _1033;
                }
            }
            else
            {
                uv = _1033;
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
        int _1117 = S0_COLOR_ARG1 & 15;
        highp vec4 _1114;
        if (_1117 == 0)
        {
            _1114 = vDiffuse;
        }
        else
        {
            if (_1117 == 2)
            {
                _1114 = t0;
            }
            else
            {
                if (_1117 == 3)
                {
                    _1114 = r_3;
                }
                else
                {
                    _1114 = current;
                }
            }
        }
        int _1134 = S0_COLOR_ARG2 & 15;
        highp vec4 _1131;
        if (_1134 == 0)
        {
            _1131 = vDiffuse;
        }
        else
        {
            if (_1134 == 2)
            {
                _1131 = t0;
            }
            else
            {
                if (_1134 == 3)
                {
                    _1131 = r_3;
                }
                else
                {
                    _1131 = current;
                }
            }
        }
        highp vec4 _1148;
        if (S0_COLOR_OP == 2)
        {
            _1148 = _1114;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1148 = _1131;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1148 = _1114 * _1131;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1148 = (_1114 * _1131) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1148 = _1114 + _1131;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1148 = mix(_1131, _1114, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1148 = mix(_1131, _1114, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1148 = mix(_1131, _1114, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1148 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1200 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1197;
        if (_1200 == 0)
        {
            _1197 = vDiffuse;
        }
        else
        {
            if (_1200 == 2)
            {
                _1197 = t0;
            }
            else
            {
                if (_1200 == 3)
                {
                    _1197 = r_3;
                }
                else
                {
                    _1197 = current;
                }
            }
        }
        int _1217 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1214;
        if (_1217 == 0)
        {
            _1214 = vDiffuse;
        }
        else
        {
            if (_1217 == 2)
            {
                _1214 = t0;
            }
            else
            {
                if (_1217 == 3)
                {
                    _1214 = r_3;
                }
                else
                {
                    _1214 = current;
                }
            }
        }
        highp vec4 _1231;
        if (S0_ALPHA_OP == 2)
        {
            _1231 = _1197;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1231 = _1214;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1231 = _1197 * _1214;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1231 = (_1197 * _1214) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1231 = _1197 + _1214;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1231 = mix(_1214, _1197, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1231 = mix(_1214, _1197, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1231 = mix(_1214, _1197, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1231 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1148.xyz, _1231.w);
    }
    if (_188)
    {
        int _1294 = S1_COLOR_ARG1 & 15;
        highp vec4 _1291;
        if (_1294 == 0)
        {
            _1291 = vDiffuse;
        }
        else
        {
            if (_1294 == 2)
            {
                _1291 = t1;
            }
            else
            {
                if (_1294 == 3)
                {
                    _1291 = r_3;
                }
                else
                {
                    _1291 = current;
                }
            }
        }
        int _1311 = S1_COLOR_ARG2 & 15;
        highp vec4 _1308;
        if (_1311 == 0)
        {
            _1308 = vDiffuse;
        }
        else
        {
            if (_1311 == 2)
            {
                _1308 = t1;
            }
            else
            {
                if (_1311 == 3)
                {
                    _1308 = r_3;
                }
                else
                {
                    _1308 = current;
                }
            }
        }
        highp vec4 _1325;
        if (S1_COLOR_OP == 2)
        {
            _1325 = _1291;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1325 = _1308;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1325 = _1291 * _1308;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1325 = (_1291 * _1308) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1325 = _1291 + _1308;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1325 = mix(_1308, _1291, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1325 = mix(_1308, _1291, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1325 = mix(_1308, _1291, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1325 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1377 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1374;
        if (_1377 == 0)
        {
            _1374 = vDiffuse;
        }
        else
        {
            if (_1377 == 2)
            {
                _1374 = t1;
            }
            else
            {
                if (_1377 == 3)
                {
                    _1374 = r_3;
                }
                else
                {
                    _1374 = current;
                }
            }
        }
        int _1394 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1391;
        if (_1394 == 0)
        {
            _1391 = vDiffuse;
        }
        else
        {
            if (_1394 == 2)
            {
                _1391 = t1;
            }
            else
            {
                if (_1394 == 3)
                {
                    _1391 = r_3;
                }
                else
                {
                    _1391 = current;
                }
            }
        }
        highp vec4 _1408;
        if (S1_ALPHA_OP == 2)
        {
            _1408 = _1374;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1408 = _1391;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1408 = _1374 * _1391;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1408 = (_1374 * _1391) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1408 = _1374 + _1391;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1408 = mix(_1391, _1374, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1408 = mix(_1391, _1374, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1408 = mix(_1391, _1374, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1408 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1325.xyz, _1408.w);
    }
    if (_429)
    {
        int _1471 = S2_COLOR_ARG1 & 15;
        highp vec4 _1468;
        if (_1471 == 0)
        {
            _1468 = vDiffuse;
        }
        else
        {
            if (_1471 == 2)
            {
                _1468 = t2;
            }
            else
            {
                if (_1471 == 3)
                {
                    _1468 = r_3;
                }
                else
                {
                    _1468 = current;
                }
            }
        }
        int _1488 = S2_COLOR_ARG2 & 15;
        highp vec4 _1485;
        if (_1488 == 0)
        {
            _1485 = vDiffuse;
        }
        else
        {
            if (_1488 == 2)
            {
                _1485 = t2;
            }
            else
            {
                if (_1488 == 3)
                {
                    _1485 = r_3;
                }
                else
                {
                    _1485 = current;
                }
            }
        }
        highp vec4 _1502;
        if (S2_COLOR_OP == 2)
        {
            _1502 = _1468;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1502 = _1485;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1502 = _1468 * _1485;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1502 = (_1468 * _1485) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1502 = _1468 + _1485;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1502 = mix(_1485, _1468, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1502 = mix(_1485, _1468, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1502 = mix(_1485, _1468, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1502 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1554 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1551;
        if (_1554 == 0)
        {
            _1551 = vDiffuse;
        }
        else
        {
            if (_1554 == 2)
            {
                _1551 = t2;
            }
            else
            {
                if (_1554 == 3)
                {
                    _1551 = r_3;
                }
                else
                {
                    _1551 = current;
                }
            }
        }
        int _1571 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1568;
        if (_1571 == 0)
        {
            _1568 = vDiffuse;
        }
        else
        {
            if (_1571 == 2)
            {
                _1568 = t2;
            }
            else
            {
                if (_1571 == 3)
                {
                    _1568 = r_3;
                }
                else
                {
                    _1568 = current;
                }
            }
        }
        highp vec4 _1585;
        if (S2_ALPHA_OP == 2)
        {
            _1585 = _1551;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1585 = _1568;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1585 = _1551 * _1568;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1585 = (_1551 * _1568) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1585 = _1551 + _1568;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1585 = mix(_1568, _1551, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1585 = mix(_1568, _1551, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1585 = mix(_1568, _1551, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1585 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1502.xyz, _1585.w);
    }
    if (_480)
    {
        int _1648 = S3_COLOR_ARG1 & 15;
        highp vec4 _1645;
        if (_1648 == 0)
        {
            _1645 = vDiffuse;
        }
        else
        {
            if (_1648 == 2)
            {
                _1645 = t3;
            }
            else
            {
                if (_1648 == 3)
                {
                    _1645 = r_3;
                }
                else
                {
                    _1645 = current;
                }
            }
        }
        int _1665 = S3_COLOR_ARG2 & 15;
        highp vec4 _1662;
        if (_1665 == 0)
        {
            _1662 = vDiffuse;
        }
        else
        {
            if (_1665 == 2)
            {
                _1662 = t3;
            }
            else
            {
                if (_1665 == 3)
                {
                    _1662 = r_3;
                }
                else
                {
                    _1662 = current;
                }
            }
        }
        highp vec4 _1679;
        if (S3_COLOR_OP == 2)
        {
            _1679 = _1645;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1679 = _1662;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1679 = _1645 * _1662;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1679 = (_1645 * _1662) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1679 = _1645 + _1662;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1679 = mix(_1662, _1645, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1679 = mix(_1662, _1645, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1679 = mix(_1662, _1645, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1679 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1731 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1728;
        if (_1731 == 0)
        {
            _1728 = vDiffuse;
        }
        else
        {
            if (_1731 == 2)
            {
                _1728 = t3;
            }
            else
            {
                if (_1731 == 3)
                {
                    _1728 = r_3;
                }
                else
                {
                    _1728 = current;
                }
            }
        }
        int _1748 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1745;
        if (_1748 == 0)
        {
            _1745 = vDiffuse;
        }
        else
        {
            if (_1748 == 2)
            {
                _1745 = t3;
            }
            else
            {
                if (_1748 == 3)
                {
                    _1745 = r_3;
                }
                else
                {
                    _1745 = current;
                }
            }
        }
        highp vec4 _1762;
        if (S3_ALPHA_OP == 2)
        {
            _1762 = _1728;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1762 = _1745;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1762 = _1728 * _1745;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1762 = (_1728 * _1745) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1762 = _1728 + _1745;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1762 = mix(_1745, _1728, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1762 = mix(_1745, _1728, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1762 = mix(_1745, _1728, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1762 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1679.xyz, _1762.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _748 = current;
        highp vec3 _1816 = clamp(_748.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1829 = _748;
        _1829.x = _1816.x;
        _1829.y = _1816.y;
        _1829.z = _1816.z;
        current = _1829;
    }
    else
    {
        highp vec4 _727 = current;
        highp vec3 _1813 = clamp(_727.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1823 = _727;
        _1823.x = _1813.x;
        _1823.y = _1813.y;
        _1823.z = _1813.z;
        current = _1823;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _770 = current;
        highp vec3 _774 = mix(r_4, _770.xyz, vec3(vFog));
        highp vec4 _1835 = _770;
        _1835.x = _774.x;
        _1835.y = _774.y;
        _1835.z = _774.z;
        current = _1835;
    }
    rhi_FragColor = current;
}

