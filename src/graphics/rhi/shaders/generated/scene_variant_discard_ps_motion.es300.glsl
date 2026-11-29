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
    bool _137 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_137)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _836;
            if (S0_UV == 1)
            {
                _836 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _836 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _836 = vUv3;
                    }
                    else
                    {
                        _836 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _836);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _836);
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
    vec4 t1;
    highp vec2 uv;
    if (_220)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _856;
            if (S1_UV == 1)
            {
                _856 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _856 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _856 = vUv3;
                    }
                    else
                    {
                        _856 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _876;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _895 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _898 = cos(_895) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _900 = sin(_895) * SceneMaterial_1.gStageBump.data[0].x;
                        _876 = vec4(_898, _900, -_900, _898);
                    }
                    else
                    {
                        _876 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _912 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _914 = _912.x;
                    highp float _917 = _912.y;
                    uv = _856 + vec2((_876.x * _914) + (_876.z * _917), (_876.y * _914) + (_876.w * _917));
                }
                else
                {
                    uv = _856;
                }
            }
            else
            {
                uv = _856;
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
    bool _353 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_353)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _926;
            if (S2_UV == 1)
            {
                _926 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _926 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _926 = vUv3;
                    }
                    else
                    {
                        _926 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _946;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _965 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _968 = cos(_965) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _970 = sin(_965) * SceneMaterial_1.gStageBump.data[1].x;
                        _946 = vec4(_968, _970, -_970, _968);
                    }
                    else
                    {
                        _946 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _982 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _984 = _982.x;
                    highp float _987 = _982.y;
                    uv = _926 + vec2((_946.x * _984) + (_946.z * _987), (_946.y * _984) + (_946.w * _987));
                }
                else
                {
                    uv = _926;
                }
            }
            else
            {
                uv = _926;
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
    bool _404 = STAGES > 3;
    vec4 t3;
    if (_404)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _996;
            if (S3_UV == 1)
            {
                _996 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _996 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _996 = vUv3;
                    }
                    else
                    {
                        _996 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1016;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1035 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1038 = cos(_1035) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1040 = sin(_1035) * SceneMaterial_1.gStageBump.data[2].x;
                        _1016 = vec4(_1038, _1040, -_1040, _1038);
                    }
                    else
                    {
                        _1016 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1052 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1054 = _1052.x;
                    highp float _1057 = _1052.y;
                    uv = _996 + vec2((_1016.x * _1054) + (_1016.z * _1057), (_1016.y * _1054) + (_1016.w * _1057));
                }
                else
                {
                    uv = _996;
                }
            }
            else
            {
                uv = _996;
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
    if (_353)
    {
        if (S2_TEX == 2)
        {
            if (t2.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_404)
    {
        if (S3_TEX == 2)
        {
            if (t3.w < 0.5)
            {
                discard;
            }
        }
    }
    vec4 current = vDiffuse;
    vec4 r_3 = SceneMaterial_1.gTextureFactor;
    if (_137)
    {
        int _1080 = S0_COLOR_ARG1 & 15;
        vec4 _1077;
        if (_1080 == 0)
        {
            _1077 = vDiffuse;
        }
        else
        {
            if (_1080 == 2)
            {
                _1077 = t0;
            }
            else
            {
                if (_1080 == 3)
                {
                    _1077 = r_3;
                }
                else
                {
                    _1077 = current;
                }
            }
        }
        int _1097 = S0_COLOR_ARG2 & 15;
        vec4 _1094;
        if (_1097 == 0)
        {
            _1094 = vDiffuse;
        }
        else
        {
            if (_1097 == 2)
            {
                _1094 = t0;
            }
            else
            {
                if (_1097 == 3)
                {
                    _1094 = r_3;
                }
                else
                {
                    _1094 = current;
                }
            }
        }
        vec4 _1111;
        if (S0_COLOR_OP == 2)
        {
            _1111 = _1077;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1111 = _1094;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1111 = _1077 * _1094;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1111 = (_1077 * _1094) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1111 = _1077 + _1094;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1111 = mix(_1094, _1077, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1111 = mix(_1094, _1077, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1111 = mix(_1094, _1077, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1111 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1163 = S0_ALPHA_ARG1 & 15;
        vec4 _1160;
        if (_1163 == 0)
        {
            _1160 = vDiffuse;
        }
        else
        {
            if (_1163 == 2)
            {
                _1160 = t0;
            }
            else
            {
                if (_1163 == 3)
                {
                    _1160 = r_3;
                }
                else
                {
                    _1160 = current;
                }
            }
        }
        int _1180 = S0_ALPHA_ARG2 & 15;
        vec4 _1177;
        if (_1180 == 0)
        {
            _1177 = vDiffuse;
        }
        else
        {
            if (_1180 == 2)
            {
                _1177 = t0;
            }
            else
            {
                if (_1180 == 3)
                {
                    _1177 = r_3;
                }
                else
                {
                    _1177 = current;
                }
            }
        }
        vec4 _1194;
        if (S0_ALPHA_OP == 2)
        {
            _1194 = _1160;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1194 = _1177;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1194 = _1160 * _1177;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1194 = (_1160 * _1177) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1194 = _1160 + _1177;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1194 = mix(_1177, _1160, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1194 = mix(_1177, _1160, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _1194 = mix(_1177, _1160, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1194 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1111.xyz, _1194.w);
    }
    if (_220)
    {
        int _1257 = S1_COLOR_ARG1 & 15;
        vec4 _1254;
        if (_1257 == 0)
        {
            _1254 = vDiffuse;
        }
        else
        {
            if (_1257 == 2)
            {
                _1254 = t1;
            }
            else
            {
                if (_1257 == 3)
                {
                    _1254 = r_3;
                }
                else
                {
                    _1254 = current;
                }
            }
        }
        int _1274 = S1_COLOR_ARG2 & 15;
        vec4 _1271;
        if (_1274 == 0)
        {
            _1271 = vDiffuse;
        }
        else
        {
            if (_1274 == 2)
            {
                _1271 = t1;
            }
            else
            {
                if (_1274 == 3)
                {
                    _1271 = r_3;
                }
                else
                {
                    _1271 = current;
                }
            }
        }
        vec4 _1288;
        if (S1_COLOR_OP == 2)
        {
            _1288 = _1254;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1288 = _1271;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1288 = _1254 * _1271;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1288 = (_1254 * _1271) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1288 = _1254 + _1271;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1288 = mix(_1271, _1254, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1288 = mix(_1271, _1254, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1288 = mix(_1271, _1254, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1288 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1340 = S1_ALPHA_ARG1 & 15;
        vec4 _1337;
        if (_1340 == 0)
        {
            _1337 = vDiffuse;
        }
        else
        {
            if (_1340 == 2)
            {
                _1337 = t1;
            }
            else
            {
                if (_1340 == 3)
                {
                    _1337 = r_3;
                }
                else
                {
                    _1337 = current;
                }
            }
        }
        int _1357 = S1_ALPHA_ARG2 & 15;
        vec4 _1354;
        if (_1357 == 0)
        {
            _1354 = vDiffuse;
        }
        else
        {
            if (_1357 == 2)
            {
                _1354 = t1;
            }
            else
            {
                if (_1357 == 3)
                {
                    _1354 = r_3;
                }
                else
                {
                    _1354 = current;
                }
            }
        }
        vec4 _1371;
        if (S1_ALPHA_OP == 2)
        {
            _1371 = _1337;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1371 = _1354;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1371 = _1337 * _1354;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1371 = (_1337 * _1354) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1371 = _1337 + _1354;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1371 = mix(_1354, _1337, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1371 = mix(_1354, _1337, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _1371 = mix(_1354, _1337, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1371 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1288.xyz, _1371.w);
    }
    if (_353)
    {
        int _1434 = S2_COLOR_ARG1 & 15;
        vec4 _1431;
        if (_1434 == 0)
        {
            _1431 = vDiffuse;
        }
        else
        {
            if (_1434 == 2)
            {
                _1431 = t2;
            }
            else
            {
                if (_1434 == 3)
                {
                    _1431 = r_3;
                }
                else
                {
                    _1431 = current;
                }
            }
        }
        int _1451 = S2_COLOR_ARG2 & 15;
        vec4 _1448;
        if (_1451 == 0)
        {
            _1448 = vDiffuse;
        }
        else
        {
            if (_1451 == 2)
            {
                _1448 = t2;
            }
            else
            {
                if (_1451 == 3)
                {
                    _1448 = r_3;
                }
                else
                {
                    _1448 = current;
                }
            }
        }
        vec4 _1465;
        if (S2_COLOR_OP == 2)
        {
            _1465 = _1431;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1465 = _1448;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1465 = _1431 * _1448;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1465 = (_1431 * _1448) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1465 = _1431 + _1448;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1465 = mix(_1448, _1431, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1465 = mix(_1448, _1431, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1465 = mix(_1448, _1431, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1465 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1517 = S2_ALPHA_ARG1 & 15;
        vec4 _1514;
        if (_1517 == 0)
        {
            _1514 = vDiffuse;
        }
        else
        {
            if (_1517 == 2)
            {
                _1514 = t2;
            }
            else
            {
                if (_1517 == 3)
                {
                    _1514 = r_3;
                }
                else
                {
                    _1514 = current;
                }
            }
        }
        int _1534 = S2_ALPHA_ARG2 & 15;
        vec4 _1531;
        if (_1534 == 0)
        {
            _1531 = vDiffuse;
        }
        else
        {
            if (_1534 == 2)
            {
                _1531 = t2;
            }
            else
            {
                if (_1534 == 3)
                {
                    _1531 = r_3;
                }
                else
                {
                    _1531 = current;
                }
            }
        }
        vec4 _1548;
        if (S2_ALPHA_OP == 2)
        {
            _1548 = _1514;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1548 = _1531;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1548 = _1514 * _1531;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1548 = (_1514 * _1531) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1548 = _1514 + _1531;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1548 = mix(_1531, _1514, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1548 = mix(_1531, _1514, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _1548 = mix(_1531, _1514, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1548 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1465.xyz, _1548.w);
    }
    if (_404)
    {
        int _1611 = S3_COLOR_ARG1 & 15;
        vec4 _1608;
        if (_1611 == 0)
        {
            _1608 = vDiffuse;
        }
        else
        {
            if (_1611 == 2)
            {
                _1608 = t3;
            }
            else
            {
                if (_1611 == 3)
                {
                    _1608 = r_3;
                }
                else
                {
                    _1608 = current;
                }
            }
        }
        int _1628 = S3_COLOR_ARG2 & 15;
        vec4 _1625;
        if (_1628 == 0)
        {
            _1625 = vDiffuse;
        }
        else
        {
            if (_1628 == 2)
            {
                _1625 = t3;
            }
            else
            {
                if (_1628 == 3)
                {
                    _1625 = r_3;
                }
                else
                {
                    _1625 = current;
                }
            }
        }
        vec4 _1642;
        if (S3_COLOR_OP == 2)
        {
            _1642 = _1608;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1642 = _1625;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1642 = _1608 * _1625;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1642 = (_1608 * _1625) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1642 = _1608 + _1625;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1642 = mix(_1625, _1608, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1642 = mix(_1625, _1608, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1642 = mix(_1625, _1608, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1642 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1694 = S3_ALPHA_ARG1 & 15;
        vec4 _1691;
        if (_1694 == 0)
        {
            _1691 = vDiffuse;
        }
        else
        {
            if (_1694 == 2)
            {
                _1691 = t3;
            }
            else
            {
                if (_1694 == 3)
                {
                    _1691 = r_3;
                }
                else
                {
                    _1691 = current;
                }
            }
        }
        int _1711 = S3_ALPHA_ARG2 & 15;
        vec4 _1708;
        if (_1711 == 0)
        {
            _1708 = vDiffuse;
        }
        else
        {
            if (_1711 == 2)
            {
                _1708 = t3;
            }
            else
            {
                if (_1711 == 3)
                {
                    _1708 = r_3;
                }
                else
                {
                    _1708 = current;
                }
            }
        }
        vec4 _1725;
        if (S3_ALPHA_OP == 2)
        {
            _1725 = _1691;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1725 = _1708;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1725 = _1691 * _1708;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1725 = (_1691 * _1708) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1725 = _1691 + _1708;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1725 = mix(_1708, _1691, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1725 = mix(_1708, _1691, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _1725 = mix(_1708, _1691, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1725 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        current = vec4(_1642.xyz, _1725.w);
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
        vec4 _728 = current;
        vec3 _1780 = clamp(_728.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        vec4 _1836 = _728;
        _1836.x = _1780.x;
        _1836.y = _1780.y;
        _1836.z = _1780.z;
        current = _1836;
    }
    else
    {
        vec4 _707 = current;
        vec3 _1777 = clamp(_707.xyz, vec3(0.0), vec3(1.0));
        vec4 _1830 = _707;
        _1830.x = _1777.x;
        _1830.y = _1777.y;
        _1830.z = _1777.z;
        current = _1830;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        vec4 _757 = current;
        vec3 _761 = mix(r_4, _757.xyz, vec3(vFog));
        vec4 _1842 = _757;
        _1842.x = _761.x;
        _1842.y = _761.y;
        _1842.z = _761.z;
        current = _1842;
    }
    rhi_FragColor = current;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * current.w);
}

