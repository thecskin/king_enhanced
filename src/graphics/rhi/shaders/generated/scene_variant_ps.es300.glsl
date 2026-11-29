#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=0), не править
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
    bool _111 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_111)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _905;
            if (S0_UV == 1)
            {
                _905 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _905 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _905 = vUv3;
                    }
                    else
                    {
                        _905 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _905);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _905);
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
    bool _194 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_194)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _925;
            if (S1_UV == 1)
            {
                _925 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _925 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _925 = vUv3;
                    }
                    else
                    {
                        _925 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _945;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _964 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _967 = cos(_964) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _969 = sin(_964) * SceneMaterial_1.gStageBump.data[0].x;
                        _945 = vec4(_967, _969, -_969, _967);
                    }
                    else
                    {
                        _945 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _981 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _983 = _981.x;
                    highp float _986 = _981.y;
                    uv = _925 + vec2((_945.x * _983) + (_945.z * _986), (_945.y * _983) + (_945.w * _986));
                }
                else
                {
                    uv = _925;
                }
            }
            else
            {
                uv = _925;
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
    bool _327 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_327)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _995;
            if (S2_UV == 1)
            {
                _995 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _995 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _995 = vUv3;
                    }
                    else
                    {
                        _995 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1015;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1034 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1037 = cos(_1034) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1039 = sin(_1034) * SceneMaterial_1.gStageBump.data[1].x;
                        _1015 = vec4(_1037, _1039, -_1039, _1037);
                    }
                    else
                    {
                        _1015 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1051 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1053 = _1051.x;
                    highp float _1056 = _1051.y;
                    uv = _995 + vec2((_1015.x * _1053) + (_1015.z * _1056), (_1015.y * _1053) + (_1015.w * _1056));
                }
                else
                {
                    uv = _995;
                }
            }
            else
            {
                uv = _995;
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
    bool _378 = STAGES > 3;
    vec4 t3;
    if (_378)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1065;
            if (S3_UV == 1)
            {
                _1065 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1065 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1065 = vUv3;
                    }
                    else
                    {
                        _1065 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1085;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1104 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1107 = cos(_1104) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1109 = sin(_1104) * SceneMaterial_1.gStageBump.data[2].x;
                        _1085 = vec4(_1107, _1109, -_1109, _1107);
                    }
                    else
                    {
                        _1085 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1121 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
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
    highp vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_111)
    {
        int _1149 = S0_COLOR_ARG1 & 15;
        highp vec4 _1146;
        if (_1149 == 0)
        {
            _1146 = vDiffuse;
        }
        else
        {
            if (_1149 == 2)
            {
                _1146 = t0;
            }
            else
            {
                if (_1149 == 3)
                {
                    _1146 = r_3;
                }
                else
                {
                    _1146 = current;
                }
            }
        }
        int _1166 = S0_COLOR_ARG2 & 15;
        highp vec4 _1163;
        if (_1166 == 0)
        {
            _1163 = vDiffuse;
        }
        else
        {
            if (_1166 == 2)
            {
                _1163 = t0;
            }
            else
            {
                if (_1166 == 3)
                {
                    _1163 = r_3;
                }
                else
                {
                    _1163 = current;
                }
            }
        }
        highp vec4 _1180;
        if (S0_COLOR_OP == 2)
        {
            _1180 = _1146;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1180 = _1163;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1180 = _1146 * _1163;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1180 = (_1146 * _1163) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1180 = _1146 + _1163;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1180 = mix(_1163, _1146, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1180 = mix(_1163, _1146, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1180 = mix(_1163, _1146, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1180 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1232 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1229;
        if (_1232 == 0)
        {
            _1229 = vDiffuse;
        }
        else
        {
            if (_1232 == 2)
            {
                _1229 = t0;
            }
            else
            {
                if (_1232 == 3)
                {
                    _1229 = r_3;
                }
                else
                {
                    _1229 = current;
                }
            }
        }
        int _1249 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1246;
        if (_1249 == 0)
        {
            _1246 = vDiffuse;
        }
        else
        {
            if (_1249 == 2)
            {
                _1246 = t0;
            }
            else
            {
                if (_1249 == 3)
                {
                    _1246 = r_3;
                }
                else
                {
                    _1246 = current;
                }
            }
        }
        highp vec4 _1263;
        if (S0_ALPHA_OP == 2)
        {
            _1263 = _1229;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1263 = _1246;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1263 = _1229 * _1246;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1263 = (_1229 * _1246) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1263 = _1229 + _1246;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1263 = mix(_1246, _1229, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1263 = mix(_1246, _1229, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1263 = mix(_1246, _1229, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1263 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1180.xyz, _1263.w);
    }
    if (_194)
    {
        int _1326 = S1_COLOR_ARG1 & 15;
        highp vec4 _1323;
        if (_1326 == 0)
        {
            _1323 = vDiffuse;
        }
        else
        {
            if (_1326 == 2)
            {
                _1323 = t1;
            }
            else
            {
                if (_1326 == 3)
                {
                    _1323 = r_3;
                }
                else
                {
                    _1323 = current;
                }
            }
        }
        int _1343 = S1_COLOR_ARG2 & 15;
        highp vec4 _1340;
        if (_1343 == 0)
        {
            _1340 = vDiffuse;
        }
        else
        {
            if (_1343 == 2)
            {
                _1340 = t1;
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
        highp vec4 _1357;
        if (S1_COLOR_OP == 2)
        {
            _1357 = _1323;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1357 = _1340;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1357 = _1323 * _1340;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1357 = (_1323 * _1340) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1357 = _1323 + _1340;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1357 = mix(_1340, _1323, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1357 = mix(_1340, _1323, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1357 = mix(_1340, _1323, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1357 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1409 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1406;
        if (_1409 == 0)
        {
            _1406 = vDiffuse;
        }
        else
        {
            if (_1409 == 2)
            {
                _1406 = t1;
            }
            else
            {
                if (_1409 == 3)
                {
                    _1406 = r_3;
                }
                else
                {
                    _1406 = current;
                }
            }
        }
        int _1426 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1423;
        if (_1426 == 0)
        {
            _1423 = vDiffuse;
        }
        else
        {
            if (_1426 == 2)
            {
                _1423 = t1;
            }
            else
            {
                if (_1426 == 3)
                {
                    _1423 = r_3;
                }
                else
                {
                    _1423 = current;
                }
            }
        }
        highp vec4 _1440;
        if (S1_ALPHA_OP == 2)
        {
            _1440 = _1406;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1440 = _1423;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1440 = _1406 * _1423;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1440 = (_1406 * _1423) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1440 = _1406 + _1423;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1440 = mix(_1423, _1406, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1440 = mix(_1423, _1406, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1440 = mix(_1423, _1406, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1440 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1357.xyz, _1440.w);
    }
    if (_327)
    {
        int _1503 = S2_COLOR_ARG1 & 15;
        highp vec4 _1500;
        if (_1503 == 0)
        {
            _1500 = vDiffuse;
        }
        else
        {
            if (_1503 == 2)
            {
                _1500 = t2;
            }
            else
            {
                if (_1503 == 3)
                {
                    _1500 = r_3;
                }
                else
                {
                    _1500 = current;
                }
            }
        }
        int _1520 = S2_COLOR_ARG2 & 15;
        highp vec4 _1517;
        if (_1520 == 0)
        {
            _1517 = vDiffuse;
        }
        else
        {
            if (_1520 == 2)
            {
                _1517 = t2;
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
        highp vec4 _1534;
        if (S2_COLOR_OP == 2)
        {
            _1534 = _1500;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1534 = _1517;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1534 = _1500 * _1517;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1534 = (_1500 * _1517) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1534 = _1500 + _1517;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1534 = mix(_1517, _1500, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1534 = mix(_1517, _1500, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1534 = mix(_1517, _1500, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1534 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1586 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1583;
        if (_1586 == 0)
        {
            _1583 = vDiffuse;
        }
        else
        {
            if (_1586 == 2)
            {
                _1583 = t2;
            }
            else
            {
                if (_1586 == 3)
                {
                    _1583 = r_3;
                }
                else
                {
                    _1583 = current;
                }
            }
        }
        int _1603 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1600;
        if (_1603 == 0)
        {
            _1600 = vDiffuse;
        }
        else
        {
            if (_1603 == 2)
            {
                _1600 = t2;
            }
            else
            {
                if (_1603 == 3)
                {
                    _1600 = r_3;
                }
                else
                {
                    _1600 = current;
                }
            }
        }
        highp vec4 _1617;
        if (S2_ALPHA_OP == 2)
        {
            _1617 = _1583;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1617 = _1600;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1617 = _1583 * _1600;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1617 = (_1583 * _1600) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1617 = _1583 + _1600;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1617 = mix(_1600, _1583, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1617 = mix(_1600, _1583, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1617 = mix(_1600, _1583, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1617 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1534.xyz, _1617.w);
    }
    if (_378)
    {
        int _1680 = S3_COLOR_ARG1 & 15;
        highp vec4 _1677;
        if (_1680 == 0)
        {
            _1677 = vDiffuse;
        }
        else
        {
            if (_1680 == 2)
            {
                _1677 = t3;
            }
            else
            {
                if (_1680 == 3)
                {
                    _1677 = r_3;
                }
                else
                {
                    _1677 = current;
                }
            }
        }
        int _1697 = S3_COLOR_ARG2 & 15;
        highp vec4 _1694;
        if (_1697 == 0)
        {
            _1694 = vDiffuse;
        }
        else
        {
            if (_1697 == 2)
            {
                _1694 = t3;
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
        highp vec4 _1711;
        if (S3_COLOR_OP == 2)
        {
            _1711 = _1677;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1711 = _1694;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1711 = _1677 * _1694;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1711 = (_1677 * _1694) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1711 = _1677 + _1694;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1711 = mix(_1694, _1677, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1711 = mix(_1694, _1677, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1711 = mix(_1694, _1677, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1711 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1763 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1760;
        if (_1763 == 0)
        {
            _1760 = vDiffuse;
        }
        else
        {
            if (_1763 == 2)
            {
                _1760 = t3;
            }
            else
            {
                if (_1763 == 3)
                {
                    _1760 = r_3;
                }
                else
                {
                    _1760 = current;
                }
            }
        }
        int _1780 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1777;
        if (_1780 == 0)
        {
            _1777 = vDiffuse;
        }
        else
        {
            if (_1780 == 2)
            {
                _1777 = t3;
            }
            else
            {
                if (_1780 == 3)
                {
                    _1777 = r_3;
                }
                else
                {
                    _1777 = current;
                }
            }
        }
        highp vec4 _1794;
        if (S3_ALPHA_OP == 2)
        {
            _1794 = _1760;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1794 = _1777;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1794 = _1760 * _1777;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1794 = (_1760 * _1777) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1794 = _1760 + _1777;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1794 = mix(_1777, _1760, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1794 = mix(_1777, _1760, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1794 = mix(_1777, _1760, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1794 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1711.xyz, _1794.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _649 = current;
        highp vec3 _1849 = clamp(_649.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2004 = _649;
        _2004.x = _1849.x;
        _2004.y = _1849.y;
        _2004.z = _1849.z;
        current = _2004;
    }
    else
    {
        highp vec4 _628 = current;
        highp vec3 _1846 = clamp(_628.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1998 = _628;
        _1998.x = _1846.x;
        _1998.y = _1846.y;
        _1998.z = _1846.z;
        current = _1998;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _682 = current;
        highp vec3 _686 = mix(r_4, _682.xyz, vec3(vFog));
        highp vec4 _2010 = _682;
        _2010.x = _686.x;
        _2010.y = _686.y;
        _2010.z = _686.z;
        current = _2010;
    }
    if (_111)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _1954 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _1958 = _1954.xyz / vec3(_1954.w);
                highp vec3 _1990 = dFdx(_1958);
                highp vec3 _1993 = dFdy(_1958);
                highp vec3 _1860 = normalize(cross(_1990, _1993));
                highp float _1850 = 0.0;
                int _1851 = 0;
                highp float _1852;
                for (;;)
                {
                    if (!(_1851 < 3))
                    {
                        break;
                    }
                    int _1871 = 2 * _1851;
                    int _1877 = (2 * _1851) + 1;
                    if (SceneEnvironment_1.gDials.data[_1871].w > 0.0)
                    {
                        highp vec3 _1886 = _1958 - SceneEnvironment_1.gDials.data[_1871].xyz;
                        highp float _1888 = dot(_1886, SceneEnvironment_1.gDials.data[_1877].xyz);
                        _1852 = max(_1850, (smoothstep(0.699999988079071044921875, 0.89999997615814208984375, abs(dot(_1860, SceneEnvironment_1.gDials.data[_1877].xyz))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1871].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1871].w, length(_1886 - (SceneEnvironment_1.gDials.data[_1877].xyz * _1888))))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1877].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1877].w, abs(_1888))));
                    }
                    else
                    {
                        _1852 = _1850;
                    }
                    _1850 = _1852;
                    _1851++;
                    continue;
                }
                highp vec3 _1926 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1850 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2015 = current;
                _2015.x = _1926.x;
                _2015.y = _1926.y;
                _2015.z = _1926.z;
                current = _2015;
            }
        }
    }
    rhi_FragColor = current;
}

