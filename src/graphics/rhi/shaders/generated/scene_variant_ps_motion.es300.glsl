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
            highp vec2 _863;
            if (S0_UV == 1)
            {
                _863 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _863 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _863 = vUv3;
                    }
                    else
                    {
                        _863 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _863);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _863);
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
            highp vec2 _883;
            if (S1_UV == 1)
            {
                _883 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _883 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _883 = vUv3;
                    }
                    else
                    {
                        _883 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _903;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _922 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _925 = cos(_922) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _927 = sin(_922) * SceneMaterial_1.gStageBump.data[0].x;
                        _903 = vec4(_925, _927, -_927, _925);
                    }
                    else
                    {
                        _903 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _939 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _941 = _939.x;
                    highp float _944 = _939.y;
                    uv = _883 + vec2((_903.x * _941) + (_903.z * _944), (_903.y * _941) + (_903.w * _944));
                }
                else
                {
                    uv = _883;
                }
            }
            else
            {
                uv = _883;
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
                highp vec4 _954;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _954 = sampled_2;
                        break;
                    }
                    float _965 = sampled_2.w;
                    bool _966 = _965 > 0.5;
                    highp vec3 _955;
                    if (_966)
                    {
                        _955 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _955 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _986 = _955;
                    highp vec3 _987 = sampled_2.xyz * _986;
                    highp float _993 = max(max(_987.x, _987.y), max(_987.z, 0.001000000047497451305389404296875));
                    highp vec3 _1000 = _987 * ((0.800000011920928955078125 * (1.0 - exp(_993 * (-1.25)))) / _993);
                    if (!_966)
                    {
                        _955 = _1000 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _965) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _955 = _1000;
                    }
                    _954 = vec4(_955 * SceneEnvironment_1.gDialTint.w, _965);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _954;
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
    bool _433 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_433)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1028;
            if (S2_UV == 1)
            {
                _1028 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1028 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1028 = vUv3;
                    }
                    else
                    {
                        _1028 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1048;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1067 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1070 = cos(_1067) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1072 = sin(_1067) * SceneMaterial_1.gStageBump.data[1].x;
                        _1048 = vec4(_1070, _1072, -_1072, _1070);
                    }
                    else
                    {
                        _1048 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1084 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1086 = _1084.x;
                    highp float _1089 = _1084.y;
                    uv = _1028 + vec2((_1048.x * _1086) + (_1048.z * _1089), (_1048.y * _1086) + (_1048.w * _1089));
                }
                else
                {
                    uv = _1028;
                }
            }
            else
            {
                uv = _1028;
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
    bool _484 = STAGES > 3;
    vec4 t3;
    if (_484)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1098;
            if (S3_UV == 1)
            {
                _1098 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1098 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1098 = vUv3;
                    }
                    else
                    {
                        _1098 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1118;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1137 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1140 = cos(_1137) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1142 = sin(_1137) * SceneMaterial_1.gStageBump.data[2].x;
                        _1118 = vec4(_1140, _1142, -_1142, _1140);
                    }
                    else
                    {
                        _1118 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1154 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1156 = _1154.x;
                    highp float _1159 = _1154.y;
                    uv = _1098 + vec2((_1118.x * _1156) + (_1118.z * _1159), (_1118.y * _1156) + (_1118.w * _1159));
                }
                else
                {
                    uv = _1098;
                }
            }
            else
            {
                uv = _1098;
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
        int _1182 = S0_COLOR_ARG1 & 15;
        highp vec4 _1179;
        if (_1182 == 0)
        {
            _1179 = vDiffuse;
        }
        else
        {
            if (_1182 == 2)
            {
                _1179 = t0;
            }
            else
            {
                if (_1182 == 3)
                {
                    _1179 = r_3;
                }
                else
                {
                    _1179 = current;
                }
            }
        }
        int _1199 = S0_COLOR_ARG2 & 15;
        highp vec4 _1196;
        if (_1199 == 0)
        {
            _1196 = vDiffuse;
        }
        else
        {
            if (_1199 == 2)
            {
                _1196 = t0;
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
        highp vec4 _1213;
        if (S0_COLOR_OP == 2)
        {
            _1213 = _1179;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1213 = _1196;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1213 = _1179 * _1196;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1213 = (_1179 * _1196) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1213 = _1179 + _1196;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1213 = mix(_1196, _1179, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1213 = mix(_1196, _1179, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1213 = mix(_1196, _1179, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1213 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1265 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1262;
        if (_1265 == 0)
        {
            _1262 = vDiffuse;
        }
        else
        {
            if (_1265 == 2)
            {
                _1262 = t0;
            }
            else
            {
                if (_1265 == 3)
                {
                    _1262 = r_3;
                }
                else
                {
                    _1262 = current;
                }
            }
        }
        int _1282 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1279;
        if (_1282 == 0)
        {
            _1279 = vDiffuse;
        }
        else
        {
            if (_1282 == 2)
            {
                _1279 = t0;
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
        highp vec4 _1296;
        if (S0_ALPHA_OP == 2)
        {
            _1296 = _1262;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1296 = _1279;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1296 = _1262 * _1279;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1296 = (_1262 * _1279) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1296 = _1262 + _1279;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1296 = mix(_1279, _1262, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1296 = mix(_1279, _1262, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1296 = mix(_1279, _1262, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1296 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1213.xyz, _1296.w);
    }
    if (_192)
    {
        int _1359 = S1_COLOR_ARG1 & 15;
        highp vec4 _1356;
        if (_1359 == 0)
        {
            _1356 = vDiffuse;
        }
        else
        {
            if (_1359 == 2)
            {
                _1356 = t1;
            }
            else
            {
                if (_1359 == 3)
                {
                    _1356 = r_3;
                }
                else
                {
                    _1356 = current;
                }
            }
        }
        int _1376 = S1_COLOR_ARG2 & 15;
        highp vec4 _1373;
        if (_1376 == 0)
        {
            _1373 = vDiffuse;
        }
        else
        {
            if (_1376 == 2)
            {
                _1373 = t1;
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
        highp vec4 _1390;
        if (S1_COLOR_OP == 2)
        {
            _1390 = _1356;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1390 = _1373;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1390 = _1356 * _1373;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1390 = (_1356 * _1373) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1390 = _1356 + _1373;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1390 = mix(_1373, _1356, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1390 = mix(_1373, _1356, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1390 = mix(_1373, _1356, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1390 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1442 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1439;
        if (_1442 == 0)
        {
            _1439 = vDiffuse;
        }
        else
        {
            if (_1442 == 2)
            {
                _1439 = t1;
            }
            else
            {
                if (_1442 == 3)
                {
                    _1439 = r_3;
                }
                else
                {
                    _1439 = current;
                }
            }
        }
        int _1459 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1456;
        if (_1459 == 0)
        {
            _1456 = vDiffuse;
        }
        else
        {
            if (_1459 == 2)
            {
                _1456 = t1;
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
        highp vec4 _1473;
        if (S1_ALPHA_OP == 2)
        {
            _1473 = _1439;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1473 = _1456;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1473 = _1439 * _1456;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1473 = (_1439 * _1456) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1473 = _1439 + _1456;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1473 = mix(_1456, _1439, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1473 = mix(_1456, _1439, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1473 = mix(_1456, _1439, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1473 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1390.xyz, _1473.w);
    }
    if (_433)
    {
        int _1536 = S2_COLOR_ARG1 & 15;
        highp vec4 _1533;
        if (_1536 == 0)
        {
            _1533 = vDiffuse;
        }
        else
        {
            if (_1536 == 2)
            {
                _1533 = t2;
            }
            else
            {
                if (_1536 == 3)
                {
                    _1533 = r_3;
                }
                else
                {
                    _1533 = current;
                }
            }
        }
        int _1553 = S2_COLOR_ARG2 & 15;
        highp vec4 _1550;
        if (_1553 == 0)
        {
            _1550 = vDiffuse;
        }
        else
        {
            if (_1553 == 2)
            {
                _1550 = t2;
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
        highp vec4 _1567;
        if (S2_COLOR_OP == 2)
        {
            _1567 = _1533;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1567 = _1550;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1567 = _1533 * _1550;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1567 = (_1533 * _1550) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1567 = _1533 + _1550;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1567 = mix(_1550, _1533, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1567 = mix(_1550, _1533, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1567 = mix(_1550, _1533, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1567 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1619 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1616;
        if (_1619 == 0)
        {
            _1616 = vDiffuse;
        }
        else
        {
            if (_1619 == 2)
            {
                _1616 = t2;
            }
            else
            {
                if (_1619 == 3)
                {
                    _1616 = r_3;
                }
                else
                {
                    _1616 = current;
                }
            }
        }
        int _1636 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1633;
        if (_1636 == 0)
        {
            _1633 = vDiffuse;
        }
        else
        {
            if (_1636 == 2)
            {
                _1633 = t2;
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
        highp vec4 _1650;
        if (S2_ALPHA_OP == 2)
        {
            _1650 = _1616;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1650 = _1633;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1650 = _1616 * _1633;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1650 = (_1616 * _1633) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1650 = _1616 + _1633;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1650 = mix(_1633, _1616, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1650 = mix(_1633, _1616, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1650 = mix(_1633, _1616, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1650 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1567.xyz, _1650.w);
    }
    if (_484)
    {
        int _1713 = S3_COLOR_ARG1 & 15;
        highp vec4 _1710;
        if (_1713 == 0)
        {
            _1710 = vDiffuse;
        }
        else
        {
            if (_1713 == 2)
            {
                _1710 = t3;
            }
            else
            {
                if (_1713 == 3)
                {
                    _1710 = r_3;
                }
                else
                {
                    _1710 = current;
                }
            }
        }
        int _1730 = S3_COLOR_ARG2 & 15;
        highp vec4 _1727;
        if (_1730 == 0)
        {
            _1727 = vDiffuse;
        }
        else
        {
            if (_1730 == 2)
            {
                _1727 = t3;
            }
            else
            {
                if (_1730 == 3)
                {
                    _1727 = r_3;
                }
                else
                {
                    _1727 = current;
                }
            }
        }
        highp vec4 _1744;
        if (S3_COLOR_OP == 2)
        {
            _1744 = _1710;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1744 = _1727;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1744 = _1710 * _1727;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1744 = (_1710 * _1727) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1744 = _1710 + _1727;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1744 = mix(_1727, _1710, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1744 = mix(_1727, _1710, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1744 = mix(_1727, _1710, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1744 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1796 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1793;
        if (_1796 == 0)
        {
            _1793 = vDiffuse;
        }
        else
        {
            if (_1796 == 2)
            {
                _1793 = t3;
            }
            else
            {
                if (_1796 == 3)
                {
                    _1793 = r_3;
                }
                else
                {
                    _1793 = current;
                }
            }
        }
        int _1813 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1810;
        if (_1813 == 0)
        {
            _1810 = vDiffuse;
        }
        else
        {
            if (_1813 == 2)
            {
                _1810 = t3;
            }
            else
            {
                if (_1813 == 3)
                {
                    _1810 = r_3;
                }
                else
                {
                    _1810 = current;
                }
            }
        }
        highp vec4 _1827;
        if (S3_ALPHA_OP == 2)
        {
            _1827 = _1793;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1827 = _1810;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1827 = _1793 * _1810;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1827 = (_1793 * _1810) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1827 = _1793 + _1810;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1827 = mix(_1810, _1793, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1827 = mix(_1810, _1793, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1827 = mix(_1810, _1793, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1827 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1744.xyz, _1827.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _752 = current;
        highp vec3 _1881 = clamp(_752.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1939 = _752;
        _1939.x = _1881.x;
        _1939.y = _1881.y;
        _1939.z = _1881.z;
        current = _1939;
    }
    else
    {
        highp vec4 _731 = current;
        highp vec3 _1878 = clamp(_731.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1933 = _731;
        _1933.x = _1878.x;
        _1933.y = _1878.y;
        _1933.z = _1878.z;
        current = _1933;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _774 = current;
        highp vec3 _778 = mix(r_4, _774.xyz, vec3(vFog));
        highp vec4 _1945 = _774;
        _1945.x = _778.x;
        _1945.y = _778.y;
        _1945.z = _778.z;
        current = _1945;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

