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
            highp vec2 _943;
            if (S0_UV == 1)
            {
                _943 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _943 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _943 = vUv3;
                    }
                    else
                    {
                        _943 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _943);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _943);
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
            highp vec2 _963;
            if (S1_UV == 1)
            {
                _963 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _963 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _963 = vUv3;
                    }
                    else
                    {
                        _963 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _983;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1002 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1005 = cos(_1002) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1007 = sin(_1002) * SceneMaterial_1.gStageBump.data[0].x;
                        _983 = vec4(_1005, _1007, -_1007, _1005);
                    }
                    else
                    {
                        _983 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1019 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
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
                highp vec4 _1034;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1034 = sampled_2;
                        break;
                    }
                    float _1045 = sampled_2.w;
                    bool _1046 = _1045 > 0.5;
                    highp vec3 _1035;
                    if (_1046)
                    {
                        _1035 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _1035 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _1066 = _1035;
                    highp vec3 _1067 = sampled_2.xyz * _1066;
                    highp float _1073 = max(max(_1067.x, _1067.y), max(_1067.z, 0.001000000047497451305389404296875));
                    highp vec3 _1080 = _1067 * ((0.800000011920928955078125 * (1.0 - exp(_1073 * (-1.25)))) / _1073);
                    if (!_1046)
                    {
                        _1035 = _1080 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _1045) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _1035 = _1080;
                    }
                    _1034 = vec4(_1035 * SceneEnvironment_1.gDialTint.w, _1045);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1034;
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
    bool _461 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_461)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1108;
            if (S2_UV == 1)
            {
                _1108 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1108 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1108 = vUv3;
                    }
                    else
                    {
                        _1108 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1128;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1147 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1150 = cos(_1147) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1152 = sin(_1147) * SceneMaterial_1.gStageBump.data[1].x;
                        _1128 = vec4(_1150, _1152, -_1152, _1150);
                    }
                    else
                    {
                        _1128 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1164 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1166 = _1164.x;
                    highp float _1169 = _1164.y;
                    uv = _1108 + vec2((_1128.x * _1166) + (_1128.z * _1169), (_1128.y * _1166) + (_1128.w * _1169));
                }
                else
                {
                    uv = _1108;
                }
            }
            else
            {
                uv = _1108;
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
    bool _512 = STAGES > 3;
    vec4 t3;
    if (_512)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1178;
            if (S3_UV == 1)
            {
                _1178 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1178 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1178 = vUv3;
                    }
                    else
                    {
                        _1178 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1198;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1217 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1220 = cos(_1217) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1222 = sin(_1217) * SceneMaterial_1.gStageBump.data[2].x;
                        _1198 = vec4(_1220, _1222, -_1222, _1220);
                    }
                    else
                    {
                        _1198 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1234 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1236 = _1234.x;
                    highp float _1239 = _1234.y;
                    uv = _1178 + vec2((_1198.x * _1236) + (_1198.z * _1239), (_1198.y * _1236) + (_1198.w * _1239));
                }
                else
                {
                    uv = _1178;
                }
            }
            else
            {
                uv = _1178;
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
    if (_461)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_512)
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
        int _1262 = S0_COLOR_ARG1 & 15;
        highp vec4 _1259;
        if (_1262 == 0)
        {
            _1259 = vDiffuse;
        }
        else
        {
            if (_1262 == 2)
            {
                _1259 = t0;
            }
            else
            {
                if (_1262 == 3)
                {
                    _1259 = r_3;
                }
                else
                {
                    _1259 = current;
                }
            }
        }
        int _1279 = S0_COLOR_ARG2 & 15;
        highp vec4 _1276;
        if (_1279 == 0)
        {
            _1276 = vDiffuse;
        }
        else
        {
            if (_1279 == 2)
            {
                _1276 = t0;
            }
            else
            {
                if (_1279 == 3)
                {
                    _1276 = r_3;
                }
                else
                {
                    _1276 = current;
                }
            }
        }
        highp vec4 _1293;
        if (S0_COLOR_OP == 2)
        {
            _1293 = _1259;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1293 = _1276;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1293 = _1259 * _1276;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1293 = (_1259 * _1276) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1293 = _1259 + _1276;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1293 = mix(_1276, _1259, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1293 = mix(_1276, _1259, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1293 = mix(_1276, _1259, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1293 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1345 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1342;
        if (_1345 == 0)
        {
            _1342 = vDiffuse;
        }
        else
        {
            if (_1345 == 2)
            {
                _1342 = t0;
            }
            else
            {
                if (_1345 == 3)
                {
                    _1342 = r_3;
                }
                else
                {
                    _1342 = current;
                }
            }
        }
        int _1362 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1359;
        if (_1362 == 0)
        {
            _1359 = vDiffuse;
        }
        else
        {
            if (_1362 == 2)
            {
                _1359 = t0;
            }
            else
            {
                if (_1362 == 3)
                {
                    _1359 = r_3;
                }
                else
                {
                    _1359 = current;
                }
            }
        }
        highp vec4 _1376;
        if (S0_ALPHA_OP == 2)
        {
            _1376 = _1342;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1376 = _1359;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1376 = _1342 * _1359;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1376 = (_1342 * _1359) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1376 = _1342 + _1359;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1376 = mix(_1359, _1342, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1376 = mix(_1359, _1342, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1376 = mix(_1359, _1342, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1376 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1293.xyz, _1376.w);
    }
    if (_220)
    {
        int _1439 = S1_COLOR_ARG1 & 15;
        highp vec4 _1436;
        if (_1439 == 0)
        {
            _1436 = vDiffuse;
        }
        else
        {
            if (_1439 == 2)
            {
                _1436 = t1;
            }
            else
            {
                if (_1439 == 3)
                {
                    _1436 = r_3;
                }
                else
                {
                    _1436 = current;
                }
            }
        }
        int _1456 = S1_COLOR_ARG2 & 15;
        highp vec4 _1453;
        if (_1456 == 0)
        {
            _1453 = vDiffuse;
        }
        else
        {
            if (_1456 == 2)
            {
                _1453 = t1;
            }
            else
            {
                if (_1456 == 3)
                {
                    _1453 = r_3;
                }
                else
                {
                    _1453 = current;
                }
            }
        }
        highp vec4 _1470;
        if (S1_COLOR_OP == 2)
        {
            _1470 = _1436;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1470 = _1453;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1470 = _1436 * _1453;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1470 = (_1436 * _1453) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1470 = _1436 + _1453;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1470 = mix(_1453, _1436, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1470 = mix(_1453, _1436, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1470 = mix(_1453, _1436, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1470 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1522 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1519;
        if (_1522 == 0)
        {
            _1519 = vDiffuse;
        }
        else
        {
            if (_1522 == 2)
            {
                _1519 = t1;
            }
            else
            {
                if (_1522 == 3)
                {
                    _1519 = r_3;
                }
                else
                {
                    _1519 = current;
                }
            }
        }
        int _1539 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1536;
        if (_1539 == 0)
        {
            _1536 = vDiffuse;
        }
        else
        {
            if (_1539 == 2)
            {
                _1536 = t1;
            }
            else
            {
                if (_1539 == 3)
                {
                    _1536 = r_3;
                }
                else
                {
                    _1536 = current;
                }
            }
        }
        highp vec4 _1553;
        if (S1_ALPHA_OP == 2)
        {
            _1553 = _1519;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1553 = _1536;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1553 = _1519 * _1536;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1553 = (_1519 * _1536) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1553 = _1519 + _1536;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1553 = mix(_1536, _1519, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1553 = mix(_1536, _1519, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1553 = mix(_1536, _1519, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1553 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1470.xyz, _1553.w);
    }
    if (_461)
    {
        int _1616 = S2_COLOR_ARG1 & 15;
        highp vec4 _1613;
        if (_1616 == 0)
        {
            _1613 = vDiffuse;
        }
        else
        {
            if (_1616 == 2)
            {
                _1613 = t2;
            }
            else
            {
                if (_1616 == 3)
                {
                    _1613 = r_3;
                }
                else
                {
                    _1613 = current;
                }
            }
        }
        int _1633 = S2_COLOR_ARG2 & 15;
        highp vec4 _1630;
        if (_1633 == 0)
        {
            _1630 = vDiffuse;
        }
        else
        {
            if (_1633 == 2)
            {
                _1630 = t2;
            }
            else
            {
                if (_1633 == 3)
                {
                    _1630 = r_3;
                }
                else
                {
                    _1630 = current;
                }
            }
        }
        highp vec4 _1647;
        if (S2_COLOR_OP == 2)
        {
            _1647 = _1613;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1647 = _1630;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1647 = _1613 * _1630;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1647 = (_1613 * _1630) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1647 = _1613 + _1630;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1647 = mix(_1630, _1613, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1647 = mix(_1630, _1613, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1647 = mix(_1630, _1613, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1647 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1699 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1696;
        if (_1699 == 0)
        {
            _1696 = vDiffuse;
        }
        else
        {
            if (_1699 == 2)
            {
                _1696 = t2;
            }
            else
            {
                if (_1699 == 3)
                {
                    _1696 = r_3;
                }
                else
                {
                    _1696 = current;
                }
            }
        }
        int _1716 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1713;
        if (_1716 == 0)
        {
            _1713 = vDiffuse;
        }
        else
        {
            if (_1716 == 2)
            {
                _1713 = t2;
            }
            else
            {
                if (_1716 == 3)
                {
                    _1713 = r_3;
                }
                else
                {
                    _1713 = current;
                }
            }
        }
        highp vec4 _1730;
        if (S2_ALPHA_OP == 2)
        {
            _1730 = _1696;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1730 = _1713;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1730 = _1696 * _1713;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1730 = (_1696 * _1713) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1730 = _1696 + _1713;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1730 = mix(_1713, _1696, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1730 = mix(_1713, _1696, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1730 = mix(_1713, _1696, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1730 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1647.xyz, _1730.w);
    }
    if (_512)
    {
        int _1793 = S3_COLOR_ARG1 & 15;
        highp vec4 _1790;
        if (_1793 == 0)
        {
            _1790 = vDiffuse;
        }
        else
        {
            if (_1793 == 2)
            {
                _1790 = t3;
            }
            else
            {
                if (_1793 == 3)
                {
                    _1790 = r_3;
                }
                else
                {
                    _1790 = current;
                }
            }
        }
        int _1810 = S3_COLOR_ARG2 & 15;
        highp vec4 _1807;
        if (_1810 == 0)
        {
            _1807 = vDiffuse;
        }
        else
        {
            if (_1810 == 2)
            {
                _1807 = t3;
            }
            else
            {
                if (_1810 == 3)
                {
                    _1807 = r_3;
                }
                else
                {
                    _1807 = current;
                }
            }
        }
        highp vec4 _1824;
        if (S3_COLOR_OP == 2)
        {
            _1824 = _1790;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1824 = _1807;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1824 = _1790 * _1807;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1824 = (_1790 * _1807) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1824 = _1790 + _1807;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1824 = mix(_1807, _1790, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1824 = mix(_1807, _1790, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1824 = mix(_1807, _1790, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1824 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1876 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1873;
        if (_1876 == 0)
        {
            _1873 = vDiffuse;
        }
        else
        {
            if (_1876 == 2)
            {
                _1873 = t3;
            }
            else
            {
                if (_1876 == 3)
                {
                    _1873 = r_3;
                }
                else
                {
                    _1873 = current;
                }
            }
        }
        int _1893 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1890;
        if (_1893 == 0)
        {
            _1890 = vDiffuse;
        }
        else
        {
            if (_1893 == 2)
            {
                _1890 = t3;
            }
            else
            {
                if (_1893 == 3)
                {
                    _1890 = r_3;
                }
                else
                {
                    _1890 = current;
                }
            }
        }
        highp vec4 _1907;
        if (S3_ALPHA_OP == 2)
        {
            _1907 = _1873;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1907 = _1890;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1907 = _1873 * _1890;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1907 = (_1873 * _1890) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1907 = _1873 + _1890;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1907 = mix(_1890, _1873, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1907 = mix(_1890, _1873, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1907 = mix(_1890, _1873, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1907 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1824.xyz, _1907.w);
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
        highp vec4 _832 = current;
        highp vec3 _1961 = clamp(_832.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2019 = _832;
        _2019.x = _1961.x;
        _2019.y = _1961.y;
        _2019.z = _1961.z;
        current = _2019;
    }
    else
    {
        highp vec4 _811 = current;
        highp vec3 _1958 = clamp(_811.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2013 = _811;
        _2013.x = _1958.x;
        _2013.y = _1958.y;
        _2013.z = _1958.z;
        current = _2013;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _854 = current;
        highp vec3 _858 = mix(r_4, _854.xyz, vec3(vFog));
        highp vec4 _2025 = _854;
        _2025.x = _858.x;
        _2025.y = _858.y;
        _2025.z = _858.z;
        current = _2025;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

