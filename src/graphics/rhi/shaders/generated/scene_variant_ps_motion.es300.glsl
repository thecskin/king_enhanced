#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=0 SCENE_MOTION=1), не править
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

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    highp vec4 gViewMotion;
} SceneView_1;

layout(std140) uniform SceneObject
{
    _MatrixStorage_float4x4_ColMajorstd140 gWorld;
    ivec4 gObjectFlags;
    _Array_std140_vector_float_4_4 gEnvMatrix;
    highp vec4 gEnvCamera;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevWorld;
    highp vec4 gObjectMotion;
} SceneObject_1;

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
in highp vec4 vMotionCur;
in highp vec4 vMotionPrev;
layout(location = 0) out highp vec4 rhi_FragColor;
layout(location = 1) out highp vec4 rhi_FragColor1;

void main()
{
    bool _115 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_115)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _970;
            if (S0_UV == 1)
            {
                _970 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _970 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _970 = vUv3;
                    }
                    else
                    {
                        _970 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _970);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _970);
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
    bool _198 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_198)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _990;
            if (S1_UV == 1)
            {
                _990 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _990 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _990 = vUv3;
                    }
                    else
                    {
                        _990 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1010;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1029 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1032 = cos(_1029) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1034 = sin(_1029) * SceneMaterial_1.gStageBump.data[0].x;
                        _1010 = vec4(_1032, _1034, -_1034, _1032);
                    }
                    else
                    {
                        _1010 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1046 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1048 = _1046.x;
                    highp float _1051 = _1046.y;
                    uv = _990 + vec2((_1010.x * _1048) + (_1010.z * _1051), (_1010.y * _1048) + (_1010.w * _1051));
                }
                else
                {
                    uv = _990;
                }
            }
            else
            {
                uv = _990;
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
    bool _331 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_331)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1060;
            if (S2_UV == 1)
            {
                _1060 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1060 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1060 = vUv3;
                    }
                    else
                    {
                        _1060 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1080;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1099 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1102 = cos(_1099) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1104 = sin(_1099) * SceneMaterial_1.gStageBump.data[1].x;
                        _1080 = vec4(_1102, _1104, -_1104, _1102);
                    }
                    else
                    {
                        _1080 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1116 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1118 = _1116.x;
                    highp float _1121 = _1116.y;
                    uv = _1060 + vec2((_1080.x * _1118) + (_1080.z * _1121), (_1080.y * _1118) + (_1080.w * _1121));
                }
                else
                {
                    uv = _1060;
                }
            }
            else
            {
                uv = _1060;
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
    bool _382 = STAGES > 3;
    vec4 t3;
    if (_382)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1130;
            if (S3_UV == 1)
            {
                _1130 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1130 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1130 = vUv3;
                    }
                    else
                    {
                        _1130 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1150;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1169 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1172 = cos(_1169) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1174 = sin(_1169) * SceneMaterial_1.gStageBump.data[2].x;
                        _1150 = vec4(_1172, _1174, -_1174, _1172);
                    }
                    else
                    {
                        _1150 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1186 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1188 = _1186.x;
                    highp float _1191 = _1186.y;
                    uv = _1130 + vec2((_1150.x * _1188) + (_1150.z * _1191), (_1150.y * _1188) + (_1150.w * _1191));
                }
                else
                {
                    uv = _1130;
                }
            }
            else
            {
                uv = _1130;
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
    if (_115)
    {
        int _1214 = S0_COLOR_ARG1 & 15;
        highp vec4 _1211;
        if (_1214 == 0)
        {
            _1211 = vDiffuse;
        }
        else
        {
            if (_1214 == 2)
            {
                _1211 = t0;
            }
            else
            {
                if (_1214 == 3)
                {
                    _1211 = r_3;
                }
                else
                {
                    _1211 = current;
                }
            }
        }
        int _1231 = S0_COLOR_ARG2 & 15;
        highp vec4 _1228;
        if (_1231 == 0)
        {
            _1228 = vDiffuse;
        }
        else
        {
            if (_1231 == 2)
            {
                _1228 = t0;
            }
            else
            {
                if (_1231 == 3)
                {
                    _1228 = r_3;
                }
                else
                {
                    _1228 = current;
                }
            }
        }
        highp vec4 _1245;
        if (S0_COLOR_OP == 2)
        {
            _1245 = _1211;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1245 = _1228;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1245 = _1211 * _1228;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1245 = (_1211 * _1228) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1245 = _1211 + _1228;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1245 = mix(_1228, _1211, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1245 = mix(_1228, _1211, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1245 = mix(_1228, _1211, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1245 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1297 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1294;
        if (_1297 == 0)
        {
            _1294 = vDiffuse;
        }
        else
        {
            if (_1297 == 2)
            {
                _1294 = t0;
            }
            else
            {
                if (_1297 == 3)
                {
                    _1294 = r_3;
                }
                else
                {
                    _1294 = current;
                }
            }
        }
        int _1314 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1311;
        if (_1314 == 0)
        {
            _1311 = vDiffuse;
        }
        else
        {
            if (_1314 == 2)
            {
                _1311 = t0;
            }
            else
            {
                if (_1314 == 3)
                {
                    _1311 = r_3;
                }
                else
                {
                    _1311 = current;
                }
            }
        }
        highp vec4 _1328;
        if (S0_ALPHA_OP == 2)
        {
            _1328 = _1294;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1328 = _1311;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1328 = _1294 * _1311;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1328 = (_1294 * _1311) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1328 = _1294 + _1311;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1328 = mix(_1311, _1294, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1328 = mix(_1311, _1294, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1328 = mix(_1311, _1294, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1328 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1245.xyz, _1328.w);
    }
    if (_198)
    {
        int _1391 = S1_COLOR_ARG1 & 15;
        highp vec4 _1388;
        if (_1391 == 0)
        {
            _1388 = vDiffuse;
        }
        else
        {
            if (_1391 == 2)
            {
                _1388 = t1;
            }
            else
            {
                if (_1391 == 3)
                {
                    _1388 = r_3;
                }
                else
                {
                    _1388 = current;
                }
            }
        }
        int _1408 = S1_COLOR_ARG2 & 15;
        highp vec4 _1405;
        if (_1408 == 0)
        {
            _1405 = vDiffuse;
        }
        else
        {
            if (_1408 == 2)
            {
                _1405 = t1;
            }
            else
            {
                if (_1408 == 3)
                {
                    _1405 = r_3;
                }
                else
                {
                    _1405 = current;
                }
            }
        }
        highp vec4 _1422;
        if (S1_COLOR_OP == 2)
        {
            _1422 = _1388;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1422 = _1405;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1422 = _1388 * _1405;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1422 = (_1388 * _1405) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1422 = _1388 + _1405;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1422 = mix(_1405, _1388, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1422 = mix(_1405, _1388, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1422 = mix(_1405, _1388, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1422 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1474 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1471;
        if (_1474 == 0)
        {
            _1471 = vDiffuse;
        }
        else
        {
            if (_1474 == 2)
            {
                _1471 = t1;
            }
            else
            {
                if (_1474 == 3)
                {
                    _1471 = r_3;
                }
                else
                {
                    _1471 = current;
                }
            }
        }
        int _1491 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1488;
        if (_1491 == 0)
        {
            _1488 = vDiffuse;
        }
        else
        {
            if (_1491 == 2)
            {
                _1488 = t1;
            }
            else
            {
                if (_1491 == 3)
                {
                    _1488 = r_3;
                }
                else
                {
                    _1488 = current;
                }
            }
        }
        highp vec4 _1505;
        if (S1_ALPHA_OP == 2)
        {
            _1505 = _1471;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1505 = _1488;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1505 = _1471 * _1488;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1505 = (_1471 * _1488) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1505 = _1471 + _1488;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1505 = mix(_1488, _1471, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1505 = mix(_1488, _1471, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1505 = mix(_1488, _1471, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1505 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1422.xyz, _1505.w);
    }
    if (_331)
    {
        int _1568 = S2_COLOR_ARG1 & 15;
        highp vec4 _1565;
        if (_1568 == 0)
        {
            _1565 = vDiffuse;
        }
        else
        {
            if (_1568 == 2)
            {
                _1565 = t2;
            }
            else
            {
                if (_1568 == 3)
                {
                    _1565 = r_3;
                }
                else
                {
                    _1565 = current;
                }
            }
        }
        int _1585 = S2_COLOR_ARG2 & 15;
        highp vec4 _1582;
        if (_1585 == 0)
        {
            _1582 = vDiffuse;
        }
        else
        {
            if (_1585 == 2)
            {
                _1582 = t2;
            }
            else
            {
                if (_1585 == 3)
                {
                    _1582 = r_3;
                }
                else
                {
                    _1582 = current;
                }
            }
        }
        highp vec4 _1599;
        if (S2_COLOR_OP == 2)
        {
            _1599 = _1565;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1599 = _1582;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1599 = _1565 * _1582;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1599 = (_1565 * _1582) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1599 = _1565 + _1582;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1599 = mix(_1582, _1565, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1599 = mix(_1582, _1565, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1599 = mix(_1582, _1565, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1599 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1651 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1648;
        if (_1651 == 0)
        {
            _1648 = vDiffuse;
        }
        else
        {
            if (_1651 == 2)
            {
                _1648 = t2;
            }
            else
            {
                if (_1651 == 3)
                {
                    _1648 = r_3;
                }
                else
                {
                    _1648 = current;
                }
            }
        }
        int _1668 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1665;
        if (_1668 == 0)
        {
            _1665 = vDiffuse;
        }
        else
        {
            if (_1668 == 2)
            {
                _1665 = t2;
            }
            else
            {
                if (_1668 == 3)
                {
                    _1665 = r_3;
                }
                else
                {
                    _1665 = current;
                }
            }
        }
        highp vec4 _1682;
        if (S2_ALPHA_OP == 2)
        {
            _1682 = _1648;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1682 = _1665;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1682 = _1648 * _1665;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1682 = (_1648 * _1665) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1682 = _1648 + _1665;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1682 = mix(_1665, _1648, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1682 = mix(_1665, _1648, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1682 = mix(_1665, _1648, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1682 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1599.xyz, _1682.w);
    }
    if (_382)
    {
        int _1745 = S3_COLOR_ARG1 & 15;
        highp vec4 _1742;
        if (_1745 == 0)
        {
            _1742 = vDiffuse;
        }
        else
        {
            if (_1745 == 2)
            {
                _1742 = t3;
            }
            else
            {
                if (_1745 == 3)
                {
                    _1742 = r_3;
                }
                else
                {
                    _1742 = current;
                }
            }
        }
        int _1762 = S3_COLOR_ARG2 & 15;
        highp vec4 _1759;
        if (_1762 == 0)
        {
            _1759 = vDiffuse;
        }
        else
        {
            if (_1762 == 2)
            {
                _1759 = t3;
            }
            else
            {
                if (_1762 == 3)
                {
                    _1759 = r_3;
                }
                else
                {
                    _1759 = current;
                }
            }
        }
        highp vec4 _1776;
        if (S3_COLOR_OP == 2)
        {
            _1776 = _1742;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1776 = _1759;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1776 = _1742 * _1759;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1776 = (_1742 * _1759) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1776 = _1742 + _1759;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1776 = mix(_1759, _1742, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1776 = mix(_1759, _1742, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1776 = mix(_1759, _1742, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1776 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1828 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1825;
        if (_1828 == 0)
        {
            _1825 = vDiffuse;
        }
        else
        {
            if (_1828 == 2)
            {
                _1825 = t3;
            }
            else
            {
                if (_1828 == 3)
                {
                    _1825 = r_3;
                }
                else
                {
                    _1825 = current;
                }
            }
        }
        int _1845 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1842;
        if (_1845 == 0)
        {
            _1842 = vDiffuse;
        }
        else
        {
            if (_1845 == 2)
            {
                _1842 = t3;
            }
            else
            {
                if (_1845 == 3)
                {
                    _1842 = r_3;
                }
                else
                {
                    _1842 = current;
                }
            }
        }
        highp vec4 _1859;
        if (S3_ALPHA_OP == 2)
        {
            _1859 = _1825;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1859 = _1842;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1859 = _1825 * _1842;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1859 = (_1825 * _1842) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1859 = _1825 + _1842;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1859 = mix(_1842, _1825, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1859 = mix(_1842, _1825, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1859 = mix(_1842, _1825, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1859 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1776.xyz, _1859.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _653 = current;
        highp vec3 _1914 = clamp(_653.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2114 = _653;
        _2114.x = _1914.x;
        _2114.y = _1914.y;
        _2114.z = _1914.z;
        current = _2114;
    }
    else
    {
        highp vec4 _632 = current;
        highp vec3 _1911 = clamp(_632.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2108 = _632;
        _2108.x = _1911.x;
        _2108.y = _1911.y;
        _2108.z = _1911.z;
        current = _2108;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _686 = current;
        highp vec3 _690 = mix(r_4, _686.xyz, vec3(vFog));
        highp vec4 _2120 = _686;
        _2120.x = _690.x;
        _2120.y = _690.y;
        _2120.z = _690.z;
        current = _2120;
    }
    if (_115)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2019 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2023 = _2019.xyz / vec3(_2019.w);
                highp vec3 _2055 = dFdx(_2023);
                highp vec3 _2058 = dFdy(_2023);
                highp vec3 _1925 = normalize(cross(_2055, _2058));
                highp float _1915 = 0.0;
                int _1916 = 0;
                highp float _1917;
                for (;;)
                {
                    if (!(_1916 < 3))
                    {
                        break;
                    }
                    int _1936 = 2 * _1916;
                    int _1942 = (2 * _1916) + 1;
                    if (SceneEnvironment_1.gDials.data[_1936].w > 0.0)
                    {
                        highp vec3 _1951 = _2023 - SceneEnvironment_1.gDials.data[_1936].xyz;
                        highp float _1953 = dot(_1951, SceneEnvironment_1.gDials.data[_1942].xyz);
                        _1917 = max(_1915, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_1925, SceneEnvironment_1.gDials.data[_1942].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1936].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1936].w, length(_1951 - (SceneEnvironment_1.gDials.data[_1942].xyz * _1953))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1942].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1942].w, abs(_1953))));
                    }
                    else
                    {
                        _1917 = _1915;
                    }
                    _1915 = _1917;
                    _1916++;
                    continue;
                }
                highp vec3 _1991 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1915 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2125 = current;
                _2125.x = _1991.x;
                _2125.y = _1991.y;
                _2125.z = _1991.z;
                current = _2125;
            }
        }
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

