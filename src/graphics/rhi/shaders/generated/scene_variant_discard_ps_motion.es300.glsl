#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=1 SCENE_MOTION=1), не править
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
    bool _137 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_137)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _909;
            if (S0_UV == 1)
            {
                _909 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _909 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _909 = vUv3;
                    }
                    else
                    {
                        _909 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _909);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _909);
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
    bool _220 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_220)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _929;
            if (S1_UV == 1)
            {
                _929 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _929 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _929 = vUv3;
                    }
                    else
                    {
                        _929 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _949;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _968 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _971 = cos(_968) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _973 = sin(_968) * SceneMaterial_1.gStageBump.data[0].x;
                        _949 = vec4(_971, _973, -_973, _971);
                    }
                    else
                    {
                        _949 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _985 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _987 = _985.x;
                    highp float _990 = _985.y;
                    uv = _929 + vec2((_949.x * _987) + (_949.z * _990), (_949.y * _987) + (_949.w * _990));
                }
                else
                {
                    uv = _929;
                }
            }
            else
            {
                uv = _929;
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
                highp vec4 _1000;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1000 = sampled_2;
                        break;
                    }
                    highp vec3 _1018 = (sampled_2.xyz * SceneEnvironment_1.gDialParams.z) * SceneEnvironment_1.gDialTint.xyz;
                    highp float _1024 = max(max(_1018.x, _1018.y), max(_1018.z, 0.001000000047497451305389404296875));
                    float _1038 = sampled_2.w;
                    _1000 = vec4(((_1018 * ((0.800000011920928955078125 * (1.0 - exp(_1024 * (-1.25)))) / _1024)) + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.y * _1038) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))))) * SceneEnvironment_1.gDialTint.w, _1038);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1000;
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
    bool _425 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_425)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1051;
            if (S2_UV == 1)
            {
                _1051 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1051 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1051 = vUv3;
                    }
                    else
                    {
                        _1051 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1071;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1090 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1093 = cos(_1090) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1095 = sin(_1090) * SceneMaterial_1.gStageBump.data[1].x;
                        _1071 = vec4(_1093, _1095, -_1095, _1093);
                    }
                    else
                    {
                        _1071 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1107 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1109 = _1107.x;
                    highp float _1112 = _1107.y;
                    uv = _1051 + vec2((_1071.x * _1109) + (_1071.z * _1112), (_1071.y * _1109) + (_1071.w * _1112));
                }
                else
                {
                    uv = _1051;
                }
            }
            else
            {
                uv = _1051;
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
    bool _476 = STAGES > 3;
    vec4 t3;
    if (_476)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1121;
            if (S3_UV == 1)
            {
                _1121 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1121 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1121 = vUv3;
                    }
                    else
                    {
                        _1121 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1141;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1160 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1163 = cos(_1160) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1165 = sin(_1160) * SceneMaterial_1.gStageBump.data[2].x;
                        _1141 = vec4(_1163, _1165, -_1165, _1163);
                    }
                    else
                    {
                        _1141 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1177 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1179 = _1177.x;
                    highp float _1182 = _1177.y;
                    uv = _1121 + vec2((_1141.x * _1179) + (_1141.z * _1182), (_1141.y * _1179) + (_1141.w * _1182));
                }
                else
                {
                    uv = _1121;
                }
            }
            else
            {
                uv = _1121;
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
    if (_137)
    {
        if (S0_TEX == 2)
        {
            if (t0.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_220)
    {
        if (S1_TEX == 2)
        {
            if (t1.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_425)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_476)
    {
        if (S3_TEX == 2)
        {
            if (t3.w < 0.5)
            {
                discard;
            }
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_137)
    {
        int _1205 = S0_COLOR_ARG1 & 15;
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
        int _1222 = S0_COLOR_ARG2 & 15;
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
        if (S0_COLOR_OP == 2)
        {
            _1236 = _1202;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1236 = _1219;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1236 = _1202 * _1219;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1236 = (_1202 * _1219) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1236 = _1202 + _1219;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1236 = mix(_1219, _1202, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1236 = mix(_1219, _1202, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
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
        int _1288 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1285;
        if (_1288 == 0)
        {
            _1285 = vDiffuse;
        }
        else
        {
            if (_1288 == 2)
            {
                _1285 = t0;
            }
            else
            {
                if (_1288 == 3)
                {
                    _1285 = r_3;
                }
                else
                {
                    _1285 = current;
                }
            }
        }
        int _1305 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1302;
        if (_1305 == 0)
        {
            _1302 = vDiffuse;
        }
        else
        {
            if (_1305 == 2)
            {
                _1302 = t0;
            }
            else
            {
                if (_1305 == 3)
                {
                    _1302 = r_3;
                }
                else
                {
                    _1302 = current;
                }
            }
        }
        highp vec4 _1319;
        if (S0_ALPHA_OP == 2)
        {
            _1319 = _1285;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1319 = _1302;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1319 = _1285 * _1302;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1319 = (_1285 * _1302) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1319 = _1285 + _1302;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1319 = mix(_1302, _1285, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1319 = mix(_1302, _1285, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1319 = mix(_1302, _1285, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1319 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1236.xyz, _1319.w);
    }
    if (_220)
    {
        int _1382 = S1_COLOR_ARG1 & 15;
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
        int _1399 = S1_COLOR_ARG2 & 15;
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
        if (S1_COLOR_OP == 2)
        {
            _1413 = _1379;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1413 = _1396;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1413 = _1379 * _1396;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1413 = (_1379 * _1396) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1413 = _1379 + _1396;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1413 = mix(_1396, _1379, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1413 = mix(_1396, _1379, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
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
        int _1465 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1462;
        if (_1465 == 0)
        {
            _1462 = vDiffuse;
        }
        else
        {
            if (_1465 == 2)
            {
                _1462 = t1;
            }
            else
            {
                if (_1465 == 3)
                {
                    _1462 = r_3;
                }
                else
                {
                    _1462 = current;
                }
            }
        }
        int _1482 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1479;
        if (_1482 == 0)
        {
            _1479 = vDiffuse;
        }
        else
        {
            if (_1482 == 2)
            {
                _1479 = t1;
            }
            else
            {
                if (_1482 == 3)
                {
                    _1479 = r_3;
                }
                else
                {
                    _1479 = current;
                }
            }
        }
        highp vec4 _1496;
        if (S1_ALPHA_OP == 2)
        {
            _1496 = _1462;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1496 = _1479;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1496 = _1462 * _1479;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1496 = (_1462 * _1479) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1496 = _1462 + _1479;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1496 = mix(_1479, _1462, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1496 = mix(_1479, _1462, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1496 = mix(_1479, _1462, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1496 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1413.xyz, _1496.w);
    }
    if (_425)
    {
        int _1559 = S2_COLOR_ARG1 & 15;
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
        int _1576 = S2_COLOR_ARG2 & 15;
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
        if (S2_COLOR_OP == 2)
        {
            _1590 = _1556;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1590 = _1573;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1590 = _1556 * _1573;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1590 = (_1556 * _1573) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1590 = _1556 + _1573;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1590 = mix(_1573, _1556, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1590 = mix(_1573, _1556, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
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
        int _1642 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1639;
        if (_1642 == 0)
        {
            _1639 = vDiffuse;
        }
        else
        {
            if (_1642 == 2)
            {
                _1639 = t2;
            }
            else
            {
                if (_1642 == 3)
                {
                    _1639 = r_3;
                }
                else
                {
                    _1639 = current;
                }
            }
        }
        int _1659 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1656;
        if (_1659 == 0)
        {
            _1656 = vDiffuse;
        }
        else
        {
            if (_1659 == 2)
            {
                _1656 = t2;
            }
            else
            {
                if (_1659 == 3)
                {
                    _1656 = r_3;
                }
                else
                {
                    _1656 = current;
                }
            }
        }
        highp vec4 _1673;
        if (S2_ALPHA_OP == 2)
        {
            _1673 = _1639;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1673 = _1656;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1673 = _1639 * _1656;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1673 = (_1639 * _1656) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1673 = _1639 + _1656;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1673 = mix(_1656, _1639, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1673 = mix(_1656, _1639, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1673 = mix(_1656, _1639, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1673 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1590.xyz, _1673.w);
    }
    if (_476)
    {
        int _1736 = S3_COLOR_ARG1 & 15;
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
        int _1753 = S3_COLOR_ARG2 & 15;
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
        if (S3_COLOR_OP == 2)
        {
            _1767 = _1733;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1767 = _1750;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1767 = _1733 * _1750;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1767 = (_1733 * _1750) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1767 = _1733 + _1750;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1767 = mix(_1750, _1733, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1767 = mix(_1750, _1733, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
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
        int _1819 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1816;
        if (_1819 == 0)
        {
            _1816 = vDiffuse;
        }
        else
        {
            if (_1819 == 2)
            {
                _1816 = t3;
            }
            else
            {
                if (_1819 == 3)
                {
                    _1816 = r_3;
                }
                else
                {
                    _1816 = current;
                }
            }
        }
        int _1836 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1833;
        if (_1836 == 0)
        {
            _1833 = vDiffuse;
        }
        else
        {
            if (_1836 == 2)
            {
                _1833 = t3;
            }
            else
            {
                if (_1836 == 3)
                {
                    _1833 = r_3;
                }
                else
                {
                    _1833 = current;
                }
            }
        }
        highp vec4 _1850;
        if (S3_ALPHA_OP == 2)
        {
            _1850 = _1816;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1850 = _1833;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1850 = _1816 * _1833;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1850 = (_1816 * _1833) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1850 = _1816 + _1833;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1850 = mix(_1833, _1816, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1850 = mix(_1833, _1816, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1850 = mix(_1833, _1816, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1850 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1767.xyz, _1850.w);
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
        highp vec4 _798 = current;
        highp vec3 _1905 = clamp(_798.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1963 = _798;
        _1963.x = _1905.x;
        _1963.y = _1905.y;
        _1963.z = _1905.z;
        current = _1963;
    }
    else
    {
        highp vec4 _777 = current;
        highp vec3 _1902 = clamp(_777.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1957 = _777;
        _1957.x = _1902.x;
        _1957.y = _1902.y;
        _1957.z = _1902.z;
        current = _1957;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _820 = current;
        highp vec3 _824 = mix(r_4, _820.xyz, vec3(vFog));
        highp vec4 _1969 = _820;
        _1969.x = _824.x;
        _1969.y = _824.y;
        _1969.z = _824.z;
        current = _1969;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

