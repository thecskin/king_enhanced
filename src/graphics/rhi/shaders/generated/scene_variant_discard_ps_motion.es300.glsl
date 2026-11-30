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
    bool _143 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_143)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _1030;
            if (S0_UV == 1)
            {
                _1030 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1030 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1030 = vUv3;
                    }
                    else
                    {
                        _1030 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _1030);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _1030);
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
    bool _226 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_226)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _1050;
            if (S1_UV == 1)
            {
                _1050 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1050 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1050 = vUv3;
                    }
                    else
                    {
                        _1050 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1070;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1089 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1092 = cos(_1089) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1094 = sin(_1089) * SceneMaterial_1.gStageBump.data[0].x;
                        _1070 = vec4(_1092, _1094, -_1094, _1092);
                    }
                    else
                    {
                        _1070 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1106 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1108 = _1106.x;
                    highp float _1111 = _1106.y;
                    uv = _1050 + vec2((_1070.x * _1108) + (_1070.z * _1111), (_1070.y * _1108) + (_1070.w * _1111));
                }
                else
                {
                    uv = _1050;
                }
            }
            else
            {
                uv = _1050;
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
    bool _359 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_359)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1120;
            if (S2_UV == 1)
            {
                _1120 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1120 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1120 = vUv3;
                    }
                    else
                    {
                        _1120 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1140;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1159 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1162 = cos(_1159) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1164 = sin(_1159) * SceneMaterial_1.gStageBump.data[1].x;
                        _1140 = vec4(_1162, _1164, -_1164, _1162);
                    }
                    else
                    {
                        _1140 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1176 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1178 = _1176.x;
                    highp float _1181 = _1176.y;
                    uv = _1120 + vec2((_1140.x * _1178) + (_1140.z * _1181), (_1140.y * _1178) + (_1140.w * _1181));
                }
                else
                {
                    uv = _1120;
                }
            }
            else
            {
                uv = _1120;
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
    bool _410 = STAGES > 3;
    vec4 t3;
    if (_410)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1190;
            if (S3_UV == 1)
            {
                _1190 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1190 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1190 = vUv3;
                    }
                    else
                    {
                        _1190 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1210;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1229 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1232 = cos(_1229) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1234 = sin(_1229) * SceneMaterial_1.gStageBump.data[2].x;
                        _1210 = vec4(_1232, _1234, -_1234, _1232);
                    }
                    else
                    {
                        _1210 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1246 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1248 = _1246.x;
                    highp float _1251 = _1246.y;
                    uv = _1190 + vec2((_1210.x * _1248) + (_1210.z * _1251), (_1210.y * _1248) + (_1210.w * _1251));
                }
                else
                {
                    uv = _1190;
                }
            }
            else
            {
                uv = _1190;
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
    if (_143)
    {
        if (S0_TEX == 2)
        {
            if (t0.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_226)
    {
        if (S1_TEX == 2)
        {
            if (t1.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_359)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_410)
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
    if (_143)
    {
        int _1274 = S0_COLOR_ARG1 & 15;
        highp vec4 _1271;
        if (_1274 == 0)
        {
            _1271 = vDiffuse;
        }
        else
        {
            if (_1274 == 2)
            {
                _1271 = t0;
            }
            else
            {
                if (_1274 == 3)
                {
                    _1271 = r_3;
                }
                else
                {
                    _1271 = current;
                }
            }
        }
        int _1291 = S0_COLOR_ARG2 & 15;
        highp vec4 _1288;
        if (_1291 == 0)
        {
            _1288 = vDiffuse;
        }
        else
        {
            if (_1291 == 2)
            {
                _1288 = t0;
            }
            else
            {
                if (_1291 == 3)
                {
                    _1288 = r_3;
                }
                else
                {
                    _1288 = current;
                }
            }
        }
        highp vec4 _1305;
        if (S0_COLOR_OP == 2)
        {
            _1305 = _1271;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1305 = _1288;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1305 = _1271 * _1288;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1305 = (_1271 * _1288) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1305 = _1271 + _1288;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1305 = mix(_1288, _1271, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1305 = mix(_1288, _1271, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1305 = mix(_1288, _1271, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1305 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1357 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1354;
        if (_1357 == 0)
        {
            _1354 = vDiffuse;
        }
        else
        {
            if (_1357 == 2)
            {
                _1354 = t0;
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
        int _1374 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1371;
        if (_1374 == 0)
        {
            _1371 = vDiffuse;
        }
        else
        {
            if (_1374 == 2)
            {
                _1371 = t0;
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
        if (S0_ALPHA_OP == 2)
        {
            _1388 = _1354;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1388 = _1371;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1388 = _1354 * _1371;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1388 = (_1354 * _1371) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1388 = _1354 + _1371;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1388 = mix(_1371, _1354, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1388 = mix(_1371, _1354, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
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
        current = vec4(_1305.xyz, _1388.w);
    }
    if (_226)
    {
        int _1451 = S1_COLOR_ARG1 & 15;
        highp vec4 _1448;
        if (_1451 == 0)
        {
            _1448 = vDiffuse;
        }
        else
        {
            if (_1451 == 2)
            {
                _1448 = t1;
            }
            else
            {
                if (_1451 == 3)
                {
                    _1448 = r_3;
                }
                else
                {
                    _1448 = current;
                }
            }
        }
        int _1468 = S1_COLOR_ARG2 & 15;
        highp vec4 _1465;
        if (_1468 == 0)
        {
            _1465 = vDiffuse;
        }
        else
        {
            if (_1468 == 2)
            {
                _1465 = t1;
            }
            else
            {
                if (_1468 == 3)
                {
                    _1465 = r_3;
                }
                else
                {
                    _1465 = current;
                }
            }
        }
        highp vec4 _1482;
        if (S1_COLOR_OP == 2)
        {
            _1482 = _1448;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1482 = _1465;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1482 = _1448 * _1465;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1482 = (_1448 * _1465) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1482 = _1448 + _1465;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1482 = mix(_1465, _1448, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1482 = mix(_1465, _1448, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1482 = mix(_1465, _1448, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1482 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1534 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1531;
        if (_1534 == 0)
        {
            _1531 = vDiffuse;
        }
        else
        {
            if (_1534 == 2)
            {
                _1531 = t1;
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
        int _1551 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1548;
        if (_1551 == 0)
        {
            _1548 = vDiffuse;
        }
        else
        {
            if (_1551 == 2)
            {
                _1548 = t1;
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
        if (S1_ALPHA_OP == 2)
        {
            _1565 = _1531;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1565 = _1548;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1565 = _1531 * _1548;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1565 = (_1531 * _1548) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1565 = _1531 + _1548;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1565 = mix(_1548, _1531, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1565 = mix(_1548, _1531, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
        current = vec4(_1482.xyz, _1565.w);
    }
    if (_359)
    {
        int _1628 = S2_COLOR_ARG1 & 15;
        highp vec4 _1625;
        if (_1628 == 0)
        {
            _1625 = vDiffuse;
        }
        else
        {
            if (_1628 == 2)
            {
                _1625 = t2;
            }
            else
            {
                if (_1628 == 3)
                {
                    _1625 = r_3;
                }
                else
                {
                    _1625 = current;
                }
            }
        }
        int _1645 = S2_COLOR_ARG2 & 15;
        highp vec4 _1642;
        if (_1645 == 0)
        {
            _1642 = vDiffuse;
        }
        else
        {
            if (_1645 == 2)
            {
                _1642 = t2;
            }
            else
            {
                if (_1645 == 3)
                {
                    _1642 = r_3;
                }
                else
                {
                    _1642 = current;
                }
            }
        }
        highp vec4 _1659;
        if (S2_COLOR_OP == 2)
        {
            _1659 = _1625;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1659 = _1642;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1659 = _1625 * _1642;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1659 = (_1625 * _1642) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1659 = _1625 + _1642;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1659 = mix(_1642, _1625, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1659 = mix(_1642, _1625, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1659 = mix(_1642, _1625, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1659 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1711 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1708;
        if (_1711 == 0)
        {
            _1708 = vDiffuse;
        }
        else
        {
            if (_1711 == 2)
            {
                _1708 = t2;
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
        int _1728 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1725;
        if (_1728 == 0)
        {
            _1725 = vDiffuse;
        }
        else
        {
            if (_1728 == 2)
            {
                _1725 = t2;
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
        if (S2_ALPHA_OP == 2)
        {
            _1742 = _1708;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1742 = _1725;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1742 = _1708 * _1725;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1742 = (_1708 * _1725) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1742 = _1708 + _1725;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1742 = mix(_1725, _1708, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1742 = mix(_1725, _1708, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
        current = vec4(_1659.xyz, _1742.w);
    }
    if (_410)
    {
        int _1805 = S3_COLOR_ARG1 & 15;
        highp vec4 _1802;
        if (_1805 == 0)
        {
            _1802 = vDiffuse;
        }
        else
        {
            if (_1805 == 2)
            {
                _1802 = t3;
            }
            else
            {
                if (_1805 == 3)
                {
                    _1802 = r_3;
                }
                else
                {
                    _1802 = current;
                }
            }
        }
        int _1822 = S3_COLOR_ARG2 & 15;
        highp vec4 _1819;
        if (_1822 == 0)
        {
            _1819 = vDiffuse;
        }
        else
        {
            if (_1822 == 2)
            {
                _1819 = t3;
            }
            else
            {
                if (_1822 == 3)
                {
                    _1819 = r_3;
                }
                else
                {
                    _1819 = current;
                }
            }
        }
        highp vec4 _1836;
        if (S3_COLOR_OP == 2)
        {
            _1836 = _1802;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1836 = _1819;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1836 = _1802 * _1819;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1836 = (_1802 * _1819) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1836 = _1802 + _1819;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1836 = mix(_1819, _1802, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1836 = mix(_1819, _1802, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1836 = mix(_1819, _1802, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1836 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1888 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1885;
        if (_1888 == 0)
        {
            _1885 = vDiffuse;
        }
        else
        {
            if (_1888 == 2)
            {
                _1885 = t3;
            }
            else
            {
                if (_1888 == 3)
                {
                    _1885 = r_3;
                }
                else
                {
                    _1885 = current;
                }
            }
        }
        int _1905 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1902;
        if (_1905 == 0)
        {
            _1902 = vDiffuse;
        }
        else
        {
            if (_1905 == 2)
            {
                _1902 = t3;
            }
            else
            {
                if (_1905 == 3)
                {
                    _1902 = r_3;
                }
                else
                {
                    _1902 = current;
                }
            }
        }
        highp vec4 _1919;
        if (S3_ALPHA_OP == 2)
        {
            _1919 = _1885;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1919 = _1902;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1919 = _1885 * _1902;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1919 = (_1885 * _1902) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1919 = _1885 + _1902;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1919 = mix(_1902, _1885, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1919 = mix(_1902, _1885, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1919 = mix(_1902, _1885, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1919 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1836.xyz, _1919.w);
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
        highp vec4 _734 = current;
        highp vec3 _1974 = clamp(_734.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2160 = _734;
        _2160.x = _1974.x;
        _2160.y = _1974.y;
        _2160.z = _1974.z;
        current = _2160;
    }
    else
    {
        highp vec4 _713 = current;
        highp vec3 _1971 = clamp(_713.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2154 = _713;
        _2154.x = _1971.x;
        _2154.y = _1971.y;
        _2154.z = _1971.z;
        current = _2154;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _767 = current;
        highp vec3 _771 = mix(r_4, _767.xyz, vec3(vFog));
        highp vec4 _2166 = _767;
        _2166.x = _771.x;
        _2166.y = _771.y;
        _2166.z = _771.z;
        current = _2166;
    }
    if (_143)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2071 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2075 = _2071.xyz / vec3(_2071.w);
                highp float _1975 = 0.0;
                int _1976 = 0;
                highp float _1977;
                for (;;)
                {
                    if (!(_1976 < 3))
                    {
                        break;
                    }
                    int _1992 = 2 * _1976;
                    int _1998 = (2 * _1976) + 1;
                    if (SceneEnvironment_1.gDials.data[_1992].w > 0.0)
                    {
                        highp vec3 _2007 = _2075 - SceneEnvironment_1.gDials.data[_1992].xyz;
                        highp float _2009 = dot(_2007, SceneEnvironment_1.gDials.data[_1998].xyz);
                        _1977 = max(_1975, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1992].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1992].w, length(_2007 - (SceneEnvironment_1.gDials.data[_1998].xyz * _2009)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1998].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1998].w, abs(_2009))));
                    }
                    else
                    {
                        _1977 = _1975;
                    }
                    _1975 = _1977;
                    _1976++;
                    continue;
                }
                highp vec3 _2043 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1975 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2171 = current;
                _2171.x = _2043.x;
                _2171.y = _2043.y;
                _2171.z = _2043.z;
                current = _2171;
            }
        }
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

