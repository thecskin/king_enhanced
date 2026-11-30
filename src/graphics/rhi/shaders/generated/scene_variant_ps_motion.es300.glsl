#version 300 es
// Сгенерировано tools/shaders/build_shaders.py из Scene3D.slang (PSVariant SCENE_DISCARD=0 SCENE_MOTION=1), не править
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
    bool _115 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_115)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _950;
            if (S0_UV == 1)
            {
                _950 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _950 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _950 = vUv3;
                    }
                    else
                    {
                        _950 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _950);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _950);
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
    bool _198 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_198)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _970;
            if (S1_UV == 1)
            {
                _970 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _970 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _970 = vUv3;
                    }
                    else
                    {
                        _970 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _990;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _1009 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _1012 = cos(_1009) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _1014 = sin(_1009) * SceneMaterial_1.gStageBump.data[0].x;
                        _990 = vec4(_1012, _1014, -_1014, _1012);
                    }
                    else
                    {
                        _990 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _1026 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1028 = _1026.x;
                    highp float _1031 = _1026.y;
                    uv = _970 + vec2((_990.x * _1028) + (_990.z * _1031), (_990.y * _1028) + (_990.w * _1031));
                }
                else
                {
                    uv = _970;
                }
            }
            else
            {
                uv = _970;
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
    bool _331 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_331)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _1040;
            if (S2_UV == 1)
            {
                _1040 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1040 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1040 = vUv3;
                    }
                    else
                    {
                        _1040 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _1060;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1079 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1082 = cos(_1079) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1084 = sin(_1079) * SceneMaterial_1.gStageBump.data[1].x;
                        _1060 = vec4(_1082, _1084, -_1084, _1082);
                    }
                    else
                    {
                        _1060 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1096 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1098 = _1096.x;
                    highp float _1101 = _1096.y;
                    uv = _1040 + vec2((_1060.x * _1098) + (_1060.z * _1101), (_1060.y * _1098) + (_1060.w * _1101));
                }
                else
                {
                    uv = _1040;
                }
            }
            else
            {
                uv = _1040;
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
    bool _382 = STAGES > 3;
    vec4 t3;
    if (_382)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1110;
            if (S3_UV == 1)
            {
                _1110 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1110 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1110 = vUv3;
                    }
                    else
                    {
                        _1110 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1130;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1149 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1152 = cos(_1149) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1154 = sin(_1149) * SceneMaterial_1.gStageBump.data[2].x;
                        _1130 = vec4(_1152, _1154, -_1154, _1152);
                    }
                    else
                    {
                        _1130 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1166 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1168 = _1166.x;
                    highp float _1171 = _1166.y;
                    uv = _1110 + vec2((_1130.x * _1168) + (_1130.z * _1171), (_1130.y * _1168) + (_1130.w * _1171));
                }
                else
                {
                    uv = _1110;
                }
            }
            else
            {
                uv = _1110;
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
    if (_115)
    {
        int _1194 = S0_COLOR_ARG1 & 15;
        highp vec4 _1191;
        if (_1194 == 0)
        {
            _1191 = vDiffuse;
        }
        else
        {
            if (_1194 == 2)
            {
                _1191 = t0;
            }
            else
            {
                if (_1194 == 3)
                {
                    _1191 = r_3;
                }
                else
                {
                    _1191 = current;
                }
            }
        }
        int _1211 = S0_COLOR_ARG2 & 15;
        highp vec4 _1208;
        if (_1211 == 0)
        {
            _1208 = vDiffuse;
        }
        else
        {
            if (_1211 == 2)
            {
                _1208 = t0;
            }
            else
            {
                if (_1211 == 3)
                {
                    _1208 = r_3;
                }
                else
                {
                    _1208 = current;
                }
            }
        }
        highp vec4 _1225;
        if (S0_COLOR_OP == 2)
        {
            _1225 = _1191;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1225 = _1208;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1225 = _1191 * _1208;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1225 = (_1191 * _1208) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1225 = _1191 + _1208;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1225 = mix(_1208, _1191, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1225 = mix(_1208, _1191, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1225 = mix(_1208, _1191, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1225 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1277 = S0_ALPHA_ARG1 & 15;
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
        int _1294 = S0_ALPHA_ARG2 & 15;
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
        highp vec4 _1308;
        if (S0_ALPHA_OP == 2)
        {
            _1308 = _1274;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1308 = _1291;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1308 = _1274 * _1291;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1308 = (_1274 * _1291) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1308 = _1274 + _1291;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1308 = mix(_1291, _1274, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1308 = mix(_1291, _1274, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1308 = mix(_1291, _1274, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1308 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1225.xyz, _1308.w);
    }
    if (_198)
    {
        int _1371 = S1_COLOR_ARG1 & 15;
        highp vec4 _1368;
        if (_1371 == 0)
        {
            _1368 = vDiffuse;
        }
        else
        {
            if (_1371 == 2)
            {
                _1368 = t1;
            }
            else
            {
                if (_1371 == 3)
                {
                    _1368 = r_3;
                }
                else
                {
                    _1368 = current;
                }
            }
        }
        int _1388 = S1_COLOR_ARG2 & 15;
        highp vec4 _1385;
        if (_1388 == 0)
        {
            _1385 = vDiffuse;
        }
        else
        {
            if (_1388 == 2)
            {
                _1385 = t1;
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
        highp vec4 _1402;
        if (S1_COLOR_OP == 2)
        {
            _1402 = _1368;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1402 = _1385;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1402 = _1368 * _1385;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1402 = (_1368 * _1385) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1402 = _1368 + _1385;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1402 = mix(_1385, _1368, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1402 = mix(_1385, _1368, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1402 = mix(_1385, _1368, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1402 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1454 = S1_ALPHA_ARG1 & 15;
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
        int _1471 = S1_ALPHA_ARG2 & 15;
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
        highp vec4 _1485;
        if (S1_ALPHA_OP == 2)
        {
            _1485 = _1451;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1485 = _1468;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1485 = _1451 * _1468;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1485 = (_1451 * _1468) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1485 = _1451 + _1468;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1485 = mix(_1468, _1451, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1485 = mix(_1468, _1451, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1485 = mix(_1468, _1451, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1485 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1402.xyz, _1485.w);
    }
    if (_331)
    {
        int _1548 = S2_COLOR_ARG1 & 15;
        highp vec4 _1545;
        if (_1548 == 0)
        {
            _1545 = vDiffuse;
        }
        else
        {
            if (_1548 == 2)
            {
                _1545 = t2;
            }
            else
            {
                if (_1548 == 3)
                {
                    _1545 = r_3;
                }
                else
                {
                    _1545 = current;
                }
            }
        }
        int _1565 = S2_COLOR_ARG2 & 15;
        highp vec4 _1562;
        if (_1565 == 0)
        {
            _1562 = vDiffuse;
        }
        else
        {
            if (_1565 == 2)
            {
                _1562 = t2;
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
        highp vec4 _1579;
        if (S2_COLOR_OP == 2)
        {
            _1579 = _1545;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1579 = _1562;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1579 = _1545 * _1562;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1579 = (_1545 * _1562) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1579 = _1545 + _1562;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1579 = mix(_1562, _1545, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1579 = mix(_1562, _1545, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1579 = mix(_1562, _1545, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1579 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1631 = S2_ALPHA_ARG1 & 15;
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
        int _1648 = S2_ALPHA_ARG2 & 15;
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
        highp vec4 _1662;
        if (S2_ALPHA_OP == 2)
        {
            _1662 = _1628;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1662 = _1645;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1662 = _1628 * _1645;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1662 = (_1628 * _1645) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1662 = _1628 + _1645;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1662 = mix(_1645, _1628, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1662 = mix(_1645, _1628, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1662 = mix(_1645, _1628, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1662 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1579.xyz, _1662.w);
    }
    if (_382)
    {
        int _1725 = S3_COLOR_ARG1 & 15;
        highp vec4 _1722;
        if (_1725 == 0)
        {
            _1722 = vDiffuse;
        }
        else
        {
            if (_1725 == 2)
            {
                _1722 = t3;
            }
            else
            {
                if (_1725 == 3)
                {
                    _1722 = r_3;
                }
                else
                {
                    _1722 = current;
                }
            }
        }
        int _1742 = S3_COLOR_ARG2 & 15;
        highp vec4 _1739;
        if (_1742 == 0)
        {
            _1739 = vDiffuse;
        }
        else
        {
            if (_1742 == 2)
            {
                _1739 = t3;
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
        highp vec4 _1756;
        if (S3_COLOR_OP == 2)
        {
            _1756 = _1722;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1756 = _1739;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1756 = _1722 * _1739;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1756 = (_1722 * _1739) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1756 = _1722 + _1739;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1756 = mix(_1739, _1722, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1756 = mix(_1739, _1722, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1756 = mix(_1739, _1722, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1756 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1808 = S3_ALPHA_ARG1 & 15;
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
        int _1825 = S3_ALPHA_ARG2 & 15;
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
        highp vec4 _1839;
        if (S3_ALPHA_OP == 2)
        {
            _1839 = _1805;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1839 = _1822;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1839 = _1805 * _1822;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1839 = (_1805 * _1822) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1839 = _1805 + _1822;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1839 = mix(_1822, _1805, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1839 = mix(_1822, _1805, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1839 = mix(_1822, _1805, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1839 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1756.xyz, _1839.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _653 = current;
        highp vec3 _1894 = clamp(_653.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2080 = _653;
        _2080.x = _1894.x;
        _2080.y = _1894.y;
        _2080.z = _1894.z;
        current = _2080;
    }
    else
    {
        highp vec4 _632 = current;
        highp vec3 _1891 = clamp(_632.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _2074 = _632;
        _2074.x = _1891.x;
        _2074.y = _1891.y;
        _2074.z = _1891.z;
        current = _2074;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _686 = current;
        highp vec3 _690 = mix(r_4, _686.xyz, vec3(vFog));
        highp vec4 _2086 = _686;
        _2086.x = _690.x;
        _2086.y = _690.y;
        _2086.z = _690.z;
        current = _2086;
    }
    if (_115)
    {
        if (S0_TEX != 0)
        {
            if (SceneEnvironment_1.gDialTint.w > 0.0)
            {
                highp vec4 _1991 = vec4(vec2((((gl_FragCoord.x - SceneEnvironment_1.gDialViewport.x) / SceneEnvironment_1.gDialViewport.z) * 2.0) - 1.0, 1.0 - (((gl_FragCoord.y - SceneEnvironment_1.gDialViewport.y) / SceneEnvironment_1.gDialViewport.w) * 2.0)), gl_FragCoord.z, 1.0) * mat4(vec4(SceneEnvironment_1.gDialClipToWorld.data[0].x, SceneEnvironment_1.gDialClipToWorld.data[1].x, SceneEnvironment_1.gDialClipToWorld.data[2].x, SceneEnvironment_1.gDialClipToWorld.data[3].x), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].y, SceneEnvironment_1.gDialClipToWorld.data[1].y, SceneEnvironment_1.gDialClipToWorld.data[2].y, SceneEnvironment_1.gDialClipToWorld.data[3].y), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].z, SceneEnvironment_1.gDialClipToWorld.data[1].z, SceneEnvironment_1.gDialClipToWorld.data[2].z, SceneEnvironment_1.gDialClipToWorld.data[3].z), vec4(SceneEnvironment_1.gDialClipToWorld.data[0].w, SceneEnvironment_1.gDialClipToWorld.data[1].w, SceneEnvironment_1.gDialClipToWorld.data[2].w, SceneEnvironment_1.gDialClipToWorld.data[3].w));
                highp vec3 _1995 = _1991.xyz / vec3(_1991.w);
                highp float _1895 = 0.0;
                int _1896 = 0;
                highp float _1897;
                for (;;)
                {
                    if (!(_1896 < 3))
                    {
                        break;
                    }
                    int _1912 = 2 * _1896;
                    int _1918 = (2 * _1896) + 1;
                    if (SceneEnvironment_1.gDials.data[_1912].w > 0.0)
                    {
                        highp vec3 _1927 = _1995 - SceneEnvironment_1.gDials.data[_1912].xyz;
                        highp float _1929 = dot(_1927, SceneEnvironment_1.gDials.data[_1918].xyz);
                        _1897 = max(_1895, (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1912].w * 0.800000011920928955078125, SceneEnvironment_1.gDials.data[_1912].w, length(_1927 - (SceneEnvironment_1.gDials.data[_1918].xyz * _1929)))) * (1.0 - smoothstep(SceneEnvironment_1.gDials.data[_1918].w * 0.60000002384185791015625, SceneEnvironment_1.gDials.data[_1918].w, abs(_1929))));
                    }
                    else
                    {
                        _1897 = _1895;
                    }
                    _1895 = _1897;
                    _1896++;
                    continue;
                }
                highp vec3 _1963 = mix(current.xyz, max(current.xyz, t0.xyz * SceneEnvironment_1.gDialTint.xyz), vec3(clamp(_1895 * SceneEnvironment_1.gDialTint.w, 0.0, 1.0)));
                highp vec4 _2091 = current;
                _2091.x = _1963.x;
                _2091.y = _1963.y;
                _2091.z = _1963.z;
                current = _2091;
            }
        }
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

