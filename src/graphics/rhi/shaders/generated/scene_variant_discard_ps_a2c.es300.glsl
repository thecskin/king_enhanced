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
            highp vec2 _1065;
            if (S0_UV == 1)
            {
                _1065 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1065 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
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
                highp vec4 sampled = texture(tex0Full, _1065);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _1065);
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
            highp vec2 _1085;
            if (S1_UV == 1)
            {
                _1085 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1085 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1085 = vUv3;
                    }
                    else
                    {
                        _1085 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1105;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1124 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1127 = cos(_1124) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1129 = sin(_1124) * SceneMaterial_1.gStageBump.data[0].x;
                        _1105 = vec4(_1127, _1129, -_1129, _1127);
                    }
                    else
                    {
                        _1105 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1141 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1143 = _1141.x;
                    highp float _1146 = _1141.y;
                    uv = _1085 + vec2((_1105.x * _1143) + (_1105.z * _1146), (_1105.y * _1143) + (_1105.w * _1146));
                }
                else
                {
                    uv = _1085;
                }
            }
            else
            {
                uv = _1085;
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
            highp vec2 _1155;
            if (S2_UV == 1)
            {
                _1155 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1155 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1155 = vUv3;
                    }
                    else
                    {
                        _1155 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1175;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1194 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1197 = cos(_1194) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1199 = sin(_1194) * SceneMaterial_1.gStageBump.data[1].x;
                        _1175 = vec4(_1197, _1199, -_1199, _1197);
                    }
                    else
                    {
                        _1175 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1211 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1213 = _1211.x;
                    highp float _1216 = _1211.y;
                    uv = _1155 + vec2((_1175.x * _1213) + (_1175.z * _1216), (_1175.y * _1213) + (_1175.w * _1216));
                }
                else
                {
                    uv = _1155;
                }
            }
            else
            {
                uv = _1155;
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
            highp vec2 _1225;
            if (S3_UV == 1)
            {
                _1225 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1225 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1225 = vUv3;
                    }
                    else
                    {
                        _1225 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1245;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1264 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1267 = cos(_1264) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1269 = sin(_1264) * SceneMaterial_1.gStageBump.data[2].x;
                        _1245 = vec4(_1267, _1269, -_1269, _1267);
                    }
                    else
                    {
                        _1245 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1281 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1283 = _1281.x;
                    highp float _1286 = _1281.y;
                    uv = _1225 + vec2((_1245.x * _1283) + (_1245.z * _1286), (_1245.y * _1283) + (_1245.w * _1286));
                }
                else
                {
                    uv = _1225;
                }
            }
            else
            {
                uv = _1225;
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
    vec4 _1297 = fwidth(vec4(t0.w, t1.w, t2.w, t3.w));
    highp float coverage;
    if (_133)
    {
        if (S0_TEX == 2)
        {
            float _457 = _1297.x;
            highp float _1299;
            do
            {
                if (_457 < 0.0009765625)
                {
                    highp float _1300;
                    if (t0.w >= 0.5)
                    {
                        _1300 = 1.0;
                    }
                    else
                    {
                        _1300 = 0.0;
                    }
                    _1299 = _1300;
                    break;
                }
                _1299 = clamp(((t0.w - 0.5) / _457) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(1.0, _1299);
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
            float _497 = _1297.y;
            highp float _1318;
            do
            {
                if (_497 < 0.0009765625)
                {
                    highp float _1319;
                    if (t1.w >= 0.5)
                    {
                        _1319 = 1.0;
                    }
                    else
                    {
                        _1319 = 0.0;
                    }
                    _1318 = _1319;
                    break;
                }
                _1318 = clamp(((t1.w - 0.5) / _497) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1318);
        }
    }
    if (_349)
    {
        if (S2_TEX == 2)
        {
            float _508 = _1297.z;
            highp float _1337;
            do
            {
                if (_508 < 0.0009765625)
                {
                    highp float _1338;
                    if (t2.w >= 0.5)
                    {
                        _1338 = 1.0;
                    }
                    else
                    {
                        _1338 = 0.0;
                    }
                    _1337 = _1338;
                    break;
                }
                _1337 = clamp(((t2.w - 0.5) / _508) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1337);
        }
    }
    if (_400)
    {
        if (S3_TEX == 2)
        {
            float _519 = _1297.w;
            highp float _1356;
            do
            {
                if (_519 < 0.0009765625)
                {
                    highp float _1357;
                    if (t3.w >= 0.5)
                    {
                        _1357 = 1.0;
                    }
                    else
                    {
                        _1357 = 0.0;
                    }
                    _1356 = _1357;
                    break;
                }
                _1356 = clamp(((t3.w - 0.5) / _519) + 0.5, 0.0, 1.0);
                break;
            } while(false);
            coverage = min(coverage, _1356);
        }
    }
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_133)
    {
        int _1388 = S0_COLOR_ARG1 & 15;
        highp vec4 _1385;
        if (_1388 == 0)
        {
            _1385 = vDiffuse;
        }
        else
        {
            if (_1388 == 2)
            {
                _1385 = t0;
            }
            else
            {
                if (_1388 == 3)
                {
                    _1385 = r_3;
                }
                else
                {
                    _1385 = current;
                }
            }
        }
        int _1405 = S0_COLOR_ARG2 & 15;
        highp vec4 _1402;
        if (_1405 == 0)
        {
            _1402 = vDiffuse;
        }
        else
        {
            if (_1405 == 2)
            {
                _1402 = t0;
            }
            else
            {
                if (_1405 == 3)
                {
                    _1402 = r_3;
                }
                else
                {
                    _1402 = current;
                }
            }
        }
        highp vec4 _1419;
        if (S0_COLOR_OP == 2)
        {
            _1419 = _1385;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1419 = _1402;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1419 = _1385 * _1402;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1419 = (_1385 * _1402) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1419 = _1385 + _1402;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1419 = mix(_1402, _1385, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1419 = mix(_1402, _1385, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1419 = mix(_1402, _1385, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1419 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1471 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1468;
        if (_1471 == 0)
        {
            _1468 = vDiffuse;
        }
        else
        {
            if (_1471 == 2)
            {
                _1468 = t0;
            }
            else
            {
                if (_1471 == 3)
                {
                    _1468 = r_3;
                }
                else
                {
                    _1468 = current;
                }
            }
        }
        int _1488 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1485;
        if (_1488 == 0)
        {
            _1485 = vDiffuse;
        }
        else
        {
            if (_1488 == 2)
            {
                _1485 = t0;
            }
            else
            {
                if (_1488 == 3)
                {
                    _1485 = r_3;
                }
                else
                {
                    _1485 = current;
                }
            }
        }
        highp vec4 _1502;
        if (S0_ALPHA_OP == 2)
        {
            _1502 = _1468;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1502 = _1485;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1502 = _1468 * _1485;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1502 = (_1468 * _1485) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1502 = _1468 + _1485;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1502 = mix(_1485, _1468, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1502 = mix(_1485, _1468, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1502 = mix(_1485, _1468, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1502 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1419.xyz, _1502.w);
    }
    if (_216)
    {
        int _1565 = S1_COLOR_ARG1 & 15;
        highp vec4 _1562;
        if (_1565 == 0)
        {
            _1562 = vDiffuse;
        }
        else
        {
            if (_1565 == 2)
            {
                _1562 = t1;
            }
            else
            {
                if (_1565 == 3)
                {
                    _1562 = r_3;
                }
                else
                {
                    _1562 = current;
                }
            }
        }
        int _1582 = S1_COLOR_ARG2 & 15;
        highp vec4 _1579;
        if (_1582 == 0)
        {
            _1579 = vDiffuse;
        }
        else
        {
            if (_1582 == 2)
            {
                _1579 = t1;
            }
            else
            {
                if (_1582 == 3)
                {
                    _1579 = r_3;
                }
                else
                {
                    _1579 = current;
                }
            }
        }
        highp vec4 _1596;
        if (S1_COLOR_OP == 2)
        {
            _1596 = _1562;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1596 = _1579;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1596 = _1562 * _1579;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1596 = (_1562 * _1579) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1596 = _1562 + _1579;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1596 = mix(_1579, _1562, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1596 = mix(_1579, _1562, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1596 = mix(_1579, _1562, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1596 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1648 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1645;
        if (_1648 == 0)
        {
            _1645 = vDiffuse;
        }
        else
        {
            if (_1648 == 2)
            {
                _1645 = t1;
            }
            else
            {
                if (_1648 == 3)
                {
                    _1645 = r_3;
                }
                else
                {
                    _1645 = current;
                }
            }
        }
        int _1665 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1662;
        if (_1665 == 0)
        {
            _1662 = vDiffuse;
        }
        else
        {
            if (_1665 == 2)
            {
                _1662 = t1;
            }
            else
            {
                if (_1665 == 3)
                {
                    _1662 = r_3;
                }
                else
                {
                    _1662 = current;
                }
            }
        }
        highp vec4 _1679;
        if (S1_ALPHA_OP == 2)
        {
            _1679 = _1645;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1679 = _1662;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1679 = _1645 * _1662;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1679 = (_1645 * _1662) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1679 = _1645 + _1662;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1679 = mix(_1662, _1645, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1679 = mix(_1662, _1645, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1679 = mix(_1662, _1645, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1679 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1596.xyz, _1679.w);
    }
    if (_349)
    {
        int _1742 = S2_COLOR_ARG1 & 15;
        highp vec4 _1739;
        if (_1742 == 0)
        {
            _1739 = vDiffuse;
        }
        else
        {
            if (_1742 == 2)
            {
                _1739 = t2;
            }
            else
            {
                if (_1742 == 3)
                {
                    _1739 = r_3;
                }
                else
                {
                    _1739 = current;
                }
            }
        }
        int _1759 = S2_COLOR_ARG2 & 15;
        highp vec4 _1756;
        if (_1759 == 0)
        {
            _1756 = vDiffuse;
        }
        else
        {
            if (_1759 == 2)
            {
                _1756 = t2;
            }
            else
            {
                if (_1759 == 3)
                {
                    _1756 = r_3;
                }
                else
                {
                    _1756 = current;
                }
            }
        }
        highp vec4 _1773;
        if (S2_COLOR_OP == 2)
        {
            _1773 = _1739;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1773 = _1756;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1773 = _1739 * _1756;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1773 = (_1739 * _1756) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1773 = _1739 + _1756;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1773 = mix(_1756, _1739, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1773 = mix(_1756, _1739, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1773 = mix(_1756, _1739, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1773 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1825 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1822;
        if (_1825 == 0)
        {
            _1822 = vDiffuse;
        }
        else
        {
            if (_1825 == 2)
            {
                _1822 = t2;
            }
            else
            {
                if (_1825 == 3)
                {
                    _1822 = r_3;
                }
                else
                {
                    _1822 = current;
                }
            }
        }
        int _1842 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1839;
        if (_1842 == 0)
        {
            _1839 = vDiffuse;
        }
        else
        {
            if (_1842 == 2)
            {
                _1839 = t2;
            }
            else
            {
                if (_1842 == 3)
                {
                    _1839 = r_3;
                }
                else
                {
                    _1839 = current;
                }
            }
        }
        highp vec4 _1856;
        if (S2_ALPHA_OP == 2)
        {
            _1856 = _1822;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1856 = _1839;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1856 = _1822 * _1839;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1856 = (_1822 * _1839) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1856 = _1822 + _1839;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1856 = mix(_1839, _1822, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1856 = mix(_1839, _1822, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1856 = mix(_1839, _1822, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1856 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1773.xyz, _1856.w);
    }
    if (_400)
    {
        int _1919 = S3_COLOR_ARG1 & 15;
        highp vec4 _1916;
        if (_1919 == 0)
        {
            _1916 = vDiffuse;
        }
        else
        {
            if (_1919 == 2)
            {
                _1916 = t3;
            }
            else
            {
                if (_1919 == 3)
                {
                    _1916 = r_3;
                }
                else
                {
                    _1916 = current;
                }
            }
        }
        int _1936 = S3_COLOR_ARG2 & 15;
        highp vec4 _1933;
        if (_1936 == 0)
        {
            _1933 = vDiffuse;
        }
        else
        {
            if (_1936 == 2)
            {
                _1933 = t3;
            }
            else
            {
                if (_1936 == 3)
                {
                    _1933 = r_3;
                }
                else
                {
                    _1933 = current;
                }
            }
        }
        highp vec4 _1950;
        if (S3_COLOR_OP == 2)
        {
            _1950 = _1916;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1950 = _1933;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1950 = _1916 * _1933;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1950 = (_1916 * _1933) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1950 = _1916 + _1933;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1950 = mix(_1933, _1916, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1950 = mix(_1933, _1916, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1950 = mix(_1933, _1916, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1950 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2002 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1999;
        if (_2002 == 0)
        {
            _1999 = vDiffuse;
        }
        else
        {
            if (_2002 == 2)
            {
                _1999 = t3;
            }
            else
            {
                if (_2002 == 3)
                {
                    _1999 = r_3;
                }
                else
                {
                    _1999 = current;
                }
            }
        }
        int _2019 = S3_ALPHA_ARG2 & 15;
        highp vec4 _2016;
        if (_2019 == 0)
        {
            _2016 = vDiffuse;
        }
        else
        {
            if (_2019 == 2)
            {
                _2016 = t3;
            }
            else
            {
                if (_2019 == 3)
                {
                    _2016 = r_3;
                }
                else
                {
                    _2016 = current;
                }
            }
        }
        highp vec4 _2033;
        if (S3_ALPHA_OP == 2)
        {
            _2033 = _1999;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2033 = _2016;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2033 = _1999 * _2016;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2033 = (_1999 * _2016) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2033 = _1999 + _2016;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2033 = mix(_2016, _1999, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2033 = mix(_2016, _1999, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2033 = mix(_2016, _1999, vec4(current.w));
                                    }
                                    else
                                    {
                                        _2033 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1950.xyz, _2033.w);
    }
    highp float _2084 = fwidth(current.w);
    if (ALPHA_TEST != 0)
    {
        highp float _2086;
        do
        {
            if (_2084 < 0.0009765625)
            {
                highp float _2087;
                if (current.w > SceneMaterial_1.gAlphaRef.x)
                {
                    _2087 = 1.0;
                }
                else
                {
                    _2087 = 0.0;
                }
                _2086 = _2087;
                break;
            }
            _2086 = clamp(((current.w - SceneMaterial_1.gAlphaRef.x) / _2084) + 0.5, 0.0, 1.0);
            break;
        } while(false);
        coverage = min(coverage, _2086);
    }
    highp vec4 _2260 = current;
    _2260.w = coverage;
    current = _2260;
    if (SPECULAR != 0)
    {
        highp vec4 _792 = current;
        highp vec3 _2110 = clamp(_792.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2269 = _792;
        _2269.x = _2110.x;
        _2269.y = _2110.y;
        _2269.z = _2110.z;
        current = _2269;
    }
    else
    {
        highp vec4 _773 = current;
        highp vec3 _2107 = clamp(_773.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2263 = _773;
        _2263.x = _2107.x;
        _2263.y = _2107.y;
        _2263.z = _2107.z;
        current = _2263;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _825 = current;
        highp vec3 _829 = mix(r_4, _825.xyz, vec3(vFog));
        highp vec4 _2275 = _825;
        _2275.x = _829.x;
        _2275.y = _829.y;
        _2275.z = _829.z;
        current = _2275;
    }
    if (_133)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2215 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2219 = _2215.xyz / vec3(_2215.w);
                highp vec3 _2251 = dFdx(_2219);
                highp vec3 _2254 = dFdy(_2219);
                highp vec3 _2121 = normalize(cross(_2251, _2254));
                highp float _2111 = 0.0;
                int _2112 = 0;
                highp float _2113;
                for (;;)
                {
                    if (!(_2112 < 3))
                    {
                        break;
                    }
                    int _2132 = 2 * _2112;
                    int _2138 = (2 * _2112) + 1;
                    if (SceneEnvironment_1.gDials.data[_2132].w > 0.0)
                    {
                        highp vec3 _2147 = _2219 - SceneEnvironment_1.gDials.data[_2132].xyz;
                        highp float _2149 = dot(_2147, SceneEnvironment_1.gDials.data[_2138].xyz);
                        _2113 = max(_2111, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_2121, SceneEnvironment_1.gDials.data[_2138].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2132].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_2132].w, length(_2147 - (SceneEnvironment_1.gDials.data[_2138].xyz * _2149))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2138].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_2138].w, abs(_2149))));
                    }
                    else
                    {
                        _2113 = _2111;
                    }
                    _2111 = _2113;
                    _2112++;
                    continue;
                }
                highp vec3 _2187 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_2111 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2280 = current;
                _2280.x = _2187.x;
                _2280.y = _2187.y;
                _2280.z = _2187.z;
                current = _2280;
            }
        }
    }
    rhi_FragColor = current;
}

