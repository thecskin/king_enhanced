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
            highp vec2 _805;
            if (S0_UV == 1)
            {
                _805 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _805 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _805 = vUv3;
                    }
                    else
                    {
                        _805 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _805);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _805);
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
            highp vec2 _825;
            if (S1_UV == 1)
            {
                _825 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _825 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _825 = vUv3;
                    }
                    else
                    {
                        _825 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _845;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _864 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _867 = cos(_864) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _869 = sin(_864) * SceneMaterial_1.gStageBump.data[0].x;
                        _845 = vec4(_867, _869, -_869, _867);
                    }
                    else
                    {
                        _845 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _881 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _883 = _881.x;
                    highp float _886 = _881.y;
                    uv = _825 + vec2((_845.x * _883) + (_845.z * _886), (_845.y * _883) + (_845.w * _886));
                }
                else
                {
                    uv = _825;
                }
            }
            else
            {
                uv = _825;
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
                highp vec4 _896;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _896 = sampled_2;
                        break;
                    }
                    float _907 = sampled_2.w;
                    bool _908 = _907 > 0.5;
                    highp vec3 _897;
                    if (_908)
                    {
                        _897 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _897 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _928 = _897;
                    highp vec3 _929 = sampled_2.xyz * _928;
                    highp float _935 = max(max(_929.x, _929.y), max(_929.z, 0.001000000047497451305389404296875));
                    highp vec3 _942 = _929 * ((0.800000011920928955078125 * (1.0 - exp(_935 * (-1.25)))) / _935);
                    if (!_908)
                    {
                        _897 = _942 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _907) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _897 = _942;
                    }
                    _896 = vec4(_897 * SceneEnvironment_1.gDialTint.w, _907);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _896;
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
            highp vec2 _970;
            if (S2_UV == 1)
            {
                _970 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _970 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _970 = vUv3;
                    }
                    else
                    {
                        _970 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _990;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1009 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1012 = cos(_1009) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1014 = sin(_1009) * SceneMaterial_1.gStageBump.data[1].x;
                        _990 = vec4(_1012, _1014, -_1014, _1012);
                    }
                    else
                    {
                        _990 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1026 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1028 = _1026.x;
                    highp float _1031 = _1026.y;
                    uv = _970 + vec2((_990.x * _1028) + (_990.z * _1031), (_990.y * _1028) + (_990.w * _1031));
                }
                else
                {
                    uv = _970;
                }
            }
            else
            {
                uv = _970;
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
            highp vec2 _1040;
            if (S3_UV == 1)
            {
                _1040 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1040 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1040 = vUv3;
                    }
                    else
                    {
                        _1040 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1060;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1079 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1082 = cos(_1079) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1084 = sin(_1079) * SceneMaterial_1.gStageBump.data[2].x;
                        _1060 = vec4(_1082, _1084, -_1084, _1082);
                    }
                    else
                    {
                        _1060 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1096 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1098 = _1096.x;
                    highp float _1101 = _1096.y;
                    uv = _1040 + vec2((_1060.x * _1098) + (_1060.z * _1101), (_1060.y * _1098) + (_1060.w * _1101));
                }
                else
                {
                    uv = _1040;
                }
            }
            else
            {
                uv = _1040;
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
        int _1124 = S0_COLOR_ARG1 & 15;
        highp vec4 _1121;
        if (_1124 == 0)
        {
            _1121 = vDiffuse;
        }
        else
        {
            if (_1124 == 2)
            {
                _1121 = t0;
            }
            else
            {
                if (_1124 == 3)
                {
                    _1121 = r_3;
                }
                else
                {
                    _1121 = current;
                }
            }
        }
        int _1141 = S0_COLOR_ARG2 & 15;
        highp vec4 _1138;
        if (_1141 == 0)
        {
            _1138 = vDiffuse;
        }
        else
        {
            if (_1141 == 2)
            {
                _1138 = t0;
            }
            else
            {
                if (_1141 == 3)
                {
                    _1138 = r_3;
                }
                else
                {
                    _1138 = current;
                }
            }
        }
        highp vec4 _1155;
        if (S0_COLOR_OP == 2)
        {
            _1155 = _1121;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1155 = _1138;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1155 = _1121 * _1138;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1155 = (_1121 * _1138) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1155 = _1121 + _1138;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1155 = mix(_1138, _1121, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1155 = mix(_1138, _1121, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1155 = mix(_1138, _1121, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1155 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1207 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1204;
        if (_1207 == 0)
        {
            _1204 = vDiffuse;
        }
        else
        {
            if (_1207 == 2)
            {
                _1204 = t0;
            }
            else
            {
                if (_1207 == 3)
                {
                    _1204 = r_3;
                }
                else
                {
                    _1204 = current;
                }
            }
        }
        int _1224 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1221;
        if (_1224 == 0)
        {
            _1221 = vDiffuse;
        }
        else
        {
            if (_1224 == 2)
            {
                _1221 = t0;
            }
            else
            {
                if (_1224 == 3)
                {
                    _1221 = r_3;
                }
                else
                {
                    _1221 = current;
                }
            }
        }
        highp vec4 _1238;
        if (S0_ALPHA_OP == 2)
        {
            _1238 = _1204;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1238 = _1221;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1238 = _1204 * _1221;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1238 = (_1204 * _1221) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1238 = _1204 + _1221;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1238 = mix(_1221, _1204, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1238 = mix(_1221, _1204, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1238 = mix(_1221, _1204, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1238 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1155.xyz, _1238.w);
    }
    if (_188)
    {
        int _1301 = S1_COLOR_ARG1 & 15;
        highp vec4 _1298;
        if (_1301 == 0)
        {
            _1298 = vDiffuse;
        }
        else
        {
            if (_1301 == 2)
            {
                _1298 = t1;
            }
            else
            {
                if (_1301 == 3)
                {
                    _1298 = r_3;
                }
                else
                {
                    _1298 = current;
                }
            }
        }
        int _1318 = S1_COLOR_ARG2 & 15;
        highp vec4 _1315;
        if (_1318 == 0)
        {
            _1315 = vDiffuse;
        }
        else
        {
            if (_1318 == 2)
            {
                _1315 = t1;
            }
            else
            {
                if (_1318 == 3)
                {
                    _1315 = r_3;
                }
                else
                {
                    _1315 = current;
                }
            }
        }
        highp vec4 _1332;
        if (S1_COLOR_OP == 2)
        {
            _1332 = _1298;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1332 = _1315;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1332 = _1298 * _1315;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1332 = (_1298 * _1315) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1332 = _1298 + _1315;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1332 = mix(_1315, _1298, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1332 = mix(_1315, _1298, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1332 = mix(_1315, _1298, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1332 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1384 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1381;
        if (_1384 == 0)
        {
            _1381 = vDiffuse;
        }
        else
        {
            if (_1384 == 2)
            {
                _1381 = t1;
            }
            else
            {
                if (_1384 == 3)
                {
                    _1381 = r_3;
                }
                else
                {
                    _1381 = current;
                }
            }
        }
        int _1401 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1398;
        if (_1401 == 0)
        {
            _1398 = vDiffuse;
        }
        else
        {
            if (_1401 == 2)
            {
                _1398 = t1;
            }
            else
            {
                if (_1401 == 3)
                {
                    _1398 = r_3;
                }
                else
                {
                    _1398 = current;
                }
            }
        }
        highp vec4 _1415;
        if (S1_ALPHA_OP == 2)
        {
            _1415 = _1381;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1415 = _1398;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1415 = _1381 * _1398;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1415 = (_1381 * _1398) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1415 = _1381 + _1398;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1415 = mix(_1398, _1381, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1415 = mix(_1398, _1381, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1415 = mix(_1398, _1381, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1415 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1332.xyz, _1415.w);
    }
    if (_429)
    {
        int _1478 = S2_COLOR_ARG1 & 15;
        highp vec4 _1475;
        if (_1478 == 0)
        {
            _1475 = vDiffuse;
        }
        else
        {
            if (_1478 == 2)
            {
                _1475 = t2;
            }
            else
            {
                if (_1478 == 3)
                {
                    _1475 = r_3;
                }
                else
                {
                    _1475 = current;
                }
            }
        }
        int _1495 = S2_COLOR_ARG2 & 15;
        highp vec4 _1492;
        if (_1495 == 0)
        {
            _1492 = vDiffuse;
        }
        else
        {
            if (_1495 == 2)
            {
                _1492 = t2;
            }
            else
            {
                if (_1495 == 3)
                {
                    _1492 = r_3;
                }
                else
                {
                    _1492 = current;
                }
            }
        }
        highp vec4 _1509;
        if (S2_COLOR_OP == 2)
        {
            _1509 = _1475;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1509 = _1492;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1509 = _1475 * _1492;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1509 = (_1475 * _1492) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1509 = _1475 + _1492;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1509 = mix(_1492, _1475, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1509 = mix(_1492, _1475, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1509 = mix(_1492, _1475, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1509 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1561 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1558;
        if (_1561 == 0)
        {
            _1558 = vDiffuse;
        }
        else
        {
            if (_1561 == 2)
            {
                _1558 = t2;
            }
            else
            {
                if (_1561 == 3)
                {
                    _1558 = r_3;
                }
                else
                {
                    _1558 = current;
                }
            }
        }
        int _1578 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1575;
        if (_1578 == 0)
        {
            _1575 = vDiffuse;
        }
        else
        {
            if (_1578 == 2)
            {
                _1575 = t2;
            }
            else
            {
                if (_1578 == 3)
                {
                    _1575 = r_3;
                }
                else
                {
                    _1575 = current;
                }
            }
        }
        highp vec4 _1592;
        if (S2_ALPHA_OP == 2)
        {
            _1592 = _1558;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1592 = _1575;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1592 = _1558 * _1575;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1592 = (_1558 * _1575) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1592 = _1558 + _1575;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1592 = mix(_1575, _1558, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1592 = mix(_1575, _1558, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1592 = mix(_1575, _1558, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1592 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1509.xyz, _1592.w);
    }
    if (_480)
    {
        int _1655 = S3_COLOR_ARG1 & 15;
        highp vec4 _1652;
        if (_1655 == 0)
        {
            _1652 = vDiffuse;
        }
        else
        {
            if (_1655 == 2)
            {
                _1652 = t3;
            }
            else
            {
                if (_1655 == 3)
                {
                    _1652 = r_3;
                }
                else
                {
                    _1652 = current;
                }
            }
        }
        int _1672 = S3_COLOR_ARG2 & 15;
        highp vec4 _1669;
        if (_1672 == 0)
        {
            _1669 = vDiffuse;
        }
        else
        {
            if (_1672 == 2)
            {
                _1669 = t3;
            }
            else
            {
                if (_1672 == 3)
                {
                    _1669 = r_3;
                }
                else
                {
                    _1669 = current;
                }
            }
        }
        highp vec4 _1686;
        if (S3_COLOR_OP == 2)
        {
            _1686 = _1652;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1686 = _1669;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1686 = _1652 * _1669;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1686 = (_1652 * _1669) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1686 = _1652 + _1669;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1686 = mix(_1669, _1652, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1686 = mix(_1669, _1652, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1686 = mix(_1669, _1652, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1686 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1738 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1735;
        if (_1738 == 0)
        {
            _1735 = vDiffuse;
        }
        else
        {
            if (_1738 == 2)
            {
                _1735 = t3;
            }
            else
            {
                if (_1738 == 3)
                {
                    _1735 = r_3;
                }
                else
                {
                    _1735 = current;
                }
            }
        }
        int _1755 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1752;
        if (_1755 == 0)
        {
            _1752 = vDiffuse;
        }
        else
        {
            if (_1755 == 2)
            {
                _1752 = t3;
            }
            else
            {
                if (_1755 == 3)
                {
                    _1752 = r_3;
                }
                else
                {
                    _1752 = current;
                }
            }
        }
        highp vec4 _1769;
        if (S3_ALPHA_OP == 2)
        {
            _1769 = _1735;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1769 = _1752;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1769 = _1735 * _1752;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1769 = (_1735 * _1752) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1769 = _1735 + _1752;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1769 = mix(_1752, _1735, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1769 = mix(_1752, _1735, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1769 = mix(_1752, _1735, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1769 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1686.xyz, _1769.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _748 = current;
        highp vec3 _1823 = clamp(_748.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1838 = _748;
        _1838.x = _1823.x;
        _1838.y = _1823.y;
        _1838.z = _1823.z;
        current = _1838;
    }
    else
    {
        highp vec4 _727 = current;
        highp vec3 _1820 = clamp(_727.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1832 = _727;
        _1832.x = _1820.x;
        _1832.y = _1820.y;
        _1832.z = _1820.z;
        current = _1832;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _770 = current;
        highp vec3 _774 = mix(r_4, _770.xyz, vec3(vFog));
        highp vec4 _1844 = _770;
        _1844.x = _774.x;
        _1844.y = _774.y;
        _1844.z = _774.z;
        current = _1844;
    }
    rhi_FragColor = current;
}

