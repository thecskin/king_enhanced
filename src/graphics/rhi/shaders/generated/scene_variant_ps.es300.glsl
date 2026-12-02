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
    bool _105 = STAGES > 0;
    highp vec4 full0;
    vec4 t0;
    if (_105)
    {
        if (S0_TEX != 0)
        {
            highp vec2 _770;
            if (S0_UV == 1)
            {
                _770 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _770 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _770 = vUv3;
                    }
                    else
                    {
                        _770 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                highp vec4 sampled = texture(tex0Full, _770);
                vec4 r = sampled;
                full0 = sampled;
                t0 = r;
            }
            else
            {
                full0 = vec4(1.0);
                t0 = texture(tex0, _770);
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
    bool _188 = STAGES > 1;
    highp vec4 full1;
    highp vec4 t1;
    highp vec2 uv;
    if (_188)
    {
        if (S1_TEX != 0)
        {
            highp vec2 _790;
            if (S1_UV == 1)
            {
                _790 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _790 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _790 = vUv3;
                    }
                    else
                    {
                        _790 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    highp vec4 _810;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        highp float _829 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        highp float _832 = cos(_829) * SceneMaterial_1.gStageBump.data[0].x;
                        highp float _834 = sin(_829) * SceneMaterial_1.gStageBump.data[0].x;
                        _810 = vec4(_832, _834, -_834, _832);
                    }
                    else
                    {
                        _810 = SceneMaterial_1.gStageBump.data[0];
                    }
                    highp vec2 _846 = ((full0.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _848 = _846.x;
                    highp float _851 = _846.y;
                    uv = _790 + vec2((_810.x * _848) + (_810.z * _851), (_810.y * _848) + (_810.w * _851));
                }
                else
                {
                    uv = _790;
                }
            }
            else
            {
                uv = _790;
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
                highp vec4 _861;
                do
                {
                    if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
                    {
                        _861 = sampled_2;
                        break;
                    }
                    highp vec3 _879 = (sampled_2.xyz * SceneEnvironment_1.gDialParams.z) * SceneEnvironment_1.gDialTint.xyz;
                    highp float _885 = max(max(_879.x, _879.y), max(_879.z, 0.001000000047497451305389404296875));
                    float _899 = sampled_2.w;
                    _861 = vec4(((_879 * ((0.800000011920928955078125 * (1.0 - exp(_885 * (-1.25)))) / _885)) + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.y * _899) * (1.0 - dot(t0.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))))) * SceneEnvironment_1.gDialTint.w, _899);
                    break;
                } while(false);
                full1 = vec4(1.0);
                t1 = _861;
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
    bool _393 = STAGES > 2;
    highp vec4 full2;
    vec4 t2;
    if (_393)
    {
        if (S2_TEX != 0)
        {
            highp vec2 _912;
            if (S2_UV == 1)
            {
                _912 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _912 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _912 = vUv3;
                    }
                    else
                    {
                        _912 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    highp vec4 _932;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        highp float _951 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        highp float _954 = cos(_951) * SceneMaterial_1.gStageBump.data[1].x;
                        highp float _956 = sin(_951) * SceneMaterial_1.gStageBump.data[1].x;
                        _932 = vec4(_954, _956, -_956, _954);
                    }
                    else
                    {
                        _932 = SceneMaterial_1.gStageBump.data[1];
                    }
                    highp vec2 _968 = ((full1.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _970 = _968.x;
                    highp float _973 = _968.y;
                    uv = _912 + vec2((_932.x * _970) + (_932.z * _973), (_932.y * _970) + (_932.w * _973));
                }
                else
                {
                    uv = _912;
                }
            }
            else
            {
                uv = _912;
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
    bool _444 = STAGES > 3;
    vec4 t3;
    if (_444)
    {
        if (S3_TEX != 0)
        {
            highp vec2 _982;
            if (S3_UV == 1)
            {
                _982 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _982 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _982 = vUv3;
                    }
                    else
                    {
                        _982 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    highp vec4 _1002;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        highp float _1021 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        highp float _1024 = cos(_1021) * SceneMaterial_1.gStageBump.data[2].x;
                        highp float _1026 = sin(_1021) * SceneMaterial_1.gStageBump.data[2].x;
                        _1002 = vec4(_1024, _1026, -_1026, _1024);
                    }
                    else
                    {
                        _1002 = SceneMaterial_1.gStageBump.data[2];
                    }
                    highp vec2 _1038 = ((full2.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    highp float _1040 = _1038.x;
                    highp float _1043 = _1038.y;
                    uv = _982 + vec2((_1002.x * _1040) + (_1002.z * _1043), (_1002.y * _1040) + (_1002.w * _1043));
                }
                else
                {
                    uv = _982;
                }
            }
            else
            {
                uv = _982;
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
    if (_105)
    {
        int _1066 = S0_COLOR_ARG1 & 15;
        highp vec4 _1063;
        if (_1066 == 0)
        {
            _1063 = vDiffuse;
        }
        else
        {
            if (_1066 == 2)
            {
                _1063 = t0;
            }
            else
            {
                if (_1066 == 3)
                {
                    _1063 = r_3;
                }
                else
                {
                    _1063 = current;
                }
            }
        }
        int _1083 = S0_COLOR_ARG2 & 15;
        highp vec4 _1080;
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
        highp vec4 _1097;
        if (S0_COLOR_OP == 2)
        {
            _1097 = _1063;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _1097 = _1080;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _1097 = _1063 * _1080;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _1097 = (_1063 * _1080) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _1097 = _1063 + _1080;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _1097 = mix(_1080, _1063, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _1097 = mix(_1080, _1063, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _1097 = mix(_1080, _1063, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1097 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1149 = S0_ALPHA_ARG1 & 15;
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
        int _1166 = S0_ALPHA_ARG2 & 15;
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
        if (S0_ALPHA_OP == 2)
        {
            _1180 = _1146;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _1180 = _1163;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _1180 = _1146 * _1163;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _1180 = (_1146 * _1163) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _1180 = _1146 + _1163;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _1180 = mix(_1163, _1146, vec4(t0.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _1180 = mix(_1163, _1146, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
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
        current = vec4(_1097.xyz, _1180.w);
    }
    if (_188)
    {
        int _1243 = S1_COLOR_ARG1 & 15;
        highp vec4 _1240;
        if (_1243 == 0)
        {
            _1240 = vDiffuse;
        }
        else
        {
            if (_1243 == 2)
            {
                _1240 = t1;
            }
            else
            {
                if (_1243 == 3)
                {
                    _1240 = r_3;
                }
                else
                {
                    _1240 = current;
                }
            }
        }
        int _1260 = S1_COLOR_ARG2 & 15;
        highp vec4 _1257;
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
        highp vec4 _1274;
        if (S1_COLOR_OP == 2)
        {
            _1274 = _1240;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _1274 = _1257;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _1274 = _1240 * _1257;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _1274 = (_1240 * _1257) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _1274 = _1240 + _1257;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _1274 = mix(_1257, _1240, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _1274 = mix(_1257, _1240, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _1274 = mix(_1257, _1240, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1274 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1326 = S1_ALPHA_ARG1 & 15;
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
        int _1343 = S1_ALPHA_ARG2 & 15;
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
        if (S1_ALPHA_OP == 2)
        {
            _1357 = _1323;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _1357 = _1340;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _1357 = _1323 * _1340;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _1357 = (_1323 * _1340) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _1357 = _1323 + _1340;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _1357 = mix(_1340, _1323, vec4(t1.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _1357 = mix(_1340, _1323, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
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
        current = vec4(_1274.xyz, _1357.w);
    }
    if (_393)
    {
        int _1420 = S2_COLOR_ARG1 & 15;
        highp vec4 _1417;
        if (_1420 == 0)
        {
            _1417 = vDiffuse;
        }
        else
        {
            if (_1420 == 2)
            {
                _1417 = t2;
            }
            else
            {
                if (_1420 == 3)
                {
                    _1417 = r_3;
                }
                else
                {
                    _1417 = current;
                }
            }
        }
        int _1437 = S2_COLOR_ARG2 & 15;
        highp vec4 _1434;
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
        highp vec4 _1451;
        if (S2_COLOR_OP == 2)
        {
            _1451 = _1417;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _1451 = _1434;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _1451 = _1417 * _1434;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _1451 = (_1417 * _1434) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _1451 = _1417 + _1434;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _1451 = mix(_1434, _1417, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _1451 = mix(_1434, _1417, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _1451 = mix(_1434, _1417, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1451 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1503 = S2_ALPHA_ARG1 & 15;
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
        int _1520 = S2_ALPHA_ARG2 & 15;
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
        if (S2_ALPHA_OP == 2)
        {
            _1534 = _1500;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _1534 = _1517;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _1534 = _1500 * _1517;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _1534 = (_1500 * _1517) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _1534 = _1500 + _1517;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _1534 = mix(_1517, _1500, vec4(t2.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _1534 = mix(_1517, _1500, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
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
        current = vec4(_1451.xyz, _1534.w);
    }
    if (_444)
    {
        int _1597 = S3_COLOR_ARG1 & 15;
        highp vec4 _1594;
        if (_1597 == 0)
        {
            _1594 = vDiffuse;
        }
        else
        {
            if (_1597 == 2)
            {
                _1594 = t3;
            }
            else
            {
                if (_1597 == 3)
                {
                    _1594 = r_3;
                }
                else
                {
                    _1594 = current;
                }
            }
        }
        int _1614 = S3_COLOR_ARG2 & 15;
        highp vec4 _1611;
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
        highp vec4 _1628;
        if (S3_COLOR_OP == 2)
        {
            _1628 = _1594;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _1628 = _1611;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _1628 = _1594 * _1611;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _1628 = (_1594 * _1611) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _1628 = _1594 + _1611;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _1628 = mix(_1611, _1594, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _1628 = mix(_1611, _1594, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _1628 = mix(_1611, _1594, vec4(current.w));
                                    }
                                    else
                                    {
                                        _1628 = current;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _1680 = S3_ALPHA_ARG1 & 15;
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
        int _1697 = S3_ALPHA_ARG2 & 15;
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
        if (S3_ALPHA_OP == 2)
        {
            _1711 = _1677;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _1711 = _1694;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _1711 = _1677 * _1694;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _1711 = (_1677 * _1694) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _1711 = _1677 + _1694;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _1711 = mix(_1694, _1677, vec4(t3.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _1711 = mix(_1694, _1677, vec4(r_3.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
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
        current = vec4(_1628.xyz, _1711.w);
    }
    if (SPECULAR != 0)
    {
        highp vec4 _713 = current;
        highp vec3 _1766 = clamp(_713.xyz + vSpecular.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1781 = _713;
        _1781.x = _1766.x;
        _1781.y = _1766.y;
        _1781.z = _1766.z;
        current = _1781;
    }
    else
    {
        highp vec4 _692 = current;
        highp vec3 _1763 = clamp(_692.xyz, vec3(0.0), vec3(1.0));
        highp vec4 _1775 = _692;
        _1775.x = _1763.x;
        _1775.y = _1763.y;
        _1775.z = _1763.z;
        current = _1775;
    }
    if (FOG != 0)
    {
        vec3 r_4 = SceneEnvironment_1.gFogColor.xyz;
        highp vec4 _735 = current;
        highp vec3 _739 = mix(r_4, _735.xyz, vec3(vFog));
        highp vec4 _1787 = _735;
        _1787.x = _739.x;
        _1787.y = _739.y;
        _1787.z = _739.z;
        current = _1787;
    }
    rhi_FragColor = current;
}

