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
    bool _109 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_109)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _756;
            if (S0_UV == 1)
            {
                _756 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _756 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _756 = vUv3;
                    }
                    else
                    {
                        _756 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _756);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _756);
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
    bool _192 = STAGES > 1;
    highp vec4 full1;
    vec4 t1;
    highp vec2 uv;
    if (_192)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _776;
            if (S1_UV == 1)
            {
                _776 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _776 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _776 = vUv3;
                    }
                    else
                    {
                        _776 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _796;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _815 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _818 = cos(_815) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _820 = sin(_815) * SceneMaterial_1.gStageBump.data[0].x;
                        _796 = vec4(_818, _820, -_820, _818);
                    }
                    else
                    {
                        _796 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _832 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _834 = _832.x;
                    highp float _837 = _832.y;
                    uv = _776 + vec2((_796.x * _834) + (_796.z * _837), (_796.y * _834) + (_796.w * _837));
                }
                else
                {
                    uv = _776;
                }
            }
            else
            {
                uv = _776;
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
    bool _325 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_325)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _846;
            if (S2_UV == 1)
            {
                _846 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _846 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _846 = vUv3;
                    }
                    else
                    {
                        _846 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _866;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _885 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _888 = cos(_885) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _890 = sin(_885) * SceneMaterial_1.gStageBump.data[1].x;
                        _866 = vec4(_888, _890, -_890, _888);
                    }
                    else
                    {
                        _866 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _902 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _904 = _902.x;
                    highp float _907 = _902.y;
                    uv = _846 + vec2((_866.x * _904) + (_866.z * _907), (_866.y * _904) + (_866.w * _907));
                }
                else
                {
                    uv = _846;
                }
            }
            else
            {
                uv = _846;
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
    bool _376 = STAGES > 3;
    vec4 t3;
    if (_376)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _916;
            if (S3_UV == 1)
            {
                _916 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _916 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _916 = vUv3;
                    }
                    else
                    {
                        _916 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _936;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _955 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _958 = cos(_955) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _960 = sin(_955) * SceneMaterial_1.gStageBump.data[2].x;
                        _936 = vec4(_958, _960, -_960, _958);
                    }
                    else
                    {
                        _936 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _972 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _974 = _972.x;
                    highp float _977 = _972.y;
                    uv = _916 + vec2((_936.x * _974) + (_936.z * _977), (_936.y * _974) + (_936.w * _977));
                }
                else
                {
                    uv = _916;
                }
            }
            else
            {
                uv = _916;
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
    vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_109)
    {
        int _1000 = S0_COLOR_ARG1 & 15;
        vec4 _997;
        if (_1000 == 0)
        {
            _997 = vDiffuse;
        }
        else
        {
            if (_1000 == 2)
            {
                _997 = t0;
            }
            else
            {
                if (_1000 == 3)
                {
                    _997 = r_3;
                }
                else
                {
                    _997 = current;
                }
            }
        }
        int _1017 = S0_COLOR_ARG2 & 15;
        vec4 _1014;
        if (_1017 == 0)
        {
            _1014 = vDiffuse;
        }
        else
        {
            if (_1017 == 2)
            {
                _1014 = t0;
            }
            else
            {
                if (_1017 == 3)
                {
                    _1014 = r_3;
                }
                else
                {
                    _1014 = current;
                }
            }
        }
        vec4 _1031;
        if (S0_COLOR_OP == 2)
        {
            _1031 = _997;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1031 = _1014;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1031 = _997 * _1014;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1031 = (_997 * _1014) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1031 = _997 + _1014;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1031 = mix(_1014, _997, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1031 = mix(_1014, _997, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1031 = mix(_1014, _997, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1031 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1083 = S0_ALPHA_ARG1 & 15;
        vec4 _1080;
        if (_1083 == 0)
        {
            _1080 = vDiffuse;
        }
        else
        {
            if (_1083 == 2)
            {
                _1080 = t0;
            }
            else
            {
                if (_1083 == 3)
                {
                    _1080 = r_3;
                }
                else
                {
                    _1080 = current;
                }
            }
        }
        int _1100 = S0_ALPHA_ARG2 & 15;
        vec4 _1097;
        if (_1100 == 0)
        {
            _1097 = vDiffuse;
        }
        else
        {
            if (_1100 == 2)
            {
                _1097 = t0;
            }
            else
            {
                if (_1100 == 3)
                {
                    _1097 = r_3;
                }
                else
                {
                    _1097 = current;
                }
            }
        }
        vec4 _1114;
        if (S0_ALPHA_OP == 2)
        {
            _1114 = _1080;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1114 = _1097;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1114 = _1080 * _1097;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1114 = (_1080 * _1097) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1114 = _1080 + _1097;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1114 = mix(_1097, _1080, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1114 = mix(_1097, _1080, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1114 = mix(_1097, _1080, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1114 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1031.xyz, _1114.w);
    }
    if (_192)
    {
        int _1177 = S1_COLOR_ARG1 & 15;
        vec4 _1174;
        if (_1177 == 0)
        {
            _1174 = vDiffuse;
        }
        else
        {
            if (_1177 == 2)
            {
                _1174 = t1;
            }
            else
            {
                if (_1177 == 3)
                {
                    _1174 = r_3;
                }
                else
                {
                    _1174 = current;
                }
            }
        }
        int _1194 = S1_COLOR_ARG2 & 15;
        vec4 _1191;
        if (_1194 == 0)
        {
            _1191 = vDiffuse;
        }
        else
        {
            if (_1194 == 2)
            {
                _1191 = t1;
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
        vec4 _1208;
        if (S1_COLOR_OP == 2)
        {
            _1208 = _1174;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1208 = _1191;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1208 = _1174 * _1191;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1208 = (_1174 * _1191) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1208 = _1174 + _1191;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1208 = mix(_1191, _1174, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1208 = mix(_1191, _1174, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1208 = mix(_1191, _1174, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1208 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1260 = S1_ALPHA_ARG1 & 15;
        vec4 _1257;
        if (_1260 == 0)
        {
            _1257 = vDiffuse;
        }
        else
        {
            if (_1260 == 2)
            {
                _1257 = t1;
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
        int _1277 = S1_ALPHA_ARG2 & 15;
        vec4 _1274;
        if (_1277 == 0)
        {
            _1274 = vDiffuse;
        }
        else
        {
            if (_1277 == 2)
            {
                _1274 = t1;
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
        vec4 _1291;
        if (S1_ALPHA_OP == 2)
        {
            _1291 = _1257;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1291 = _1274;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1291 = _1257 * _1274;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1291 = (_1257 * _1274) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1291 = _1257 + _1274;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1291 = mix(_1274, _1257, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1291 = mix(_1274, _1257, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
        current = vec4(_1208.xyz, _1291.w);
    }
    if (_325)
    {
        int _1354 = S2_COLOR_ARG1 & 15;
        vec4 _1351;
        if (_1354 == 0)
        {
            _1351 = vDiffuse;
        }
        else
        {
            if (_1354 == 2)
            {
                _1351 = t2;
            }
            else
            {
                if (_1354 == 3)
                {
                    _1351 = r_3;
                }
                else
                {
                    _1351 = current;
                }
            }
        }
        int _1371 = S2_COLOR_ARG2 & 15;
        vec4 _1368;
        if (_1371 == 0)
        {
            _1368 = vDiffuse;
        }
        else
        {
            if (_1371 == 2)
            {
                _1368 = t2;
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
        vec4 _1385;
        if (S2_COLOR_OP == 2)
        {
            _1385 = _1351;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1385 = _1368;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1385 = _1351 * _1368;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1385 = (_1351 * _1368) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1385 = _1351 + _1368;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1385 = mix(_1368, _1351, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1385 = mix(_1368, _1351, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1385 = mix(_1368, _1351, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1385 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1437 = S2_ALPHA_ARG1 & 15;
        vec4 _1434;
        if (_1437 == 0)
        {
            _1434 = vDiffuse;
        }
        else
        {
            if (_1437 == 2)
            {
                _1434 = t2;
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
        int _1454 = S2_ALPHA_ARG2 & 15;
        vec4 _1451;
        if (_1454 == 0)
        {
            _1451 = vDiffuse;
        }
        else
        {
            if (_1454 == 2)
            {
                _1451 = t2;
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
        vec4 _1468;
        if (S2_ALPHA_OP == 2)
        {
            _1468 = _1434;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1468 = _1451;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1468 = _1434 * _1451;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1468 = (_1434 * _1451) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1468 = _1434 + _1451;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1468 = mix(_1451, _1434, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1468 = mix(_1451, _1434, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
        current = vec4(_1385.xyz, _1468.w);
    }
    if (_376)
    {
        int _1531 = S3_COLOR_ARG1 & 15;
        vec4 _1528;
        if (_1531 == 0)
        {
            _1528 = vDiffuse;
        }
        else
        {
            if (_1531 == 2)
            {
                _1528 = t3;
            }
            else
            {
                if (_1531 == 3)
                {
                    _1528 = r_3;
                }
                else
                {
                    _1528 = current;
                }
            }
        }
        int _1548 = S3_COLOR_ARG2 & 15;
        vec4 _1545;
        if (_1548 == 0)
        {
            _1545 = vDiffuse;
        }
        else
        {
            if (_1548 == 2)
            {
                _1545 = t3;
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
        vec4 _1562;
        if (S3_COLOR_OP == 2)
        {
            _1562 = _1528;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1562 = _1545;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1562 = _1528 * _1545;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1562 = (_1528 * _1545) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1562 = _1528 + _1545;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1562 = mix(_1545, _1528, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1562 = mix(_1545, _1528, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1562 = mix(_1545, _1528, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1562 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1614 = S3_ALPHA_ARG1 & 15;
        vec4 _1611;
        if (_1614 == 0)
        {
            _1611 = vDiffuse;
        }
        else
        {
            if (_1614 == 2)
            {
                _1611 = t3;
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
        int _1631 = S3_ALPHA_ARG2 & 15;
        vec4 _1628;
        if (_1631 == 0)
        {
            _1628 = vDiffuse;
        }
        else
        {
            if (_1631 == 2)
            {
                _1628 = t3;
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
        vec4 _1645;
        if (S3_ALPHA_OP == 2)
        {
            _1645 = _1611;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1645 = _1628;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1645 = _1611 * _1628;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1645 = (_1611 * _1628) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1645 = _1611 + _1628;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1645 = mix(_1628, _1611, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1645 = mix(_1628, _1611, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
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
        current = vec4(_1562.xyz, _1645.w);
    }
    if (SPECULAR != 0)
    {
        vec4 _647 = current;
        vec3 _1700 = clamp(_647.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        vec4 _1756 = _647;
        _1756.x = _1700.x;
        _1756.y = _1700.y;
        _1756.z = _1700.z;
        current = _1756;
    }
    else
    {
        vec4 _626 = current;
        vec3 _1697 = clamp(_626.xyz, vec3(0.0), vec3(1.0));
        vec4 _1750 = _626;
        _1750.x = _1697.x;
        _1750.y = _1697.y;
        _1750.z = _1697.z;
        current = _1750;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        vec4 _676 = current;
        vec3 _680 = mix(r_4, _676.xyz, vec3(vFog));
        vec4 _1762 = _676;
        _1762.x = _680.x;
        _1762.y = _680.y;
        _1762.z = _680.z;
        current = _1762;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

