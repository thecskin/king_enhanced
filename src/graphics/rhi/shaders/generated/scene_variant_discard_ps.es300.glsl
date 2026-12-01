#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=1), не править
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
    bool _139 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_139)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _986;
            if (S0_UV == 1)
            {
                _986 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _986 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _986 = vUv3;
                    }
                    else
                    {
                        _986 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _986);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _986);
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
    bool _222 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_222)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _1006;
            if (S1_UV == 1)
            {
                _1006 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1006 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1006 = vUv3;
                    }
                    else
                    {
                        _1006 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1026;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1045 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1048 = cos(_1045) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1050 = sin(_1045) * SceneMaterial_1.gStageBump.data[0].x;
                        _1026 = vec4(_1048, _1050, -_1050, _1048);
                    }
                    else
                    {
                        _1026 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1062 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1064 = _1062.x;
                    highp float _1067 = _1062.y;
                    uv = _1006 + vec2((_1026.x * _1064) + (_1026.z * _1067), (_1026.y * _1064) + (_1026.w * _1067));
                }
                else
                {
                    uv = _1006;
                }
            }
            else
            {
                uv = _1006;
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
    bool _355 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_355)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1076;
            if (S2_UV == 1)
            {
                _1076 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1076 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1076 = vUv3;
                    }
                    else
                    {
                        _1076 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1096;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1115 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1118 = cos(_1115) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1120 = sin(_1115) * SceneMaterial_1.gStageBump.data[1].x;
                        _1096 = vec4(_1118, _1120, -_1120, _1118);
                    }
                    else
                    {
                        _1096 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1132 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1134 = _1132.x;
                    highp float _1137 = _1132.y;
                    uv = _1076 + vec2((_1096.x * _1134) + (_1096.z * _1137), (_1096.y * _1134) + (_1096.w * _1137));
                }
                else
                {
                    uv = _1076;
                }
            }
            else
            {
                uv = _1076;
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
    bool _406 = STAGES > 3;
    vec4 t3;
    if (_406)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1146;
            if (S3_UV == 1)
            {
                _1146 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1146 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1146 = vUv3;
                    }
                    else
                    {
                        _1146 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1166;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1185 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1188 = cos(_1185) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1190 = sin(_1185) * SceneMaterial_1.gStageBump.data[2].x;
                        _1166 = vec4(_1188, _1190, -_1190, _1188);
                    }
                    else
                    {
                        _1166 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1202 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1204 = _1202.x;
                    highp float _1207 = _1202.y;
                    uv = _1146 + vec2((_1166.x * _1204) + (_1166.z * _1207), (_1166.y * _1204) + (_1166.w * _1207));
                }
                else
                {
                    uv = _1146;
                }
            }
            else
            {
                uv = _1146;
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
    if (_139)
    {
        if (S0_TEX == 2)
        {
            if (t0.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_222)
    {
        if (S1_TEX == 2)
        {
            if (t1.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_355)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_406)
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
    if (_139)
    {
        int _1230 = S0_COLOR_ARG1 & 15;
        highp vec4 _1227;
        if (_1230 == 0)
        {
            _1227 = vDiffuse;
        }
        else
        {
            if (_1230 == 2)
            {
                _1227 = t0;
            }
            else
            {
                if (_1230 == 3)
                {
                    _1227 = r_3;
                }
                else
                {
                    _1227 = current;
                }
            }
        }
        int _1247 = S0_COLOR_ARG2 & 15;
        highp vec4 _1244;
        if (_1247 == 0)
        {
            _1244 = vDiffuse;
        }
        else
        {
            if (_1247 == 2)
            {
                _1244 = t0;
            }
            else
            {
                if (_1247 == 3)
                {
                    _1244 = r_3;
                }
                else
                {
                    _1244 = current;
                }
            }
        }
        highp vec4 _1261;
        if (S0_COLOR_OP == 2)
        {
            _1261 = _1227;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1261 = _1244;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1261 = _1227 * _1244;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1261 = (_1227 * _1244) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1261 = _1227 + _1244;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1261 = mix(_1244, _1227, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1261 = mix(_1244, _1227, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1261 = mix(_1244, _1227, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1261 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1313 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1310;
        if (_1313 == 0)
        {
            _1310 = vDiffuse;
        }
        else
        {
            if (_1313 == 2)
            {
                _1310 = t0;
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
        int _1330 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1327;
        if (_1330 == 0)
        {
            _1327 = vDiffuse;
        }
        else
        {
            if (_1330 == 2)
            {
                _1327 = t0;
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
        if (S0_ALPHA_OP == 2)
        {
            _1344 = _1310;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1344 = _1327;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1344 = _1310 * _1327;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1344 = (_1310 * _1327) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1344 = _1310 + _1327;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1344 = mix(_1327, _1310, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1344 = mix(_1327, _1310, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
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
        current = vec4(_1261.xyz, _1344.w);
    }
    if (_222)
    {
        int _1407 = S1_COLOR_ARG1 & 15;
        highp vec4 _1404;
        if (_1407 == 0)
        {
            _1404 = vDiffuse;
        }
        else
        {
            if (_1407 == 2)
            {
                _1404 = t1;
            }
            else
            {
                if (_1407 == 3)
                {
                    _1404 = r_3;
                }
                else
                {
                    _1404 = current;
                }
            }
        }
        int _1424 = S1_COLOR_ARG2 & 15;
        highp vec4 _1421;
        if (_1424 == 0)
        {
            _1421 = vDiffuse;
        }
        else
        {
            if (_1424 == 2)
            {
                _1421 = t1;
            }
            else
            {
                if (_1424 == 3)
                {
                    _1421 = r_3;
                }
                else
                {
                    _1421 = current;
                }
            }
        }
        highp vec4 _1438;
        if (S1_COLOR_OP == 2)
        {
            _1438 = _1404;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1438 = _1421;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1438 = _1404 * _1421;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1438 = (_1404 * _1421) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1438 = _1404 + _1421;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1438 = mix(_1421, _1404, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1438 = mix(_1421, _1404, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1438 = mix(_1421, _1404, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1438 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1490 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1487;
        if (_1490 == 0)
        {
            _1487 = vDiffuse;
        }
        else
        {
            if (_1490 == 2)
            {
                _1487 = t1;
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
        int _1507 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1504;
        if (_1507 == 0)
        {
            _1504 = vDiffuse;
        }
        else
        {
            if (_1507 == 2)
            {
                _1504 = t1;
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
        if (S1_ALPHA_OP == 2)
        {
            _1521 = _1487;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1521 = _1504;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1521 = _1487 * _1504;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1521 = (_1487 * _1504) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1521 = _1487 + _1504;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1521 = mix(_1504, _1487, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1521 = mix(_1504, _1487, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
        current = vec4(_1438.xyz, _1521.w);
    }
    if (_355)
    {
        int _1584 = S2_COLOR_ARG1 & 15;
        highp vec4 _1581;
        if (_1584 == 0)
        {
            _1581 = vDiffuse;
        }
        else
        {
            if (_1584 == 2)
            {
                _1581 = t2;
            }
            else
            {
                if (_1584 == 3)
                {
                    _1581 = r_3;
                }
                else
                {
                    _1581 = current;
                }
            }
        }
        int _1601 = S2_COLOR_ARG2 & 15;
        highp vec4 _1598;
        if (_1601 == 0)
        {
            _1598 = vDiffuse;
        }
        else
        {
            if (_1601 == 2)
            {
                _1598 = t2;
            }
            else
            {
                if (_1601 == 3)
                {
                    _1598 = r_3;
                }
                else
                {
                    _1598 = current;
                }
            }
        }
        highp vec4 _1615;
        if (S2_COLOR_OP == 2)
        {
            _1615 = _1581;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1615 = _1598;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1615 = _1581 * _1598;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1615 = (_1581 * _1598) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1615 = _1581 + _1598;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1615 = mix(_1598, _1581, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1615 = mix(_1598, _1581, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1615 = mix(_1598, _1581, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1615 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1667 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1664;
        if (_1667 == 0)
        {
            _1664 = vDiffuse;
        }
        else
        {
            if (_1667 == 2)
            {
                _1664 = t2;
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
        int _1684 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1681;
        if (_1684 == 0)
        {
            _1681 = vDiffuse;
        }
        else
        {
            if (_1684 == 2)
            {
                _1681 = t2;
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
        if (S2_ALPHA_OP == 2)
        {
            _1698 = _1664;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1698 = _1681;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1698 = _1664 * _1681;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1698 = (_1664 * _1681) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1698 = _1664 + _1681;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1698 = mix(_1681, _1664, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1698 = mix(_1681, _1664, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
        current = vec4(_1615.xyz, _1698.w);
    }
    if (_406)
    {
        int _1761 = S3_COLOR_ARG1 & 15;
        highp vec4 _1758;
        if (_1761 == 0)
        {
            _1758 = vDiffuse;
        }
        else
        {
            if (_1761 == 2)
            {
                _1758 = t3;
            }
            else
            {
                if (_1761 == 3)
                {
                    _1758 = r_3;
                }
                else
                {
                    _1758 = current;
                }
            }
        }
        int _1778 = S3_COLOR_ARG2 & 15;
        highp vec4 _1775;
        if (_1778 == 0)
        {
            _1775 = vDiffuse;
        }
        else
        {
            if (_1778 == 2)
            {
                _1775 = t3;
            }
            else
            {
                if (_1778 == 3)
                {
                    _1775 = r_3;
                }
                else
                {
                    _1775 = current;
                }
            }
        }
        highp vec4 _1792;
        if (S3_COLOR_OP == 2)
        {
            _1792 = _1758;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1792 = _1775;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1792 = _1758 * _1775;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1792 = (_1758 * _1775) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1792 = _1758 + _1775;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1792 = mix(_1775, _1758, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1792 = mix(_1775, _1758, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1792 = mix(_1775, _1758, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1792 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1844 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1841;
        if (_1844 == 0)
        {
            _1841 = vDiffuse;
        }
        else
        {
            if (_1844 == 2)
            {
                _1841 = t3;
            }
            else
            {
                if (_1844 == 3)
                {
                    _1841 = r_3;
                }
                else
                {
                    _1841 = current;
                }
            }
        }
        int _1861 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1858;
        if (_1861 == 0)
        {
            _1858 = vDiffuse;
        }
        else
        {
            if (_1861 == 2)
            {
                _1858 = t3;
            }
            else
            {
                if (_1861 == 3)
                {
                    _1858 = r_3;
                }
                else
                {
                    _1858 = current;
                }
            }
        }
        highp vec4 _1875;
        if (S3_ALPHA_OP == 2)
        {
            _1875 = _1841;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1875 = _1858;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1875 = _1841 * _1858;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1875 = (_1841 * _1858) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1875 = _1841 + _1858;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1875 = mix(_1858, _1841, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1875 = mix(_1858, _1841, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1875 = mix(_1858, _1841, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1875 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1792.xyz, _1875.w);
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
        highp vec4 _730 = current;
        highp vec3 _1930 = clamp(_730.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2085 = _730;
        _2085.x = _1930.x;
        _2085.y = _1930.y;
        _2085.z = _1930.z;
        current = _2085;
    }
    else
    {
        highp vec4 _709 = current;
        highp vec3 _1927 = clamp(_709.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2079 = _709;
        _2079.x = _1927.x;
        _2079.y = _1927.y;
        _2079.z = _1927.z;
        current = _2079;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _763 = current;
        highp vec3 _767 = mix(r_4, _763.xyz, vec3(vFog));
        highp vec4 _2091 = _763;
        _2091.x = _767.x;
        _2091.y = _767.y;
        _2091.z = _767.z;
        current = _2091;
    }
    if (_139)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2035 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2039 = _2035.xyz / vec3(_2035.w);
                highp vec3 _2071 = dFdx(_2039);
                highp vec3 _2074 = dFdy(_2039);
                highp vec3 _1941 = normalize(cross(_2071, _2074));
                highp float _1931 = 0.0;
                int _1932 = 0;
                highp float _1933;
                for (;;)
                {
                    if (!(_1932 < 3))
                    {
                        break;
                    }
                    int _1952 = 2 * _1932;
                    int _1958 = (2 * _1932) + 1;
                    if (SceneEnvironment_1.gDials.data[_1952].w > 0.0)
                    {
                        highp vec3 _1967 = _2039 - SceneEnvironment_1.gDials.data[_1952].xyz;
                        highp float _1969 = dot(_1967, SceneEnvironment_1.gDials.data[_1958].xyz);
                        _1933 = max(_1931, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_1941, SceneEnvironment_1.gDials.data[_1958].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1952].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1952].w, length(_1967 - (SceneEnvironment_1.gDials.data[_1958].xyz * _1969))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1958].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1958].w, abs(_1969))));
                    }
                    else
                    {
                        _1933 = _1931;
                    }
                    _1931 = _1933;
                    _1932++;
                    continue;
                }
                highp vec3 _2007 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1931 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2096 = current;
                _2096.x = _2007.x;
                _2096.y = _2007.y;
                _2096.z = _2007.z;
                current = _2096;
            }
        }
    }
    rhi_FragColor = current;
}

