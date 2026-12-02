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
            highp vec2 _884;
            if (S0_UV == 1)
            {
                _884 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _884 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _884 = vUv3;
                    }
                    else
                    {
                        _884 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _884);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _884);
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
    highp vec4 t1;
    highp vec2 uv;
    if (_216)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _904;
            if (S1_UV == 1)
            {
                _904 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _904 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _904 = vUv3;
                    }
                    else
                    {
                        _904 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _924;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _943 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _946 = cos(_943) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _948 = sin(_943) * SceneMaterial_1.gStageBump.data[0].x;
                        _924 = vec4(_946, _948, -_948, _946);
                    }
                    else
                    {
                        _924 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _960 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _962 = _960.x;
                    highp float _965 = _960.y;
                    uv = _904 + vec2((_924.x * _962) + (_924.z * _965), (_924.y * _962) + (_924.w * _965));
                }
                else
                {
                    uv = _904;
                }
            }
            else
            {
                uv = _904;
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
                highp vec4 _975;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _975 = sampled_2;
                        break;
                    }
                    float _986 = sampled_2.w;
                    bool _987 = _986 > 0.5;
                    highp vec3 _976;
                    if (_987)
                    {
                        _976 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
                    }
                    else
                    {
                        _976 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
                    }
                    highp vec3 _1007 = _976;
                    highp vec3 _1008 = sampled_2.xyz * _1007;
                    highp float _1014 = max(max(_1008.x, _1008.y), max(_1008.z, 0.001000000047497451305389404296875));
                    highp vec3 _1021 = _1008 * ((0.800000011920928955078125 * (1.0 - exp(_1014 * (-1.25)))) / _1014);
                    if (!_987)
                    {
                        _976 = _1021 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _986) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _976 = _1021;
                    }
                    _975 = vec4(_976 * SceneEnvironment_1.gDialTint.w, _986);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _975;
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
    bool _455 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_455)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1048;
            if (S2_UV == 1)
            {
                _1048 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1048 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1048 = vUv3;
                    }
                    else
                    {
                        _1048 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1068;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1087 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1090 = cos(_1087) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1092 = sin(_1087) * SceneMaterial_1.gStageBump.data[1].x;
                        _1068 = vec4(_1090, _1092, -_1092, _1090);
                    }
                    else
                    {
                        _1068 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1104 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1106 = _1104.x;
                    highp float _1109 = _1104.y;
                    uv = _1048 + vec2((_1068.x * _1106) + (_1068.z * _1109), (_1068.y * _1106) + (_1068.w * _1109));
                }
                else
                {
                    uv = _1048;
                }
            }
            else
            {
                uv = _1048;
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
    bool _506 = STAGES > 3;
    vec4 t3;
    if (_506)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1118;
            if (S3_UV == 1)
            {
                _1118 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1118 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1118 = vUv3;
                    }
                    else
                    {
                        _1118 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1138;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1157 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1160 = cos(_1157) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1162 = sin(_1157) * SceneMaterial_1.gStageBump.data[2].x;
                        _1138 = vec4(_1160, _1162, -_1162, _1160);
                    }
                    else
                    {
                        _1138 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1174 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1176 = _1174.x;
                    highp float _1179 = _1174.y;
                    uv = _1118 + vec2((_1138.x * _1176) + (_1138.z * _1179), (_1138.y * _1176) + (_1138.w * _1179));
                }
                else
                {
                    uv = _1118;
                }
            }
            else
            {
                uv = _1118;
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
    if (_133)
    {
        if (S0_TEX == 2)
        {
            if (t0.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_216)
    {
        if (S1_TEX == 2)
        {
            if (t1.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_455)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_506)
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
    if (_133)
    {
        int _1202 = S0_COLOR_ARG1 & 15;
        highp vec4 _1199;
        if (_1202 == 0)
        {
            _1199 = vDiffuse;
        }
        else
        {
            if (_1202 == 2)
            {
                _1199 = t0;
            }
            else
            {
                if (_1202 == 3)
                {
                    _1199 = r_3;
                }
                else
                {
                    _1199 = current;
                }
            }
        }
        int _1219 = S0_COLOR_ARG2 & 15;
        highp vec4 _1216;
        if (_1219 == 0)
        {
            _1216 = vDiffuse;
        }
        else
        {
            if (_1219 == 2)
            {
                _1216 = t0;
            }
            else
            {
                if (_1219 == 3)
                {
                    _1216 = r_3;
                }
                else
                {
                    _1216 = current;
                }
            }
        }
        highp vec4 _1233;
        if (S0_COLOR_OP == 2)
        {
            _1233 = _1199;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1233 = _1216;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1233 = _1199 * _1216;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1233 = (_1199 * _1216) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1233 = _1199 + _1216;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1233 = mix(_1216, _1199, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1233 = mix(_1216, _1199, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1233 = mix(_1216, _1199, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1233 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1285 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1282;
        if (_1285 == 0)
        {
            _1282 = vDiffuse;
        }
        else
        {
            if (_1285 == 2)
            {
                _1282 = t0;
            }
            else
            {
                if (_1285 == 3)
                {
                    _1282 = r_3;
                }
                else
                {
                    _1282 = current;
                }
            }
        }
        int _1302 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1299;
        if (_1302 == 0)
        {
            _1299 = vDiffuse;
        }
        else
        {
            if (_1302 == 2)
            {
                _1299 = t0;
            }
            else
            {
                if (_1302 == 3)
                {
                    _1299 = r_3;
                }
                else
                {
                    _1299 = current;
                }
            }
        }
        highp vec4 _1316;
        if (S0_ALPHA_OP == 2)
        {
            _1316 = _1282;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1316 = _1299;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1316 = _1282 * _1299;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1316 = (_1282 * _1299) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1316 = _1282 + _1299;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1316 = mix(_1299, _1282, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1316 = mix(_1299, _1282, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1316 = mix(_1299, _1282, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1316 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1233.xyz, _1316.w);
    }
    if (_216)
    {
        int _1379 = S1_COLOR_ARG1 & 15;
        highp vec4 _1376;
        if (_1379 == 0)
        {
            _1376 = vDiffuse;
        }
        else
        {
            if (_1379 == 2)
            {
                _1376 = t1;
            }
            else
            {
                if (_1379 == 3)
                {
                    _1376 = r_3;
                }
                else
                {
                    _1376 = current;
                }
            }
        }
        int _1396 = S1_COLOR_ARG2 & 15;
        highp vec4 _1393;
        if (_1396 == 0)
        {
            _1393 = vDiffuse;
        }
        else
        {
            if (_1396 == 2)
            {
                _1393 = t1;
            }
            else
            {
                if (_1396 == 3)
                {
                    _1393 = r_3;
                }
                else
                {
                    _1393 = current;
                }
            }
        }
        highp vec4 _1410;
        if (S1_COLOR_OP == 2)
        {
            _1410 = _1376;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1410 = _1393;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1410 = _1376 * _1393;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1410 = (_1376 * _1393) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1410 = _1376 + _1393;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1410 = mix(_1393, _1376, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1410 = mix(_1393, _1376, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1410 = mix(_1393, _1376, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1410 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1462 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1459;
        if (_1462 == 0)
        {
            _1459 = vDiffuse;
        }
        else
        {
            if (_1462 == 2)
            {
                _1459 = t1;
            }
            else
            {
                if (_1462 == 3)
                {
                    _1459 = r_3;
                }
                else
                {
                    _1459 = current;
                }
            }
        }
        int _1479 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1476;
        if (_1479 == 0)
        {
            _1476 = vDiffuse;
        }
        else
        {
            if (_1479 == 2)
            {
                _1476 = t1;
            }
            else
            {
                if (_1479 == 3)
                {
                    _1476 = r_3;
                }
                else
                {
                    _1476 = current;
                }
            }
        }
        highp vec4 _1493;
        if (S1_ALPHA_OP == 2)
        {
            _1493 = _1459;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1493 = _1476;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1493 = _1459 * _1476;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1493 = (_1459 * _1476) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1493 = _1459 + _1476;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1493 = mix(_1476, _1459, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1493 = mix(_1476, _1459, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1493 = mix(_1476, _1459, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1493 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1410.xyz, _1493.w);
    }
    if (_455)
    {
        int _1556 = S2_COLOR_ARG1 & 15;
        highp vec4 _1553;
        if (_1556 == 0)
        {
            _1553 = vDiffuse;
        }
        else
        {
            if (_1556 == 2)
            {
                _1553 = t2;
            }
            else
            {
                if (_1556 == 3)
                {
                    _1553 = r_3;
                }
                else
                {
                    _1553 = current;
                }
            }
        }
        int _1573 = S2_COLOR_ARG2 & 15;
        highp vec4 _1570;
        if (_1573 == 0)
        {
            _1570 = vDiffuse;
        }
        else
        {
            if (_1573 == 2)
            {
                _1570 = t2;
            }
            else
            {
                if (_1573 == 3)
                {
                    _1570 = r_3;
                }
                else
                {
                    _1570 = current;
                }
            }
        }
        highp vec4 _1587;
        if (S2_COLOR_OP == 2)
        {
            _1587 = _1553;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1587 = _1570;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1587 = _1553 * _1570;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1587 = (_1553 * _1570) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1587 = _1553 + _1570;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1587 = mix(_1570, _1553, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1587 = mix(_1570, _1553, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1587 = mix(_1570, _1553, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1587 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1639 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1636;
        if (_1639 == 0)
        {
            _1636 = vDiffuse;
        }
        else
        {
            if (_1639 == 2)
            {
                _1636 = t2;
            }
            else
            {
                if (_1639 == 3)
                {
                    _1636 = r_3;
                }
                else
                {
                    _1636 = current;
                }
            }
        }
        int _1656 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1653;
        if (_1656 == 0)
        {
            _1653 = vDiffuse;
        }
        else
        {
            if (_1656 == 2)
            {
                _1653 = t2;
            }
            else
            {
                if (_1656 == 3)
                {
                    _1653 = r_3;
                }
                else
                {
                    _1653 = current;
                }
            }
        }
        highp vec4 _1670;
        if (S2_ALPHA_OP == 2)
        {
            _1670 = _1636;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1670 = _1653;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1670 = _1636 * _1653;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1670 = (_1636 * _1653) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1670 = _1636 + _1653;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1670 = mix(_1653, _1636, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1670 = mix(_1653, _1636, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1670 = mix(_1653, _1636, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1670 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1587.xyz, _1670.w);
    }
    if (_506)
    {
        int _1733 = S3_COLOR_ARG1 & 15;
        highp vec4 _1730;
        if (_1733 == 0)
        {
            _1730 = vDiffuse;
        }
        else
        {
            if (_1733 == 2)
            {
                _1730 = t3;
            }
            else
            {
                if (_1733 == 3)
                {
                    _1730 = r_3;
                }
                else
                {
                    _1730 = current;
                }
            }
        }
        int _1750 = S3_COLOR_ARG2 & 15;
        highp vec4 _1747;
        if (_1750 == 0)
        {
            _1747 = vDiffuse;
        }
        else
        {
            if (_1750 == 2)
            {
                _1747 = t3;
            }
            else
            {
                if (_1750 == 3)
                {
                    _1747 = r_3;
                }
                else
                {
                    _1747 = current;
                }
            }
        }
        highp vec4 _1764;
        if (S3_COLOR_OP == 2)
        {
            _1764 = _1730;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1764 = _1747;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1764 = _1730 * _1747;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1764 = (_1730 * _1747) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1764 = _1730 + _1747;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1764 = mix(_1747, _1730, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1764 = mix(_1747, _1730, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1764 = mix(_1747, _1730, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1764 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1816 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1813;
        if (_1816 == 0)
        {
            _1813 = vDiffuse;
        }
        else
        {
            if (_1816 == 2)
            {
                _1813 = t3;
            }
            else
            {
                if (_1816 == 3)
                {
                    _1813 = r_3;
                }
                else
                {
                    _1813 = current;
                }
            }
        }
        int _1833 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1830;
        if (_1833 == 0)
        {
            _1830 = vDiffuse;
        }
        else
        {
            if (_1833 == 2)
            {
                _1830 = t3;
            }
            else
            {
                if (_1833 == 3)
                {
                    _1830 = r_3;
                }
                else
                {
                    _1830 = current;
                }
            }
        }
        highp vec4 _1847;
        if (S3_ALPHA_OP == 2)
        {
            _1847 = _1813;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1847 = _1830;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1847 = _1813 * _1830;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1847 = (_1813 * _1830) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1847 = _1813 + _1830;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1847 = mix(_1830, _1813, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1847 = mix(_1830, _1813, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1847 = mix(_1830, _1813, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1847 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1764.xyz, _1847.w);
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
        highp vec4 _827 = current;
        highp vec3 _1901 = clamp(_827.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1916 = _827;
        _1916.x = _1901.x;
        _1916.y = _1901.y;
        _1916.z = _1901.z;
        current = _1916;
    }
    else
    {
        highp vec4 _806 = current;
        highp vec3 _1898 = clamp(_806.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1910 = _806;
        _1910.x = _1898.x;
        _1910.y = _1898.y;
        _1910.z = _1898.z;
        current = _1910;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _849 = current;
        highp vec3 _853 = mix(r_4, _849.xyz, vec3(vFog));
        highp vec4 _1922 = _849;
        _1922.x = _853.x;
        _1922.y = _853.y;
        _1922.z = _853.z;
        current = _1922;
    }
    rhi_FragColor = current;
}

