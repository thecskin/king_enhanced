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
            highp vec2 _912;
            if (S0_UV == 1)
            {
                _912 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _912 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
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
                highp vec4 sampled = texture(tex0Full, _912);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _912);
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
            highp vec2 _932;
            if (S1_UV == 1)
            {
                _932 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _932 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _932 = vUv3;
                    }
                    else
                    {
                        _932 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _952;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _971 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _974 = cos(_971) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _976 = sin(_971) * SceneMaterial_1.gStageBump.data[0].x;
                        _952 = vec4(_974, _976, -_976, _974);
                    }
                    else
                    {
                        _952 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _988 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _990 = _988.x;
                    highp float _993 = _988.y;
                    uv = _932 + vec2((_952.x * _990) + (_952.z * _993), (_952.y * _990) + (_952.w * _993));
                }
                else
                {
                    uv = _932;
                }
            }
            else
            {
                uv = _932;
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
            highp vec2 _1002;
            if (S2_UV == 1)
            {
                _1002 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1002 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1002 = vUv3;
                    }
                    else
                    {
                        _1002 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1022;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1041 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1044 = cos(_1041) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1046 = sin(_1041) * SceneMaterial_1.gStageBump.data[1].x;
                        _1022 = vec4(_1044, _1046, -_1046, _1044);
                    }
                    else
                    {
                        _1022 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1058 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1060 = _1058.x;
                    highp float _1063 = _1058.y;
                    uv = _1002 + vec2((_1022.x * _1060) + (_1022.z * _1063), (_1022.y * _1060) + (_1022.w * _1063));
                }
                else
                {
                    uv = _1002;
                }
            }
            else
            {
                uv = _1002;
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
            highp vec2 _1072;
            if (S3_UV == 1)
            {
                _1072 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1072 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1072 = vUv3;
                    }
                    else
                    {
                        _1072 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1092;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1111 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1114 = cos(_1111) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1116 = sin(_1111) * SceneMaterial_1.gStageBump.data[2].x;
                        _1092 = vec4(_1114, _1116, -_1116, _1114);
                    }
                    else
                    {
                        _1092 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1128 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1130 = _1128.x;
                    highp float _1133 = _1128.y;
                    uv = _1072 + vec2((_1092.x * _1130) + (_1092.z * _1133), (_1092.y * _1130) + (_1092.w * _1133));
                }
                else
                {
                    uv = _1072;
                }
            }
            else
            {
                uv = _1072;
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
        int _1156 = S0_COLOR_ARG1 & 15;
        highp vec4 _1153;
        if (_1156 == 0)
        {
            _1153 = vDiffuse;
        }
        else
        {
            if (_1156 == 2)
            {
                _1153 = t0;
            }
            else
            {
                if (_1156 == 3)
                {
                    _1153 = r_3;
                }
                else
                {
                    _1153 = current;
                }
            }
        }
        int _1173 = S0_COLOR_ARG2 & 15;
        highp vec4 _1170;
        if (_1173 == 0)
        {
            _1170 = vDiffuse;
        }
        else
        {
            if (_1173 == 2)
            {
                _1170 = t0;
            }
            else
            {
                if (_1173 == 3)
                {
                    _1170 = r_3;
                }
                else
                {
                    _1170 = current;
                }
            }
        }
        highp vec4 _1187;
        if (S0_COLOR_OP == 2)
        {
            _1187 = _1153;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1187 = _1170;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1187 = _1153 * _1170;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1187 = (_1153 * _1170) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1187 = _1153 + _1170;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1187 = mix(_1170, _1153, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1187 = mix(_1170, _1153, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1187 = mix(_1170, _1153, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1187 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1239 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1236;
        if (_1239 == 0)
        {
            _1236 = vDiffuse;
        }
        else
        {
            if (_1239 == 2)
            {
                _1236 = t0;
            }
            else
            {
                if (_1239 == 3)
                {
                    _1236 = r_3;
                }
                else
                {
                    _1236 = current;
                }
            }
        }
        int _1256 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1253;
        if (_1256 == 0)
        {
            _1253 = vDiffuse;
        }
        else
        {
            if (_1256 == 2)
            {
                _1253 = t0;
            }
            else
            {
                if (_1256 == 3)
                {
                    _1253 = r_3;
                }
                else
                {
                    _1253 = current;
                }
            }
        }
        highp vec4 _1270;
        if (S0_ALPHA_OP == 2)
        {
            _1270 = _1236;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1270 = _1253;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1270 = _1236 * _1253;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1270 = (_1236 * _1253) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1270 = _1236 + _1253;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1270 = mix(_1253, _1236, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1270 = mix(_1253, _1236, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1270 = mix(_1253, _1236, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1270 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1187.xyz, _1270.w);
    }
    if (_194)
    {
        int _1333 = S1_COLOR_ARG1 & 15;
        highp vec4 _1330;
        if (_1333 == 0)
        {
            _1330 = vDiffuse;
        }
        else
        {
            if (_1333 == 2)
            {
                _1330 = t1;
            }
            else
            {
                if (_1333 == 3)
                {
                    _1330 = r_3;
                }
                else
                {
                    _1330 = current;
                }
            }
        }
        int _1350 = S1_COLOR_ARG2 & 15;
        highp vec4 _1347;
        if (_1350 == 0)
        {
            _1347 = vDiffuse;
        }
        else
        {
            if (_1350 == 2)
            {
                _1347 = t1;
            }
            else
            {
                if (_1350 == 3)
                {
                    _1347 = r_3;
                }
                else
                {
                    _1347 = current;
                }
            }
        }
        highp vec4 _1364;
        if (S1_COLOR_OP == 2)
        {
            _1364 = _1330;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1364 = _1347;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1364 = _1330 * _1347;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1364 = (_1330 * _1347) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1364 = _1330 + _1347;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1364 = mix(_1347, _1330, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1364 = mix(_1347, _1330, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1364 = mix(_1347, _1330, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1364 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1416 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1413;
        if (_1416 == 0)
        {
            _1413 = vDiffuse;
        }
        else
        {
            if (_1416 == 2)
            {
                _1413 = t1;
            }
            else
            {
                if (_1416 == 3)
                {
                    _1413 = r_3;
                }
                else
                {
                    _1413 = current;
                }
            }
        }
        int _1433 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1430;
        if (_1433 == 0)
        {
            _1430 = vDiffuse;
        }
        else
        {
            if (_1433 == 2)
            {
                _1430 = t1;
            }
            else
            {
                if (_1433 == 3)
                {
                    _1430 = r_3;
                }
                else
                {
                    _1430 = current;
                }
            }
        }
        highp vec4 _1447;
        if (S1_ALPHA_OP == 2)
        {
            _1447 = _1413;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1447 = _1430;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1447 = _1413 * _1430;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1447 = (_1413 * _1430) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1447 = _1413 + _1430;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1447 = mix(_1430, _1413, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1447 = mix(_1430, _1413, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1447 = mix(_1430, _1413, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1447 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1364.xyz, _1447.w);
    }
    if (_327)
    {
        int _1510 = S2_COLOR_ARG1 & 15;
        highp vec4 _1507;
        if (_1510 == 0)
        {
            _1507 = vDiffuse;
        }
        else
        {
            if (_1510 == 2)
            {
                _1507 = t2;
            }
            else
            {
                if (_1510 == 3)
                {
                    _1507 = r_3;
                }
                else
                {
                    _1507 = current;
                }
            }
        }
        int _1527 = S2_COLOR_ARG2 & 15;
        highp vec4 _1524;
        if (_1527 == 0)
        {
            _1524 = vDiffuse;
        }
        else
        {
            if (_1527 == 2)
            {
                _1524 = t2;
            }
            else
            {
                if (_1527 == 3)
                {
                    _1524 = r_3;
                }
                else
                {
                    _1524 = current;
                }
            }
        }
        highp vec4 _1541;
        if (S2_COLOR_OP == 2)
        {
            _1541 = _1507;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1541 = _1524;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1541 = _1507 * _1524;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1541 = (_1507 * _1524) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1541 = _1507 + _1524;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1541 = mix(_1524, _1507, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1541 = mix(_1524, _1507, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1541 = mix(_1524, _1507, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1541 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1593 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1590;
        if (_1593 == 0)
        {
            _1590 = vDiffuse;
        }
        else
        {
            if (_1593 == 2)
            {
                _1590 = t2;
            }
            else
            {
                if (_1593 == 3)
                {
                    _1590 = r_3;
                }
                else
                {
                    _1590 = current;
                }
            }
        }
        int _1610 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1607;
        if (_1610 == 0)
        {
            _1607 = vDiffuse;
        }
        else
        {
            if (_1610 == 2)
            {
                _1607 = t2;
            }
            else
            {
                if (_1610 == 3)
                {
                    _1607 = r_3;
                }
                else
                {
                    _1607 = current;
                }
            }
        }
        highp vec4 _1624;
        if (S2_ALPHA_OP == 2)
        {
            _1624 = _1590;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1624 = _1607;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1624 = _1590 * _1607;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1624 = (_1590 * _1607) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1624 = _1590 + _1607;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1624 = mix(_1607, _1590, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1624 = mix(_1607, _1590, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1624 = mix(_1607, _1590, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1624 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1541.xyz, _1624.w);
    }
    if (_378)
    {
        int _1687 = S3_COLOR_ARG1 & 15;
        highp vec4 _1684;
        if (_1687 == 0)
        {
            _1684 = vDiffuse;
        }
        else
        {
            if (_1687 == 2)
            {
                _1684 = t3;
            }
            else
            {
                if (_1687 == 3)
                {
                    _1684 = r_3;
                }
                else
                {
                    _1684 = current;
                }
            }
        }
        int _1704 = S3_COLOR_ARG2 & 15;
        highp vec4 _1701;
        if (_1704 == 0)
        {
            _1701 = vDiffuse;
        }
        else
        {
            if (_1704 == 2)
            {
                _1701 = t3;
            }
            else
            {
                if (_1704 == 3)
                {
                    _1701 = r_3;
                }
                else
                {
                    _1701 = current;
                }
            }
        }
        highp vec4 _1718;
        if (S3_COLOR_OP == 2)
        {
            _1718 = _1684;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1718 = _1701;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1718 = _1684 * _1701;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1718 = (_1684 * _1701) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1718 = _1684 + _1701;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1718 = mix(_1701, _1684, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1718 = mix(_1701, _1684, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1718 = mix(_1701, _1684, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1718 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1770 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1767;
        if (_1770 == 0)
        {
            _1767 = vDiffuse;
        }
        else
        {
            if (_1770 == 2)
            {
                _1767 = t3;
            }
            else
            {
                if (_1770 == 3)
                {
                    _1767 = r_3;
                }
                else
                {
                    _1767 = current;
                }
            }
        }
        int _1787 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1784;
        if (_1787 == 0)
        {
            _1784 = vDiffuse;
        }
        else
        {
            if (_1787 == 2)
            {
                _1784 = t3;
            }
            else
            {
                if (_1787 == 3)
                {
                    _1784 = r_3;
                }
                else
                {
                    _1784 = current;
                }
            }
        }
        highp vec4 _1801;
        if (S3_ALPHA_OP == 2)
        {
            _1801 = _1767;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1801 = _1784;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1801 = _1767 * _1784;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1801 = (_1767 * _1784) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1801 = _1767 + _1784;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1801 = mix(_1784, _1767, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1801 = mix(_1784, _1767, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1801 = mix(_1784, _1767, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1801 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1718.xyz, _1801.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _649 = current;
        highp vec3 _1856 = clamp(_649.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2013 = _649;
        _2013.x = _1856.x;
        _2013.y = _1856.y;
        _2013.z = _1856.z;
        current = _2013;
    }
    else
    {
        highp vec4 _628 = current;
        highp vec3 _1853 = clamp(_628.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2007 = _628;
        _2007.x = _1853.x;
        _2007.y = _1853.y;
        _2007.z = _1853.z;
        current = _2007;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _682 = current;
        highp vec3 _686 = mix(r_4, _682.xyz, vec3(vFog));
        highp vec4 _2019 = _682;
        _2019.x = _686.x;
        _2019.y = _686.y;
        _2019.z = _686.z;
        current = _2019;
    }
    if (_111)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _1961 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _1965 = _1961.xyz / vec3(_1961.w);
                highp vec3 _1997 = dFdx(_1965);
                highp vec3 _2000 = dFdy(_1965);
                highp vec3 _1867 = normalize(cross(_1997, _2000));
                highp float _1857 = 0.0;
                int _1858 = 0;
                highp float _1859;
                for (;;)
                {
                    if (!(_1858 < 3))
                    {
                        break;
                    }
                    int _1878 = 2 * _1858;
                    int _1884 = (2 * _1858) + 1;
                    if (SceneEnvironment_1.gDials.data[_1878].w > 0.0)
                    {
                        highp vec3 _1893 = _1965 - SceneEnvironment_1.gDials.data[_1878].xyz;
                        highp float _1895 = dot(_1893, SceneEnvironment_1.gDials.data[_1884].xyz);
                        _1859 = max(_1857, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_1867, SceneEnvironment_1.gDials.data[_1884].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1878].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1878].w, length(_1893 - (SceneEnvironment_1.gDials.data[_1884].xyz * _1895))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1884].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1884].w, abs(_1895))));
                    }
                    else
                    {
                        _1859 = _1857;
                    }
                    _1857 = _1859;
                    _1858++;
                    continue;
                }
                highp vec3 _1933 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1857 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2024 = current;
                _2024.x = _1933.x;
                _2024.y = _1933.y;
                _2024.z = _1933.z;
                current = _2024;
            }
        }
    }
    rhi_FragColor = current;
}

