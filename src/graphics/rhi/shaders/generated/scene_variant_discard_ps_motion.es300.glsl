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
            highp vec2 _942;
            if (S0_UV == 1)
            {
                _942 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _942 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _942 = vUv3;
                    }
                    else
                    {
                        _942 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _942);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _942);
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
            highp vec2 _962;
            if (S1_UV == 1)
            {
                _962 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _962 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _962 = vUv3;
                    }
                    else
                    {
                        _962 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _982;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1001 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1004 = cos(_1001) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1006 = sin(_1001) * SceneMaterial_1.gStageBump.data[0].x;
                        _982 = vec4(_1004, _1006, -_1006, _1004);
                    }
                    else
                    {
                        _982 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1018 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1020 = _1018.x;
                    highp float _1023 = _1018.y;
                    uv = _962 + vec2((_982.x * _1020) + (_982.z * _1023), (_982.y * _1020) + (_982.w * _1023));
                }
                else
                {
                    uv = _962;
                }
            }
            else
            {
                uv = _962;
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
                highp vec4 _1033;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _1033 = sampled_2;
                        break;
                    }
                    float _1044 = sampled_2.w;
                    bool _1045 = _1044 > 0.5;
                    highp vec3 _1034;
                    if (_1045)
                    {
                        _1034 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
                    }
                    else
                    {
                        _1034 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
                    }
                    highp vec3 _1065 = _1034;
                    highp vec3 _1066 = sampled_2.xyz * _1065;
                    highp float _1072 = max(max(_1066.x, _1066.y), max(_1066.z, 0.001000000047497451305389404296875));
                    highp vec3 _1079 = _1066 * ((0.800000011920928955078125 * (1.0 - exp(_1072 * (-1.25)))) / _1072);
                    if (!_1045)
                    {
                        _1034 = _1079 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _1044) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _1034 = _1079;
                    }
                    _1033 = vec4(_1034 * SceneEnvironment_1.gDialTint.w, _1044);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _1033;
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
    bool _459 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_459)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1106;
            if (S2_UV == 1)
            {
                _1106 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1106 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1106 = vUv3;
                    }
                    else
                    {
                        _1106 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1126;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1145 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1148 = cos(_1145) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1150 = sin(_1145) * SceneMaterial_1.gStageBump.data[1].x;
                        _1126 = vec4(_1148, _1150, -_1150, _1148);
                    }
                    else
                    {
                        _1126 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1162 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1164 = _1162.x;
                    highp float _1167 = _1162.y;
                    uv = _1106 + vec2((_1126.x * _1164) + (_1126.z * _1167), (_1126.y * _1164) + (_1126.w * _1167));
                }
                else
                {
                    uv = _1106;
                }
            }
            else
            {
                uv = _1106;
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
    bool _510 = STAGES > 3;
    vec4 t3;
    if (_510)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1176;
            if (S3_UV == 1)
            {
                _1176 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1176 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1176 = vUv3;
                    }
                    else
                    {
                        _1176 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1196;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1215 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1218 = cos(_1215) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1220 = sin(_1215) * SceneMaterial_1.gStageBump.data[2].x;
                        _1196 = vec4(_1218, _1220, -_1220, _1218);
                    }
                    else
                    {
                        _1196 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1232 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1234 = _1232.x;
                    highp float _1237 = _1232.y;
                    uv = _1176 + vec2((_1196.x * _1234) + (_1196.z * _1237), (_1196.y * _1234) + (_1196.w * _1237));
                }
                else
                {
                    uv = _1176;
                }
            }
            else
            {
                uv = _1176;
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
    if (_459)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_510)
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
        int _1260 = S0_COLOR_ARG1 & 15;
        highp vec4 _1257;
        if (_1260 == 0)
        {
            _1257 = vDiffuse;
        }
        else
        {
            if (_1260 == 2)
            {
                _1257 = t0;
            }
            else
            {
                if (_1260 == 3)
                {
                    _1257 = r_3;
                }
                else
                {
                    _1257 = current;
                }
            }
        }
        int _1277 = S0_COLOR_ARG2 & 15;
        highp vec4 _1274;
        if (_1277 == 0)
        {
            _1274 = vDiffuse;
        }
        else
        {
            if (_1277 == 2)
            {
                _1274 = t0;
            }
            else
            {
                if (_1277 == 3)
                {
                    _1274 = r_3;
                }
                else
                {
                    _1274 = current;
                }
            }
        }
        highp vec4 _1291;
        if (S0_COLOR_OP == 2)
        {
            _1291 = _1257;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1291 = _1274;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1291 = _1257 * _1274;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1291 = (_1257 * _1274) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1291 = _1257 + _1274;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1291 = mix(_1274, _1257, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1291 = mix(_1274, _1257, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1291 = mix(_1274, _1257, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1291 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1343 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1340;
        if (_1343 == 0)
        {
            _1340 = vDiffuse;
        }
        else
        {
            if (_1343 == 2)
            {
                _1340 = t0;
            }
            else
            {
                if (_1343 == 3)
                {
                    _1340 = r_3;
                }
                else
                {
                    _1340 = current;
                }
            }
        }
        int _1360 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1357;
        if (_1360 == 0)
        {
            _1357 = vDiffuse;
        }
        else
        {
            if (_1360 == 2)
            {
                _1357 = t0;
            }
            else
            {
                if (_1360 == 3)
                {
                    _1357 = r_3;
                }
                else
                {
                    _1357 = current;
                }
            }
        }
        highp vec4 _1374;
        if (S0_ALPHA_OP == 2)
        {
            _1374 = _1340;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1374 = _1357;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1374 = _1340 * _1357;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1374 = (_1340 * _1357) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1374 = _1340 + _1357;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1374 = mix(_1357, _1340, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1374 = mix(_1357, _1340, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1374 = mix(_1357, _1340, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1374 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1291.xyz, _1374.w);
    }
    if (_220)
    {
        int _1437 = S1_COLOR_ARG1 & 15;
        highp vec4 _1434;
        if (_1437 == 0)
        {
            _1434 = vDiffuse;
        }
        else
        {
            if (_1437 == 2)
            {
                _1434 = t1;
            }
            else
            {
                if (_1437 == 3)
                {
                    _1434 = r_3;
                }
                else
                {
                    _1434 = current;
                }
            }
        }
        int _1454 = S1_COLOR_ARG2 & 15;
        highp vec4 _1451;
        if (_1454 == 0)
        {
            _1451 = vDiffuse;
        }
        else
        {
            if (_1454 == 2)
            {
                _1451 = t1;
            }
            else
            {
                if (_1454 == 3)
                {
                    _1451 = r_3;
                }
                else
                {
                    _1451 = current;
                }
            }
        }
        highp vec4 _1468;
        if (S1_COLOR_OP == 2)
        {
            _1468 = _1434;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1468 = _1451;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1468 = _1434 * _1451;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1468 = (_1434 * _1451) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1468 = _1434 + _1451;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1468 = mix(_1451, _1434, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1468 = mix(_1451, _1434, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1468 = mix(_1451, _1434, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1468 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1520 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1517;
        if (_1520 == 0)
        {
            _1517 = vDiffuse;
        }
        else
        {
            if (_1520 == 2)
            {
                _1517 = t1;
            }
            else
            {
                if (_1520 == 3)
                {
                    _1517 = r_3;
                }
                else
                {
                    _1517 = current;
                }
            }
        }
        int _1537 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1534;
        if (_1537 == 0)
        {
            _1534 = vDiffuse;
        }
        else
        {
            if (_1537 == 2)
            {
                _1534 = t1;
            }
            else
            {
                if (_1537 == 3)
                {
                    _1534 = r_3;
                }
                else
                {
                    _1534 = current;
                }
            }
        }
        highp vec4 _1551;
        if (S1_ALPHA_OP == 2)
        {
            _1551 = _1517;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1551 = _1534;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1551 = _1517 * _1534;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1551 = (_1517 * _1534) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1551 = _1517 + _1534;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1551 = mix(_1534, _1517, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1551 = mix(_1534, _1517, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1551 = mix(_1534, _1517, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1551 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1468.xyz, _1551.w);
    }
    if (_459)
    {
        int _1614 = S2_COLOR_ARG1 & 15;
        highp vec4 _1611;
        if (_1614 == 0)
        {
            _1611 = vDiffuse;
        }
        else
        {
            if (_1614 == 2)
            {
                _1611 = t2;
            }
            else
            {
                if (_1614 == 3)
                {
                    _1611 = r_3;
                }
                else
                {
                    _1611 = current;
                }
            }
        }
        int _1631 = S2_COLOR_ARG2 & 15;
        highp vec4 _1628;
        if (_1631 == 0)
        {
            _1628 = vDiffuse;
        }
        else
        {
            if (_1631 == 2)
            {
                _1628 = t2;
            }
            else
            {
                if (_1631 == 3)
                {
                    _1628 = r_3;
                }
                else
                {
                    _1628 = current;
                }
            }
        }
        highp vec4 _1645;
        if (S2_COLOR_OP == 2)
        {
            _1645 = _1611;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1645 = _1628;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1645 = _1611 * _1628;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1645 = (_1611 * _1628) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1645 = _1611 + _1628;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1645 = mix(_1628, _1611, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1645 = mix(_1628, _1611, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1645 = mix(_1628, _1611, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1645 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1697 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1694;
        if (_1697 == 0)
        {
            _1694 = vDiffuse;
        }
        else
        {
            if (_1697 == 2)
            {
                _1694 = t2;
            }
            else
            {
                if (_1697 == 3)
                {
                    _1694 = r_3;
                }
                else
                {
                    _1694 = current;
                }
            }
        }
        int _1714 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1711;
        if (_1714 == 0)
        {
            _1711 = vDiffuse;
        }
        else
        {
            if (_1714 == 2)
            {
                _1711 = t2;
            }
            else
            {
                if (_1714 == 3)
                {
                    _1711 = r_3;
                }
                else
                {
                    _1711 = current;
                }
            }
        }
        highp vec4 _1728;
        if (S2_ALPHA_OP == 2)
        {
            _1728 = _1694;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1728 = _1711;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1728 = _1694 * _1711;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1728 = (_1694 * _1711) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1728 = _1694 + _1711;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1728 = mix(_1711, _1694, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1728 = mix(_1711, _1694, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1728 = mix(_1711, _1694, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1728 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1645.xyz, _1728.w);
    }
    if (_510)
    {
        int _1791 = S3_COLOR_ARG1 & 15;
        highp vec4 _1788;
        if (_1791 == 0)
        {
            _1788 = vDiffuse;
        }
        else
        {
            if (_1791 == 2)
            {
                _1788 = t3;
            }
            else
            {
                if (_1791 == 3)
                {
                    _1788 = r_3;
                }
                else
                {
                    _1788 = current;
                }
            }
        }
        int _1808 = S3_COLOR_ARG2 & 15;
        highp vec4 _1805;
        if (_1808 == 0)
        {
            _1805 = vDiffuse;
        }
        else
        {
            if (_1808 == 2)
            {
                _1805 = t3;
            }
            else
            {
                if (_1808 == 3)
                {
                    _1805 = r_3;
                }
                else
                {
                    _1805 = current;
                }
            }
        }
        highp vec4 _1822;
        if (S3_COLOR_OP == 2)
        {
            _1822 = _1788;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1822 = _1805;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1822 = _1788 * _1805;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1822 = (_1788 * _1805) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1822 = _1788 + _1805;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1822 = mix(_1805, _1788, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1822 = mix(_1805, _1788, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1822 = mix(_1805, _1788, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1822 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1874 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1871;
        if (_1874 == 0)
        {
            _1871 = vDiffuse;
        }
        else
        {
            if (_1874 == 2)
            {
                _1871 = t3;
            }
            else
            {
                if (_1874 == 3)
                {
                    _1871 = r_3;
                }
                else
                {
                    _1871 = current;
                }
            }
        }
        int _1891 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1888;
        if (_1891 == 0)
        {
            _1888 = vDiffuse;
        }
        else
        {
            if (_1891 == 2)
            {
                _1888 = t3;
            }
            else
            {
                if (_1891 == 3)
                {
                    _1888 = r_3;
                }
                else
                {
                    _1888 = current;
                }
            }
        }
        highp vec4 _1905;
        if (S3_ALPHA_OP == 2)
        {
            _1905 = _1871;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1905 = _1888;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1905 = _1871 * _1888;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1905 = (_1871 * _1888) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1905 = _1871 + _1888;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1905 = mix(_1888, _1871, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1905 = mix(_1888, _1871, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1905 = mix(_1888, _1871, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1905 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1822.xyz, _1905.w);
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
        highp vec4 _831 = current;
        highp vec3 _1959 = clamp(_831.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2017 = _831;
        _2017.x = _1959.x;
        _2017.y = _1959.y;
        _2017.z = _1959.z;
        current = _2017;
    }
    else
    {
        highp vec4 _810 = current;
        highp vec3 _1956 = clamp(_810.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2011 = _810;
        _2011.x = _1956.x;
        _2011.y = _1956.y;
        _2011.z = _1956.z;
        current = _2011;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _853 = current;
        highp vec3 _857 = mix(r_4, _853.xyz, vec3(vFog));
        highp vec4 _2023 = _853;
        _2023.x = _857.x;
        _2023.y = _857.y;
        _2023.z = _857.z;
        current = _2023;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

