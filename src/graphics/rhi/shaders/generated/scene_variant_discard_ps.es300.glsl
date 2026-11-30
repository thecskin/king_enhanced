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
            highp vec2 _973;
            if (S0_UV == 1)
            {
                _973 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _973 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _973 = vUv3;
                    }
                    else
                    {
                        _973 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _973);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _973);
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
            highp vec2 _993;
            if (S1_UV == 1)
            {
                _993 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _993 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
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
                if (S0_TEX != 0)
                {
                    highp vec4 _1013;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1032 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1035 = cos(_1032) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1037 = sin(_1032) * SceneMaterial_1.gStageBump.data[0].x;
                        _1013 = vec4(_1035, _1037, -_1037, _1035);
                    }
                    else
                    {
                        _1013 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1049 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1051 = _1049.x;
                    highp float _1054 = _1049.y;
                    uv = _993 + vec2((_1013.x * _1051) + (_1013.z * _1054), (_1013.y * _1051) + (_1013.w * _1054));
                }
                else
                {
                    uv = _993;
                }
            }
            else
            {
                uv = _993;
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
            highp vec2 _1063;
            if (S2_UV == 1)
            {
                _1063 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1063 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1063 = vUv3;
                    }
                    else
                    {
                        _1063 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1083;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1102 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1105 = cos(_1102) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1107 = sin(_1102) * SceneMaterial_1.gStageBump.data[1].x;
                        _1083 = vec4(_1105, _1107, -_1107, _1105);
                    }
                    else
                    {
                        _1083 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1119 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1121 = _1119.x;
                    highp float _1124 = _1119.y;
                    uv = _1063 + vec2((_1083.x * _1121) + (_1083.z * _1124), (_1083.y * _1121) + (_1083.w * _1124));
                }
                else
                {
                    uv = _1063;
                }
            }
            else
            {
                uv = _1063;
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
            highp vec2 _1133;
            if (S3_UV == 1)
            {
                _1133 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1133 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1133 = vUv3;
                    }
                    else
                    {
                        _1133 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1153;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1172 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1175 = cos(_1172) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1177 = sin(_1172) * SceneMaterial_1.gStageBump.data[2].x;
                        _1153 = vec4(_1175, _1177, -_1177, _1175);
                    }
                    else
                    {
                        _1153 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1189 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1191 = _1189.x;
                    highp float _1194 = _1189.y;
                    uv = _1133 + vec2((_1153.x * _1191) + (_1153.z * _1194), (_1153.y * _1191) + (_1153.w * _1194));
                }
                else
                {
                    uv = _1133;
                }
            }
            else
            {
                uv = _1133;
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
        int _1217 = S0_COLOR_ARG1 & 15;
        highp vec4 _1214;
        if (_1217 == 0)
        {
            _1214 = vDiffuse;
        }
        else
        {
            if (_1217 == 2)
            {
                _1214 = t0;
            }
            else
            {
                if (_1217 == 3)
                {
                    _1214 = r_3;
                }
                else
                {
                    _1214 = current;
                }
            }
        }
        int _1234 = S0_COLOR_ARG2 & 15;
        highp vec4 _1231;
        if (_1234 == 0)
        {
            _1231 = vDiffuse;
        }
        else
        {
            if (_1234 == 2)
            {
                _1231 = t0;
            }
            else
            {
                if (_1234 == 3)
                {
                    _1231 = r_3;
                }
                else
                {
                    _1231 = current;
                }
            }
        }
        highp vec4 _1248;
        if (S0_COLOR_OP == 2)
        {
            _1248 = _1214;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1248 = _1231;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1248 = _1214 * _1231;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1248 = (_1214 * _1231) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1248 = _1214 + _1231;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1248 = mix(_1231, _1214, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1248 = mix(_1231, _1214, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1248 = mix(_1231, _1214, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1248 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1300 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1297;
        if (_1300 == 0)
        {
            _1297 = vDiffuse;
        }
        else
        {
            if (_1300 == 2)
            {
                _1297 = t0;
            }
            else
            {
                if (_1300 == 3)
                {
                    _1297 = r_3;
                }
                else
                {
                    _1297 = current;
                }
            }
        }
        int _1317 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1314;
        if (_1317 == 0)
        {
            _1314 = vDiffuse;
        }
        else
        {
            if (_1317 == 2)
            {
                _1314 = t0;
            }
            else
            {
                if (_1317 == 3)
                {
                    _1314 = r_3;
                }
                else
                {
                    _1314 = current;
                }
            }
        }
        highp vec4 _1331;
        if (S0_ALPHA_OP == 2)
        {
            _1331 = _1297;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1331 = _1314;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1331 = _1297 * _1314;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1331 = (_1297 * _1314) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1331 = _1297 + _1314;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1331 = mix(_1314, _1297, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1331 = mix(_1314, _1297, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1331 = mix(_1314, _1297, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1331 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1248.xyz, _1331.w);
    }
    if (_222)
    {
        int _1394 = S1_COLOR_ARG1 & 15;
        highp vec4 _1391;
        if (_1394 == 0)
        {
            _1391 = vDiffuse;
        }
        else
        {
            if (_1394 == 2)
            {
                _1391 = t1;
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
        int _1411 = S1_COLOR_ARG2 & 15;
        highp vec4 _1408;
        if (_1411 == 0)
        {
            _1408 = vDiffuse;
        }
        else
        {
            if (_1411 == 2)
            {
                _1408 = t1;
            }
            else
            {
                if (_1411 == 3)
                {
                    _1408 = r_3;
                }
                else
                {
                    _1408 = current;
                }
            }
        }
        highp vec4 _1425;
        if (S1_COLOR_OP == 2)
        {
            _1425 = _1391;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1425 = _1408;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1425 = _1391 * _1408;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1425 = (_1391 * _1408) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1425 = _1391 + _1408;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1425 = mix(_1408, _1391, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1425 = mix(_1408, _1391, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1425 = mix(_1408, _1391, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1425 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1477 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1474;
        if (_1477 == 0)
        {
            _1474 = vDiffuse;
        }
        else
        {
            if (_1477 == 2)
            {
                _1474 = t1;
            }
            else
            {
                if (_1477 == 3)
                {
                    _1474 = r_3;
                }
                else
                {
                    _1474 = current;
                }
            }
        }
        int _1494 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1491;
        if (_1494 == 0)
        {
            _1491 = vDiffuse;
        }
        else
        {
            if (_1494 == 2)
            {
                _1491 = t1;
            }
            else
            {
                if (_1494 == 3)
                {
                    _1491 = r_3;
                }
                else
                {
                    _1491 = current;
                }
            }
        }
        highp vec4 _1508;
        if (S1_ALPHA_OP == 2)
        {
            _1508 = _1474;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1508 = _1491;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1508 = _1474 * _1491;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1508 = (_1474 * _1491) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1508 = _1474 + _1491;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1508 = mix(_1491, _1474, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1508 = mix(_1491, _1474, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1508 = mix(_1491, _1474, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1508 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1425.xyz, _1508.w);
    }
    if (_355)
    {
        int _1571 = S2_COLOR_ARG1 & 15;
        highp vec4 _1568;
        if (_1571 == 0)
        {
            _1568 = vDiffuse;
        }
        else
        {
            if (_1571 == 2)
            {
                _1568 = t2;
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
        int _1588 = S2_COLOR_ARG2 & 15;
        highp vec4 _1585;
        if (_1588 == 0)
        {
            _1585 = vDiffuse;
        }
        else
        {
            if (_1588 == 2)
            {
                _1585 = t2;
            }
            else
            {
                if (_1588 == 3)
                {
                    _1585 = r_3;
                }
                else
                {
                    _1585 = current;
                }
            }
        }
        highp vec4 _1602;
        if (S2_COLOR_OP == 2)
        {
            _1602 = _1568;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1602 = _1585;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1602 = _1568 * _1585;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1602 = (_1568 * _1585) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1602 = _1568 + _1585;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1602 = mix(_1585, _1568, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1602 = mix(_1585, _1568, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1602 = mix(_1585, _1568, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1602 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1654 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1651;
        if (_1654 == 0)
        {
            _1651 = vDiffuse;
        }
        else
        {
            if (_1654 == 2)
            {
                _1651 = t2;
            }
            else
            {
                if (_1654 == 3)
                {
                    _1651 = r_3;
                }
                else
                {
                    _1651 = current;
                }
            }
        }
        int _1671 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1668;
        if (_1671 == 0)
        {
            _1668 = vDiffuse;
        }
        else
        {
            if (_1671 == 2)
            {
                _1668 = t2;
            }
            else
            {
                if (_1671 == 3)
                {
                    _1668 = r_3;
                }
                else
                {
                    _1668 = current;
                }
            }
        }
        highp vec4 _1685;
        if (S2_ALPHA_OP == 2)
        {
            _1685 = _1651;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1685 = _1668;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1685 = _1651 * _1668;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1685 = (_1651 * _1668) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1685 = _1651 + _1668;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1685 = mix(_1668, _1651, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1685 = mix(_1668, _1651, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1685 = mix(_1668, _1651, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1685 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1602.xyz, _1685.w);
    }
    if (_406)
    {
        int _1748 = S3_COLOR_ARG1 & 15;
        highp vec4 _1745;
        if (_1748 == 0)
        {
            _1745 = vDiffuse;
        }
        else
        {
            if (_1748 == 2)
            {
                _1745 = t3;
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
        int _1765 = S3_COLOR_ARG2 & 15;
        highp vec4 _1762;
        if (_1765 == 0)
        {
            _1762 = vDiffuse;
        }
        else
        {
            if (_1765 == 2)
            {
                _1762 = t3;
            }
            else
            {
                if (_1765 == 3)
                {
                    _1762 = r_3;
                }
                else
                {
                    _1762 = current;
                }
            }
        }
        highp vec4 _1779;
        if (S3_COLOR_OP == 2)
        {
            _1779 = _1745;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1779 = _1762;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1779 = _1745 * _1762;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1779 = (_1745 * _1762) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1779 = _1745 + _1762;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1779 = mix(_1762, _1745, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1779 = mix(_1762, _1745, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1779 = mix(_1762, _1745, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1779 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1831 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1828;
        if (_1831 == 0)
        {
            _1828 = vDiffuse;
        }
        else
        {
            if (_1831 == 2)
            {
                _1828 = t3;
            }
            else
            {
                if (_1831 == 3)
                {
                    _1828 = r_3;
                }
                else
                {
                    _1828 = current;
                }
            }
        }
        int _1848 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1845;
        if (_1848 == 0)
        {
            _1845 = vDiffuse;
        }
        else
        {
            if (_1848 == 2)
            {
                _1845 = t3;
            }
            else
            {
                if (_1848 == 3)
                {
                    _1845 = r_3;
                }
                else
                {
                    _1845 = current;
                }
            }
        }
        highp vec4 _1862;
        if (S3_ALPHA_OP == 2)
        {
            _1862 = _1828;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1862 = _1845;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1862 = _1828 * _1845;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1862 = (_1828 * _1845) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1862 = _1828 + _1845;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1862 = mix(_1845, _1828, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1862 = mix(_1845, _1828, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1862 = mix(_1845, _1828, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1862 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1779.xyz, _1862.w);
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
        highp vec3 _1917 = clamp(_730.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2060 = _730;
        _2060.x = _1917.x;
        _2060.y = _1917.y;
        _2060.z = _1917.z;
        current = _2060;
    }
    else
    {
        highp vec4 _709 = current;
        highp vec3 _1914 = clamp(_709.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2054 = _709;
        _2054.x = _1914.x;
        _2054.y = _1914.y;
        _2054.z = _1914.z;
        current = _2054;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _763 = current;
        highp vec3 _767 = mix(r_4, _763.xyz, vec3(vFog));
        highp vec4 _2066 = _763;
        _2066.x = _767.x;
        _2066.y = _767.y;
        _2066.z = _767.z;
        current = _2066;
    }
    if (_139)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _2014 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _2018 = _2014.xyz / vec3(_2014.w);
                highp float _1918 = 0.0;
                int _1919 = 0;
                highp float _1920;
                for (;;)
                {
                    if (!(_1919 < 3))
                    {
                        break;
                    }
                    int _1935 = 2 * _1919;
                    int _1941 = (2 * _1919) + 1;
                    if (SceneEnvironment_1.gDials.data[_1935].w > 0.0)
                    {
                        highp vec3 _1950 = _2018 - SceneEnvironment_1.gDials.data[_1935].xyz;
                        highp float _1952 = dot(_1950, SceneEnvironment_1.gDials.data[_1941].xyz);
                        _1920 = max(_1918, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1935].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1935].w, length(_1950 - (SceneEnvironment_1.gDials.data[_1941].xyz * _1952)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1941].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1941].w, abs(_1952))));
                    }
                    else
                    {
                        _1920 = _1918;
                    }
                    _1918 = _1920;
                    _1919++;
                    continue;
                }
                highp vec3 _1986 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1918 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2071 = current;
                _2071.x = _1986.x;
                _2071.y = _1986.y;
                _2071.z = _1986.z;
                current = _2071;
            }
        }
    }
    rhi_FragColor = current;
}

