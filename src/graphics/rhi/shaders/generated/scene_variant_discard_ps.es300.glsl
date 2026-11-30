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
    bool _133 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_133)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _778;
            if (S0_UV == 1)
            {
                _778 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _778 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _778 = vUv3;
                    }
                    else
                    {
                        _778 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _778);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _778);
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
    vec4 t1;
    highp vec2 uv;
    if (_216)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _798;
            if (S1_UV == 1)
            {
                _798 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _798 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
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
                if (S0_TEX != 0)
                {
                    highp vec4 _818;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _837 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _840 = cos(_837) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _842 = sin(_837) * SceneMaterial_1.gStageBump.data[0].x;
                        _818 = vec4(_840, _842, -_842, _840);
                    }
                    else
                    {
                        _818 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _854 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _856 = _854.x;
                    highp float _859 = _854.y;
                    uv = _798 + vec2((_818.x * _856) + (_818.z * _859), (_818.y * _856) + (_818.w * _859));
                }
                else
                {
                    uv = _798;
                }
            }
            else
            {
                uv = _798;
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
    bool _349 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_349)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _868;
            if (S2_UV == 1)
            {
                _868 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _868 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _868 = vUv3;
                    }
                    else
                    {
                        _868 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _888;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _907 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _910 = cos(_907) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _912 = sin(_907) * SceneMaterial_1.gStageBump.data[1].x;
                        _888 = vec4(_910, _912, -_912, _910);
                    }
                    else
                    {
                        _888 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _924 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _926 = _924.x;
                    highp float _929 = _924.y;
                    uv = _868 + vec2((_888.x * _926) + (_888.z * _929), (_888.y * _926) + (_888.w * _929));
                }
                else
                {
                    uv = _868;
                }
            }
            else
            {
                uv = _868;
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
    bool _400 = STAGES > 3;
    vec4 t3;
    if (_400)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _938;
            if (S3_UV == 1)
            {
                _938 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _938 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _938 = vUv3;
                    }
                    else
                    {
                        _938 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _958;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _977 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _980 = cos(_977) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _982 = sin(_977) * SceneMaterial_1.gStageBump.data[2].x;
                        _958 = vec4(_980, _982, -_982, _980);
                    }
                    else
                    {
                        _958 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _994 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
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
    if (_349)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_400)
    {
        if (S3_TEX == 2)
        {
            if (t3.w < 0.5)
            {
                discard;
            }
        }
    }
    vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_133)
    {
        int _1022 = S0_COLOR_ARG1 & 15;
        vec4 _1019;
        if (_1022 == 0)
        {
            _1019 = vDiffuse;
        }
        else
        {
            if (_1022 == 2)
            {
                _1019 = t0;
            }
            else
            {
                if (_1022 == 3)
                {
                    _1019 = r_3;
                }
                else
                {
                    _1019 = current;
                }
            }
        }
        int _1039 = S0_COLOR_ARG2 & 15;
        vec4 _1036;
        if (_1039 == 0)
        {
            _1036 = vDiffuse;
        }
        else
        {
            if (_1039 == 2)
            {
                _1036 = t0;
            }
            else
            {
                if (_1039 == 3)
                {
                    _1036 = r_3;
                }
                else
                {
                    _1036 = current;
                }
            }
        }
        vec4 _1053;
        if (S0_COLOR_OP == 2)
        {
            _1053 = _1019;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1053 = _1036;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1053 = _1019 * _1036;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1053 = (_1019 * _1036) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1053 = _1019 + _1036;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1053 = mix(_1036, _1019, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1053 = mix(_1036, _1019, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1053 = mix(_1036, _1019, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1053 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1105 = S0_ALPHA_ARG1 & 15;
        vec4 _1102;
        if (_1105 == 0)
        {
            _1102 = vDiffuse;
        }
        else
        {
            if (_1105 == 2)
            {
                _1102 = t0;
            }
            else
            {
                if (_1105 == 3)
                {
                    _1102 = r_3;
                }
                else
                {
                    _1102 = current;
                }
            }
        }
        int _1122 = S0_ALPHA_ARG2 & 15;
        vec4 _1119;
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
        vec4 _1136;
        if (S0_ALPHA_OP == 2)
        {
            _1136 = _1102;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1136 = _1119;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1136 = _1102 * _1119;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1136 = (_1102 * _1119) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1136 = _1102 + _1119;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1136 = mix(_1119, _1102, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1136 = mix(_1119, _1102, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1136 = mix(_1119, _1102, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1136 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1053.xyz, _1136.w);
    }
    if (_216)
    {
        int _1199 = S1_COLOR_ARG1 & 15;
        vec4 _1196;
        if (_1199 == 0)
        {
            _1196 = vDiffuse;
        }
        else
        {
            if (_1199 == 2)
            {
                _1196 = t1;
            }
            else
            {
                if (_1199 == 3)
                {
                    _1196 = r_3;
                }
                else
                {
                    _1196 = current;
                }
            }
        }
        int _1216 = S1_COLOR_ARG2 & 15;
        vec4 _1213;
        if (_1216 == 0)
        {
            _1213 = vDiffuse;
        }
        else
        {
            if (_1216 == 2)
            {
                _1213 = t1;
            }
            else
            {
                if (_1216 == 3)
                {
                    _1213 = r_3;
                }
                else
                {
                    _1213 = current;
                }
            }
        }
        vec4 _1230;
        if (S1_COLOR_OP == 2)
        {
            _1230 = _1196;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1230 = _1213;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1230 = _1196 * _1213;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1230 = (_1196 * _1213) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1230 = _1196 + _1213;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1230 = mix(_1213, _1196, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1230 = mix(_1213, _1196, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1230 = mix(_1213, _1196, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1230 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1282 = S1_ALPHA_ARG1 & 15;
        vec4 _1279;
        if (_1282 == 0)
        {
            _1279 = vDiffuse;
        }
        else
        {
            if (_1282 == 2)
            {
                _1279 = t1;
            }
            else
            {
                if (_1282 == 3)
                {
                    _1279 = r_3;
                }
                else
                {
                    _1279 = current;
                }
            }
        }
        int _1299 = S1_ALPHA_ARG2 & 15;
        vec4 _1296;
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
        vec4 _1313;
        if (S1_ALPHA_OP == 2)
        {
            _1313 = _1279;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1313 = _1296;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1313 = _1279 * _1296;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1313 = (_1279 * _1296) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1313 = _1279 + _1296;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1313 = mix(_1296, _1279, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1313 = mix(_1296, _1279, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1313 = mix(_1296, _1279, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1313 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1230.xyz, _1313.w);
    }
    if (_349)
    {
        int _1376 = S2_COLOR_ARG1 & 15;
        vec4 _1373;
        if (_1376 == 0)
        {
            _1373 = vDiffuse;
        }
        else
        {
            if (_1376 == 2)
            {
                _1373 = t2;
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
        int _1393 = S2_COLOR_ARG2 & 15;
        vec4 _1390;
        if (_1393 == 0)
        {
            _1390 = vDiffuse;
        }
        else
        {
            if (_1393 == 2)
            {
                _1390 = t2;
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
        vec4 _1407;
        if (S2_COLOR_OP == 2)
        {
            _1407 = _1373;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1407 = _1390;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1407 = _1373 * _1390;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1407 = (_1373 * _1390) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1407 = _1373 + _1390;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1407 = mix(_1390, _1373, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1407 = mix(_1390, _1373, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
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
        int _1459 = S2_ALPHA_ARG1 & 15;
        vec4 _1456;
        if (_1459 == 0)
        {
            _1456 = vDiffuse;
        }
        else
        {
            if (_1459 == 2)
            {
                _1456 = t2;
            }
            else
            {
                if (_1459 == 3)
                {
                    _1456 = r_3;
                }
                else
                {
                    _1456 = current;
                }
            }
        }
        int _1476 = S2_ALPHA_ARG2 & 15;
        vec4 _1473;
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
        vec4 _1490;
        if (S2_ALPHA_OP == 2)
        {
            _1490 = _1456;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1490 = _1473;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1490 = _1456 * _1473;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1490 = (_1456 * _1473) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1490 = _1456 + _1473;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1490 = mix(_1473, _1456, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1490 = mix(_1473, _1456, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1490 = mix(_1473, _1456, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1490 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1407.xyz, _1490.w);
    }
    if (_400)
    {
        int _1553 = S3_COLOR_ARG1 & 15;
        vec4 _1550;
        if (_1553 == 0)
        {
            _1550 = vDiffuse;
        }
        else
        {
            if (_1553 == 2)
            {
                _1550 = t3;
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
        int _1570 = S3_COLOR_ARG2 & 15;
        vec4 _1567;
        if (_1570 == 0)
        {
            _1567 = vDiffuse;
        }
        else
        {
            if (_1570 == 2)
            {
                _1567 = t3;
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
        vec4 _1584;
        if (S3_COLOR_OP == 2)
        {
            _1584 = _1550;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1584 = _1567;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1584 = _1550 * _1567;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1584 = (_1550 * _1567) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1584 = _1550 + _1567;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1584 = mix(_1567, _1550, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1584 = mix(_1567, _1550, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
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
        int _1636 = S3_ALPHA_ARG1 & 15;
        vec4 _1633;
        if (_1636 == 0)
        {
            _1633 = vDiffuse;
        }
        else
        {
            if (_1636 == 2)
            {
                _1633 = t3;
            }
            else
            {
                if (_1636 == 3)
                {
                    _1633 = r_3;
                }
                else
                {
                    _1633 = current;
                }
            }
        }
        int _1653 = S3_ALPHA_ARG2 & 15;
        vec4 _1650;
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
        vec4 _1667;
        if (S3_ALPHA_OP == 2)
        {
            _1667 = _1633;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1667 = _1650;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1667 = _1633 * _1650;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1667 = (_1633 * _1650) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1667 = _1633 + _1650;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1667 = mix(_1650, _1633, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1667 = mix(_1650, _1633, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1667 = mix(_1650, _1633, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1667 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1584.xyz, _1667.w);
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
        vec4 _724 = current;
        vec3 _1722 = clamp(_724.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        vec4 _1735 = _724;
        _1735.x = _1722.x;
        _1735.y = _1722.y;
        _1735.z = _1722.z;
        current = _1735;
    }
    else
    {
        vec4 _703 = current;
        vec3 _1719 = clamp(_703.xyz, vec3(0.0), vec3(1.0));
        vec4 _1729 = _703;
        _1729.x = _1719.x;
        _1729.y = _1719.y;
        _1729.z = _1719.z;
        current = _1729;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        vec4 _753 = current;
        vec3 _757 = mix(r_4, _753.xyz, vec3(vFog));
        vec4 _1741 = _753;
        _1741.x = _757.x;
        _1741.y = _757.y;
        _1741.z = _757.z;
        current = _1741;
    }
    rhi_FragColor = current;
}

