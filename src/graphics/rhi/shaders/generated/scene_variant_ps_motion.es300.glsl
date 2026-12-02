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
    bool _109 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_109)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _829;
            if (S0_UV == 1)
            {
                _829 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _829 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _829 = vUv3;
                    }
                    else
                    {
                        _829 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _829);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _829);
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
    highp vec4 t1;
    highp vec2 uv;
    if (_192)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _849;
            if (S1_UV == 1)
            {
                _849 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _849 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _849 = vUv3;
                    }
                    else
                    {
                        _849 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _869;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _888 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _891 = cos(_888) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _893 = sin(_888) * SceneMaterial_1.gStageBump.data[0].x;
                        _869 = vec4(_891, _893, -_893, _891);
                    }
                    else
                    {
                        _869 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _905 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _907 = _905.x;
                    highp float _910 = _905.y;
                    uv = _849 + vec2((_869.x * _907) + (_869.z * _910), (_869.y * _907) + (_869.w * _910));
                }
                else
                {
                    uv = _849;
                }
            }
            else
            {
                uv = _849;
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
                highp vec4 _920;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _920 = sampled_2;
                        break;
                    }
                    highp vec3 _938 = (sampled_2.xyz * SceneEnvironment_1.gDialParams.z) * SceneEnvironment_1.gDialTint.xyz;
                    highp float _944 = max(max(_938.x, _938.y), max(_938.z, 0.001000000047497451305389404296875));
                    float _958 = sampled_2.w;
                    _920 = vec4(((_938 * ((0.800000011920928955078125 * (1.0 - exp(_944 * (-1.25)))) / _944)) + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.y * _958) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))))) * SceneEnvironment_1.gDialTint.w, _958);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _920;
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
    bool _397 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_397)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _971;
            if (S2_UV == 1)
            {
                _971 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _971 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _971 = vUv3;
                    }
                    else
                    {
                        _971 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _991;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _1010 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _1013 = cos(_1010) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _1015 = sin(_1010) * SceneMaterial_1.gStageBump.data[1].x;
                        _991 = vec4(_1013, _1015, -_1015, _1013);
                    }
                    else
                    {
                        _991 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _1027 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1029 = _1027.x;
                    highp float _1032 = _1027.y;
                    uv = _971 + vec2((_991.x * _1029) + (_991.z * _1032), (_991.y * _1029) + (_991.w * _1032));
                }
                else
                {
                    uv = _971;
                }
            }
            else
            {
                uv = _971;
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
    bool _448 = STAGES > 3;
    vec4 t3;
    if (_448)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _1041;
            if (S3_UV == 1)
            {
                _1041 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1041 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1041 = vUv3;
                    }
                    else
                    {
                        _1041 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1061;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1080 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1083 = cos(_1080) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1085 = sin(_1080) * SceneMaterial_1.gStageBump.data[2].x;
                        _1061 = vec4(_1083, _1085, -_1085, _1083);
                    }
                    else
                    {
                        _1061 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1097 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1099 = _1097.x;
                    highp float _1102 = _1097.y;
                    uv = _1041 + vec2((_1061.x * _1099) + (_1061.z * _1102), (_1061.y * _1099) + (_1061.w * _1102));
                }
                else
                {
                    uv = _1041;
                }
            }
            else
            {
                uv = _1041;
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
    if (_109)
    {
        int _1125 = S0_COLOR_ARG1 & 15;
        highp vec4 _1122;
        if (_1125 == 0)
        {
            _1122 = vDiffuse;
        }
        else
        {
            if (_1125 == 2)
            {
                _1122 = t0;
            }
            else
            {
                if (_1125 == 3)
                {
                    _1122 = r_3;
                }
                else
                {
                    _1122 = current;
                }
            }
        }
        int _1142 = S0_COLOR_ARG2 & 15;
        highp vec4 _1139;
        if (_1142 == 0)
        {
            _1139 = vDiffuse;
        }
        else
        {
            if (_1142 == 2)
            {
                _1139 = t0;
            }
            else
            {
                if (_1142 == 3)
                {
                    _1139 = r_3;
                }
                else
                {
                    _1139 = current;
                }
            }
        }
        highp vec4 _1156;
        if (S0_COLOR_OP == 2)
        {
            _1156 = _1122;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1156 = _1139;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1156 = _1122 * _1139;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1156 = (_1122 * _1139) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1156 = _1122 + _1139;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1156 = mix(_1139, _1122, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1156 = mix(_1139, _1122, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1156 = mix(_1139, _1122, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1156 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1208 = S0_ALPHA_ARG1 & 15;
        highp vec4 _1205;
        if (_1208 == 0)
        {
            _1205 = vDiffuse;
        }
        else
        {
            if (_1208 == 2)
            {
                _1205 = t0;
            }
            else
            {
                if (_1208 == 3)
                {
                    _1205 = r_3;
                }
                else
                {
                    _1205 = current;
                }
            }
        }
        int _1225 = S0_ALPHA_ARG2 & 15;
        highp vec4 _1222;
        if (_1225 == 0)
        {
            _1222 = vDiffuse;
        }
        else
        {
            if (_1225 == 2)
            {
                _1222 = t0;
            }
            else
            {
                if (_1225 == 3)
                {
                    _1222 = r_3;
                }
                else
                {
                    _1222 = current;
                }
            }
        }
        highp vec4 _1239;
        if (S0_ALPHA_OP == 2)
        {
            _1239 = _1205;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1239 = _1222;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1239 = _1205 * _1222;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1239 = (_1205 * _1222) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1239 = _1205 + _1222;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1239 = mix(_1222, _1205, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1239 = mix(_1222, _1205, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1239 = mix(_1222, _1205, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1239 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1156.xyz, _1239.w);
    }
    if (_192)
    {
        int _1302 = S1_COLOR_ARG1 & 15;
        highp vec4 _1299;
        if (_1302 == 0)
        {
            _1299 = vDiffuse;
        }
        else
        {
            if (_1302 == 2)
            {
                _1299 = t1;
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
        int _1319 = S1_COLOR_ARG2 & 15;
        highp vec4 _1316;
        if (_1319 == 0)
        {
            _1316 = vDiffuse;
        }
        else
        {
            if (_1319 == 2)
            {
                _1316 = t1;
            }
            else
            {
                if (_1319 == 3)
                {
                    _1316 = r_3;
                }
                else
                {
                    _1316 = current;
                }
            }
        }
        highp vec4 _1333;
        if (S1_COLOR_OP == 2)
        {
            _1333 = _1299;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1333 = _1316;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1333 = _1299 * _1316;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1333 = (_1299 * _1316) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1333 = _1299 + _1316;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1333 = mix(_1316, _1299, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1333 = mix(_1316, _1299, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1333 = mix(_1316, _1299, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1333 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1385 = S1_ALPHA_ARG1 & 15;
        highp vec4 _1382;
        if (_1385 == 0)
        {
            _1382 = vDiffuse;
        }
        else
        {
            if (_1385 == 2)
            {
                _1382 = t1;
            }
            else
            {
                if (_1385 == 3)
                {
                    _1382 = r_3;
                }
                else
                {
                    _1382 = current;
                }
            }
        }
        int _1402 = S1_ALPHA_ARG2 & 15;
        highp vec4 _1399;
        if (_1402 == 0)
        {
            _1399 = vDiffuse;
        }
        else
        {
            if (_1402 == 2)
            {
                _1399 = t1;
            }
            else
            {
                if (_1402 == 3)
                {
                    _1399 = r_3;
                }
                else
                {
                    _1399 = current;
                }
            }
        }
        highp vec4 _1416;
        if (S1_ALPHA_OP == 2)
        {
            _1416 = _1382;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1416 = _1399;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1416 = _1382 * _1399;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1416 = (_1382 * _1399) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1416 = _1382 + _1399;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1416 = mix(_1399, _1382, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1416 = mix(_1399, _1382, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1416 = mix(_1399, _1382, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1416 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1333.xyz, _1416.w);
    }
    if (_397)
    {
        int _1479 = S2_COLOR_ARG1 & 15;
        highp vec4 _1476;
        if (_1479 == 0)
        {
            _1476 = vDiffuse;
        }
        else
        {
            if (_1479 == 2)
            {
                _1476 = t2;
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
        int _1496 = S2_COLOR_ARG2 & 15;
        highp vec4 _1493;
        if (_1496 == 0)
        {
            _1493 = vDiffuse;
        }
        else
        {
            if (_1496 == 2)
            {
                _1493 = t2;
            }
            else
            {
                if (_1496 == 3)
                {
                    _1493 = r_3;
                }
                else
                {
                    _1493 = current;
                }
            }
        }
        highp vec4 _1510;
        if (S2_COLOR_OP == 2)
        {
            _1510 = _1476;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1510 = _1493;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1510 = _1476 * _1493;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1510 = (_1476 * _1493) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1510 = _1476 + _1493;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1510 = mix(_1493, _1476, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1510 = mix(_1493, _1476, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1510 = mix(_1493, _1476, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1510 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1562 = S2_ALPHA_ARG1 & 15;
        highp vec4 _1559;
        if (_1562 == 0)
        {
            _1559 = vDiffuse;
        }
        else
        {
            if (_1562 == 2)
            {
                _1559 = t2;
            }
            else
            {
                if (_1562 == 3)
                {
                    _1559 = r_3;
                }
                else
                {
                    _1559 = current;
                }
            }
        }
        int _1579 = S2_ALPHA_ARG2 & 15;
        highp vec4 _1576;
        if (_1579 == 0)
        {
            _1576 = vDiffuse;
        }
        else
        {
            if (_1579 == 2)
            {
                _1576 = t2;
            }
            else
            {
                if (_1579 == 3)
                {
                    _1576 = r_3;
                }
                else
                {
                    _1576 = current;
                }
            }
        }
        highp vec4 _1593;
        if (S2_ALPHA_OP == 2)
        {
            _1593 = _1559;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1593 = _1576;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1593 = _1559 * _1576;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1593 = (_1559 * _1576) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1593 = _1559 + _1576;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1593 = mix(_1576, _1559, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1593 = mix(_1576, _1559, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1593 = mix(_1576, _1559, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1593 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1510.xyz, _1593.w);
    }
    if (_448)
    {
        int _1656 = S3_COLOR_ARG1 & 15;
        highp vec4 _1653;
        if (_1656 == 0)
        {
            _1653 = vDiffuse;
        }
        else
        {
            if (_1656 == 2)
            {
                _1653 = t3;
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
        int _1673 = S3_COLOR_ARG2 & 15;
        highp vec4 _1670;
        if (_1673 == 0)
        {
            _1670 = vDiffuse;
        }
        else
        {
            if (_1673 == 2)
            {
                _1670 = t3;
            }
            else
            {
                if (_1673 == 3)
                {
                    _1670 = r_3;
                }
                else
                {
                    _1670 = current;
                }
            }
        }
        highp vec4 _1687;
        if (S3_COLOR_OP == 2)
        {
            _1687 = _1653;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1687 = _1670;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1687 = _1653 * _1670;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1687 = (_1653 * _1670) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1687 = _1653 + _1670;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1687 = mix(_1670, _1653, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1687 = mix(_1670, _1653, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1687 = mix(_1670, _1653, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1687 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1739 = S3_ALPHA_ARG1 & 15;
        highp vec4 _1736;
        if (_1739 == 0)
        {
            _1736 = vDiffuse;
        }
        else
        {
            if (_1739 == 2)
            {
                _1736 = t3;
            }
            else
            {
                if (_1739 == 3)
                {
                    _1736 = r_3;
                }
                else
                {
                    _1736 = current;
                }
            }
        }
        int _1756 = S3_ALPHA_ARG2 & 15;
        highp vec4 _1753;
        if (_1756 == 0)
        {
            _1753 = vDiffuse;
        }
        else
        {
            if (_1756 == 2)
            {
                _1753 = t3;
            }
            else
            {
                if (_1756 == 3)
                {
                    _1753 = r_3;
                }
                else
                {
                    _1753 = current;
                }
            }
        }
        highp vec4 _1770;
        if (S3_ALPHA_OP == 2)
        {
            _1770 = _1736;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1770 = _1753;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1770 = _1736 * _1753;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1770 = (_1736 * _1753) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1770 = _1736 + _1753;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1770 = mix(_1753, _1736, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1770 = mix(_1753, _1736, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1770 = mix(_1753, _1736, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1770 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1687.xyz, _1770.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _717 = current;
        highp vec3 _1825 = clamp(_717.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1883 = _717;
        _1883.x = _1825.x;
        _1883.y = _1825.y;
        _1883.z = _1825.z;
        current = _1883;
    }
    else
    {
        highp vec4 _696 = current;
        highp vec3 _1822 = clamp(_696.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1877 = _696;
        _1877.x = _1822.x;
        _1877.y = _1822.y;
        _1877.z = _1822.z;
        current = _1877;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _739 = current;
        highp vec3 _743 = mix(r_4, _739.xyz, vec3(vFog));
        highp vec4 _1889 = _739;
        _1889.x = _743.x;
        _1889.y = _743.y;
        _1889.z = _743.z;
        current = _1889;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

