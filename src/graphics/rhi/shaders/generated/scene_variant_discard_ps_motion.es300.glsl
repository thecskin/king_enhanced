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
            highp vec2 _1050;
            if (S0_UV == 1)
            {
                _1050 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1050 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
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
                highp vec4 sampled = texture(tex0Full, _1050);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _1050);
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
            highp vec2 _1070;
            if (S1_UV == 1)
            {
                _1070 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1070 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1070 = vUv3;
                    }
                    else
                    {
                        _1070 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _1090;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1109 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1112 = cos(_1109) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1114 = sin(_1109) * SceneMaterial_1.gStageBump.data[0].x;
                        _1090 = vec4(_1112, _1114, -_1114, _1112);
                    }
                    else
                    {
                        _1090 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1126 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1128 = _1126.x;
                    highp float _1131 = _1126.y;
                    uv = _1070 + vec2((_1090.x * _1128) + (_1090.z * _1131), (_1090.y * _1128) + (_1090.w * _1131));
                }
                else
                {
                    uv = _1070;
                }
            }
            else
            {
                uv = _1070;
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
            highp vec2 _1140;
            if (S2_UV == 1)
            {
                _1140 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1140 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1140 = vUv3;
                    }
                    else
                    {
                        _1140 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1160;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1179 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1182 = cos(_1179) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1184 = sin(_1179) * SceneMaterial_1.gStageBump.data[1].x;
                        _1160 = vec4(_1182, _1184, -_1184, _1182);
                    }
                    else
                    {
                        _1160 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1196 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1198 = _1196.x;
                    highp float _1201 = _1196.y;
                    uv = _1140 + vec2((_1160.x * _1198) + (_1160.z * _1201), (_1160.y * _1198) + (_1160.w * _1201));
                }
                else
                {
                    uv = _1140;
                }
            }
            else
            {
                uv = _1140;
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
            highp vec2 _1210;
            if (S3_UV == 1)
            {
                _1210 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1210 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1210 = vUv3;
                    }
                    else
                    {
                        _1210 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1230;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1249 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1252 = cos(_1249) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1254 = sin(_1249) * SceneMaterial_1.gStageBump.data[2].x;
                        _1230 = vec4(_1252, _1254, -_1254, _1252);
                    }
                    else
                    {
                        _1230 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1266 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1268 = _1266.x;
                    highp float _1271 = _1266.y;
                    uv = _1210 + vec2((_1230.x * _1268) + (_1230.z * _1271), (_1230.y * _1268) + (_1230.w * _1271));
                }
                else
                {
                    uv = _1210;
                }
            }
            else
            {
                uv = _1210;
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
        int _1294 = S0_COLOR_ARG1 & 15;
        highp vec4 _1291;
        if (_1294 == 0)
        {
            _1291 = vDiffuse;
        }
        else
        {
            if (_1294 == 2)
            {
                _1291 = t0;
            }
            else
            {
                if (_1294 == 3)
                {
                    _1291 = r_3;
                }
                else
                {
                    _1291 = current;
                }
            }
        }
        int _1311 = S0_COLOR_ARG2 & 15;
        highp vec4 _1308;
        if (_1311 == 0)
        {
            _1308 = vDiffuse;
        }
        else
        {
            if (_1311 == 2)
            {
                _1308 = t0;
            }
            else
            {
                if (_1311 == 3)
                {
                    _1308 = r_3;
                }
                else
                {
                    _1308 = current;
                }
            }
        }
        highp vec4 _1325;
        if (S0_COLOR_OP == 2)
        {
            _1325 = _1291;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1325 = _1308;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1325 = _1291 * _1308;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1325 = (_1291 * _1308) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1325 = _1291 + _1308;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1325 = mix(_1308, _1291, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1325 = mix(_1308, _1291, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1325 = mix(_1308, _1291, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1325 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1377 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1374;
        if (_1377 == 0)
        {
            _1374 = vDiffuse;
        }
        else
        {
            if (_1377 == 2)
            {
                _1374 = t0;
            }
            else
            {
                if (_1377 == 3)
                {
                    _1374 = r_3;
                }
                else
                {
                    _1374 = current;
                }
            }
        }
        int _1394 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1391;
        if (_1394 == 0)
        {
            _1391 = vDiffuse;
        }
        else
        {
            if (_1394 == 2)
            {
                _1391 = t0;
            }
            else
            {
                if (_1394 == 3)
                {
                    _1391 = r_3;
                }
                else
                {
                    _1391 = current;
                }
            }
        }
        highp vec4 _1408;
        if (S0_ALPHA_OP == 2)
        {
            _1408 = _1374;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1408 = _1391;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1408 = _1374 * _1391;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1408 = (_1374 * _1391) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1408 = _1374 + _1391;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1408 = mix(_1391, _1374, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1408 = mix(_1391, _1374, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1408 = mix(_1391, _1374, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1408 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1325.xyz, _1408.w);
    }
    if (_226)
    {
        int _1471 = S1_COLOR_ARG1 & 15;
        highp vec4 _1468;
        if (_1471 == 0)
        {
            _1468 = vDiffuse;
        }
        else
        {
            if (_1471 == 2)
            {
                _1468 = t1;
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
        int _1488 = S1_COLOR_ARG2 & 15;
        highp vec4 _1485;
        if (_1488 == 0)
        {
            _1485 = vDiffuse;
        }
        else
        {
            if (_1488 == 2)
            {
                _1485 = t1;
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
        if (S1_COLOR_OP == 2)
        {
            _1502 = _1468;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1502 = _1485;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1502 = _1468 * _1485;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1502 = (_1468 * _1485) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1502 = _1468 + _1485;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1502 = mix(_1485, _1468, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1502 = mix(_1485, _1468, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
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
        int _1554 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1551;
        if (_1554 == 0)
        {
            _1551 = vDiffuse;
        }
        else
        {
            if (_1554 == 2)
            {
                _1551 = t1;
            }
            else
            {
                if (_1554 == 3)
                {
                    _1551 = r_3;
                }
                else
                {
                    _1551 = current;
                }
            }
        }
        int _1571 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1568;
        if (_1571 == 0)
        {
            _1568 = vDiffuse;
        }
        else
        {
            if (_1571 == 2)
            {
                _1568 = t1;
            }
            else
            {
                if (_1571 == 3)
                {
                    _1568 = r_3;
                }
                else
                {
                    _1568 = current;
                }
            }
        }
        highp vec4 _1585;
        if (S1_ALPHA_OP == 2)
        {
            _1585 = _1551;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1585 = _1568;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1585 = _1551 * _1568;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1585 = (_1551 * _1568) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1585 = _1551 + _1568;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1585 = mix(_1568, _1551, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1585 = mix(_1568, _1551, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1585 = mix(_1568, _1551, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1585 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1502.xyz, _1585.w);
    }
    if (_359)
    {
        int _1648 = S2_COLOR_ARG1 & 15;
        highp vec4 _1645;
        if (_1648 == 0)
        {
            _1645 = vDiffuse;
        }
        else
        {
            if (_1648 == 2)
            {
                _1645 = t2;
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
        int _1665 = S2_COLOR_ARG2 & 15;
        highp vec4 _1662;
        if (_1665 == 0)
        {
            _1662 = vDiffuse;
        }
        else
        {
            if (_1665 == 2)
            {
                _1662 = t2;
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
        if (S2_COLOR_OP == 2)
        {
            _1679 = _1645;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1679 = _1662;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1679 = _1645 * _1662;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1679 = (_1645 * _1662) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1679 = _1645 + _1662;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1679 = mix(_1662, _1645, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1679 = mix(_1662, _1645, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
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
        int _1731 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1728;
        if (_1731 == 0)
        {
            _1728 = vDiffuse;
        }
        else
        {
            if (_1731 == 2)
            {
                _1728 = t2;
            }
            else
            {
                if (_1731 == 3)
                {
                    _1728 = r_3;
                }
                else
                {
                    _1728 = current;
                }
            }
        }
        int _1748 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1745;
        if (_1748 == 0)
        {
            _1745 = vDiffuse;
        }
        else
        {
            if (_1748 == 2)
            {
                _1745 = t2;
            }
            else
            {
                if (_1748 == 3)
                {
                    _1745 = r_3;
                }
                else
                {
                    _1745 = current;
                }
            }
        }
        highp vec4 _1762;
        if (S2_ALPHA_OP == 2)
        {
            _1762 = _1728;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1762 = _1745;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1762 = _1728 * _1745;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1762 = (_1728 * _1745) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1762 = _1728 + _1745;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1762 = mix(_1745, _1728, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1762 = mix(_1745, _1728, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1762 = mix(_1745, _1728, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1762 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1679.xyz, _1762.w);
    }
    if (_410)
    {
        int _1825 = S3_COLOR_ARG1 & 15;
        highp vec4 _1822;
        if (_1825 == 0)
        {
            _1822 = vDiffuse;
        }
        else
        {
            if (_1825 == 2)
            {
                _1822 = t3;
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
        int _1842 = S3_COLOR_ARG2 & 15;
        highp vec4 _1839;
        if (_1842 == 0)
        {
            _1839 = vDiffuse;
        }
        else
        {
            if (_1842 == 2)
            {
                _1839 = t3;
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
        if (S3_COLOR_OP == 2)
        {
            _1856 = _1822;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1856 = _1839;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1856 = _1822 * _1839;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1856 = (_1822 * _1839) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1856 = _1822 + _1839;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1856 = mix(_1839, _1822, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1856 = mix(_1839, _1822, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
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
        int _1908 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1905;
        if (_1908 == 0)
        {
            _1905 = vDiffuse;
        }
        else
        {
            if (_1908 == 2)
            {
                _1905 = t3;
            }
            else
            {
                if (_1908 == 3)
                {
                    _1905 = r_3;
                }
                else
                {
                    _1905 = current;
                }
            }
        }
        int _1925 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1922;
        if (_1925 == 0)
        {
            _1922 = vDiffuse;
        }
        else
        {
            if (_1925 == 2)
            {
                _1922 = t3;
            }
            else
            {
                if (_1925 == 3)
                {
                    _1922 = r_3;
                }
                else
                {
                    _1922 = current;
                }
            }
        }
        highp vec4 _1939;
        if (S3_ALPHA_OP == 2)
        {
            _1939 = _1905;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1939 = _1922;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1939 = _1905 * _1922;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1939 = (_1905 * _1922) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1939 = _1905 + _1922;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1939 = mix(_1922, _1905, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1939 = mix(_1922, _1905, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1939 = mix(_1922, _1905, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1939 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1856.xyz, _1939.w);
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
        highp vec3 _1994 = clamp(_734.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2194 = _734;
        _2194.x = _1994.x;
        _2194.y = _1994.y;
        _2194.z = _1994.z;
        current = _2194;
    }
    else
    {
        highp vec4 _713 = current;
        highp vec3 _1991 = clamp(_713.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2188 = _713;
        _2188.x = _1991.x;
        _2188.y = _1991.y;
        _2188.z = _1991.z;
        current = _2188;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _767 = current;
        highp vec3 _771 = mix(r_4, _767.xyz, vec3(vFog));
        highp vec4 _2200 = _767;
        _2200.x = _771.x;
        _2200.y = _771.y;
        _2200.z = _771.z;
        current = _2200;
    }
    if (_143)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2099 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2103 = _2099.xyz / vec3(_2099.w);
                highp vec3 _2135 = dFdx(_2103);
                highp vec3 _2138 = dFdy(_2103);
                highp vec3 _2005 = normalize(cross(_2135, _2138));
                highp float _1995 = 0.0;
                int _1996 = 0;
                highp float _1997;
                for (;;)
                {
                    if (!(_1996 < 3))
                    {
                        break;
                    }
                    int _2016 = 2 * _1996;
                    int _2022 = (2 * _1996) + 1;
                    if (SceneEnvironment_1.gDials.data[_2016].w > 0.0)
                    {
                        highp vec3 _2031 = _2103 - SceneEnvironment_1.gDials.data[_2016].xyz;
                        highp float _2033 = dot(_2031, SceneEnvironment_1.gDials.data[_2022].xyz);
                        _1997 = max(_1995, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_2005, SceneEnvironment_1.gDials.data[_2022].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2016].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_2016].w, length(_2031 - (SceneEnvironment_1.gDials.data[_2022].xyz * _2033))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_2022].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_2022].w, abs(_2033))));
                    }
                    else
                    {
                        _1997 = _1995;
                    }
                    _1995 = _1997;
                    _1996++;
                    continue;
                }
                highp vec3 _2071 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1995 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2205 = current;
                _2205.x = _2071.x;
                _2205.y = _2071.y;
                _2205.z = _2071.z;
                current = _2205;
            }
        }
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

