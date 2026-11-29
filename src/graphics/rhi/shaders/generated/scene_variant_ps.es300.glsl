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

struct _Array_std140_vector_float_4_6
{
    highp vec4 data[6];
};

struct _MatrixStorage_float4x4_ColMajorstd140
{
    highp vec4 data[4];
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
    highp vec4 gCabDimming;
    _Array_std140_vector_float_4_6 gDials;
    highp vec4 gDialTint;
    _MatrixStorage_float4x4_ColMajorstd140 gDialClipToWorld;
    highp vec4 gDialViewport;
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
    bool _111 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_111)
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
    bool _194 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_194)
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
    bool _327 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_327)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _975;
            if (S2_UV == 1)
            {
                _975 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _975 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _975 = vUv3;
                    }
                    else
                    {
                        _975 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _995;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1014 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1017 = cos(_1014) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1019 = sin(_1014) * SceneMaterial_1.gStageBump.data[1].x;
                        _995 = vec4(_1017, _1019, -_1019, _1017);
                    }
                    else
                    {
                        _995 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1031 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1033 = _1031.x;
                    highp float _1036 = _1031.y;
                    uv = _975 + vec2((_995.x * _1033) + (_995.z * _1036), (_995.y * _1033) + (_995.w * _1036));
                }
                else
                {
                    uv = _975;
                }
            }
            else
            {
                uv = _975;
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
    bool _378 = STAGES > 3;
    vec4 t3;
    if (_378)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1045;
            if (S3_UV == 1)
            {
                _1045 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1045 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1045 = vUv3;
                    }
                    else
                    {
                        _1045 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1065;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1084 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1087 = cos(_1084) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1089 = sin(_1084) * SceneMaterial_1.gStageBump.data[2].x;
                        _1065 = vec4(_1087, _1089, -_1089, _1087);
                    }
                    else
                    {
                        _1065 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1101 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1103 = _1101.x;
                    highp float _1106 = _1101.y;
                    uv = _1045 + vec2((_1065.x * _1103) + (_1065.z * _1106), (_1065.y * _1103) + (_1065.w * _1106));
                }
                else
                {
                    uv = _1045;
                }
            }
            else
            {
                uv = _1045;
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
    if (_111)
    {
        int _1129 = S0_COLOR_ARG1 & 15;
        highp vec4 _1126;
        if (_1129 == 0)
        {
            _1126 = vDiffuse;
        }
        else
        {
            if (_1129 == 2)
            {
                _1126 = t0;
            }
            else
            {
                if (_1129 == 3)
                {
                    _1126 = r_3;
                }
                else
                {
                    _1126 = current;
                }
            }
        }
        int _1146 = S0_COLOR_ARG2 & 15;
        highp vec4 _1143;
        if (_1146 == 0)
        {
            _1143 = vDiffuse;
        }
        else
        {
            if (_1146 == 2)
            {
                _1143 = t0;
            }
            else
            {
                if (_1146 == 3)
                {
                    _1143 = r_3;
                }
                else
                {
                    _1143 = current;
                }
            }
        }
        highp vec4 _1160;
        if (S0_COLOR_OP == 2)
        {
            _1160 = _1126;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1160 = _1143;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1160 = _1126 * _1143;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1160 = (_1126 * _1143) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1160 = _1126 + _1143;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1160 = mix(_1143, _1126, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1160 = mix(_1143, _1126, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1160 = mix(_1143, _1126, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1160 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1212 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1209;
        if (_1212 == 0)
        {
            _1209 = vDiffuse;
        }
        else
        {
            if (_1212 == 2)
            {
                _1209 = t0;
            }
            else
            {
                if (_1212 == 3)
                {
                    _1209 = r_3;
                }
                else
                {
                    _1209 = current;
                }
            }
        }
        int _1229 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1226;
        if (_1229 == 0)
        {
            _1226 = vDiffuse;
        }
        else
        {
            if (_1229 == 2)
            {
                _1226 = t0;
            }
            else
            {
                if (_1229 == 3)
                {
                    _1226 = r_3;
                }
                else
                {
                    _1226 = current;
                }
            }
        }
        highp vec4 _1243;
        if (S0_ALPHA_OP == 2)
        {
            _1243 = _1209;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1243 = _1226;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1243 = _1209 * _1226;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1243 = (_1209 * _1226) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1243 = _1209 + _1226;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1243 = mix(_1226, _1209, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1243 = mix(_1226, _1209, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1243 = mix(_1226, _1209, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1243 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1160.xyz, _1243.w);
    }
    if (_194)
    {
        int _1306 = S1_COLOR_ARG1 & 15;
        highp vec4 _1303;
        if (_1306 == 0)
        {
            _1303 = vDiffuse;
        }
        else
        {
            if (_1306 == 2)
            {
                _1303 = t1;
            }
            else
            {
                if (_1306 == 3)
                {
                    _1303 = r_3;
                }
                else
                {
                    _1303 = current;
                }
            }
        }
        int _1323 = S1_COLOR_ARG2 & 15;
        highp vec4 _1320;
        if (_1323 == 0)
        {
            _1320 = vDiffuse;
        }
        else
        {
            if (_1323 == 2)
            {
                _1320 = t1;
            }
            else
            {
                if (_1323 == 3)
                {
                    _1320 = r_3;
                }
                else
                {
                    _1320 = current;
                }
            }
        }
        highp vec4 _1337;
        if (S1_COLOR_OP == 2)
        {
            _1337 = _1303;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1337 = _1320;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1337 = _1303 * _1320;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1337 = (_1303 * _1320) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1337 = _1303 + _1320;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1337 = mix(_1320, _1303, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1337 = mix(_1320, _1303, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1337 = mix(_1320, _1303, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1337 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1389 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1386;
        if (_1389 == 0)
        {
            _1386 = vDiffuse;
        }
        else
        {
            if (_1389 == 2)
            {
                _1386 = t1;
            }
            else
            {
                if (_1389 == 3)
                {
                    _1386 = r_3;
                }
                else
                {
                    _1386 = current;
                }
            }
        }
        int _1406 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1403;
        if (_1406 == 0)
        {
            _1403 = vDiffuse;
        }
        else
        {
            if (_1406 == 2)
            {
                _1403 = t1;
            }
            else
            {
                if (_1406 == 3)
                {
                    _1403 = r_3;
                }
                else
                {
                    _1403 = current;
                }
            }
        }
        highp vec4 _1420;
        if (S1_ALPHA_OP == 2)
        {
            _1420 = _1386;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1420 = _1403;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1420 = _1386 * _1403;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1420 = (_1386 * _1403) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1420 = _1386 + _1403;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1420 = mix(_1403, _1386, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1420 = mix(_1403, _1386, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1420 = mix(_1403, _1386, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1420 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1337.xyz, _1420.w);
    }
    if (_327)
    {
        int _1483 = S2_COLOR_ARG1 & 15;
        highp vec4 _1480;
        if (_1483 == 0)
        {
            _1480 = vDiffuse;
        }
        else
        {
            if (_1483 == 2)
            {
                _1480 = t2;
            }
            else
            {
                if (_1483 == 3)
                {
                    _1480 = r_3;
                }
                else
                {
                    _1480 = current;
                }
            }
        }
        int _1500 = S2_COLOR_ARG2 & 15;
        highp vec4 _1497;
        if (_1500 == 0)
        {
            _1497 = vDiffuse;
        }
        else
        {
            if (_1500 == 2)
            {
                _1497 = t2;
            }
            else
            {
                if (_1500 == 3)
                {
                    _1497 = r_3;
                }
                else
                {
                    _1497 = current;
                }
            }
        }
        highp vec4 _1514;
        if (S2_COLOR_OP == 2)
        {
            _1514 = _1480;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1514 = _1497;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1514 = _1480 * _1497;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1514 = (_1480 * _1497) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1514 = _1480 + _1497;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1514 = mix(_1497, _1480, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1514 = mix(_1497, _1480, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1514 = mix(_1497, _1480, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1514 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1566 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1563;
        if (_1566 == 0)
        {
            _1563 = vDiffuse;
        }
        else
        {
            if (_1566 == 2)
            {
                _1563 = t2;
            }
            else
            {
                if (_1566 == 3)
                {
                    _1563 = r_3;
                }
                else
                {
                    _1563 = current;
                }
            }
        }
        int _1583 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1580;
        if (_1583 == 0)
        {
            _1580 = vDiffuse;
        }
        else
        {
            if (_1583 == 2)
            {
                _1580 = t2;
            }
            else
            {
                if (_1583 == 3)
                {
                    _1580 = r_3;
                }
                else
                {
                    _1580 = current;
                }
            }
        }
        highp vec4 _1597;
        if (S2_ALPHA_OP == 2)
        {
            _1597 = _1563;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1597 = _1580;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1597 = _1563 * _1580;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1597 = (_1563 * _1580) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1597 = _1563 + _1580;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1597 = mix(_1580, _1563, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1597 = mix(_1580, _1563, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1597 = mix(_1580, _1563, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1597 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1514.xyz, _1597.w);
    }
    if (_378)
    {
        int _1660 = S3_COLOR_ARG1 & 15;
        highp vec4 _1657;
        if (_1660 == 0)
        {
            _1657 = vDiffuse;
        }
        else
        {
            if (_1660 == 2)
            {
                _1657 = t3;
            }
            else
            {
                if (_1660 == 3)
                {
                    _1657 = r_3;
                }
                else
                {
                    _1657 = current;
                }
            }
        }
        int _1677 = S3_COLOR_ARG2 & 15;
        highp vec4 _1674;
        if (_1677 == 0)
        {
            _1674 = vDiffuse;
        }
        else
        {
            if (_1677 == 2)
            {
                _1674 = t3;
            }
            else
            {
                if (_1677 == 3)
                {
                    _1674 = r_3;
                }
                else
                {
                    _1674 = current;
                }
            }
        }
        highp vec4 _1691;
        if (S3_COLOR_OP == 2)
        {
            _1691 = _1657;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1691 = _1674;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1691 = _1657 * _1674;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1691 = (_1657 * _1674) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1691 = _1657 + _1674;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1691 = mix(_1674, _1657, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1691 = mix(_1674, _1657, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1691 = mix(_1674, _1657, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1691 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1743 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1740;
        if (_1743 == 0)
        {
            _1740 = vDiffuse;
        }
        else
        {
            if (_1743 == 2)
            {
                _1740 = t3;
            }
            else
            {
                if (_1743 == 3)
                {
                    _1740 = r_3;
                }
                else
                {
                    _1740 = current;
                }
            }
        }
        int _1760 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1757;
        if (_1760 == 0)
        {
            _1757 = vDiffuse;
        }
        else
        {
            if (_1760 == 2)
            {
                _1757 = t3;
            }
            else
            {
                if (_1760 == 3)
                {
                    _1757 = r_3;
                }
                else
                {
                    _1757 = current;
                }
            }
        }
        highp vec4 _1774;
        if (S3_ALPHA_OP == 2)
        {
            _1774 = _1740;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1774 = _1757;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1774 = _1740 * _1757;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1774 = (_1740 * _1757) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1774 = _1740 + _1757;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1774 = mix(_1757, _1740, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1774 = mix(_1757, _1740, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1774 = mix(_1757, _1740, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1774 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1691.xyz, _1774.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _649 = current;
        highp vec3 _1829 = clamp(_649.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1970 = _649;
        _1970.x = _1829.x;
        _1970.y = _1829.y;
        _1970.z = _1829.z;
        current = _1970;
    }
    else
    {
        highp vec4 _628 = current;
        highp vec3 _1826 = clamp(_628.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1964 = _628;
        _1964.x = _1826.x;
        _1964.y = _1826.y;
        _1964.z = _1826.z;
        current = _1964;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _682 = current;
        highp vec3 _686 = mix(r_4, _682.xyz, vec3(vFog));
        highp vec4 _1976 = _682;
        _1976.x = _686.x;
        _1976.y = _686.y;
        _1976.z = _686.z;
        current = _1976;
    }
    if (_111)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _1926 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _1930 = _1926.xyz / vec3(_1926.w);
                highp float _1830 = 0.0;
                int _1831 = 0;
                highp float _1832;
                for (;;)
                {
                    if (!(_1831 < 3))
                    {
                        break;
                    }
                    int _1847 = 2 * _1831;
                    int _1853 = (2 * _1831) + 1;
                    if (SceneEnvironment_1.gDials.data[_1847].w > 0.0)
                    {
                        highp vec3 _1862 = _1930 - SceneEnvironment_1.gDials.data[_1847].xyz;
                        highp float _1864 = dot(_1862, SceneEnvironment_1.gDials.data[_1853].xyz);
                        _1832 = max(_1830, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1847].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1847].w, length(_1862 - (SceneEnvironment_1.gDials.data[_1853].xyz * _1864)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1853].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1853].w, abs(_1864))));
                    }
                    else
                    {
                        _1832 = _1830;
                    }
                    _1830 = _1832;
                    _1831++;
                    continue;
                }
                highp vec3 _1898 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1830 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _1981 = current;
                _1981.x = _1898.x;
                _1981.y = _1898.y;
                _1981.z = _1898.z;
                current = _1981;
            }
        }
    }
    rhi_FragColor = current;
}

