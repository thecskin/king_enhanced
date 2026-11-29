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
            highp vec2 _878;
            if (S0_UV == 1)
            {
                _878 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _878 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _878 = vUv3;
                    }
                    else
                    {
                        _878 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _878);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _878);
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
            highp vec2 _898;
            if (S1_UV == 1)
            {
                _898 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _898 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _898 = vUv3;
                    }
                    else
                    {
                        _898 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _918;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _937 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _940 = cos(_937) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _942 = sin(_937) * SceneMaterial_1.gStageBump.data[0].x;
                        _918 = vec4(_940, _942, -_942, _940);
                    }
                    else
                    {
                        _918 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _954 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _956 = _954.x;
                    highp float _959 = _954.y;
                    uv = _898 + vec2((_918.x * _956) + (_918.z * _959), (_918.y * _956) + (_918.w * _959));
                }
                else
                {
                    uv = _898;
                }
            }
            else
            {
                uv = _898;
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
                highp vec4 _969;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _969 = sampled_2;
                        break;
                    }
                    float _980 = sampled_2.w;
                    bool _981 = _980 > 0.5;
                    highp vec3 _970;
                    if (_981)
                    {
                        _970 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
                    }
                    else
                    {
                        _970 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
                    }
                    highp vec3 _1001 = _970;
                    highp vec3 _1002 = sampled_2.xyz * _1001;
                    highp float _1008 = max(max(_1002.x, _1002.y), max(_1002.z, 0.001000000047497451305389404296875));
                    highp vec3 _1015 = _1002 * ((0.800000011920928955078125 * (1.0 - exp(_1008 * (-1.25)))) / _1008);
                    if (!_981)
                    {
                        _970 = _1015 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _980) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
                    }
                    else
                    {
                        _970 = _1015;
                    }
                    _969 = vec4(_970 * SceneEnvironment_1.gDialTint.w, _980);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _969;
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
    bool _457 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_457)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1043;
            if (S2_UV == 1)
            {
                _1043 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1043 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1043 = vUv3;
                    }
                    else
                    {
                        _1043 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1063;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1082 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1085 = cos(_1082) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1087 = sin(_1082) * SceneMaterial_1.gStageBump.data[1].x;
                        _1063 = vec4(_1085, _1087, -_1087, _1085);
                    }
                    else
                    {
                        _1063 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1099 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1101 = _1099.x;
                    highp float _1104 = _1099.y;
                    uv = _1043 + vec2((_1063.x * _1101) + (_1063.z * _1104), (_1063.y * _1101) + (_1063.w * _1104));
                }
                else
                {
                    uv = _1043;
                }
            }
            else
            {
                uv = _1043;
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
    bool _508 = STAGES > 3;
    vec4 t3;
    if (_508)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1113;
            if (S3_UV == 1)
            {
                _1113 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1113 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1113 = vUv3;
                    }
                    else
                    {
                        _1113 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1133;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1152 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1155 = cos(_1152) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1157 = sin(_1152) * SceneMaterial_1.gStageBump.data[2].x;
                        _1133 = vec4(_1155, _1157, -_1157, _1155);
                    }
                    else
                    {
                        _1133 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1169 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1171 = _1169.x;
                    highp float _1174 = _1169.y;
                    uv = _1113 + vec2((_1133.x * _1171) + (_1133.z * _1174), (_1133.y * _1171) + (_1133.w * _1174));
                }
                else
                {
                    uv = _1113;
                }
            }
            else
            {
                uv = _1113;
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
    if (_457)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_508)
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
        int _1197 = S0_COLOR_ARG1 & 15;
        highp vec4 _1194;
        if (_1197 == 0)
        {
            _1194 = vDiffuse;
        }
        else
        {
            if (_1197 == 2)
            {
                _1194 = t0;
            }
            else
            {
                if (_1197 == 3)
                {
                    _1194 = r_3;
                }
                else
                {
                    _1194 = current;
                }
            }
        }
        int _1214 = S0_COLOR_ARG2 & 15;
        highp vec4 _1211;
        if (_1214 == 0)
        {
            _1211 = vDiffuse;
        }
        else
        {
            if (_1214 == 2)
            {
                _1211 = t0;
            }
            else
            {
                if (_1214 == 3)
                {
                    _1211 = r_3;
                }
                else
                {
                    _1211 = current;
                }
            }
        }
        highp vec4 _1228;
        if (S0_COLOR_OP == 2)
        {
            _1228 = _1194;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1228 = _1211;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1228 = _1194 * _1211;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1228 = (_1194 * _1211) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1228 = _1194 + _1211;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1228 = mix(_1211, _1194, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1228 = mix(_1211, _1194, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1228 = mix(_1211, _1194, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1228 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1280 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1277;
        if (_1280 == 0)
        {
            _1277 = vDiffuse;
        }
        else
        {
            if (_1280 == 2)
            {
                _1277 = t0;
            }
            else
            {
                if (_1280 == 3)
                {
                    _1277 = r_3;
                }
                else
                {
                    _1277 = current;
                }
            }
        }
        int _1297 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1294;
        if (_1297 == 0)
        {
            _1294 = vDiffuse;
        }
        else
        {
            if (_1297 == 2)
            {
                _1294 = t0;
            }
            else
            {
                if (_1297 == 3)
                {
                    _1294 = r_3;
                }
                else
                {
                    _1294 = current;
                }
            }
        }
        highp vec4 _1311;
        if (S0_ALPHA_OP == 2)
        {
            _1311 = _1277;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1311 = _1294;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1311 = _1277 * _1294;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1311 = (_1277 * _1294) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1311 = _1277 + _1294;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1311 = mix(_1294, _1277, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1311 = mix(_1294, _1277, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1311 = mix(_1294, _1277, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1311 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1228.xyz, _1311.w);
    }
    if (_216)
    {
        int _1374 = S1_COLOR_ARG1 & 15;
        highp vec4 _1371;
        if (_1374 == 0)
        {
            _1371 = vDiffuse;
        }
        else
        {
            if (_1374 == 2)
            {
                _1371 = t1;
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
        int _1391 = S1_COLOR_ARG2 & 15;
        highp vec4 _1388;
        if (_1391 == 0)
        {
            _1388 = vDiffuse;
        }
        else
        {
            if (_1391 == 2)
            {
                _1388 = t1;
            }
            else
            {
                if (_1391 == 3)
                {
                    _1388 = r_3;
                }
                else
                {
                    _1388 = current;
                }
            }
        }
        highp vec4 _1405;
        if (S1_COLOR_OP == 2)
        {
            _1405 = _1371;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1405 = _1388;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1405 = _1371 * _1388;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1405 = (_1371 * _1388) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1405 = _1371 + _1388;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1405 = mix(_1388, _1371, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1405 = mix(_1388, _1371, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1405 = mix(_1388, _1371, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1405 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1457 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1454;
        if (_1457 == 0)
        {
            _1454 = vDiffuse;
        }
        else
        {
            if (_1457 == 2)
            {
                _1454 = t1;
            }
            else
            {
                if (_1457 == 3)
                {
                    _1454 = r_3;
                }
                else
                {
                    _1454 = current;
                }
            }
        }
        int _1474 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1471;
        if (_1474 == 0)
        {
            _1471 = vDiffuse;
        }
        else
        {
            if (_1474 == 2)
            {
                _1471 = t1;
            }
            else
            {
                if (_1474 == 3)
                {
                    _1471 = r_3;
                }
                else
                {
                    _1471 = current;
                }
            }
        }
        highp vec4 _1488;
        if (S1_ALPHA_OP == 2)
        {
            _1488 = _1454;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1488 = _1471;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1488 = _1454 * _1471;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1488 = (_1454 * _1471) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1488 = _1454 + _1471;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1488 = mix(_1471, _1454, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1488 = mix(_1471, _1454, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1488 = mix(_1471, _1454, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1488 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1405.xyz, _1488.w);
    }
    if (_457)
    {
        int _1551 = S2_COLOR_ARG1 & 15;
        highp vec4 _1548;
        if (_1551 == 0)
        {
            _1548 = vDiffuse;
        }
        else
        {
            if (_1551 == 2)
            {
                _1548 = t2;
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
        int _1568 = S2_COLOR_ARG2 & 15;
        highp vec4 _1565;
        if (_1568 == 0)
        {
            _1565 = vDiffuse;
        }
        else
        {
            if (_1568 == 2)
            {
                _1565 = t2;
            }
            else
            {
                if (_1568 == 3)
                {
                    _1565 = r_3;
                }
                else
                {
                    _1565 = current;
                }
            }
        }
        highp vec4 _1582;
        if (S2_COLOR_OP == 2)
        {
            _1582 = _1548;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1582 = _1565;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1582 = _1548 * _1565;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1582 = (_1548 * _1565) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1582 = _1548 + _1565;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1582 = mix(_1565, _1548, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1582 = mix(_1565, _1548, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1582 = mix(_1565, _1548, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1582 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1634 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1631;
        if (_1634 == 0)
        {
            _1631 = vDiffuse;
        }
        else
        {
            if (_1634 == 2)
            {
                _1631 = t2;
            }
            else
            {
                if (_1634 == 3)
                {
                    _1631 = r_3;
                }
                else
                {
                    _1631 = current;
                }
            }
        }
        int _1651 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1648;
        if (_1651 == 0)
        {
            _1648 = vDiffuse;
        }
        else
        {
            if (_1651 == 2)
            {
                _1648 = t2;
            }
            else
            {
                if (_1651 == 3)
                {
                    _1648 = r_3;
                }
                else
                {
                    _1648 = current;
                }
            }
        }
        highp vec4 _1665;
        if (S2_ALPHA_OP == 2)
        {
            _1665 = _1631;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1665 = _1648;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1665 = _1631 * _1648;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1665 = (_1631 * _1648) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1665 = _1631 + _1648;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1665 = mix(_1648, _1631, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1665 = mix(_1648, _1631, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1665 = mix(_1648, _1631, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1665 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1582.xyz, _1665.w);
    }
    if (_508)
    {
        int _1728 = S3_COLOR_ARG1 & 15;
        highp vec4 _1725;
        if (_1728 == 0)
        {
            _1725 = vDiffuse;
        }
        else
        {
            if (_1728 == 2)
            {
                _1725 = t3;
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
        int _1745 = S3_COLOR_ARG2 & 15;
        highp vec4 _1742;
        if (_1745 == 0)
        {
            _1742 = vDiffuse;
        }
        else
        {
            if (_1745 == 2)
            {
                _1742 = t3;
            }
            else
            {
                if (_1745 == 3)
                {
                    _1742 = r_3;
                }
                else
                {
                    _1742 = current;
                }
            }
        }
        highp vec4 _1759;
        if (S3_COLOR_OP == 2)
        {
            _1759 = _1725;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1759 = _1742;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1759 = _1725 * _1742;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1759 = (_1725 * _1742) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1759 = _1725 + _1742;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1759 = mix(_1742, _1725, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1759 = mix(_1742, _1725, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1759 = mix(_1742, _1725, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1759 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1811 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1808;
        if (_1811 == 0)
        {
            _1808 = vDiffuse;
        }
        else
        {
            if (_1811 == 2)
            {
                _1808 = t3;
            }
            else
            {
                if (_1811 == 3)
                {
                    _1808 = r_3;
                }
                else
                {
                    _1808 = current;
                }
            }
        }
        int _1828 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1825;
        if (_1828 == 0)
        {
            _1825 = vDiffuse;
        }
        else
        {
            if (_1828 == 2)
            {
                _1825 = t3;
            }
            else
            {
                if (_1828 == 3)
                {
                    _1825 = r_3;
                }
                else
                {
                    _1825 = current;
                }
            }
        }
        highp vec4 _1842;
        if (S3_ALPHA_OP == 2)
        {
            _1842 = _1808;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1842 = _1825;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1842 = _1808 * _1825;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1842 = (_1808 * _1825) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1842 = _1808 + _1825;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1842 = mix(_1825, _1808, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1842 = mix(_1825, _1808, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1842 = mix(_1825, _1808, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1842 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1759.xyz, _1842.w);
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
        highp vec4 _828 = current;
        highp vec3 _1896 = clamp(_828.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1909 = _828;
        _1909.x = _1896.x;
        _1909.y = _1896.y;
        _1909.z = _1896.z;
        current = _1909;
    }
    else
    {
        highp vec4 _807 = current;
        highp vec3 _1893 = clamp(_807.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1903 = _807;
        _1903.x = _1893.x;
        _1903.y = _1893.y;
        _1903.z = _1893.z;
        current = _1903;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _850 = current;
        highp vec3 _854 = mix(r_4, _850.xyz, vec3(vFog));
        highp vec4 _1915 = _850;
        _1915.x = _854.x;
        _1915.y = _854.y;
        _1915.z = _854.z;
        current = _1915;
    }
    rhi_FragColor = current;
}

