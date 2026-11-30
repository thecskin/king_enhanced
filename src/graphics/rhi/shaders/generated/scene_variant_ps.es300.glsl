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
            highp vec2 _892;
            if (S0_UV == 1)
            {
                _892 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _892 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _892 = vUv3;
                    }
                    else
                    {
                        _892 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _892);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _892);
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
            highp vec2 _912;
            if (S1_UV == 1)
            {
                _912 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _912 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _912 = vUv3;
                    }
                    else
                    {
                        _912 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _932;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _951 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _954 = cos(_951) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _956 = sin(_951) * SceneMaterial_1.gStageBump.data[0].x;
                        _932 = vec4(_954, _956, -_956, _954);
                    }
                    else
                    {
                        _932 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _968 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _970 = _968.x;
                    highp float _973 = _968.y;
                    uv = _912 + vec2((_932.x * _970) + (_932.z * _973), (_932.y * _970) + (_932.w * _973));
                }
                else
                {
                    uv = _912;
                }
            }
            else
            {
                uv = _912;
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
            highp vec2 _982;
            if (S2_UV == 1)
            {
                _982 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _982 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _982 = vUv3;
                    }
                    else
                    {
                        _982 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1002;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1021 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1024 = cos(_1021) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1026 = sin(_1021) * SceneMaterial_1.gStageBump.data[1].x;
                        _1002 = vec4(_1024, _1026, -_1026, _1024);
                    }
                    else
                    {
                        _1002 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1038 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1040 = _1038.x;
                    highp float _1043 = _1038.y;
                    uv = _982 + vec2((_1002.x * _1040) + (_1002.z * _1043), (_1002.y * _1040) + (_1002.w * _1043));
                }
                else
                {
                    uv = _982;
                }
            }
            else
            {
                uv = _982;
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
            highp vec2 _1052;
            if (S3_UV == 1)
            {
                _1052 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1052 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1052 = vUv3;
                    }
                    else
                    {
                        _1052 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1072;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1091 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1094 = cos(_1091) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1096 = sin(_1091) * SceneMaterial_1.gStageBump.data[2].x;
                        _1072 = vec4(_1094, _1096, -_1096, _1094);
                    }
                    else
                    {
                        _1072 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1108 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1110 = _1108.x;
                    highp float _1113 = _1108.y;
                    uv = _1052 + vec2((_1072.x * _1110) + (_1072.z * _1113), (_1072.y * _1110) + (_1072.w * _1113));
                }
                else
                {
                    uv = _1052;
                }
            }
            else
            {
                uv = _1052;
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
        int _1136 = S0_COLOR_ARG1 & 15;
        highp vec4 _1133;
        if (_1136 == 0)
        {
            _1133 = vDiffuse;
        }
        else
        {
            if (_1136 == 2)
            {
                _1133 = t0;
            }
            else
            {
                if (_1136 == 3)
                {
                    _1133 = r_3;
                }
                else
                {
                    _1133 = current;
                }
            }
        }
        int _1153 = S0_COLOR_ARG2 & 15;
        highp vec4 _1150;
        if (_1153 == 0)
        {
            _1150 = vDiffuse;
        }
        else
        {
            if (_1153 == 2)
            {
                _1150 = t0;
            }
            else
            {
                if (_1153 == 3)
                {
                    _1150 = r_3;
                }
                else
                {
                    _1150 = current;
                }
            }
        }
        highp vec4 _1167;
        if (S0_COLOR_OP == 2)
        {
            _1167 = _1133;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1167 = _1150;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1167 = _1133 * _1150;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1167 = (_1133 * _1150) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1167 = _1133 + _1150;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1167 = mix(_1150, _1133, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1167 = mix(_1150, _1133, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1167 = mix(_1150, _1133, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1167 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1219 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1216;
        if (_1219 == 0)
        {
            _1216 = vDiffuse;
        }
        else
        {
            if (_1219 == 2)
            {
                _1216 = t0;
            }
            else
            {
                if (_1219 == 3)
                {
                    _1216 = r_3;
                }
                else
                {
                    _1216 = current;
                }
            }
        }
        int _1236 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1233;
        if (_1236 == 0)
        {
            _1233 = vDiffuse;
        }
        else
        {
            if (_1236 == 2)
            {
                _1233 = t0;
            }
            else
            {
                if (_1236 == 3)
                {
                    _1233 = r_3;
                }
                else
                {
                    _1233 = current;
                }
            }
        }
        highp vec4 _1250;
        if (S0_ALPHA_OP == 2)
        {
            _1250 = _1216;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1250 = _1233;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1250 = _1216 * _1233;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1250 = (_1216 * _1233) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1250 = _1216 + _1233;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1250 = mix(_1233, _1216, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1250 = mix(_1233, _1216, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1250 = mix(_1233, _1216, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1250 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1167.xyz, _1250.w);
    }
    if (_194)
    {
        int _1313 = S1_COLOR_ARG1 & 15;
        highp vec4 _1310;
        if (_1313 == 0)
        {
            _1310 = vDiffuse;
        }
        else
        {
            if (_1313 == 2)
            {
                _1310 = t1;
            }
            else
            {
                if (_1313 == 3)
                {
                    _1310 = r_3;
                }
                else
                {
                    _1310 = current;
                }
            }
        }
        int _1330 = S1_COLOR_ARG2 & 15;
        highp vec4 _1327;
        if (_1330 == 0)
        {
            _1327 = vDiffuse;
        }
        else
        {
            if (_1330 == 2)
            {
                _1327 = t1;
            }
            else
            {
                if (_1330 == 3)
                {
                    _1327 = r_3;
                }
                else
                {
                    _1327 = current;
                }
            }
        }
        highp vec4 _1344;
        if (S1_COLOR_OP == 2)
        {
            _1344 = _1310;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1344 = _1327;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1344 = _1310 * _1327;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1344 = (_1310 * _1327) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1344 = _1310 + _1327;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1344 = mix(_1327, _1310, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1344 = mix(_1327, _1310, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1344 = mix(_1327, _1310, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1344 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1396 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1393;
        if (_1396 == 0)
        {
            _1393 = vDiffuse;
        }
        else
        {
            if (_1396 == 2)
            {
                _1393 = t1;
            }
            else
            {
                if (_1396 == 3)
                {
                    _1393 = r_3;
                }
                else
                {
                    _1393 = current;
                }
            }
        }
        int _1413 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1410;
        if (_1413 == 0)
        {
            _1410 = vDiffuse;
        }
        else
        {
            if (_1413 == 2)
            {
                _1410 = t1;
            }
            else
            {
                if (_1413 == 3)
                {
                    _1410 = r_3;
                }
                else
                {
                    _1410 = current;
                }
            }
        }
        highp vec4 _1427;
        if (S1_ALPHA_OP == 2)
        {
            _1427 = _1393;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1427 = _1410;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1427 = _1393 * _1410;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1427 = (_1393 * _1410) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1427 = _1393 + _1410;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1427 = mix(_1410, _1393, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1427 = mix(_1410, _1393, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1427 = mix(_1410, _1393, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1427 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1344.xyz, _1427.w);
    }
    if (_327)
    {
        int _1490 = S2_COLOR_ARG1 & 15;
        highp vec4 _1487;
        if (_1490 == 0)
        {
            _1487 = vDiffuse;
        }
        else
        {
            if (_1490 == 2)
            {
                _1487 = t2;
            }
            else
            {
                if (_1490 == 3)
                {
                    _1487 = r_3;
                }
                else
                {
                    _1487 = current;
                }
            }
        }
        int _1507 = S2_COLOR_ARG2 & 15;
        highp vec4 _1504;
        if (_1507 == 0)
        {
            _1504 = vDiffuse;
        }
        else
        {
            if (_1507 == 2)
            {
                _1504 = t2;
            }
            else
            {
                if (_1507 == 3)
                {
                    _1504 = r_3;
                }
                else
                {
                    _1504 = current;
                }
            }
        }
        highp vec4 _1521;
        if (S2_COLOR_OP == 2)
        {
            _1521 = _1487;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1521 = _1504;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1521 = _1487 * _1504;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1521 = (_1487 * _1504) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1521 = _1487 + _1504;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1521 = mix(_1504, _1487, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1521 = mix(_1504, _1487, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1521 = mix(_1504, _1487, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1521 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1573 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1570;
        if (_1573 == 0)
        {
            _1570 = vDiffuse;
        }
        else
        {
            if (_1573 == 2)
            {
                _1570 = t2;
            }
            else
            {
                if (_1573 == 3)
                {
                    _1570 = r_3;
                }
                else
                {
                    _1570 = current;
                }
            }
        }
        int _1590 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1587;
        if (_1590 == 0)
        {
            _1587 = vDiffuse;
        }
        else
        {
            if (_1590 == 2)
            {
                _1587 = t2;
            }
            else
            {
                if (_1590 == 3)
                {
                    _1587 = r_3;
                }
                else
                {
                    _1587 = current;
                }
            }
        }
        highp vec4 _1604;
        if (S2_ALPHA_OP == 2)
        {
            _1604 = _1570;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1604 = _1587;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1604 = _1570 * _1587;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1604 = (_1570 * _1587) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1604 = _1570 + _1587;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1604 = mix(_1587, _1570, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1604 = mix(_1587, _1570, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1604 = mix(_1587, _1570, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1604 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1521.xyz, _1604.w);
    }
    if (_378)
    {
        int _1667 = S3_COLOR_ARG1 & 15;
        highp vec4 _1664;
        if (_1667 == 0)
        {
            _1664 = vDiffuse;
        }
        else
        {
            if (_1667 == 2)
            {
                _1664 = t3;
            }
            else
            {
                if (_1667 == 3)
                {
                    _1664 = r_3;
                }
                else
                {
                    _1664 = current;
                }
            }
        }
        int _1684 = S3_COLOR_ARG2 & 15;
        highp vec4 _1681;
        if (_1684 == 0)
        {
            _1681 = vDiffuse;
        }
        else
        {
            if (_1684 == 2)
            {
                _1681 = t3;
            }
            else
            {
                if (_1684 == 3)
                {
                    _1681 = r_3;
                }
                else
                {
                    _1681 = current;
                }
            }
        }
        highp vec4 _1698;
        if (S3_COLOR_OP == 2)
        {
            _1698 = _1664;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1698 = _1681;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1698 = _1664 * _1681;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1698 = (_1664 * _1681) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1698 = _1664 + _1681;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1698 = mix(_1681, _1664, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1698 = mix(_1681, _1664, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1698 = mix(_1681, _1664, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1698 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1750 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1747;
        if (_1750 == 0)
        {
            _1747 = vDiffuse;
        }
        else
        {
            if (_1750 == 2)
            {
                _1747 = t3;
            }
            else
            {
                if (_1750 == 3)
                {
                    _1747 = r_3;
                }
                else
                {
                    _1747 = current;
                }
            }
        }
        int _1767 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1764;
        if (_1767 == 0)
        {
            _1764 = vDiffuse;
        }
        else
        {
            if (_1767 == 2)
            {
                _1764 = t3;
            }
            else
            {
                if (_1767 == 3)
                {
                    _1764 = r_3;
                }
                else
                {
                    _1764 = current;
                }
            }
        }
        highp vec4 _1781;
        if (S3_ALPHA_OP == 2)
        {
            _1781 = _1747;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1781 = _1764;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1781 = _1747 * _1764;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1781 = (_1747 * _1764) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1781 = _1747 + _1764;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1781 = mix(_1764, _1747, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1781 = mix(_1764, _1747, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1781 = mix(_1764, _1747, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1781 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1698.xyz, _1781.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _649 = current;
        highp vec3 _1836 = clamp(_649.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1979 = _649;
        _1979.x = _1836.x;
        _1979.y = _1836.y;
        _1979.z = _1836.z;
        current = _1979;
    }
    else
    {
        highp vec4 _628 = current;
        highp vec3 _1833 = clamp(_628.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1973 = _628;
        _1973.x = _1833.x;
        _1973.y = _1833.y;
        _1973.z = _1833.z;
        current = _1973;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _682 = current;
        highp vec3 _686 = mix(r_4, _682.xyz, vec3(vFog));
        highp vec4 _1985 = _682;
        _1985.x = _686.x;
        _1985.y = _686.y;
        _1985.z = _686.z;
        current = _1985;
    }
    if (_111)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _1933 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _1937 = _1933.xyz / vec3(_1933.w);
                highp float _1837 = 0.0;
                int _1838 = 0;
                highp float _1839;
                for (;;)
                {
                    if (!(_1838 < 3))
                    {
                        break;
                    }
                    int _1854 = 2 * _1838;
                    int _1860 = (2 * _1838) + 1;
                    if (SceneEnvironment_1.gDials.data[_1854].w > 0.0)
                    {
                        highp vec3 _1869 = _1937 - SceneEnvironment_1.gDials.data[_1854].xyz;
                        highp float _1871 = dot(_1869, SceneEnvironment_1.gDials.data[_1860].xyz);
                        _1839 = max(_1837, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1854].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1854].w, length(_1869 - (SceneEnvironment_1.gDials.data[_1860].xyz * _1871)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1860].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1860].w, abs(_1871))));
                    }
                    else
                    {
                        _1839 = _1837;
                    }
                    _1837 = _1839;
                    _1838++;
                    continue;
                }
                highp vec3 _1905 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1837 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _1990 = current;
                _1990.x = _1905.x;
                _1990.y = _1905.y;
                _1990.z = _1905.z;
                current = _1990;
            }
        }
    }
    rhi_FragColor = current;
}

