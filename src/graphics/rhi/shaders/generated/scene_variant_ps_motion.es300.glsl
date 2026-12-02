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
    highp vec4 gDialTint;
    highp vec4 gDialParams;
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
    bool _109 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_109)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _862;
            if (S0_UV == 1)
            {
                _862 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _862 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _862 = vUv3;
                    }
                    else
                    {
                        _862 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _862);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _862);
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
    bool _192 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_192)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _882;
            if (S1_UV == 1)
            {
                _882 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _882 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _882 = vUv3;
                    }
                    else
                    {
                        _882 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _902;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _921 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _924 = cos(_921) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _926 = sin(_921) * SceneMaterial_1.gStageBump.data[0].x;
                        _902 = vec4(_924, _926, -_926, _924);
                    }
                    else
                    {
                        _902 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _938 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _940 = _938.x;
                    highp float _943 = _938.y;
                    uv = _882 + vec2((_902.x * _940) + (_902.z * _943), (_902.y * _940) + (_902.w * _943));
                }
                else
                {
                    uv = _882;
                }
            }
            else
            {
                uv = _882;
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
                highp vec4 _953;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _953 = sampled_2;
                        break;
                    }
                    float _964 = sampled_2.w;
                    bool _965 = _964 > 0.5;
                    highp vec3 _954;
                    if (_965)
                    {
                        _954 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
                    }
                    else
                    {
                        _954 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
                    }
                    highp vec3 _985 = _954;
                    highp vec3 _986 = sampled_2.xyz * _985;
                    highp float _992 = max(max(_986.x, _986.y), max(_986.z, 0.001000000047497451305389404296875));
                    highp vec3 _999 = _986 * ((0.800000011920928955078125 * (1.0 - exp(_992 * (-1.25)))) / _992);
                    if (!_965)
                    {
                        _954 = _999 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _964) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _954 = _999;
                    }
                    _953 = vec4(_954 * SceneEnvironment_1.gDialTint.w, _964);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _953;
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
    bool _431 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_431)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1026;
            if (S2_UV == 1)
            {
                _1026 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1026 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1026 = vUv3;
                    }
                    else
                    {
                        _1026 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1046;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1065 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1068 = cos(_1065) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1070 = sin(_1065) * SceneMaterial_1.gStageBump.data[1].x;
                        _1046 = vec4(_1068, _1070, -_1070, _1068);
                    }
                    else
                    {
                        _1046 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1082 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1084 = _1082.x;
                    highp float _1087 = _1082.y;
                    uv = _1026 + vec2((_1046.x * _1084) + (_1046.z * _1087), (_1046.y * _1084) + (_1046.w * _1087));
                }
                else
                {
                    uv = _1026;
                }
            }
            else
            {
                uv = _1026;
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
    bool _482 = STAGES > 3;
    vec4 t3;
    if (_482)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1096;
            if (S3_UV == 1)
            {
                _1096 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1096 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1096 = vUv3;
                    }
                    else
                    {
                        _1096 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1116;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1135 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1138 = cos(_1135) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1140 = sin(_1135) * SceneMaterial_1.gStageBump.data[2].x;
                        _1116 = vec4(_1138, _1140, -_1140, _1138);
                    }
                    else
                    {
                        _1116 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1152 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1154 = _1152.x;
                    highp float _1157 = _1152.y;
                    uv = _1096 + vec2((_1116.x * _1154) + (_1116.z * _1157), (_1116.y * _1154) + (_1116.w * _1157));
                }
                else
                {
                    uv = _1096;
                }
            }
            else
            {
                uv = _1096;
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
    if (_109)
    {
        int _1180 = S0_COLOR_ARG1 & 15;
        highp vec4 _1177;
        if (_1180 == 0)
        {
            _1177 = vDiffuse;
        }
        else
        {
            if (_1180 == 2)
            {
                _1177 = t0;
            }
            else
            {
                if (_1180 == 3)
                {
                    _1177 = r_3;
                }
                else
                {
                    _1177 = current;
                }
            }
        }
        int _1197 = S0_COLOR_ARG2 & 15;
        highp vec4 _1194;
        if (_1197 == 0)
        {
            _1194 = vDiffuse;
        }
        else
        {
            if (_1197 == 2)
            {
                _1194 = t0;
            }
            else
            {
                if (_1197 == 3)
                {
                    _1194 = r_3;
                }
                else
                {
                    _1194 = current;
                }
            }
        }
        highp vec4 _1211;
        if (S0_COLOR_OP == 2)
        {
            _1211 = _1177;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1211 = _1194;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1211 = _1177 * _1194;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1211 = (_1177 * _1194) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1211 = _1177 + _1194;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1211 = mix(_1194, _1177, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1211 = mix(_1194, _1177, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1211 = mix(_1194, _1177, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1211 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1263 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1260;
        if (_1263 == 0)
        {
            _1260 = vDiffuse;
        }
        else
        {
            if (_1263 == 2)
            {
                _1260 = t0;
            }
            else
            {
                if (_1263 == 3)
                {
                    _1260 = r_3;
                }
                else
                {
                    _1260 = current;
                }
            }
        }
        int _1280 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1277;
        if (_1280 == 0)
        {
            _1277 = vDiffuse;
        }
        else
        {
            if (_1280 == 2)
            {
                _1277 = t0;
            }
            else
            {
                if (_1280 == 3)
                {
                    _1277 = r_3;
                }
                else
                {
                    _1277 = current;
                }
            }
        }
        highp vec4 _1294;
        if (S0_ALPHA_OP == 2)
        {
            _1294 = _1260;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1294 = _1277;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1294 = _1260 * _1277;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1294 = (_1260 * _1277) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1294 = _1260 + _1277;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1294 = mix(_1277, _1260, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1294 = mix(_1277, _1260, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1294 = mix(_1277, _1260, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1294 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1211.xyz, _1294.w);
    }
    if (_192)
    {
        int _1357 = S1_COLOR_ARG1 & 15;
        highp vec4 _1354;
        if (_1357 == 0)
        {
            _1354 = vDiffuse;
        }
        else
        {
            if (_1357 == 2)
            {
                _1354 = t1;
            }
            else
            {
                if (_1357 == 3)
                {
                    _1354 = r_3;
                }
                else
                {
                    _1354 = current;
                }
            }
        }
        int _1374 = S1_COLOR_ARG2 & 15;
        highp vec4 _1371;
        if (_1374 == 0)
        {
            _1371 = vDiffuse;
        }
        else
        {
            if (_1374 == 2)
            {
                _1371 = t1;
            }
            else
            {
                if (_1374 == 3)
                {
                    _1371 = r_3;
                }
                else
                {
                    _1371 = current;
                }
            }
        }
        highp vec4 _1388;
        if (S1_COLOR_OP == 2)
        {
            _1388 = _1354;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1388 = _1371;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1388 = _1354 * _1371;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1388 = (_1354 * _1371) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1388 = _1354 + _1371;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1388 = mix(_1371, _1354, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1388 = mix(_1371, _1354, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1388 = mix(_1371, _1354, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1388 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1440 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1437;
        if (_1440 == 0)
        {
            _1437 = vDiffuse;
        }
        else
        {
            if (_1440 == 2)
            {
                _1437 = t1;
            }
            else
            {
                if (_1440 == 3)
                {
                    _1437 = r_3;
                }
                else
                {
                    _1437 = current;
                }
            }
        }
        int _1457 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1454;
        if (_1457 == 0)
        {
            _1454 = vDiffuse;
        }
        else
        {
            if (_1457 == 2)
            {
                _1454 = t1;
            }
            else
            {
                if (_1457 == 3)
                {
                    _1454 = r_3;
                }
                else
                {
                    _1454 = current;
                }
            }
        }
        highp vec4 _1471;
        if (S1_ALPHA_OP == 2)
        {
            _1471 = _1437;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1471 = _1454;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1471 = _1437 * _1454;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1471 = (_1437 * _1454) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1471 = _1437 + _1454;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1471 = mix(_1454, _1437, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1471 = mix(_1454, _1437, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1471 = mix(_1454, _1437, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1471 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1388.xyz, _1471.w);
    }
    if (_431)
    {
        int _1534 = S2_COLOR_ARG1 & 15;
        highp vec4 _1531;
        if (_1534 == 0)
        {
            _1531 = vDiffuse;
        }
        else
        {
            if (_1534 == 2)
            {
                _1531 = t2;
            }
            else
            {
                if (_1534 == 3)
                {
                    _1531 = r_3;
                }
                else
                {
                    _1531 = current;
                }
            }
        }
        int _1551 = S2_COLOR_ARG2 & 15;
        highp vec4 _1548;
        if (_1551 == 0)
        {
            _1548 = vDiffuse;
        }
        else
        {
            if (_1551 == 2)
            {
                _1548 = t2;
            }
            else
            {
                if (_1551 == 3)
                {
                    _1548 = r_3;
                }
                else
                {
                    _1548 = current;
                }
            }
        }
        highp vec4 _1565;
        if (S2_COLOR_OP == 2)
        {
            _1565 = _1531;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1565 = _1548;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1565 = _1531 * _1548;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1565 = (_1531 * _1548) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1565 = _1531 + _1548;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1565 = mix(_1548, _1531, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1565 = mix(_1548, _1531, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1565 = mix(_1548, _1531, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1565 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1617 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1614;
        if (_1617 == 0)
        {
            _1614 = vDiffuse;
        }
        else
        {
            if (_1617 == 2)
            {
                _1614 = t2;
            }
            else
            {
                if (_1617 == 3)
                {
                    _1614 = r_3;
                }
                else
                {
                    _1614 = current;
                }
            }
        }
        int _1634 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1631;
        if (_1634 == 0)
        {
            _1631 = vDiffuse;
        }
        else
        {
            if (_1634 == 2)
            {
                _1631 = t2;
            }
            else
            {
                if (_1634 == 3)
                {
                    _1631 = r_3;
                }
                else
                {
                    _1631 = current;
                }
            }
        }
        highp vec4 _1648;
        if (S2_ALPHA_OP == 2)
        {
            _1648 = _1614;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1648 = _1631;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1648 = _1614 * _1631;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1648 = (_1614 * _1631) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1648 = _1614 + _1631;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1648 = mix(_1631, _1614, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1648 = mix(_1631, _1614, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1648 = mix(_1631, _1614, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1648 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1565.xyz, _1648.w);
    }
    if (_482)
    {
        int _1711 = S3_COLOR_ARG1 & 15;
        highp vec4 _1708;
        if (_1711 == 0)
        {
            _1708 = vDiffuse;
        }
        else
        {
            if (_1711 == 2)
            {
                _1708 = t3;
            }
            else
            {
                if (_1711 == 3)
                {
                    _1708 = r_3;
                }
                else
                {
                    _1708 = current;
                }
            }
        }
        int _1728 = S3_COLOR_ARG2 & 15;
        highp vec4 _1725;
        if (_1728 == 0)
        {
            _1725 = vDiffuse;
        }
        else
        {
            if (_1728 == 2)
            {
                _1725 = t3;
            }
            else
            {
                if (_1728 == 3)
                {
                    _1725 = r_3;
                }
                else
                {
                    _1725 = current;
                }
            }
        }
        highp vec4 _1742;
        if (S3_COLOR_OP == 2)
        {
            _1742 = _1708;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1742 = _1725;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1742 = _1708 * _1725;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1742 = (_1708 * _1725) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1742 = _1708 + _1725;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1742 = mix(_1725, _1708, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1742 = mix(_1725, _1708, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1742 = mix(_1725, _1708, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1742 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1794 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1791;
        if (_1794 == 0)
        {
            _1791 = vDiffuse;
        }
        else
        {
            if (_1794 == 2)
            {
                _1791 = t3;
            }
            else
            {
                if (_1794 == 3)
                {
                    _1791 = r_3;
                }
                else
                {
                    _1791 = current;
                }
            }
        }
        int _1811 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1808;
        if (_1811 == 0)
        {
            _1808 = vDiffuse;
        }
        else
        {
            if (_1811 == 2)
            {
                _1808 = t3;
            }
            else
            {
                if (_1811 == 3)
                {
                    _1808 = r_3;
                }
                else
                {
                    _1808 = current;
                }
            }
        }
        highp vec4 _1825;
        if (S3_ALPHA_OP == 2)
        {
            _1825 = _1791;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1825 = _1808;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1825 = _1791 * _1808;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1825 = (_1791 * _1808) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1825 = _1791 + _1808;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1825 = mix(_1808, _1791, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1825 = mix(_1808, _1791, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1825 = mix(_1808, _1791, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1825 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1742.xyz, _1825.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _751 = current;
        highp vec3 _1879 = clamp(_751.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1937 = _751;
        _1937.x = _1879.x;
        _1937.y = _1879.y;
        _1937.z = _1879.z;
        current = _1937;
    }
    else
    {
        highp vec4 _730 = current;
        highp vec3 _1876 = clamp(_730.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1931 = _730;
        _1931.x = _1876.x;
        _1931.y = _1876.y;
        _1931.z = _1876.z;
        current = _1931;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _773 = current;
        highp vec3 _777 = mix(r_4, _773.xyz, vec3(vFog));
        highp vec4 _1943 = _773;
        _1943.x = _777.x;
        _1943.y = _777.y;
        _1943.z = _777.z;
        current = _1943;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

