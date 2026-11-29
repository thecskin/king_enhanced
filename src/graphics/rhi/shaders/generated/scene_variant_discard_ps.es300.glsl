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
            highp vec2 _966;
            if (S0_UV == 1)
            {
                _966 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _966 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _966 = vUv3;
                    }
                    else
                    {
                        _966 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _966);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _966);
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
            highp vec2 _986;
            if (S1_UV == 1)
            {
                _986 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _986 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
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
                if (S0_TEX != 0)
                {
                    highp vec4 _1006;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1025 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1028 = cos(_1025) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1030 = sin(_1025) * SceneMaterial_1.gStageBump.data[0].x;
                        _1006 = vec4(_1028, _1030, -_1030, _1028);
                    }
                    else
                    {
                        _1006 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1042 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1044 = _1042.x;
                    highp float _1047 = _1042.y;
                    uv = _986 + vec2((_1006.x * _1044) + (_1006.z * _1047), (_1006.y * _1044) + (_1006.w * _1047));
                }
                else
                {
                    uv = _986;
                }
            }
            else
            {
                uv = _986;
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
            highp vec2 _1056;
            if (S2_UV == 1)
            {
                _1056 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1056 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1056 = vUv3;
                    }
                    else
                    {
                        _1056 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1076;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1095 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1098 = cos(_1095) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1100 = sin(_1095) * SceneMaterial_1.gStageBump.data[1].x;
                        _1076 = vec4(_1098, _1100, -_1100, _1098);
                    }
                    else
                    {
                        _1076 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1112 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1114 = _1112.x;
                    highp float _1117 = _1112.y;
                    uv = _1056 + vec2((_1076.x * _1114) + (_1076.z * _1117), (_1076.y * _1114) + (_1076.w * _1117));
                }
                else
                {
                    uv = _1056;
                }
            }
            else
            {
                uv = _1056;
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
            highp vec2 _1126;
            if (S3_UV == 1)
            {
                _1126 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1126 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1126 = vUv3;
                    }
                    else
                    {
                        _1126 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1146;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1165 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1168 = cos(_1165) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1170 = sin(_1165) * SceneMaterial_1.gStageBump.data[2].x;
                        _1146 = vec4(_1168, _1170, -_1170, _1168);
                    }
                    else
                    {
                        _1146 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1182 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1184 = _1182.x;
                    highp float _1187 = _1182.y;
                    uv = _1126 + vec2((_1146.x * _1184) + (_1146.z * _1187), (_1146.y * _1184) + (_1146.w * _1187));
                }
                else
                {
                    uv = _1126;
                }
            }
            else
            {
                uv = _1126;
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
        int _1210 = S0_COLOR_ARG1 & 15;
        highp vec4 _1207;
        if (_1210 == 0)
        {
            _1207 = vDiffuse;
        }
        else
        {
            if (_1210 == 2)
            {
                _1207 = t0;
            }
            else
            {
                if (_1210 == 3)
                {
                    _1207 = r_3;
                }
                else
                {
                    _1207 = current;
                }
            }
        }
        int _1227 = S0_COLOR_ARG2 & 15;
        highp vec4 _1224;
        if (_1227 == 0)
        {
            _1224 = vDiffuse;
        }
        else
        {
            if (_1227 == 2)
            {
                _1224 = t0;
            }
            else
            {
                if (_1227 == 3)
                {
                    _1224 = r_3;
                }
                else
                {
                    _1224 = current;
                }
            }
        }
        highp vec4 _1241;
        if (S0_COLOR_OP == 2)
        {
            _1241 = _1207;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1241 = _1224;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1241 = _1207 * _1224;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1241 = (_1207 * _1224) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1241 = _1207 + _1224;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1241 = mix(_1224, _1207, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1241 = mix(_1224, _1207, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1241 = mix(_1224, _1207, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1241 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1293 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1290;
        if (_1293 == 0)
        {
            _1290 = vDiffuse;
        }
        else
        {
            if (_1293 == 2)
            {
                _1290 = t0;
            }
            else
            {
                if (_1293 == 3)
                {
                    _1290 = r_3;
                }
                else
                {
                    _1290 = current;
                }
            }
        }
        int _1310 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1307;
        if (_1310 == 0)
        {
            _1307 = vDiffuse;
        }
        else
        {
            if (_1310 == 2)
            {
                _1307 = t0;
            }
            else
            {
                if (_1310 == 3)
                {
                    _1307 = r_3;
                }
                else
                {
                    _1307 = current;
                }
            }
        }
        highp vec4 _1324;
        if (S0_ALPHA_OP == 2)
        {
            _1324 = _1290;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1324 = _1307;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1324 = _1290 * _1307;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1324 = (_1290 * _1307) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1324 = _1290 + _1307;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1324 = mix(_1307, _1290, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1324 = mix(_1307, _1290, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1324 = mix(_1307, _1290, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1324 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1241.xyz, _1324.w);
    }
    if (_222)
    {
        int _1387 = S1_COLOR_ARG1 & 15;
        highp vec4 _1384;
        if (_1387 == 0)
        {
            _1384 = vDiffuse;
        }
        else
        {
            if (_1387 == 2)
            {
                _1384 = t1;
            }
            else
            {
                if (_1387 == 3)
                {
                    _1384 = r_3;
                }
                else
                {
                    _1384 = current;
                }
            }
        }
        int _1404 = S1_COLOR_ARG2 & 15;
        highp vec4 _1401;
        if (_1404 == 0)
        {
            _1401 = vDiffuse;
        }
        else
        {
            if (_1404 == 2)
            {
                _1401 = t1;
            }
            else
            {
                if (_1404 == 3)
                {
                    _1401 = r_3;
                }
                else
                {
                    _1401 = current;
                }
            }
        }
        highp vec4 _1418;
        if (S1_COLOR_OP == 2)
        {
            _1418 = _1384;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1418 = _1401;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1418 = _1384 * _1401;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1418 = (_1384 * _1401) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1418 = _1384 + _1401;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1418 = mix(_1401, _1384, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1418 = mix(_1401, _1384, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1418 = mix(_1401, _1384, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1418 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1470 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1467;
        if (_1470 == 0)
        {
            _1467 = vDiffuse;
        }
        else
        {
            if (_1470 == 2)
            {
                _1467 = t1;
            }
            else
            {
                if (_1470 == 3)
                {
                    _1467 = r_3;
                }
                else
                {
                    _1467 = current;
                }
            }
        }
        int _1487 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1484;
        if (_1487 == 0)
        {
            _1484 = vDiffuse;
        }
        else
        {
            if (_1487 == 2)
            {
                _1484 = t1;
            }
            else
            {
                if (_1487 == 3)
                {
                    _1484 = r_3;
                }
                else
                {
                    _1484 = current;
                }
            }
        }
        highp vec4 _1501;
        if (S1_ALPHA_OP == 2)
        {
            _1501 = _1467;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1501 = _1484;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1501 = _1467 * _1484;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1501 = (_1467 * _1484) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1501 = _1467 + _1484;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1501 = mix(_1484, _1467, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1501 = mix(_1484, _1467, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1501 = mix(_1484, _1467, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1501 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1418.xyz, _1501.w);
    }
    if (_355)
    {
        int _1564 = S2_COLOR_ARG1 & 15;
        highp vec4 _1561;
        if (_1564 == 0)
        {
            _1561 = vDiffuse;
        }
        else
        {
            if (_1564 == 2)
            {
                _1561 = t2;
            }
            else
            {
                if (_1564 == 3)
                {
                    _1561 = r_3;
                }
                else
                {
                    _1561 = current;
                }
            }
        }
        int _1581 = S2_COLOR_ARG2 & 15;
        highp vec4 _1578;
        if (_1581 == 0)
        {
            _1578 = vDiffuse;
        }
        else
        {
            if (_1581 == 2)
            {
                _1578 = t2;
            }
            else
            {
                if (_1581 == 3)
                {
                    _1578 = r_3;
                }
                else
                {
                    _1578 = current;
                }
            }
        }
        highp vec4 _1595;
        if (S2_COLOR_OP == 2)
        {
            _1595 = _1561;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1595 = _1578;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1595 = _1561 * _1578;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1595 = (_1561 * _1578) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1595 = _1561 + _1578;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1595 = mix(_1578, _1561, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1595 = mix(_1578, _1561, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1595 = mix(_1578, _1561, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1595 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1647 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1644;
        if (_1647 == 0)
        {
            _1644 = vDiffuse;
        }
        else
        {
            if (_1647 == 2)
            {
                _1644 = t2;
            }
            else
            {
                if (_1647 == 3)
                {
                    _1644 = r_3;
                }
                else
                {
                    _1644 = current;
                }
            }
        }
        int _1664 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1661;
        if (_1664 == 0)
        {
            _1661 = vDiffuse;
        }
        else
        {
            if (_1664 == 2)
            {
                _1661 = t2;
            }
            else
            {
                if (_1664 == 3)
                {
                    _1661 = r_3;
                }
                else
                {
                    _1661 = current;
                }
            }
        }
        highp vec4 _1678;
        if (S2_ALPHA_OP == 2)
        {
            _1678 = _1644;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1678 = _1661;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1678 = _1644 * _1661;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1678 = (_1644 * _1661) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1678 = _1644 + _1661;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1678 = mix(_1661, _1644, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1678 = mix(_1661, _1644, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1678 = mix(_1661, _1644, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1678 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1595.xyz, _1678.w);
    }
    if (_406)
    {
        int _1741 = S3_COLOR_ARG1 & 15;
        highp vec4 _1738;
        if (_1741 == 0)
        {
            _1738 = vDiffuse;
        }
        else
        {
            if (_1741 == 2)
            {
                _1738 = t3;
            }
            else
            {
                if (_1741 == 3)
                {
                    _1738 = r_3;
                }
                else
                {
                    _1738 = current;
                }
            }
        }
        int _1758 = S3_COLOR_ARG2 & 15;
        highp vec4 _1755;
        if (_1758 == 0)
        {
            _1755 = vDiffuse;
        }
        else
        {
            if (_1758 == 2)
            {
                _1755 = t3;
            }
            else
            {
                if (_1758 == 3)
                {
                    _1755 = r_3;
                }
                else
                {
                    _1755 = current;
                }
            }
        }
        highp vec4 _1772;
        if (S3_COLOR_OP == 2)
        {
            _1772 = _1738;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1772 = _1755;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1772 = _1738 * _1755;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1772 = (_1738 * _1755) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1772 = _1738 + _1755;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1772 = mix(_1755, _1738, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1772 = mix(_1755, _1738, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1772 = mix(_1755, _1738, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1772 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1824 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1821;
        if (_1824 == 0)
        {
            _1821 = vDiffuse;
        }
        else
        {
            if (_1824 == 2)
            {
                _1821 = t3;
            }
            else
            {
                if (_1824 == 3)
                {
                    _1821 = r_3;
                }
                else
                {
                    _1821 = current;
                }
            }
        }
        int _1841 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1838;
        if (_1841 == 0)
        {
            _1838 = vDiffuse;
        }
        else
        {
            if (_1841 == 2)
            {
                _1838 = t3;
            }
            else
            {
                if (_1841 == 3)
                {
                    _1838 = r_3;
                }
                else
                {
                    _1838 = current;
                }
            }
        }
        highp vec4 _1855;
        if (S3_ALPHA_OP == 2)
        {
            _1855 = _1821;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1855 = _1838;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1855 = _1821 * _1838;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1855 = (_1821 * _1838) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1855 = _1821 + _1838;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1855 = mix(_1838, _1821, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1855 = mix(_1838, _1821, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1855 = mix(_1838, _1821, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1855 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1772.xyz, _1855.w);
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
        highp vec3 _1910 = clamp(_730.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2051 = _730;
        _2051.x = _1910.x;
        _2051.y = _1910.y;
        _2051.z = _1910.z;
        current = _2051;
    }
    else
    {
        highp vec4 _709 = current;
        highp vec3 _1907 = clamp(_709.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2045 = _709;
        _2045.x = _1907.x;
        _2045.y = _1907.y;
        _2045.z = _1907.z;
        current = _2045;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _763 = current;
        highp vec3 _767 = mix(r_4, _763.xyz, vec3(vFog));
        highp vec4 _2057 = _763;
        _2057.x = _767.x;
        _2057.y = _767.y;
        _2057.z = _767.z;
        current = _2057;
    }
    if (_139)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2007 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2011 = _2007.xyz / vec3(_2007.w);
                highp float _1911 = 0.0;
                int _1912 = 0;
                highp float _1913;
                for (;;)
                {
                    if (!(_1912 < 3))
                    {
                        break;
                    }
                    int _1928 = 2 * _1912;
                    int _1934 = (2 * _1912) + 1;
                    if (SceneEnvironment_1.gDials.data[_1928].w > 0.0)
                    {
                        highp vec3 _1943 = _2011 - SceneEnvironment_1.gDials.data[_1928].xyz;
                        highp float _1945 = dot(_1943, SceneEnvironment_1.gDials.data[_1934].xyz);
                        _1913 = max(_1911, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1928].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1928].w, length(_1943 - (SceneEnvironment_1.gDials.data[_1934].xyz * _1945)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1934].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1934].w, abs(_1945))));
                    }
                    else
                    {
                        _1913 = _1911;
                    }
                    _1911 = _1913;
                    _1912++;
                    continue;
                }
                highp vec3 _1979 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1911 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2062 = current;
                _2062.x = _1979.x;
                _2062.y = _1979.y;
                _2062.z = _1979.z;
                current = _2062;
            }
        }
    }
    rhi_FragColor = current;
}

