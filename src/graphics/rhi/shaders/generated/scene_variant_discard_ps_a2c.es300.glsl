#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_A2C=1 SCENE_DISCARD=1), не править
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
    bool _133 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_133)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _1045;
            if (S0_UV == 1)
            {
                _1045 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1045 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1045 = vUv3;
                    }
                    else
                    {
                        _1045 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _1045);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _1045);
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
    bool _216 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_216)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _1065;
            if (S1_UV == 1)
            {
                _1065 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1065 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1065 = vUv3;
                    }
                    else
                    {
                        _1065 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1085;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1104 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1107 = cos(_1104) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1109 = sin(_1104) * SceneMaterial_1.gStageBump.data[0].x;
                        _1085 = vec4(_1107, _1109, -_1109, _1107);
                    }
                    else
                    {
                        _1085 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1121 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1123 = _1121.x;
                    highp float _1126 = _1121.y;
                    uv = _1065 + vec2((_1085.x * _1123) + (_1085.z * _1126), (_1085.y * _1123) + (_1085.w * _1126));
                }
                else
                {
                    uv = _1065;
                }
            }
            else
            {
                uv = _1065;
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
    bool _349 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_349)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1135;
            if (S2_UV == 1)
            {
                _1135 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1135 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1135 = vUv3;
                    }
                    else
                    {
                        _1135 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1155;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1174 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1177 = cos(_1174) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1179 = sin(_1174) * SceneMaterial_1.gStageBump.data[1].x;
                        _1155 = vec4(_1177, _1179, -_1179, _1177);
                    }
                    else
                    {
                        _1155 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1191 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1193 = _1191.x;
                    highp float _1196 = _1191.y;
                    uv = _1135 + vec2((_1155.x * _1193) + (_1155.z * _1196), (_1155.y * _1193) + (_1155.w * _1196));
                }
                else
                {
                    uv = _1135;
                }
            }
            else
            {
                uv = _1135;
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
    bool _400 = STAGES > 3;
    vec4 t3;
    if (_400)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1205;
            if (S3_UV == 1)
            {
                _1205 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1205 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1205 = vUv3;
                    }
                    else
                    {
                        _1205 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1225;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1244 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1247 = cos(_1244) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1249 = sin(_1244) * SceneMaterial_1.gStageBump.data[2].x;
                        _1225 = vec4(_1247, _1249, -_1249, _1247);
                    }
                    else
                    {
                        _1225 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1261 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1263 = _1261.x;
                    highp float _1266 = _1261.y;
                    uv = _1205 + vec2((_1225.x * _1263) + (_1225.z * _1266), (_1225.y * _1263) + (_1225.w * _1266));
                }
                else
                {
                    uv = _1205;
                }
            }
            else
            {
                uv = _1205;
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
    vec4 _1277 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_133)
    {
        if (S0_TEX == 2)
        {
            float _457 = _1277.x;
            highp float _1279;
            do
            {
                if (_457 < 0.0009765625)
                {
                    highp float _1280;
                    if (t0.w >= 0.5)
                    {
                        _1280 = 1.0;
                    }
                    else
                    {
                        _1280 = 0.0;
                    }
                    _1279 = _1280;
                    break;
                }
                _1279 = clamp(((t0.w - 0.5) / _457) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1279);
        }
        else
        {
            coverage = 1.0;
        }
    }
    else
    {
        coverage = 1.0;
    }
    if (_216)
    {
        if (S1_TEX == 2)
        {
            float _497 = _1277.y;
            highp float _1298;
            do
            {
                if (_497 < 0.0009765625)
                {
                    highp float _1299;
                    if (t1.w >= 0.5)
                    {
                        _1299 = 1.0;
                    }
                    else
                    {
                        _1299 = 0.0;
                    }
                    _1298 = _1299;
                    break;
                }
                _1298 = clamp(((t1.w - 0.5) / _497) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1298);
        }
    }
    if (_349)
    {
        if (S2_TEX == 2)
        {
            float _508 = _1277.z;
            highp float _1317;
            do
            {
                if (_508 < 0.0009765625)
                {
                    highp float _1318;
                    if (t2.w >= 0.5)
                    {
                        _1318 = 1.0;
                    }
                    else
                    {
                        _1318 = 0.0;
                    }
                    _1317 = _1318;
                    break;
                }
                _1317 = clamp(((t2.w - 0.5) / _508) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1317);
        }
    }
    if (_400)
    {
        if (S3_TEX == 2)
        {
            float _519 = _1277.w;
            highp float _1336;
            do
            {
                if (_519 < 0.0009765625)
                {
                    highp float _1337;
                    if (t3.w >= 0.5)
                    {
                        _1337 = 1.0;
                    }
                    else
                    {
                        _1337 = 0.0;
                    }
                    _1336 = _1337;
                    break;
                }
                _1336 = clamp(((t3.w - 0.5) / _519) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1336);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_133)
    {
        int _1368 = S0_COLOR_ARG1 & 15;
        highp vec4 _1365;
        if (_1368 == 0)
        {
            _1365 = vDiffuse;
        }
        else
        {
            if (_1368 == 2)
            {
                _1365 = t0;
            }
            else
            {
                if (_1368 == 3)
                {
                    _1365 = r_3;
                }
                else
                {
                    _1365 = current;
                }
            }
        }
        int _1385 = S0_COLOR_ARG2 & 15;
        highp vec4 _1382;
        if (_1385 == 0)
        {
            _1382 = vDiffuse;
        }
        else
        {
            if (_1385 == 2)
            {
                _1382 = t0;
            }
            else
            {
                if (_1385 == 3)
                {
                    _1382 = r_3;
                }
                else
                {
                    _1382 = current;
                }
            }
        }
        highp vec4 _1399;
        if (S0_COLOR_OP == 2)
        {
            _1399 = _1365;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1399 = _1382;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1399 = _1365 * _1382;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1399 = (_1365 * _1382) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1399 = _1365 + _1382;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1399 = mix(_1382, _1365, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1399 = mix(_1382, _1365, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1399 = mix(_1382, _1365, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1399 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1451 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1448;
        if (_1451 == 0)
        {
            _1448 = vDiffuse;
        }
        else
        {
            if (_1451 == 2)
            {
                _1448 = t0;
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
        int _1468 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1465;
        if (_1468 == 0)
        {
            _1465 = vDiffuse;
        }
        else
        {
            if (_1468 == 2)
            {
                _1465 = t0;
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
        if (S0_ALPHA_OP == 2)
        {
            _1482 = _1448;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1482 = _1465;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1482 = _1448 * _1465;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1482 = (_1448 * _1465) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1482 = _1448 + _1465;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1482 = mix(_1465, _1448, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1482 = mix(_1465, _1448, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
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
        current = vec4(_1399.xyz, _1482.w);
    }
    if (_216)
    {
        int _1545 = S1_COLOR_ARG1 & 15;
        highp vec4 _1542;
        if (_1545 == 0)
        {
            _1542 = vDiffuse;
        }
        else
        {
            if (_1545 == 2)
            {
                _1542 = t1;
            }
            else
            {
                if (_1545 == 3)
                {
                    _1542 = r_3;
                }
                else
                {
                    _1542 = current;
                }
            }
        }
        int _1562 = S1_COLOR_ARG2 & 15;
        highp vec4 _1559;
        if (_1562 == 0)
        {
            _1559 = vDiffuse;
        }
        else
        {
            if (_1562 == 2)
            {
                _1559 = t1;
            }
            else
            {
                if (_1562 == 3)
                {
                    _1559 = r_3;
                }
                else
                {
                    _1559 = current;
                }
            }
        }
        highp vec4 _1576;
        if (S1_COLOR_OP == 2)
        {
            _1576 = _1542;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1576 = _1559;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1576 = _1542 * _1559;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1576 = (_1542 * _1559) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1576 = _1542 + _1559;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1576 = mix(_1559, _1542, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1576 = mix(_1559, _1542, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1576 = mix(_1559, _1542, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1576 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1628 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1625;
        if (_1628 == 0)
        {
            _1625 = vDiffuse;
        }
        else
        {
            if (_1628 == 2)
            {
                _1625 = t1;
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
        int _1645 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1642;
        if (_1645 == 0)
        {
            _1642 = vDiffuse;
        }
        else
        {
            if (_1645 == 2)
            {
                _1642 = t1;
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
        if (S1_ALPHA_OP == 2)
        {
            _1659 = _1625;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1659 = _1642;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1659 = _1625 * _1642;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1659 = (_1625 * _1642) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1659 = _1625 + _1642;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1659 = mix(_1642, _1625, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1659 = mix(_1642, _1625, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
        current = vec4(_1576.xyz, _1659.w);
    }
    if (_349)
    {
        int _1722 = S2_COLOR_ARG1 & 15;
        highp vec4 _1719;
        if (_1722 == 0)
        {
            _1719 = vDiffuse;
        }
        else
        {
            if (_1722 == 2)
            {
                _1719 = t2;
            }
            else
            {
                if (_1722 == 3)
                {
                    _1719 = r_3;
                }
                else
                {
                    _1719 = current;
                }
            }
        }
        int _1739 = S2_COLOR_ARG2 & 15;
        highp vec4 _1736;
        if (_1739 == 0)
        {
            _1736 = vDiffuse;
        }
        else
        {
            if (_1739 == 2)
            {
                _1736 = t2;
            }
            else
            {
                if (_1739 == 3)
                {
                    _1736 = r_3;
                }
                else
                {
                    _1736 = current;
                }
            }
        }
        highp vec4 _1753;
        if (S2_COLOR_OP == 2)
        {
            _1753 = _1719;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1753 = _1736;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1753 = _1719 * _1736;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1753 = (_1719 * _1736) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1753 = _1719 + _1736;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1753 = mix(_1736, _1719, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1753 = mix(_1736, _1719, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1753 = mix(_1736, _1719, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1753 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1805 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1802;
        if (_1805 == 0)
        {
            _1802 = vDiffuse;
        }
        else
        {
            if (_1805 == 2)
            {
                _1802 = t2;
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
        int _1822 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1819;
        if (_1822 == 0)
        {
            _1819 = vDiffuse;
        }
        else
        {
            if (_1822 == 2)
            {
                _1819 = t2;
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
        if (S2_ALPHA_OP == 2)
        {
            _1836 = _1802;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1836 = _1819;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1836 = _1802 * _1819;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1836 = (_1802 * _1819) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1836 = _1802 + _1819;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1836 = mix(_1819, _1802, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1836 = mix(_1819, _1802, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
        current = vec4(_1753.xyz, _1836.w);
    }
    if (_400)
    {
        int _1899 = S3_COLOR_ARG1 & 15;
        highp vec4 _1896;
        if (_1899 == 0)
        {
            _1896 = vDiffuse;
        }
        else
        {
            if (_1899 == 2)
            {
                _1896 = t3;
            }
            else
            {
                if (_1899 == 3)
                {
                    _1896 = r_3;
                }
                else
                {
                    _1896 = current;
                }
            }
        }
        int _1916 = S3_COLOR_ARG2 & 15;
        highp vec4 _1913;
        if (_1916 == 0)
        {
            _1913 = vDiffuse;
        }
        else
        {
            if (_1916 == 2)
            {
                _1913 = t3;
            }
            else
            {
                if (_1916 == 3)
                {
                    _1913 = r_3;
                }
                else
                {
                    _1913 = current;
                }
            }
        }
        highp vec4 _1930;
        if (S3_COLOR_OP == 2)
        {
            _1930 = _1896;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1930 = _1913;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1930 = _1896 * _1913;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1930 = (_1896 * _1913) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1930 = _1896 + _1913;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1930 = mix(_1913, _1896, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1930 = mix(_1913, _1896, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1930 = mix(_1913, _1896, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1930 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1982 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1979;
        if (_1982 == 0)
        {
            _1979 = vDiffuse;
        }
        else
        {
            if (_1982 == 2)
            {
                _1979 = t3;
            }
            else
            {
                if (_1982 == 3)
                {
                    _1979 = r_3;
                }
                else
                {
                    _1979 = current;
                }
            }
        }
        int _1999 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1996;
        if (_1999 == 0)
        {
            _1996 = vDiffuse;
        }
        else
        {
            if (_1999 == 2)
            {
                _1996 = t3;
            }
            else
            {
                if (_1999 == 3)
                {
                    _1996 = r_3;
                }
                else
                {
                    _1996 = current;
                }
            }
        }
        highp vec4 _2013;
        if (S3_ALPHA_OP == 2)
        {
            _2013 = _1979;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2013 = _1996;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2013 = _1979 * _1996;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2013 = (_1979 * _1996) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2013 = _1979 + _1996;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2013 = mix(_1996, _1979, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2013 = mix(_1996, _1979, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2013 = mix(_1996, _1979, vec4(current.w));
                                    }
                                    else
                                    {
                                        _2013 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1930.xyz, _2013.w);
    }
    highp float _2064 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _2066;
        do
        {
            if (_2064 < 0.0009765625)
            {
                highp float _2067;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _2067 = 1.0;
                }
                else
                {
                    _2067 = 0.0;
                }
                _2066 = _2067;
                break;
            }
            _2066 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _2064) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _2066);
    }
    highp vec4 _2226 = current;
    _2226.w = coverage;
    current = _2226;
    if (SPECULAR != 0)
    {
        highp vec4 _792 = current;
        highp vec3 _2090 = clamp(_792.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2235 = _792;
        _2235.x = _2090.x;
        _2235.y = _2090.y;
        _2235.z = _2090.z;
        current = _2235;
    }
    else
    {
        highp vec4 _773 = current;
        highp vec3 _2087 = clamp(_773.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2229 = _773;
        _2229.x = _2087.x;
        _2229.y = _2087.y;
        _2229.z = _2087.z;
        current = _2229;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _825 = current;
        highp vec3 _829 = mix(r_4, _825.xyz, vec3(vFog));
        highp vec4 _2241 = _825;
        _2241.x = _829.x;
        _2241.y = _829.y;
        _2241.z = _829.z;
        current = _2241;
    }
    if (_133)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2187 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2191 = _2187.xyz / vec3(_2187.w);
                highp float _2091 = 0.0;
                int _2092 = 0;
                highp float _2093;
                for (;;)
                {
                    if (!(_2092 < 3))
                    {
                        break;
                    }
                    int _2108 = 2 * _2092;
                    int _2114 = (2 * _2092) + 1;
                    if (SceneEnvironment_1.gDials.data[_2108].w > 0.0)
                    {
                        highp vec3 _2123 = _2191 - SceneEnvironment_1.gDials.data[_2108].xyz;
                        highp float _2125 = dot(_2123, SceneEnvironment_1.gDials.data[_2114].xyz);
                        _2093 = max(_2091, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2108].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_2108].w, length(_2123 - (SceneEnvironment_1.gDials.data[_2114].xyz * _2125)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2114].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_2114].w, abs(_2125))));
                    }
                    else
                    {
                        _2093 = _2091;
                    }
                    _2091 = _2093;
                    _2092++;
                    continue;
                }
                highp vec3 _2159 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_2091 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2246 = current;
                _2246.x = _2159.x;
                _2246.y = _2159.y;
                _2246.z = _2159.z;
                current = _2246;
            }
        }
    }
    rhi_FragColor = current;
}

