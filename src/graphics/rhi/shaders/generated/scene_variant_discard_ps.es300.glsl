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
            highp vec2 _993;
            if (S0_UV == 1)
            {
                _993 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _993 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _993 = vUv3;
                    }
                    else
                    {
                        _993 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _993);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _993);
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
            highp vec2 _1013;
            if (S1_UV == 1)
            {
                _1013 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1013 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1013 = vUv3;
                    }
                    else
                    {
                        _1013 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1033;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1052 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1055 = cos(_1052) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1057 = sin(_1052) * SceneMaterial_1.gStageBump.data[0].x;
                        _1033 = vec4(_1055, _1057, -_1057, _1055);
                    }
                    else
                    {
                        _1033 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1069 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1071 = _1069.x;
                    highp float _1074 = _1069.y;
                    uv = _1013 + vec2((_1033.x * _1071) + (_1033.z * _1074), (_1033.y * _1071) + (_1033.w * _1074));
                }
                else
                {
                    uv = _1013;
                }
            }
            else
            {
                uv = _1013;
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
            highp vec2 _1083;
            if (S2_UV == 1)
            {
                _1083 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1083 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1083 = vUv3;
                    }
                    else
                    {
                        _1083 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1103;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1122 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1125 = cos(_1122) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1127 = sin(_1122) * SceneMaterial_1.gStageBump.data[1].x;
                        _1103 = vec4(_1125, _1127, -_1127, _1125);
                    }
                    else
                    {
                        _1103 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1139 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1141 = _1139.x;
                    highp float _1144 = _1139.y;
                    uv = _1083 + vec2((_1103.x * _1141) + (_1103.z * _1144), (_1103.y * _1141) + (_1103.w * _1144));
                }
                else
                {
                    uv = _1083;
                }
            }
            else
            {
                uv = _1083;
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
            highp vec2 _1153;
            if (S3_UV == 1)
            {
                _1153 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1153 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1153 = vUv3;
                    }
                    else
                    {
                        _1153 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1173;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1192 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1195 = cos(_1192) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1197 = sin(_1192) * SceneMaterial_1.gStageBump.data[2].x;
                        _1173 = vec4(_1195, _1197, -_1197, _1195);
                    }
                    else
                    {
                        _1173 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1209 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1211 = _1209.x;
                    highp float _1214 = _1209.y;
                    uv = _1153 + vec2((_1173.x * _1211) + (_1173.z * _1214), (_1173.y * _1211) + (_1173.w * _1214));
                }
                else
                {
                    uv = _1153;
                }
            }
            else
            {
                uv = _1153;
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
        int _1237 = S0_COLOR_ARG1 & 15;
        highp vec4 _1234;
        if (_1237 == 0)
        {
            _1234 = vDiffuse;
        }
        else
        {
            if (_1237 == 2)
            {
                _1234 = t0;
            }
            else
            {
                if (_1237 == 3)
                {
                    _1234 = r_3;
                }
                else
                {
                    _1234 = current;
                }
            }
        }
        int _1254 = S0_COLOR_ARG2 & 15;
        highp vec4 _1251;
        if (_1254 == 0)
        {
            _1251 = vDiffuse;
        }
        else
        {
            if (_1254 == 2)
            {
                _1251 = t0;
            }
            else
            {
                if (_1254 == 3)
                {
                    _1251 = r_3;
                }
                else
                {
                    _1251 = current;
                }
            }
        }
        highp vec4 _1268;
        if (S0_COLOR_OP == 2)
        {
            _1268 = _1234;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1268 = _1251;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1268 = _1234 * _1251;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1268 = (_1234 * _1251) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1268 = _1234 + _1251;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1268 = mix(_1251, _1234, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1268 = mix(_1251, _1234, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1268 = mix(_1251, _1234, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1268 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1320 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1317;
        if (_1320 == 0)
        {
            _1317 = vDiffuse;
        }
        else
        {
            if (_1320 == 2)
            {
                _1317 = t0;
            }
            else
            {
                if (_1320 == 3)
                {
                    _1317 = r_3;
                }
                else
                {
                    _1317 = current;
                }
            }
        }
        int _1337 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1334;
        if (_1337 == 0)
        {
            _1334 = vDiffuse;
        }
        else
        {
            if (_1337 == 2)
            {
                _1334 = t0;
            }
            else
            {
                if (_1337 == 3)
                {
                    _1334 = r_3;
                }
                else
                {
                    _1334 = current;
                }
            }
        }
        highp vec4 _1351;
        if (S0_ALPHA_OP == 2)
        {
            _1351 = _1317;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1351 = _1334;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1351 = _1317 * _1334;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1351 = (_1317 * _1334) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1351 = _1317 + _1334;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1351 = mix(_1334, _1317, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1351 = mix(_1334, _1317, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1351 = mix(_1334, _1317, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1351 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1268.xyz, _1351.w);
    }
    if (_222)
    {
        int _1414 = S1_COLOR_ARG1 & 15;
        highp vec4 _1411;
        if (_1414 == 0)
        {
            _1411 = vDiffuse;
        }
        else
        {
            if (_1414 == 2)
            {
                _1411 = t1;
            }
            else
            {
                if (_1414 == 3)
                {
                    _1411 = r_3;
                }
                else
                {
                    _1411 = current;
                }
            }
        }
        int _1431 = S1_COLOR_ARG2 & 15;
        highp vec4 _1428;
        if (_1431 == 0)
        {
            _1428 = vDiffuse;
        }
        else
        {
            if (_1431 == 2)
            {
                _1428 = t1;
            }
            else
            {
                if (_1431 == 3)
                {
                    _1428 = r_3;
                }
                else
                {
                    _1428 = current;
                }
            }
        }
        highp vec4 _1445;
        if (S1_COLOR_OP == 2)
        {
            _1445 = _1411;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1445 = _1428;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1445 = _1411 * _1428;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1445 = (_1411 * _1428) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1445 = _1411 + _1428;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1445 = mix(_1428, _1411, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1445 = mix(_1428, _1411, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1445 = mix(_1428, _1411, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1445 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1497 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1494;
        if (_1497 == 0)
        {
            _1494 = vDiffuse;
        }
        else
        {
            if (_1497 == 2)
            {
                _1494 = t1;
            }
            else
            {
                if (_1497 == 3)
                {
                    _1494 = r_3;
                }
                else
                {
                    _1494 = current;
                }
            }
        }
        int _1514 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1511;
        if (_1514 == 0)
        {
            _1511 = vDiffuse;
        }
        else
        {
            if (_1514 == 2)
            {
                _1511 = t1;
            }
            else
            {
                if (_1514 == 3)
                {
                    _1511 = r_3;
                }
                else
                {
                    _1511 = current;
                }
            }
        }
        highp vec4 _1528;
        if (S1_ALPHA_OP == 2)
        {
            _1528 = _1494;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1528 = _1511;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1528 = _1494 * _1511;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1528 = (_1494 * _1511) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1528 = _1494 + _1511;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1528 = mix(_1511, _1494, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1528 = mix(_1511, _1494, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1528 = mix(_1511, _1494, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1528 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1445.xyz, _1528.w);
    }
    if (_355)
    {
        int _1591 = S2_COLOR_ARG1 & 15;
        highp vec4 _1588;
        if (_1591 == 0)
        {
            _1588 = vDiffuse;
        }
        else
        {
            if (_1591 == 2)
            {
                _1588 = t2;
            }
            else
            {
                if (_1591 == 3)
                {
                    _1588 = r_3;
                }
                else
                {
                    _1588 = current;
                }
            }
        }
        int _1608 = S2_COLOR_ARG2 & 15;
        highp vec4 _1605;
        if (_1608 == 0)
        {
            _1605 = vDiffuse;
        }
        else
        {
            if (_1608 == 2)
            {
                _1605 = t2;
            }
            else
            {
                if (_1608 == 3)
                {
                    _1605 = r_3;
                }
                else
                {
                    _1605 = current;
                }
            }
        }
        highp vec4 _1622;
        if (S2_COLOR_OP == 2)
        {
            _1622 = _1588;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1622 = _1605;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1622 = _1588 * _1605;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1622 = (_1588 * _1605) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1622 = _1588 + _1605;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1622 = mix(_1605, _1588, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1622 = mix(_1605, _1588, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1622 = mix(_1605, _1588, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1622 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1674 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1671;
        if (_1674 == 0)
        {
            _1671 = vDiffuse;
        }
        else
        {
            if (_1674 == 2)
            {
                _1671 = t2;
            }
            else
            {
                if (_1674 == 3)
                {
                    _1671 = r_3;
                }
                else
                {
                    _1671 = current;
                }
            }
        }
        int _1691 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1688;
        if (_1691 == 0)
        {
            _1688 = vDiffuse;
        }
        else
        {
            if (_1691 == 2)
            {
                _1688 = t2;
            }
            else
            {
                if (_1691 == 3)
                {
                    _1688 = r_3;
                }
                else
                {
                    _1688 = current;
                }
            }
        }
        highp vec4 _1705;
        if (S2_ALPHA_OP == 2)
        {
            _1705 = _1671;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1705 = _1688;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1705 = _1671 * _1688;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1705 = (_1671 * _1688) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1705 = _1671 + _1688;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1705 = mix(_1688, _1671, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1705 = mix(_1688, _1671, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1705 = mix(_1688, _1671, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1705 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1622.xyz, _1705.w);
    }
    if (_406)
    {
        int _1768 = S3_COLOR_ARG1 & 15;
        highp vec4 _1765;
        if (_1768 == 0)
        {
            _1765 = vDiffuse;
        }
        else
        {
            if (_1768 == 2)
            {
                _1765 = t3;
            }
            else
            {
                if (_1768 == 3)
                {
                    _1765 = r_3;
                }
                else
                {
                    _1765 = current;
                }
            }
        }
        int _1785 = S3_COLOR_ARG2 & 15;
        highp vec4 _1782;
        if (_1785 == 0)
        {
            _1782 = vDiffuse;
        }
        else
        {
            if (_1785 == 2)
            {
                _1782 = t3;
            }
            else
            {
                if (_1785 == 3)
                {
                    _1782 = r_3;
                }
                else
                {
                    _1782 = current;
                }
            }
        }
        highp vec4 _1799;
        if (S3_COLOR_OP == 2)
        {
            _1799 = _1765;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1799 = _1782;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1799 = _1765 * _1782;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1799 = (_1765 * _1782) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1799 = _1765 + _1782;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1799 = mix(_1782, _1765, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1799 = mix(_1782, _1765, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1799 = mix(_1782, _1765, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1799 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1851 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1848;
        if (_1851 == 0)
        {
            _1848 = vDiffuse;
        }
        else
        {
            if (_1851 == 2)
            {
                _1848 = t3;
            }
            else
            {
                if (_1851 == 3)
                {
                    _1848 = r_3;
                }
                else
                {
                    _1848 = current;
                }
            }
        }
        int _1868 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1865;
        if (_1868 == 0)
        {
            _1865 = vDiffuse;
        }
        else
        {
            if (_1868 == 2)
            {
                _1865 = t3;
            }
            else
            {
                if (_1868 == 3)
                {
                    _1865 = r_3;
                }
                else
                {
                    _1865 = current;
                }
            }
        }
        highp vec4 _1882;
        if (S3_ALPHA_OP == 2)
        {
            _1882 = _1848;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1882 = _1865;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1882 = _1848 * _1865;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1882 = (_1848 * _1865) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1882 = _1848 + _1865;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1882 = mix(_1865, _1848, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1882 = mix(_1865, _1848, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1882 = mix(_1865, _1848, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1882 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1799.xyz, _1882.w);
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
        highp vec3 _1937 = clamp(_730.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2094 = _730;
        _2094.x = _1937.x;
        _2094.y = _1937.y;
        _2094.z = _1937.z;
        current = _2094;
    }
    else
    {
        highp vec4 _709 = current;
        highp vec3 _1934 = clamp(_709.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2088 = _709;
        _2088.x = _1934.x;
        _2088.y = _1934.y;
        _2088.z = _1934.z;
        current = _2088;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _763 = current;
        highp vec3 _767 = mix(r_4, _763.xyz, vec3(vFog));
        highp vec4 _2100 = _763;
        _2100.x = _767.x;
        _2100.y = _767.y;
        _2100.z = _767.z;
        current = _2100;
    }
    if (_139)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2042 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2046 = _2042.xyz / vec3(_2042.w);
                highp vec3 _2078 = dFdx(_2046);
                highp vec3 _2081 = dFdy(_2046);
                highp vec3 _1948 = normalize(cross(_2078, _2081));
                highp float _1938 = 0.0;
                int _1939 = 0;
                highp float _1940;
                for (;;)
                {
                    if (!(_1939 < 3))
                    {
                        break;
                    }
                    int _1959 = 2 * _1939;
                    int _1965 = (2 * _1939) + 1;
                    if (SceneEnvironment_1.gDials.data[_1959].w > 0.0)
                    {
                        highp vec3 _1974 = _2046 - SceneEnvironment_1.gDials.data[_1959].xyz;
                        highp float _1976 = dot(_1974, SceneEnvironment_1.gDials.data[_1965].xyz);
                        _1940 = max(_1938, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_1948, SceneEnvironment_1.gDials.data[_1965].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1959].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1959].w, length(_1974 - (SceneEnvironment_1.gDials.data[_1965].xyz * _1976))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1965].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1965].w, abs(_1976))));
                    }
                    else
                    {
                        _1940 = _1938;
                    }
                    _1938 = _1940;
                    _1939++;
                    continue;
                }
                highp vec3 _2014 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1938 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2105 = current;
                _2105.x = _2014.x;
                _2105.y = _2014.y;
                _2105.z = _2014.z;
                current = _2105;
            }
        }
    }
    rhi_FragColor = current;
}

