#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneForwardHdr.slang (PSForwardHdrVariant), не править

struct _MatrixStorage_float4x4_ColMajorstd140
{
    vec4 data[4];
};

struct _Array_std140_vector_float_4_4
{
    vec4 data[4];
};

struct _Array_std140_vector_int_4_4
{
    ivec4 data[4];
};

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
#ifndef SPIRV_CROSS_CONSTANT_ID_19
#define SPIRV_CROSS_CONSTANT_ID_19 0
#endif
const int S1_TEX = SPIRV_CROSS_CONSTANT_ID_19;
#ifndef SPIRV_CROSS_CONSTANT_ID_18
#define SPIRV_CROSS_CONSTANT_ID_18 0
#endif
const int S1_UV = SPIRV_CROSS_CONSTANT_ID_18;
#ifndef SPIRV_CROSS_CONSTANT_ID_4
#define SPIRV_CROSS_CONSTANT_ID_4 0
#endif
const int S0_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_4;
#ifndef SPIRV_CROSS_CONSTANT_ID_27
#define SPIRV_CROSS_CONSTANT_ID_27 0
#endif
const int S2_TEX = SPIRV_CROSS_CONSTANT_ID_27;
#ifndef SPIRV_CROSS_CONSTANT_ID_26
#define SPIRV_CROSS_CONSTANT_ID_26 0
#endif
const int S2_UV = SPIRV_CROSS_CONSTANT_ID_26;
#ifndef SPIRV_CROSS_CONSTANT_ID_12
#define SPIRV_CROSS_CONSTANT_ID_12 0
#endif
const int S1_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_12;
#ifndef SPIRV_CROSS_CONSTANT_ID_35
#define SPIRV_CROSS_CONSTANT_ID_35 0
#endif
const int S3_TEX = SPIRV_CROSS_CONSTANT_ID_35;
#ifndef SPIRV_CROSS_CONSTANT_ID_34
#define SPIRV_CROSS_CONSTANT_ID_34 0
#endif
const int S3_UV = SPIRV_CROSS_CONSTANT_ID_34;
#ifndef SPIRV_CROSS_CONSTANT_ID_20
#define SPIRV_CROSS_CONSTANT_ID_20 0
#endif
const int S2_COLOR_OP = SPIRV_CROSS_CONSTANT_ID_20;

struct Light_std140
{
    vec4 diffuse;
    vec4 specular;
    vec4 ambient;
    vec4 position;
    vec4 direction;
    vec4 attenuation;
    vec4 spot;
};

struct _Array_std140_Light8
{
    Light_std140 data[8];
};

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

struct DeferredLight_std140
{
    vec4 position;
    vec4 color;
    vec4 direction;
    vec4 attenuation;
    vec4 spot;
    vec4 up;
    vec4 beam;
    vec4 shape;
    vec4 shadow;
};

struct _Array_std140_DeferredLight10
{
    DeferredLight_std140 data[10];
};

struct _Array_std140_vector_float_4_64
{
    vec4 data[64];
};

struct _Array_std140_vector_float_4_16
{
    vec4 data[16];
};

layout(std140) uniform SceneObject
{
    _MatrixStorage_float4x4_ColMajorstd140 gWorld;
    ivec4 gObjectFlags;
    _Array_std140_vector_float_4_4 gEnvMatrix;
    vec4 gEnvCamera;
} SceneObject_1;

layout(std140) uniform SceneMaterial
{
    vec4 gTextureFactor;
    vec4 gAlphaRef;
    _Array_std140_vector_int_4_4 gStageOp;
    _Array_std140_vector_int_4_4 gStageArg;
    _Array_std140_vector_float_4_4 gStageBump;
    vec4 gMatDiffuse;
    vec4 gMatAmbient;
    vec4 gMatSpecular;
    vec4 gMatEmissive;
    vec4 gMatParams;
    ivec4 gMatSources;
    ivec4 gMatFlags;
    ivec4 gUvMode;
    _Array_std140_vector_float_4_4 gUvMove;
    _Array_std140_vector_float_4_4 gUvParams;
} SceneMaterial_1;

layout(std140) uniform SceneFrame
{
    vec4 gFrameTime;
} SceneFrame_1;

layout(std140) uniform SceneEnvironment
{
    vec4 gAmbient;
    vec4 gFogColor;
    vec4 gFogRange;
    ivec4 gLightCount;
    _Array_std140_Light8 gLights;
    vec4 gCabDimming;
    vec4 gDialTint;
    vec4 gDialParams;
} SceneEnvironment_1;

layout(std140) uniform SceneLights
{
    ivec4 gObjectLightCount;
    vec4 gLateParams;
    _Array_std140_DeferredLight10 gObjectLights;
} SceneLights_1;

layout(std140) uniform DeferredShadows
{
    _Array_std140_vector_float_4_64 gShadowMatrix;
    _Array_std140_vector_float_4_16 gShadowRect;
    vec4 gShadowParams;
    _Array_std140_vector_float_4_16 gCascadeMatrix;
    vec4 gCascadeSplit;
    vec4 gCascadeTexel;
    vec4 gCascadeParams;
    vec4 gCascadePcf;
    _Array_std140_vector_float_4_4 gCascadeCenter;
    vec4 gShadowFilter;
} DeferredShadows_1;

uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex2;
uniform sampler2D tex3;
uniform sampler2DArrayShadow tex9;
uniform sampler2DShadow tex8;

in vec4 vDiffuse;
in vec4 vNormal;
in vec4 vView;
in vec2 vUv0;
in vec2 vUv1;
in vec2 vUv2;
in vec2 vUv3;
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _6791 = false;
    vec3 _3042 = dFdx(vView.xyz);
    vec3 _3045 = dFdy(vView.xyz);
    vec3 _3017 = normalize(cross(_3042, _3045));
    vec3 _3011;
    if (dot(_3017, vView.xyz) > 0.0)
    {
        _3011 = -_3017;
    }
    else
    {
        _3011 = _3017;
    }
    float _3024 = length(vNormal.xyz);
    if (_3024 > 9.9999999747524270787835121154785e-07)
    {
        _3011 = vNormal.xyz / vec3(_3024);
    }
    else
    {
        _3011 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_3011, _3011) < (-0.89999997615814208984375))
    {
        _3011 = -_3011;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _3047;
    do
    {
        int _3048;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _3048 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _3048 = -1;
        }
        bool _3049;
        if (_3048 >= 0)
        {
            _3049 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _3049 = false;
        }
        if (_3049)
        {
            float _3083 = (SceneMaterial_1.gMatParams.z * float(_3048)) * 0.0039215688593685626983642578125;
            float _3050;
            if (_3083 > 0.9900000095367431640625)
            {
                _3050 = 1.0;
            }
            else
            {
                _3050 = _3083;
            }
            _3047 = _3050;
            break;
        }
        _3047 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _3047);
    bool _3109 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3110 = STAGES > 0;
    vec4 _3095;
    if (_3110)
    {
        if (S0_TEX != 0)
        {
            vec2 _3321;
            if (S0_UV == 1)
            {
                _3321 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3321 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3321 = vUv3;
                    }
                    else
                    {
                        _3321 = vUv0;
                    }
                }
            }
            _3095 = texture(tex0, _3321);
        }
        else
        {
            _3095 = vec4(1.0);
        }
    }
    else
    {
        _3095 = vec4(1.0);
    }
    bool _3122 = STAGES > 1;
    vec4 _3096;
    vec2 _3097;
    if (_3122)
    {
        if (S1_TEX != 0)
        {
            vec2 _3341;
            if (S1_UV == 1)
            {
                _3341 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3341 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3341 = vUv3;
                    }
                    else
                    {
                        _3341 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3361;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3380 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3383 = cos(_3380) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3385 = sin(_3380) * SceneMaterial_1.gStageBump.data[0].x;
                        _3361 = vec4(_3383, _3385, -_3385, _3383);
                    }
                    else
                    {
                        _3361 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3397 = ((_3095.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3399 = _3397.x;
                    float _3402 = _3397.y;
                    _3097 = _3341 + vec2((_3361.x * _3399) + (_3361.z * _3402), (_3361.y * _3399) + (_3361.w * _3402));
                }
                else
                {
                    _3097 = _3341;
                }
            }
            else
            {
                _3097 = _3341;
            }
            _3096 = texture(tex1, _3097);
        }
        else
        {
            _3096 = vec4(1.0);
        }
    }
    else
    {
        _3096 = vec4(1.0);
    }
    bool _3147 = STAGES > 2;
    vec4 _3098;
    if (_3147)
    {
        if (S2_TEX != 0)
        {
            vec2 _3411;
            if (S2_UV == 1)
            {
                _3411 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3411 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3411 = vUv3;
                    }
                    else
                    {
                        _3411 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3431;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3450 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3453 = cos(_3450) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3455 = sin(_3450) * SceneMaterial_1.gStageBump.data[1].x;
                        _3431 = vec4(_3453, _3455, -_3455, _3453);
                    }
                    else
                    {
                        _3431 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3467 = ((_3096.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3469 = _3467.x;
                    float _3472 = _3467.y;
                    _3097 = _3411 + vec2((_3431.x * _3469) + (_3431.z * _3472), (_3431.y * _3469) + (_3431.w * _3472));
                }
                else
                {
                    _3097 = _3411;
                }
            }
            else
            {
                _3097 = _3411;
            }
            _3098 = texture(tex2, _3097);
        }
        else
        {
            _3098 = vec4(1.0);
        }
    }
    else
    {
        _3098 = vec4(1.0);
    }
    bool _3172 = STAGES > 3;
    vec4 _3099;
    if (_3172)
    {
        if (S3_TEX != 0)
        {
            vec2 _3481;
            if (S3_UV == 1)
            {
                _3481 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3481 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3481 = vUv3;
                    }
                    else
                    {
                        _3481 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3501;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3520 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3523 = cos(_3520) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3525 = sin(_3520) * SceneMaterial_1.gStageBump.data[2].x;
                        _3501 = vec4(_3523, _3525, -_3525, _3523);
                    }
                    else
                    {
                        _3501 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3537 = ((_3098.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3539 = _3537.x;
                    float _3542 = _3537.y;
                    _3097 = _3481 + vec2((_3501.x * _3539) + (_3501.z * _3542), (_3501.y * _3539) + (_3501.w * _3542));
                }
                else
                {
                    _3097 = _3481;
                }
            }
            else
            {
                _3097 = _3481;
            }
            _3099 = texture(tex3, _3097);
        }
        else
        {
            _3099 = vec4(1.0);
        }
    }
    else
    {
        _3099 = vec4(1.0);
    }
    if (_3110)
    {
        if (S0_TEX == 2)
        {
            if (_3095.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3122)
    {
        if (S1_TEX == 2)
        {
            if (_3096.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3147)
    {
        if (S2_TEX == 2)
        {
            if (_3098.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3172)
    {
        if (S3_TEX == 2)
        {
            if (_3099.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3100;
    if (_3109)
    {
        _3100 = S0_COLOR_OP != 22;
    }
    else
    {
        _3100 = false;
    }
    vec4 _3551;
    if (_3100)
    {
        vec3 _3600 = clamp(_3095.xyz, vec3(0.0), vec3(1.0));
        vec3 _3568 = _3600 * 12.9200000762939453125;
        vec3 _3572 = (pow(_3600, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3562;
        if (_3600.x <= 0.003130800090730190277099609375)
        {
            _3562 = _3568.x;
        }
        else
        {
            _3562 = _3572.x;
        }
        float _3563;
        if (_3600.y <= 0.003130800090730190277099609375)
        {
            _3563 = _3568.y;
        }
        else
        {
            _3563 = _3572.y;
        }
        float _3564;
        if (_3600.z <= 0.003130800090730190277099609375)
        {
            _3564 = _3568.z;
        }
        else
        {
            _3564 = _3572.z;
        }
        _3551 = vec4(vec3(_3562, _3563, _3564), _3095.w);
    }
    else
    {
        _3551 = _3095;
    }
    bool _3601;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3601 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3601 = false;
    }
    vec4 _3602;
    if (_3601)
    {
        _3602 = vec4(0.0, 0.0, 0.0, _3551.w);
    }
    else
    {
        _3602 = _3551;
    }
    if (_3109)
    {
        _3100 = S1_COLOR_OP != 22;
    }
    else
    {
        _3100 = false;
    }
    vec4 _3629;
    if (_3100)
    {
        vec3 _3678 = clamp(_3096.xyz, vec3(0.0), vec3(1.0));
        vec3 _3646 = _3678 * 12.9200000762939453125;
        vec3 _3650 = (pow(_3678, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3640;
        if (_3678.x <= 0.003130800090730190277099609375)
        {
            _3640 = _3646.x;
        }
        else
        {
            _3640 = _3650.x;
        }
        float _3641;
        if (_3678.y <= 0.003130800090730190277099609375)
        {
            _3641 = _3646.y;
        }
        else
        {
            _3641 = _3650.y;
        }
        float _3642;
        if (_3678.z <= 0.003130800090730190277099609375)
        {
            _3642 = _3646.z;
        }
        else
        {
            _3642 = _3650.z;
        }
        _3629 = vec4(vec3(_3640, _3641, _3642), _3096.w);
    }
    else
    {
        _3629 = _3096;
    }
    bool _3679;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3679 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3679 = false;
    }
    vec4 _3680;
    if (_3679)
    {
        _3680 = vec4(0.0, 0.0, 0.0, _3629.w);
    }
    else
    {
        _3680 = _3629;
    }
    if (_3109)
    {
        _3100 = S2_COLOR_OP != 22;
    }
    else
    {
        _3100 = false;
    }
    vec4 _3707;
    if (_3100)
    {
        vec3 _3756 = clamp(_3098.xyz, vec3(0.0), vec3(1.0));
        vec3 _3724 = _3756 * 12.9200000762939453125;
        vec3 _3728 = (pow(_3756, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3718;
        if (_3756.x <= 0.003130800090730190277099609375)
        {
            _3718 = _3724.x;
        }
        else
        {
            _3718 = _3728.x;
        }
        float _3719;
        if (_3756.y <= 0.003130800090730190277099609375)
        {
            _3719 = _3724.y;
        }
        else
        {
            _3719 = _3728.y;
        }
        float _3720;
        if (_3756.z <= 0.003130800090730190277099609375)
        {
            _3720 = _3724.z;
        }
        else
        {
            _3720 = _3728.z;
        }
        _3707 = vec4(vec3(_3718, _3719, _3720), _3098.w);
    }
    else
    {
        _3707 = _3098;
    }
    bool _3757;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3757 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3757 = false;
    }
    vec4 _3758;
    if (_3757)
    {
        _3758 = vec4(0.0, 0.0, 0.0, _3707.w);
    }
    else
    {
        _3758 = _3707;
    }
    vec4 _3785;
    if (_3109)
    {
        vec3 _3834 = clamp(_3099.xyz, vec3(0.0), vec3(1.0));
        vec3 _3802 = _3834 * 12.9200000762939453125;
        vec3 _3806 = (pow(_3834, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3796;
        if (_3834.x <= 0.003130800090730190277099609375)
        {
            _3796 = _3802.x;
        }
        else
        {
            _3796 = _3806.x;
        }
        float _3797;
        if (_3834.y <= 0.003130800090730190277099609375)
        {
            _3797 = _3802.y;
        }
        else
        {
            _3797 = _3806.y;
        }
        float _3798;
        if (_3834.z <= 0.003130800090730190277099609375)
        {
            _3798 = _3802.z;
        }
        else
        {
            _3798 = _3806.z;
        }
        _3785 = vec4(vec3(_3796, _3797, _3798), _3099.w);
    }
    else
    {
        _3785 = _3099;
    }
    bool _3835;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3835 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3835 = false;
    }
    vec4 _3836;
    if (_3835)
    {
        _3836 = vec4(0.0, 0.0, 0.0, _3785.w);
    }
    else
    {
        _3836 = _3785;
    }
    if (_3122)
    {
        _3100 = S1_TEX != 0;
    }
    else
    {
        _3100 = false;
    }
    if (_3100)
    {
        _3100 = S1_COLOR_OP != 22;
    }
    else
    {
        _3100 = false;
    }
    if (_3100)
    {
        _3100 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _3100 = false;
    }
    vec4 _3101;
    if (_3100)
    {
        vec4 _3864;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _3864 = _3096;
                break;
            }
            bool _3877 = _3096.w > 0.5;
            vec3 _3865;
            if (_3877)
            {
                _3865 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
            }
            else
            {
                _3865 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
            }
            vec3 _3897 = _3865;
            vec3 _3898 = _3096.xyz * _3897;
            float _3904 = max(max(_3898.x, _3898.y), max(_3898.z, 0.001000000047497451305389404296875));
            vec3 _3911 = _3898 * ((0.800000011920928955078125 * (1.0 - exp(_3904 * (-1.25)))) / _3904);
            if (!_3877)
            {
                _3865 = _3911 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _3096.w) * (1.0 - dot(_3602.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _3865 = _3911;
            }
            _3864 = vec4(_3865 * SceneEnvironment_1.gDialTint.w, _3096.w);
            break;
        } while(false);
        _3101 = _3864;
    }
    else
    {
        _3101 = _3680;
    }
    if (lit)
    {
        _3095 = _203;
    }
    else
    {
        _3095 = vDiffuse;
    }
    vec4 _3938;
    if (STAGES > 0)
    {
        int _3978 = S0_COLOR_ARG1 & 15;
        vec4 _3975;
        if (_3978 == 0)
        {
            _3975 = _3095;
        }
        else
        {
            if (_3978 == 2)
            {
                _3975 = _3602;
            }
            else
            {
                if (_3978 == 3)
                {
                    _3975 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3975 = _3095;
                }
            }
        }
        int _3995 = S0_COLOR_ARG2 & 15;
        vec4 _3992;
        if (_3995 == 0)
        {
            _3992 = _3095;
        }
        else
        {
            if (_3995 == 2)
            {
                _3992 = _3602;
            }
            else
            {
                if (_3995 == 3)
                {
                    _3992 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3992 = _3095;
                }
            }
        }
        vec4 _4009;
        if (S0_COLOR_OP == 2)
        {
            _4009 = _3975;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _4009 = _3992;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _4009 = _3975 * _3992;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _4009 = (_3975 * _3992) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _4009 = _3975 + _3992;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _4009 = mix(_3992, _3975, vec4(_3602.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _4009 = mix(_3992, _3975, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _4009 = mix(_3992, _3975, vec4(_3095.w));
                                    }
                                    else
                                    {
                                        _4009 = _3095;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4061 = S0_ALPHA_ARG1 & 15;
        vec4 _4058;
        if (_4061 == 0)
        {
            _4058 = _3095;
        }
        else
        {
            if (_4061 == 2)
            {
                _4058 = _3602;
            }
            else
            {
                if (_4061 == 3)
                {
                    _4058 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4058 = _3095;
                }
            }
        }
        int _4078 = S0_ALPHA_ARG2 & 15;
        vec4 _4075;
        if (_4078 == 0)
        {
            _4075 = _3095;
        }
        else
        {
            if (_4078 == 2)
            {
                _4075 = _3602;
            }
            else
            {
                if (_4078 == 3)
                {
                    _4075 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4075 = _3095;
                }
            }
        }
        vec4 _4092;
        if (S0_ALPHA_OP == 2)
        {
            _4092 = _4058;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _4092 = _4075;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _4092 = _4058 * _4075;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _4092 = (_4058 * _4075) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _4092 = _4058 + _4075;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _4092 = mix(_4075, _4058, vec4(_3602.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _4092 = mix(_4075, _4058, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _4092 = mix(_4075, _4058, vec4(_3095.w));
                                    }
                                    else
                                    {
                                        _4092 = _3095;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3938 = vec4(_4009.xyz, _4092.w);
    }
    else
    {
        _3938 = _3095;
    }
    if (STAGES > 1)
    {
        int _4155 = S1_COLOR_ARG1 & 15;
        vec4 _4152;
        if (_4155 == 0)
        {
            _4152 = _3095;
        }
        else
        {
            if (_4155 == 2)
            {
                _4152 = _3101;
            }
            else
            {
                if (_4155 == 3)
                {
                    _4152 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4152 = _3938;
                }
            }
        }
        int _4172 = S1_COLOR_ARG2 & 15;
        vec4 _4169;
        if (_4172 == 0)
        {
            _4169 = _3095;
        }
        else
        {
            if (_4172 == 2)
            {
                _4169 = _3101;
            }
            else
            {
                if (_4172 == 3)
                {
                    _4169 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4169 = _3938;
                }
            }
        }
        vec4 _4186;
        if (S1_COLOR_OP == 2)
        {
            _4186 = _4152;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4186 = _4169;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4186 = _4152 * _4169;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4186 = (_4152 * _4169) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4186 = _4152 + _4169;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4186 = mix(_4169, _4152, vec4(_3101.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4186 = mix(_4169, _4152, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4186 = mix(_4169, _4152, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4186 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4238 = S1_ALPHA_ARG1 & 15;
        vec4 _4235;
        if (_4238 == 0)
        {
            _4235 = _3095;
        }
        else
        {
            if (_4238 == 2)
            {
                _4235 = _3101;
            }
            else
            {
                if (_4238 == 3)
                {
                    _4235 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4235 = _3938;
                }
            }
        }
        int _4255 = S1_ALPHA_ARG2 & 15;
        vec4 _4252;
        if (_4255 == 0)
        {
            _4252 = _3095;
        }
        else
        {
            if (_4255 == 2)
            {
                _4252 = _3101;
            }
            else
            {
                if (_4255 == 3)
                {
                    _4252 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4252 = _3938;
                }
            }
        }
        vec4 _4269;
        if (S1_ALPHA_OP == 2)
        {
            _4269 = _4235;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4269 = _4252;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4269 = _4235 * _4252;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4269 = (_4235 * _4252) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4269 = _4235 + _4252;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4269 = mix(_4252, _4235, vec4(_3101.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4269 = mix(_4252, _4235, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4269 = mix(_4252, _4235, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4269 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3938 = vec4(_4186.xyz, _4269.w);
    }
    if (STAGES > 2)
    {
        int _4332 = S2_COLOR_ARG1 & 15;
        vec4 _4329;
        if (_4332 == 0)
        {
            _4329 = _3095;
        }
        else
        {
            if (_4332 == 2)
            {
                _4329 = _3758;
            }
            else
            {
                if (_4332 == 3)
                {
                    _4329 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4329 = _3938;
                }
            }
        }
        int _4349 = S2_COLOR_ARG2 & 15;
        vec4 _4346;
        if (_4349 == 0)
        {
            _4346 = _3095;
        }
        else
        {
            if (_4349 == 2)
            {
                _4346 = _3758;
            }
            else
            {
                if (_4349 == 3)
                {
                    _4346 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4346 = _3938;
                }
            }
        }
        vec4 _4363;
        if (S2_COLOR_OP == 2)
        {
            _4363 = _4329;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4363 = _4346;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4363 = _4329 * _4346;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4363 = (_4329 * _4346) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4363 = _4329 + _4346;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4363 = mix(_4346, _4329, vec4(_3758.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4363 = mix(_4346, _4329, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4363 = mix(_4346, _4329, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4363 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4415 = S2_ALPHA_ARG1 & 15;
        vec4 _4412;
        if (_4415 == 0)
        {
            _4412 = _3095;
        }
        else
        {
            if (_4415 == 2)
            {
                _4412 = _3758;
            }
            else
            {
                if (_4415 == 3)
                {
                    _4412 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4412 = _3938;
                }
            }
        }
        int _4432 = S2_ALPHA_ARG2 & 15;
        vec4 _4429;
        if (_4432 == 0)
        {
            _4429 = _3095;
        }
        else
        {
            if (_4432 == 2)
            {
                _4429 = _3758;
            }
            else
            {
                if (_4432 == 3)
                {
                    _4429 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4429 = _3938;
                }
            }
        }
        vec4 _4446;
        if (S2_ALPHA_OP == 2)
        {
            _4446 = _4412;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4446 = _4429;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4446 = _4412 * _4429;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4446 = (_4412 * _4429) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4446 = _4412 + _4429;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4446 = mix(_4429, _4412, vec4(_3758.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4446 = mix(_4429, _4412, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4446 = mix(_4429, _4412, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4446 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3938 = vec4(_4363.xyz, _4446.w);
    }
    if (STAGES > 3)
    {
        int _4509 = S3_COLOR_ARG1 & 15;
        vec4 _4506;
        if (_4509 == 0)
        {
            _4506 = _3095;
        }
        else
        {
            if (_4509 == 2)
            {
                _4506 = _3836;
            }
            else
            {
                if (_4509 == 3)
                {
                    _4506 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4506 = _3938;
                }
            }
        }
        int _4526 = S3_COLOR_ARG2 & 15;
        vec4 _4523;
        if (_4526 == 0)
        {
            _4523 = _3095;
        }
        else
        {
            if (_4526 == 2)
            {
                _4523 = _3836;
            }
            else
            {
                if (_4526 == 3)
                {
                    _4523 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4523 = _3938;
                }
            }
        }
        vec4 _4540;
        if (S3_COLOR_OP == 2)
        {
            _4540 = _4506;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4540 = _4523;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4540 = _4506 * _4523;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4540 = (_4506 * _4523) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4540 = _4506 + _4523;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4540 = mix(_4523, _4506, vec4(_3836.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4540 = mix(_4523, _4506, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4540 = mix(_4523, _4506, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4540 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4592 = S3_ALPHA_ARG1 & 15;
        vec4 _4589;
        if (_4592 == 0)
        {
            _4589 = _3095;
        }
        else
        {
            if (_4592 == 2)
            {
                _4589 = _3836;
            }
            else
            {
                if (_4592 == 3)
                {
                    _4589 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4589 = _3938;
                }
            }
        }
        int _4609 = S3_ALPHA_ARG2 & 15;
        vec4 _4606;
        if (_4609 == 0)
        {
            _4606 = _3095;
        }
        else
        {
            if (_4609 == 2)
            {
                _4606 = _3836;
            }
            else
            {
                if (_4609 == 3)
                {
                    _4606 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4606 = _3938;
                }
            }
        }
        vec4 _4623;
        if (S3_ALPHA_OP == 2)
        {
            _4623 = _4589;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4623 = _4606;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4623 = _4589 * _4606;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4623 = (_4589 * _4606) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4623 = _4589 + _4606;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4623 = mix(_4606, _4589, vec4(_3836.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4623 = mix(_4606, _4589, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4623 = mix(_4606, _4589, vec4(_3938.w));
                                    }
                                    else
                                    {
                                        _4623 = _3938;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3938 = vec4(_4540.xyz, _4623.w);
    }
    vec4 _8704 = _3938;
    vec4 _8705 = _3938;
    vec4 _8706 = _3938;
    if (lit)
    {
        vec4 _3301 = vec4(0.0, 0.0, 0.0, _3047);
        vec4 _4672;
        if (STAGES > 0)
        {
            int _4712 = S0_COLOR_ARG1 & 15;
            vec4 _4709;
            if (_4712 == 0)
            {
                _4709 = _3301;
            }
            else
            {
                if (_4712 == 2)
                {
                    _4709 = _3602;
                }
                else
                {
                    if (_4712 == 3)
                    {
                        _4709 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4709 = _3301;
                    }
                }
            }
            int _4729 = S0_COLOR_ARG2 & 15;
            vec4 _4726;
            if (_4729 == 0)
            {
                _4726 = _3301;
            }
            else
            {
                if (_4729 == 2)
                {
                    _4726 = _3602;
                }
                else
                {
                    if (_4729 == 3)
                    {
                        _4726 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4726 = _3301;
                    }
                }
            }
            vec4 _4743;
            if (S0_COLOR_OP == 2)
            {
                _4743 = _4709;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4743 = _4726;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4743 = _4709 * _4726;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4743 = (_4709 * _4726) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4743 = _4709 + _4726;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4743 = mix(_4726, _4709, vec4(_3602.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4743 = mix(_4726, _4709, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4743 = mix(_4726, _4709, vec4(_3047));
                                        }
                                        else
                                        {
                                            _4743 = _3301;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4795 = S0_ALPHA_ARG1 & 15;
            vec4 _4792;
            if (_4795 == 0)
            {
                _4792 = _3301;
            }
            else
            {
                if (_4795 == 2)
                {
                    _4792 = _3602;
                }
                else
                {
                    if (_4795 == 3)
                    {
                        _4792 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4792 = _3301;
                    }
                }
            }
            int _4812 = S0_ALPHA_ARG2 & 15;
            vec4 _4809;
            if (_4812 == 0)
            {
                _4809 = _3301;
            }
            else
            {
                if (_4812 == 2)
                {
                    _4809 = _3602;
                }
                else
                {
                    if (_4812 == 3)
                    {
                        _4809 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4809 = _3301;
                    }
                }
            }
            vec4 _4826;
            if (S0_ALPHA_OP == 2)
            {
                _4826 = _4792;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4826 = _4809;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4826 = _4792 * _4809;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4826 = (_4792 * _4809) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4826 = _4792 + _4809;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4826 = mix(_4809, _4792, vec4(_3602.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4826 = mix(_4809, _4792, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4826 = mix(_4809, _4792, vec4(_3047));
                                        }
                                        else
                                        {
                                            _4826 = _3301;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4672 = vec4(_4743.xyz, _4826.w);
        }
        else
        {
            _4672 = _3301;
        }
        if (STAGES > 1)
        {
            int _4889 = S1_COLOR_ARG1 & 15;
            vec4 _4886;
            if (_4889 == 0)
            {
                _4886 = _3301;
            }
            else
            {
                if (_4889 == 2)
                {
                    _4886 = _3101;
                }
                else
                {
                    if (_4889 == 3)
                    {
                        _4886 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4886 = _4672;
                    }
                }
            }
            int _4906 = S1_COLOR_ARG2 & 15;
            vec4 _4903;
            if (_4906 == 0)
            {
                _4903 = _3301;
            }
            else
            {
                if (_4906 == 2)
                {
                    _4903 = _3101;
                }
                else
                {
                    if (_4906 == 3)
                    {
                        _4903 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4903 = _4672;
                    }
                }
            }
            vec4 _4920;
            if (S1_COLOR_OP == 2)
            {
                _4920 = _4886;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4920 = _4903;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4920 = _4886 * _4903;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4920 = (_4886 * _4903) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4920 = _4886 + _4903;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4920 = mix(_4903, _4886, vec4(_3101.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4920 = mix(_4903, _4886, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4920 = mix(_4903, _4886, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _4920 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4972 = S1_ALPHA_ARG1 & 15;
            vec4 _4969;
            if (_4972 == 0)
            {
                _4969 = _3301;
            }
            else
            {
                if (_4972 == 2)
                {
                    _4969 = _3101;
                }
                else
                {
                    if (_4972 == 3)
                    {
                        _4969 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4969 = _4672;
                    }
                }
            }
            int _4989 = S1_ALPHA_ARG2 & 15;
            vec4 _4986;
            if (_4989 == 0)
            {
                _4986 = _3301;
            }
            else
            {
                if (_4989 == 2)
                {
                    _4986 = _3101;
                }
                else
                {
                    if (_4989 == 3)
                    {
                        _4986 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4986 = _4672;
                    }
                }
            }
            vec4 _5003;
            if (S1_ALPHA_OP == 2)
            {
                _5003 = _4969;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5003 = _4986;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5003 = _4969 * _4986;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5003 = (_4969 * _4986) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5003 = _4969 + _4986;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5003 = mix(_4986, _4969, vec4(_3101.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5003 = mix(_4986, _4969, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5003 = mix(_4986, _4969, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _5003 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4672 = vec4(_4920.xyz, _5003.w);
        }
        if (STAGES > 2)
        {
            int _5066 = S2_COLOR_ARG1 & 15;
            vec4 _5063;
            if (_5066 == 0)
            {
                _5063 = _3301;
            }
            else
            {
                if (_5066 == 2)
                {
                    _5063 = _3758;
                }
                else
                {
                    if (_5066 == 3)
                    {
                        _5063 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5063 = _4672;
                    }
                }
            }
            int _5083 = S2_COLOR_ARG2 & 15;
            vec4 _5080;
            if (_5083 == 0)
            {
                _5080 = _3301;
            }
            else
            {
                if (_5083 == 2)
                {
                    _5080 = _3758;
                }
                else
                {
                    if (_5083 == 3)
                    {
                        _5080 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5080 = _4672;
                    }
                }
            }
            vec4 _5097;
            if (S2_COLOR_OP == 2)
            {
                _5097 = _5063;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5097 = _5080;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5097 = _5063 * _5080;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5097 = (_5063 * _5080) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5097 = _5063 + _5080;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5097 = mix(_5080, _5063, vec4(_3758.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5097 = mix(_5080, _5063, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5097 = mix(_5080, _5063, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _5097 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5149 = S2_ALPHA_ARG1 & 15;
            vec4 _5146;
            if (_5149 == 0)
            {
                _5146 = _3301;
            }
            else
            {
                if (_5149 == 2)
                {
                    _5146 = _3758;
                }
                else
                {
                    if (_5149 == 3)
                    {
                        _5146 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5146 = _4672;
                    }
                }
            }
            int _5166 = S2_ALPHA_ARG2 & 15;
            vec4 _5163;
            if (_5166 == 0)
            {
                _5163 = _3301;
            }
            else
            {
                if (_5166 == 2)
                {
                    _5163 = _3758;
                }
                else
                {
                    if (_5166 == 3)
                    {
                        _5163 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5163 = _4672;
                    }
                }
            }
            vec4 _5180;
            if (S2_ALPHA_OP == 2)
            {
                _5180 = _5146;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5180 = _5163;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5180 = _5146 * _5163;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5180 = (_5146 * _5163) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5180 = _5146 + _5163;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5180 = mix(_5163, _5146, vec4(_3758.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5180 = mix(_5163, _5146, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5180 = mix(_5163, _5146, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _5180 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4672 = vec4(_5097.xyz, _5180.w);
        }
        if (STAGES > 3)
        {
            int _5243 = S3_COLOR_ARG1 & 15;
            vec4 _5240;
            if (_5243 == 0)
            {
                _5240 = _3301;
            }
            else
            {
                if (_5243 == 2)
                {
                    _5240 = _3836;
                }
                else
                {
                    if (_5243 == 3)
                    {
                        _5240 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5240 = _4672;
                    }
                }
            }
            int _5260 = S3_COLOR_ARG2 & 15;
            vec4 _5257;
            if (_5260 == 0)
            {
                _5257 = _3301;
            }
            else
            {
                if (_5260 == 2)
                {
                    _5257 = _3836;
                }
                else
                {
                    if (_5260 == 3)
                    {
                        _5257 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5257 = _4672;
                    }
                }
            }
            vec4 _5274;
            if (S3_COLOR_OP == 2)
            {
                _5274 = _5240;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5274 = _5257;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5274 = _5240 * _5257;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5274 = (_5240 * _5257) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5274 = _5240 + _5257;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5274 = mix(_5257, _5240, vec4(_3836.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5274 = mix(_5257, _5240, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5274 = mix(_5257, _5240, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _5274 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5326 = S3_ALPHA_ARG1 & 15;
            vec4 _5323;
            if (_5326 == 0)
            {
                _5323 = _3301;
            }
            else
            {
                if (_5326 == 2)
                {
                    _5323 = _3836;
                }
                else
                {
                    if (_5326 == 3)
                    {
                        _5323 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5323 = _4672;
                    }
                }
            }
            int _5343 = S3_ALPHA_ARG2 & 15;
            vec4 _5340;
            if (_5343 == 0)
            {
                _5340 = _3301;
            }
            else
            {
                if (_5343 == 2)
                {
                    _5340 = _3836;
                }
                else
                {
                    if (_5343 == 3)
                    {
                        _5340 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5340 = _4672;
                    }
                }
            }
            vec4 _5357;
            if (S3_ALPHA_OP == 2)
            {
                _5357 = _5323;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5357 = _5340;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5357 = _5323 * _5340;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5357 = (_5323 * _5340) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5357 = _5323 + _5340;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5357 = mix(_5340, _5323, vec4(_3836.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5357 = mix(_5340, _5323, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5357 = mix(_5340, _5323, vec4(_4672.w));
                                        }
                                        else
                                        {
                                            _5357 = _4672;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4672 = vec4(_5274.xyz, _5357.w);
        }
        _8705 = _4672;
        vec4 _5407;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5407 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3047);
                break;
            }
            _5407 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3047);
            break;
        } while(false);
        vec4 _5451;
        if (STAGES > 0)
        {
            int _5491 = S0_COLOR_ARG1 & 15;
            vec4 _5488;
            if (_5491 == 0)
            {
                _5488 = _5407;
            }
            else
            {
                if (_5491 == 2)
                {
                    _5488 = _3602;
                }
                else
                {
                    if (_5491 == 3)
                    {
                        _5488 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5488 = _5407;
                    }
                }
            }
            int _5508 = S0_COLOR_ARG2 & 15;
            vec4 _5505;
            if (_5508 == 0)
            {
                _5505 = _5407;
            }
            else
            {
                if (_5508 == 2)
                {
                    _5505 = _3602;
                }
                else
                {
                    if (_5508 == 3)
                    {
                        _5505 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5505 = _5407;
                    }
                }
            }
            vec4 _5522;
            if (S0_COLOR_OP == 2)
            {
                _5522 = _5488;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5522 = _5505;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5522 = _5488 * _5505;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5522 = (_5488 * _5505) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5522 = _5488 + _5505;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5522 = mix(_5505, _5488, vec4(_3602.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5522 = mix(_5505, _5488, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5522 = mix(_5505, _5488, vec4(_5407.w));
                                        }
                                        else
                                        {
                                            _5522 = _5407;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5574 = S0_ALPHA_ARG1 & 15;
            vec4 _5571;
            if (_5574 == 0)
            {
                _5571 = _5407;
            }
            else
            {
                if (_5574 == 2)
                {
                    _5571 = _3602;
                }
                else
                {
                    if (_5574 == 3)
                    {
                        _5571 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5571 = _5407;
                    }
                }
            }
            int _5591 = S0_ALPHA_ARG2 & 15;
            vec4 _5588;
            if (_5591 == 0)
            {
                _5588 = _5407;
            }
            else
            {
                if (_5591 == 2)
                {
                    _5588 = _3602;
                }
                else
                {
                    if (_5591 == 3)
                    {
                        _5588 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5588 = _5407;
                    }
                }
            }
            vec4 _5605;
            if (S0_ALPHA_OP == 2)
            {
                _5605 = _5571;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5605 = _5588;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5605 = _5571 * _5588;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5605 = (_5571 * _5588) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5605 = _5571 + _5588;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5605 = mix(_5588, _5571, vec4(_3602.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5605 = mix(_5588, _5571, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5605 = mix(_5588, _5571, vec4(_5407.w));
                                        }
                                        else
                                        {
                                            _5605 = _5407;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5451 = vec4(_5522.xyz, _5605.w);
        }
        else
        {
            _5451 = _5407;
        }
        if (STAGES > 1)
        {
            int _5668 = S1_COLOR_ARG1 & 15;
            vec4 _5665;
            if (_5668 == 0)
            {
                _5665 = _5407;
            }
            else
            {
                if (_5668 == 2)
                {
                    _5665 = _3101;
                }
                else
                {
                    if (_5668 == 3)
                    {
                        _5665 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5665 = _5451;
                    }
                }
            }
            int _5685 = S1_COLOR_ARG2 & 15;
            vec4 _5682;
            if (_5685 == 0)
            {
                _5682 = _5407;
            }
            else
            {
                if (_5685 == 2)
                {
                    _5682 = _3101;
                }
                else
                {
                    if (_5685 == 3)
                    {
                        _5682 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5682 = _5451;
                    }
                }
            }
            vec4 _5699;
            if (S1_COLOR_OP == 2)
            {
                _5699 = _5665;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5699 = _5682;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5699 = _5665 * _5682;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5699 = (_5665 * _5682) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5699 = _5665 + _5682;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5699 = mix(_5682, _5665, vec4(_3101.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5699 = mix(_5682, _5665, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5699 = mix(_5682, _5665, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _5699 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5751 = S1_ALPHA_ARG1 & 15;
            vec4 _5748;
            if (_5751 == 0)
            {
                _5748 = _5407;
            }
            else
            {
                if (_5751 == 2)
                {
                    _5748 = _3101;
                }
                else
                {
                    if (_5751 == 3)
                    {
                        _5748 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5748 = _5451;
                    }
                }
            }
            int _5768 = S1_ALPHA_ARG2 & 15;
            vec4 _5765;
            if (_5768 == 0)
            {
                _5765 = _5407;
            }
            else
            {
                if (_5768 == 2)
                {
                    _5765 = _3101;
                }
                else
                {
                    if (_5768 == 3)
                    {
                        _5765 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5765 = _5451;
                    }
                }
            }
            vec4 _5782;
            if (S1_ALPHA_OP == 2)
            {
                _5782 = _5748;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5782 = _5765;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5782 = _5748 * _5765;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5782 = (_5748 * _5765) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5782 = _5748 + _5765;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5782 = mix(_5765, _5748, vec4(_3101.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5782 = mix(_5765, _5748, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5782 = mix(_5765, _5748, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _5782 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5451 = vec4(_5699.xyz, _5782.w);
        }
        if (STAGES > 2)
        {
            int _5845 = S2_COLOR_ARG1 & 15;
            vec4 _5842;
            if (_5845 == 0)
            {
                _5842 = _5407;
            }
            else
            {
                if (_5845 == 2)
                {
                    _5842 = _3758;
                }
                else
                {
                    if (_5845 == 3)
                    {
                        _5842 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5842 = _5451;
                    }
                }
            }
            int _5862 = S2_COLOR_ARG2 & 15;
            vec4 _5859;
            if (_5862 == 0)
            {
                _5859 = _5407;
            }
            else
            {
                if (_5862 == 2)
                {
                    _5859 = _3758;
                }
                else
                {
                    if (_5862 == 3)
                    {
                        _5859 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5859 = _5451;
                    }
                }
            }
            vec4 _5876;
            if (S2_COLOR_OP == 2)
            {
                _5876 = _5842;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5876 = _5859;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5876 = _5842 * _5859;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5876 = (_5842 * _5859) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5876 = _5842 + _5859;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5876 = mix(_5859, _5842, vec4(_3758.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5876 = mix(_5859, _5842, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5876 = mix(_5859, _5842, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _5876 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5928 = S2_ALPHA_ARG1 & 15;
            vec4 _5925;
            if (_5928 == 0)
            {
                _5925 = _5407;
            }
            else
            {
                if (_5928 == 2)
                {
                    _5925 = _3758;
                }
                else
                {
                    if (_5928 == 3)
                    {
                        _5925 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5925 = _5451;
                    }
                }
            }
            int _5945 = S2_ALPHA_ARG2 & 15;
            vec4 _5942;
            if (_5945 == 0)
            {
                _5942 = _5407;
            }
            else
            {
                if (_5945 == 2)
                {
                    _5942 = _3758;
                }
                else
                {
                    if (_5945 == 3)
                    {
                        _5942 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5942 = _5451;
                    }
                }
            }
            vec4 _5959;
            if (S2_ALPHA_OP == 2)
            {
                _5959 = _5925;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5959 = _5942;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5959 = _5925 * _5942;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5959 = (_5925 * _5942) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5959 = _5925 + _5942;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5959 = mix(_5942, _5925, vec4(_3758.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5959 = mix(_5942, _5925, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5959 = mix(_5942, _5925, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _5959 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5451 = vec4(_5876.xyz, _5959.w);
        }
        if (STAGES > 3)
        {
            int _6022 = S3_COLOR_ARG1 & 15;
            vec4 _6019;
            if (_6022 == 0)
            {
                _6019 = _5407;
            }
            else
            {
                if (_6022 == 2)
                {
                    _6019 = _3836;
                }
                else
                {
                    if (_6022 == 3)
                    {
                        _6019 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6019 = _5451;
                    }
                }
            }
            int _6039 = S3_COLOR_ARG2 & 15;
            vec4 _6036;
            if (_6039 == 0)
            {
                _6036 = _5407;
            }
            else
            {
                if (_6039 == 2)
                {
                    _6036 = _3836;
                }
                else
                {
                    if (_6039 == 3)
                    {
                        _6036 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6036 = _5451;
                    }
                }
            }
            vec4 _6053;
            if (S3_COLOR_OP == 2)
            {
                _6053 = _6019;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _6053 = _6036;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _6053 = _6019 * _6036;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _6053 = (_6019 * _6036) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _6053 = _6019 + _6036;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _6053 = mix(_6036, _6019, vec4(_3836.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _6053 = mix(_6036, _6019, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _6053 = mix(_6036, _6019, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _6053 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _6105 = S3_ALPHA_ARG1 & 15;
            vec4 _6102;
            if (_6105 == 0)
            {
                _6102 = _5407;
            }
            else
            {
                if (_6105 == 2)
                {
                    _6102 = _3836;
                }
                else
                {
                    if (_6105 == 3)
                    {
                        _6102 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6102 = _5451;
                    }
                }
            }
            int _6122 = S3_ALPHA_ARG2 & 15;
            vec4 _6119;
            if (_6122 == 0)
            {
                _6119 = _5407;
            }
            else
            {
                if (_6122 == 2)
                {
                    _6119 = _3836;
                }
                else
                {
                    if (_6122 == 3)
                    {
                        _6119 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6119 = _5451;
                    }
                }
            }
            vec4 _6136;
            if (S3_ALPHA_OP == 2)
            {
                _6136 = _6102;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _6136 = _6119;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _6136 = _6102 * _6119;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _6136 = (_6102 * _6119) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _6136 = _6102 + _6119;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _6136 = mix(_6119, _6102, vec4(_3836.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _6136 = mix(_6119, _6102, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _6136 = mix(_6119, _6102, vec4(_5451.w));
                                        }
                                        else
                                        {
                                            _6136 = _5451;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5451 = vec4(_6053.xyz, _6136.w);
        }
        _8706 = _5451;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8704.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8711 = _8704;
    vec4 _8712 = _8705;
    vec4 _8713 = _8706;
    vec4 _6186;
    do
    {
        float _6335;
        if (vView.w != 0.0)
        {
            _6335 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6335 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6360 = clamp(_8711.xyz, vec3(0.0), vec3(1.0));
            vec3 _6208 = _6360 * clamp(_8711.w, 0.0, 1.0);
            vec3 _6366 = abs(_6208);
            vec3 _6368 = _6366 * vec3(0.077399380505084991455078125);
            vec3 _6373 = pow((_6366 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6361;
            if (_6366.x <= 0.040449999272823333740234375)
            {
                _6361 = _6368.x;
            }
            else
            {
                _6361 = _6373.x;
            }
            float _6362;
            if (_6366.y <= 0.040449999272823333740234375)
            {
                _6362 = _6368.y;
            }
            else
            {
                _6362 = _6373.y;
            }
            float _6363;
            if (_6366.z <= 0.040449999272823333740234375)
            {
                _6363 = _6368.z;
            }
            else
            {
                _6363 = _6373.z;
            }
            vec3 _6408 = abs(_6360);
            vec3 _6410 = _6408 * vec3(0.077399380505084991455078125);
            vec3 _6415 = pow((_6408 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6403;
            if (_6408.x <= 0.040449999272823333740234375)
            {
                _6403 = _6410.x;
            }
            else
            {
                _6403 = _6415.x;
            }
            float _6404;
            if (_6408.y <= 0.040449999272823333740234375)
            {
                _6404 = _6410.y;
            }
            else
            {
                _6404 = _6415.y;
            }
            float _6405;
            if (_6408.z <= 0.040449999272823333740234375)
            {
                _6405 = _6410.z;
            }
            else
            {
                _6405 = _6415.z;
            }
            _6186 = vec4(min((vec3(ivec3(sign(_6208))) * vec3(_6361, _6362, _6363)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6360))) * vec3(_6403, _6404, _6405)) * _6335, 1.0);
            break;
        }
        vec3 _6447 = clamp(_8711.xyz, vec3(0.0), vec3(1.0));
        vec3 _6453 = abs(_6447);
        vec3 _6455 = _6453 * vec3(0.077399380505084991455078125);
        vec3 _6460 = pow((_6453 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6448;
        if (_6453.x <= 0.040449999272823333740234375)
        {
            _6448 = _6455.x;
        }
        else
        {
            _6448 = _6460.x;
        }
        float _6449;
        if (_6453.y <= 0.040449999272823333740234375)
        {
            _6449 = _6455.y;
        }
        else
        {
            _6449 = _6460.y;
        }
        float _6450;
        if (_6453.z <= 0.040449999272823333740234375)
        {
            _6450 = _6455.z;
        }
        else
        {
            _6450 = _6460.z;
        }
        vec3 _6489 = vec3(ivec3(sign(_6447))) * vec3(_6448, _6449, _6450);
        vec3 _6187;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6492 = clamp(_8712.xyz, vec3(0.0), vec3(1.0));
            vec3 _6498 = abs(_6492);
            vec3 _6500 = _6498 * vec3(0.077399380505084991455078125);
            vec3 _6505 = pow((_6498 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6493;
            if (_6498.x <= 0.040449999272823333740234375)
            {
                _6493 = _6500.x;
            }
            else
            {
                _6493 = _6505.x;
            }
            float _6494;
            if (_6498.y <= 0.040449999272823333740234375)
            {
                _6494 = _6500.y;
            }
            else
            {
                _6494 = _6505.y;
            }
            float _6495;
            if (_6498.z <= 0.040449999272823333740234375)
            {
                _6495 = _6500.z;
            }
            else
            {
                _6495 = _6505.z;
            }
            vec3 _6534 = vec3(ivec3(sign(_6492))) * vec3(_6493, _6494, _6495);
            vec3 _6236 = normalize(-vView.xyz);
            float _6240 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6188 = vec3(0.0);
            vec3 _6189 = vec3(0.0);
            float _6190 = 1.0;
            int _6191 = 0;
            vec3 _6537 = clamp(_8713.xyz, vec3(0.0), vec3(1.0));
            vec3 _6543 = abs(_6537);
            vec3 _6545 = _6543 * vec3(0.077399380505084991455078125);
            vec3 _6550 = pow((_6543 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6538;
            if (_6543.x <= 0.040449999272823333740234375)
            {
                _6538 = _6545.x;
            }
            else
            {
                _6538 = _6550.x;
            }
            float _6539;
            if (_6543.y <= 0.040449999272823333740234375)
            {
                _6539 = _6545.y;
            }
            else
            {
                _6539 = _6550.y;
            }
            float _6540;
            if (_6543.z <= 0.040449999272823333740234375)
            {
                _6540 = _6545.z;
            }
            else
            {
                _6540 = _6550.z;
            }
            vec3 _6579 = vec3(ivec3(sign(_6537))) * vec3(_6538, _6539, _6540);
            float _6192;
            float _6594;
            bool _6598;
            float _6599;
            float _6749;
            bool _6750;
            float _6779;
            bool _6792;
            bool _6794;
            float _6795;
            float _6887;
            bool _6906;
            int _6907;
            float _6908;
            float _6993;
            bool _6994;
            float _7038;
            bool _7039;
            float _7068;
            bool _7109;
            int _7110;
            float _7111;
            float _7196;
            bool _7197;
            float _7241;
            bool _7242;
            float _7271;
            float _7313;
            float _7330;
            bool _7331;
            float _7431;
            float _7453;
            float _7475;
            float _7497;
            float _7519;
            vec4 _7540;
            vec4 _7541;
            vec4 _7542;
            vec4 _7543;
            float _7742;
            float _7816;
            float _7838;
            float _7860;
            float _7877;
            bool _7878;
            float _7978;
            float _8000;
            float _8022;
            float _8044;
            float _8066;
            vec4 _8087;
            vec4 _8088;
            vec4 _8089;
            vec4 _8090;
            float _8289;
            float _8363;
            float _8385;
            float _8407;
            float _8408;
            vec3 _8409;
            vec2 _8625;
            float _8626;
            int _8627;
            float _8628;
            float _8629;
            vec2 _8652;
            float _8653;
            int _8654;
            float _8655;
            float _8656;
            vec4 _8721;
            float _8722;
            float _8723;
            vec4 _8742;
            float _8743;
            float _8744;
            for (;;)
            {
                if (!(_6191 < 10))
                {
                    break;
                }
                if (_6191 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6191].shadow.x > 0.5)
                {
                    do
                    {
                        int _6607 = int(SceneLights_1.gObjectLights.data[_6191].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6191].shadow.y <= 0.0)
                        {
                            _6594 = 1.0;
                            break;
                        }
                        float _6597 = 0.0;
                        if (_6607 == 16)
                        {
                            _6791 = false;
                            do
                            {
                                int _6803 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6597 = 0.0;
                                int _6793 = 0;
                                for (;;)
                                {
                                    bool _6811_ladder_break = false;
                                    do
                                    {
                                        if (!(_6793 < 4))
                                        {
                                            _6811_ladder_break = true;
                                            break;
                                        }
                                        if (_6793 >= _6803)
                                        {
                                            _6811_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6887 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6793].xyz);
                                        }
                                        else
                                        {
                                            _6887 = vView.z;
                                        }
                                        if (_6887 > DeferredShadows_1.gCascadeSplit[_6793])
                                        {
                                            _6794 = true;
                                        }
                                        else
                                        {
                                            int _6915 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6994 = true;
                                                }
                                                else
                                                {
                                                    _6994 = DeferredShadows_1.gCascadeTexel[_6793] <= 0.0;
                                                }
                                                if (_6994)
                                                {
                                                    _6993 = 1.0;
                                                    break;
                                                }
                                                _6993 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6793]);
                                                break;
                                            } while(false);
                                            if (_6915 >= 3)
                                            {
                                                _6906 = _6915 <= 5;
                                            }
                                            else
                                            {
                                                _6906 = false;
                                            }
                                            if (_6906)
                                            {
                                                _6907 = clamp(int(floor((((float(3 + (2 * (_6915 - 3))) * _6993) - 1.0) * 0.5) + 0.5)), 1, _6915 + (-2)) + 2;
                                                _6908 = 1.0;
                                            }
                                            else
                                            {
                                                _6907 = _6915;
                                                _6908 = _6993;
                                            }
                                            do
                                            {
                                                if (_6907 == 1)
                                                {
                                                    _7038 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6907 == 2)
                                                {
                                                    _7039 = true;
                                                }
                                                else
                                                {
                                                    _7039 = _6907 == 6;
                                                }
                                                if (_7039)
                                                {
                                                    _7038 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6907 >= 3)
                                                {
                                                    _7039 = _6907 <= 5;
                                                }
                                                else
                                                {
                                                    _7039 = false;
                                                }
                                                if (_7039)
                                                {
                                                    _7038 = float(_6907 - 3) + 1.5;
                                                    break;
                                                }
                                                _7038 = 0.0;
                                                break;
                                            } while(false);
                                            float _6931 = _6908;
                                            float _6932 = _7038 * _6931;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _7068 = max(1.0, _6932);
                                            }
                                            else
                                            {
                                                _7068 = 1.0;
                                            }
                                            vec3 _6940 = vView.xyz + (_3011 * ((SceneLights_1.gObjectLights.data[_6191].shadow.z * _7068) * DeferredShadows_1.gCascadeTexel[_6793]));
                                            int _7082 = _6793 * 4;
                                            vec3 _7108 = (((DeferredShadows_1.gCascadeMatrix.data[_7082].xyz * _6940.x) + (DeferredShadows_1.gCascadeMatrix.data[_7082 + 1].xyz * _6940.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7082 + 2].xyz * _6940.z)) + DeferredShadows_1.gCascadeMatrix.data[_7082 + 3].xyz;
                                            float _6946 = (_6932 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6947 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6949 = 1.0 - _6947;
                                            float _6952 = _7108.z;
                                            _8721 = vec4(_6947, _6947, _6949, _6949);
                                            _8722 = float(_6793);
                                            _8723 = _6952;
                                            _8625 = _7108.xy;
                                            _8626 = DeferredShadows_1.gCascadeParams.z * _6908;
                                            _8627 = _6907;
                                            _8628 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6952 >= 1.0)
                                            {
                                                _6908 = 1.0;
                                            }
                                            else
                                            {
                                                _6908 = -1.0;
                                            }
                                            _8629 = _6908;
                                            float _6970 = _7108.x;
                                            if (_6970 < _6946)
                                            {
                                                _6906 = true;
                                            }
                                            else
                                            {
                                                _6906 = _7108.y < _6946;
                                            }
                                            if (_6906)
                                            {
                                                _6906 = true;
                                            }
                                            else
                                            {
                                                _6906 = _6970 > (1.0 - _6946);
                                            }
                                            if (_6906)
                                            {
                                                _6906 = true;
                                            }
                                            else
                                            {
                                                _6906 = _7108.y > (1.0 - _6946);
                                            }
                                            _6794 = !(!_6906);
                                        }
                                        if (_6794)
                                        {
                                            break;
                                        }
                                        _8742 = _8721;
                                        _8743 = _8722;
                                        _8744 = _8723;
                                        _8652 = _8625;
                                        _8653 = _8626;
                                        _8654 = _8627;
                                        _8655 = _8628;
                                        _8656 = _8629;
                                        if (_6793 > 0)
                                        {
                                            _6795 = DeferredShadows_1.gCascadeSplit[_6793 - 1];
                                        }
                                        else
                                        {
                                            _6795 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6852 = (DeferredShadows_1.gCascadeSplit[_6793] - _6795) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6852 > 0.0)
                                        {
                                            _6795 = clamp((_6887 - (DeferredShadows_1.gCascadeSplit[_6793] - _6852)) / _6852, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6795 = 0.0;
                                        }
                                        _6597 = _6795;
                                        if (_6795 > 0.0)
                                        {
                                            if ((_6793 + 1) >= _6803)
                                            {
                                                _8656 = 1.0;
                                            }
                                            else
                                            {
                                                int _6869 = _6793 + 1;
                                                int _7118 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7197 = true;
                                                    }
                                                    else
                                                    {
                                                        _7197 = DeferredShadows_1.gCascadeTexel[_6869] <= 0.0;
                                                    }
                                                    if (_7197)
                                                    {
                                                        _7196 = 1.0;
                                                        break;
                                                    }
                                                    _7196 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6869]);
                                                    break;
                                                } while(false);
                                                if (_7118 >= 3)
                                                {
                                                    _7109 = _7118 <= 5;
                                                }
                                                else
                                                {
                                                    _7109 = false;
                                                }
                                                if (_7109)
                                                {
                                                    _7110 = clamp(int(floor((((float(3 + (2 * (_7118 - 3))) * _7196) - 1.0) * 0.5) + 0.5)), 1, _7118 + (-2)) + 2;
                                                    _7111 = 1.0;
                                                }
                                                else
                                                {
                                                    _7110 = _7118;
                                                    _7111 = _7196;
                                                }
                                                do
                                                {
                                                    if (_7110 == 1)
                                                    {
                                                        _7241 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_7110 == 2)
                                                    {
                                                        _7242 = true;
                                                    }
                                                    else
                                                    {
                                                        _7242 = _7110 == 6;
                                                    }
                                                    if (_7242)
                                                    {
                                                        _7241 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_7110 >= 3)
                                                    {
                                                        _7242 = _7110 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7242 = false;
                                                    }
                                                    if (_7242)
                                                    {
                                                        _7241 = float(_7110 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7241 = 0.0;
                                                    break;
                                                } while(false);
                                                float _7134 = _7111;
                                                float _7135 = _7241 * _7134;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7271 = max(1.0, _7135);
                                                }
                                                else
                                                {
                                                    _7271 = 1.0;
                                                }
                                                vec3 _7143 = vView.xyz + (_3011 * ((SceneLights_1.gObjectLights.data[_6191].shadow.z * _7271) * DeferredShadows_1.gCascadeTexel[_6869]));
                                                int _7285 = _6869 * 4;
                                                vec3 _7311 = (((DeferredShadows_1.gCascadeMatrix.data[_7285].xyz * _7143.x) + (DeferredShadows_1.gCascadeMatrix.data[_7285 + 1].xyz * _7143.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7285 + 2].xyz * _7143.z)) + DeferredShadows_1.gCascadeMatrix.data[_7285 + 3].xyz;
                                                float _7149 = (_7135 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _7150 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _7152 = 1.0 - _7150;
                                                float _7155 = _7311.z;
                                                _8742 = vec4(_7150, _7150, _7152, _7152);
                                                _8743 = float(_6869);
                                                _8744 = _7155;
                                                _8652 = _7311.xy;
                                                _8653 = DeferredShadows_1.gCascadeParams.z * _7111;
                                                _8654 = _7110;
                                                _8655 = DeferredShadows_1.gCascadePcf.y;
                                                if (_7155 >= 1.0)
                                                {
                                                    _7111 = 1.0;
                                                }
                                                else
                                                {
                                                    _7111 = -1.0;
                                                }
                                                _8656 = _7111;
                                                float _7173 = _7311.x;
                                                if (_7173 < _7149)
                                                {
                                                    _7109 = true;
                                                }
                                                else
                                                {
                                                    _7109 = _7311.y < _7149;
                                                }
                                                if (_7109)
                                                {
                                                    _7109 = true;
                                                }
                                                else
                                                {
                                                    _7109 = _7173 > (1.0 - _7149);
                                                }
                                                if (_7109)
                                                {
                                                    _7109 = true;
                                                }
                                                else
                                                {
                                                    _7109 = _7311.y > (1.0 - _7149);
                                                }
                                                if (!(!_7109))
                                                {
                                                    _6597 = 0.0;
                                                }
                                            }
                                        }
                                        _6791 = true;
                                        _6792 = true;
                                        _6811_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6811_ladder_break)
                                    {
                                        break;
                                    }
                                    _6793++;
                                    continue;
                                }
                                if (_6791)
                                {
                                    break;
                                }
                                _6791 = true;
                                _6792 = false;
                                break;
                            } while(false);
                            if (!_6792)
                            {
                                _6594 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6607 < 0)
                            {
                                _6598 = true;
                            }
                            else
                            {
                                _6598 = _6607 >= 16;
                            }
                            if (_6598)
                            {
                                _6594 = 1.0;
                                break;
                            }
                            int _6626 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6626 == 1)
                                {
                                    _6749 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6626 == 2)
                                {
                                    _6750 = true;
                                }
                                else
                                {
                                    _6750 = _6626 == 6;
                                }
                                if (_6750)
                                {
                                    _6749 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6626 >= 3)
                                {
                                    _6750 = _6626 <= 5;
                                }
                                else
                                {
                                    _6750 = false;
                                }
                                if (_6750)
                                {
                                    _6749 = float(_6626 - 3) + 1.5;
                                    break;
                                }
                                _6749 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6779 = max(1.0, _6749);
                            }
                            else
                            {
                                _6779 = 1.0;
                            }
                            vec3 _6639 = vView.xyz + (_3011 * ((SceneLights_1.gObjectLights.data[_6191].shadow.z * _6779) * length(SceneLights_1.gObjectLights.data[_6191].position.xyz - vView.xyz)));
                            int _6640 = _6607 * 4;
                            vec4 _6662 = (((DeferredShadows_1.gShadowMatrix.data[_6640] * _6639.x) + (DeferredShadows_1.gShadowMatrix.data[_6640 + 1] * _6639.y)) + (DeferredShadows_1.gShadowMatrix.data[_6640 + 2] * _6639.z)) + DeferredShadows_1.gShadowMatrix.data[_6640 + 3];
                            float _6663 = _6662.w;
                            if (_6663 <= 0.0)
                            {
                                _6594 = 1.0;
                                break;
                            }
                            vec3 _6669 = _6662.xyz / vec3(_6663);
                            float _6674 = _6669.z;
                            if (_6674 >= 1.0)
                            {
                                _6598 = true;
                            }
                            else
                            {
                                _6598 = _6669.x < DeferredShadows_1.gShadowRect.data[_6607].x;
                            }
                            if (_6598)
                            {
                                _6598 = true;
                            }
                            else
                            {
                                _6598 = _6669.y < DeferredShadows_1.gShadowRect.data[_6607].y;
                            }
                            if (_6598)
                            {
                                _6598 = true;
                            }
                            else
                            {
                                _6598 = _6669.x > DeferredShadows_1.gShadowRect.data[_6607].z;
                            }
                            if (_6598)
                            {
                                _6598 = true;
                            }
                            else
                            {
                                _6598 = _6669.y > DeferredShadows_1.gShadowRect.data[_6607].w;
                            }
                            if (_6598)
                            {
                                _6594 = 1.0;
                                break;
                            }
                            float _6708 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6716 = vec4(DeferredShadows_1.gShadowRect.data[_6607].xy + vec2(_6708), DeferredShadows_1.gShadowRect.data[_6607].zw - vec2(_6708));
                            _8721 = _6716;
                            _8722 = -1.0;
                            _8723 = _6674;
                            vec2 _6719 = _6669.xy;
                            _8625 = _6719;
                            _8626 = DeferredShadows_1.gShadowParams.x;
                            _8627 = _6626;
                            _8628 = DeferredShadows_1.gShadowParams.z;
                            _8629 = -1.0;
                            _8742 = _6716;
                            _8743 = -1.0;
                            _8744 = _6674;
                            _8652 = _6719;
                            _8653 = DeferredShadows_1.gShadowParams.x;
                            _8654 = _6626;
                            _8655 = DeferredShadows_1.gShadowParams.z;
                            _8656 = -1.0;
                        }
                        do
                        {
                            if (_8629 >= 0.0)
                            {
                                _7313 = _8629;
                                break;
                            }
                            do
                            {
                                if (_8627 == 1)
                                {
                                    float _7340 = _8628 * _8626;
                                    float _7341 = _7340 * 0.5;
                                    float _7342 = _7340 * (-0.5);
                                    do
                                    {
                                        vec2 _7438 = clamp(_8625 + vec2(_7342), _8721.xy, _8721.zw);
                                        if (_8722 < 0.0)
                                        {
                                            _7431 = texture(tex8, vec3(_7438, _8723));
                                            break;
                                        }
                                        _7431 = texture(tex9, vec4(vec3(_7438, _8722), _8723));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7460 = clamp(_8625 + vec2(_7341, _7342), _8721.xy, _8721.zw);
                                        if (_8722 < 0.0)
                                        {
                                            _7453 = texture(tex8, vec3(_7460, _8723));
                                            break;
                                        }
                                        _7453 = texture(tex9, vec4(vec3(_7460, _8722), _8723));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7482 = clamp(_8625 + vec2(_7342, _7341), _8721.xy, _8721.zw);
                                        if (_8722 < 0.0)
                                        {
                                            _7475 = texture(tex8, vec3(_7482, _8723));
                                            break;
                                        }
                                        _7475 = texture(tex9, vec4(vec3(_7482, _8722), _8723));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7504 = clamp(_8625 + vec2(_7341), _8721.xy, _8721.zw);
                                        if (_8722 < 0.0)
                                        {
                                            _7497 = texture(tex8, vec3(_7504, _8723));
                                            break;
                                        }
                                        _7497 = texture(tex9, vec4(vec3(_7504, _8722), _8723));
                                        break;
                                    } while(false);
                                    _7330 = (((_7431 + _7453) + _7475) + _7497) * 0.25;
                                    break;
                                }
                                if (_8627 == 2)
                                {
                                    int _7332 = -1;
                                    float _7333 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7332 <= 1))
                                        {
                                            break;
                                        }
                                        int _7334 = -1;
                                        for (;;)
                                        {
                                            if (!(_7334 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7526 = clamp(_8625 + (vec2(float(_7334), float(_7332)) * (_8628 * _8626)), _8721.xy, _8721.zw);
                                                if (_8722 < 0.0)
                                                {
                                                    _7519 = texture(tex8, vec3(_7526, _8723));
                                                    break;
                                                }
                                                _7519 = texture(tex9, vec4(vec3(_7526, _8722), _8723));
                                                break;
                                            } while(false);
                                            _7334++;
                                            _7333 += _7519;
                                            continue;
                                        }
                                        _7332++;
                                        continue;
                                    }
                                    _7330 = _7333 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8627 >= 3)
                                {
                                    _7331 = _8627 <= 5;
                                }
                                else
                                {
                                    _7331 = false;
                                }
                                if (_7331)
                                {
                                    int _7413 = 3 + (2 * (_8627 - 3));
                                    vec2 _7552 = (_8625 / vec2(_8626)) + vec2(0.5);
                                    vec2 _7553 = floor(_7552);
                                    vec2 _7554 = _7552 - _7553;
                                    vec2 _7557 = (_7553 - vec2(0.5)) * _8626;
                                    float _7558 = _7554.x;
                                    if (_7413 == 3)
                                    {
                                        float _7673 = 2.0 * _7558;
                                        float _7674 = 3.0 - _7673;
                                        float _7675 = 1.0 + _7673;
                                        _7540 = vec4(_7674, _7675, 0.0, 0.0);
                                        _7541 = vec4(((2.0 - _7558) / _7674) - 1.0, (_7558 / _7675) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7413 == 5)
                                        {
                                            float _7658 = 3.0 * _7558;
                                            float _7659 = 4.0 - _7658;
                                            float _7660 = 1.0 + _7658;
                                            _7540 = vec4(_7659, 7.0, _7660, 0.0);
                                            _7541 = vec4(((3.0 - (2.0 * _7558)) / _7659) - 2.0, (3.0 + _7558) * 0.14285714924335479736328125, (_7558 / _7660) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7632 = 5.0 * _7558;
                                            float _7633 = _7632 - 6.0;
                                            float _7634 = 11.0 * _7558;
                                            float _7635 = _7634 - 28.0;
                                            float _7637 = (-17.0) - _7634;
                                            float _7639 = (-1.0) - _7632;
                                            _7540 = vec4(_7633, _7635, _7637, _7639);
                                            float _7641 = 4.0 * _7558;
                                            _7541 = vec4(((_7641 - 5.0) / _7633) - 3.0, ((_7641 - 16.0) / _7635) - 1.0, (((-5.0) - (7.0 * _7558)) / _7637) + 1.0, ((-_7558) / _7639) + 3.0);
                                        }
                                    }
                                    float _7560 = _7554.y;
                                    if (_7413 == 3)
                                    {
                                        float _7730 = 2.0 * _7560;
                                        float _7731 = 3.0 - _7730;
                                        float _7732 = 1.0 + _7730;
                                        _7542 = vec4(_7731, _7732, 0.0, 0.0);
                                        _7543 = vec4(((2.0 - _7560) / _7731) - 1.0, (_7560 / _7732) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7413 == 5)
                                        {
                                            float _7715 = 3.0 * _7560;
                                            float _7716 = 4.0 - _7715;
                                            float _7717 = 1.0 + _7715;
                                            _7542 = vec4(_7716, 7.0, _7717, 0.0);
                                            _7543 = vec4(((3.0 - (2.0 * _7560)) / _7716) - 2.0, (3.0 + _7560) * 0.14285714924335479736328125, (_7560 / _7717) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7689 = 5.0 * _7560;
                                            float _7690 = _7689 - 6.0;
                                            float _7691 = 11.0 * _7560;
                                            float _7692 = _7691 - 28.0;
                                            float _7694 = (-17.0) - _7691;
                                            float _7696 = (-1.0) - _7689;
                                            _7542 = vec4(_7690, _7692, _7694, _7696);
                                            float _7698 = 4.0 * _7560;
                                            _7543 = vec4(((_7698 - 5.0) / _7690) - 3.0, ((_7698 - 16.0) / _7692) - 1.0, (((-5.0) - (7.0 * _7560)) / _7694) + 1.0, ((-_7560) / _7696) + 3.0);
                                        }
                                    }
                                    int _7563 = (_7413 / 2) + 1;
                                    int _7544 = 0;
                                    float _7545 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7544 < 4))
                                        {
                                            break;
                                        }
                                        if (_7544 >= _7563)
                                        {
                                            break;
                                        }
                                        int _7546 = 0;
                                        for (;;)
                                        {
                                            if (!(_7546 < 4))
                                            {
                                                break;
                                            }
                                            if (_7546 >= _7563)
                                            {
                                                break;
                                            }
                                            int _7588 = _7546;
                                            do
                                            {
                                                vec2 _7749 = clamp(_7557 + (vec2(_7541[_7588], _7543[_7544]) * _8626), _8721.xy, _8721.zw);
                                                if (_8722 < 0.0)
                                                {
                                                    _7742 = texture(tex8, vec3(_7749, _8723));
                                                    break;
                                                }
                                                _7742 = texture(tex9, vec4(vec3(_7749, _8722), _8723));
                                                break;
                                            } while(false);
                                            _7546++;
                                            _7545 += ((_7540[_7588] * _7542[_7544]) * _7742);
                                            continue;
                                        }
                                        _7544++;
                                        continue;
                                    }
                                    _7330 = _7545 / (dot(_7540, vec4(1.0)) * dot(_7542, vec4(1.0)));
                                    break;
                                }
                                if (_8627 == 6)
                                {
                                    int _7423 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7424 = _8628 * _8626;
                                    float _7768 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7763 = 0;
                                    float _7764 = 0.0;
                                    float _7769 = float(_7423);
                                    for (;;)
                                    {
                                        if (!(_7763 < 32))
                                        {
                                            break;
                                        }
                                        if (_7763 >= _7423)
                                        {
                                            break;
                                        }
                                        float _7790 = (float(_7763) * 2.3999631404876708984375) + _7768;
                                        do
                                        {
                                            vec2 _7823 = clamp(_8625 + (vec2(cos(_7790), sin(_7790)) * (sqrt((float(_7763) + 0.5) / _7769) * _7424)), _8721.xy, _8721.zw);
                                            if (_8722 < 0.0)
                                            {
                                                _7816 = texture(tex8, vec3(_7823, _8723));
                                                break;
                                            }
                                            _7816 = texture(tex9, vec4(vec3(_7823, _8722), _8723));
                                            break;
                                        } while(false);
                                        _7763++;
                                        _7764 += _7816;
                                        continue;
                                    }
                                    _7330 = _7764 / _7769;
                                    break;
                                }
                                do
                                {
                                    vec2 _7845 = clamp(_8625, _8721.xy, _8721.zw);
                                    if (_8722 < 0.0)
                                    {
                                        _7838 = texture(tex8, vec3(_7845, _8723));
                                        break;
                                    }
                                    _7838 = texture(tex9, vec4(vec3(_7845, _8722), _8723));
                                    break;
                                } while(false);
                                _7330 = _7838;
                                break;
                            } while(false);
                            _7313 = _7330;
                            break;
                        } while(false);
                        if (_6597 > 0.0)
                        {
                            do
                            {
                                if (_8656 >= 0.0)
                                {
                                    _7860 = _8656;
                                    break;
                                }
                                do
                                {
                                    if (_8654 == 1)
                                    {
                                        float _7887 = _8655 * _8653;
                                        float _7888 = _7887 * 0.5;
                                        float _7889 = _7887 * (-0.5);
                                        do
                                        {
                                            vec2 _7985 = clamp(_8652 + vec2(_7889), _8742.xy, _8742.zw);
                                            if (_8743 < 0.0)
                                            {
                                                _7978 = texture(tex8, vec3(_7985, _8744));
                                                break;
                                            }
                                            _7978 = texture(tex9, vec4(vec3(_7985, _8743), _8744));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8007 = clamp(_8652 + vec2(_7888, _7889), _8742.xy, _8742.zw);
                                            if (_8743 < 0.0)
                                            {
                                                _8000 = texture(tex8, vec3(_8007, _8744));
                                                break;
                                            }
                                            _8000 = texture(tex9, vec4(vec3(_8007, _8743), _8744));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8029 = clamp(_8652 + vec2(_7889, _7888), _8742.xy, _8742.zw);
                                            if (_8743 < 0.0)
                                            {
                                                _8022 = texture(tex8, vec3(_8029, _8744));
                                                break;
                                            }
                                            _8022 = texture(tex9, vec4(vec3(_8029, _8743), _8744));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8051 = clamp(_8652 + vec2(_7888), _8742.xy, _8742.zw);
                                            if (_8743 < 0.0)
                                            {
                                                _8044 = texture(tex8, vec3(_8051, _8744));
                                                break;
                                            }
                                            _8044 = texture(tex9, vec4(vec3(_8051, _8743), _8744));
                                            break;
                                        } while(false);
                                        _7877 = (((_7978 + _8000) + _8022) + _8044) * 0.25;
                                        break;
                                    }
                                    if (_8654 == 2)
                                    {
                                        int _7879 = -1;
                                        float _7880 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7879 <= 1))
                                            {
                                                break;
                                            }
                                            int _7881 = -1;
                                            for (;;)
                                            {
                                                if (!(_7881 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _8073 = clamp(_8652 + (vec2(float(_7881), float(_7879)) * (_8655 * _8653)), _8742.xy, _8742.zw);
                                                    if (_8743 < 0.0)
                                                    {
                                                        _8066 = texture(tex8, vec3(_8073, _8744));
                                                        break;
                                                    }
                                                    _8066 = texture(tex9, vec4(vec3(_8073, _8743), _8744));
                                                    break;
                                                } while(false);
                                                _7881++;
                                                _7880 += _8066;
                                                continue;
                                            }
                                            _7879++;
                                            continue;
                                        }
                                        _7877 = _7880 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8654 >= 3)
                                    {
                                        _7878 = _8654 <= 5;
                                    }
                                    else
                                    {
                                        _7878 = false;
                                    }
                                    if (_7878)
                                    {
                                        int _7960 = 3 + (2 * (_8654 - 3));
                                        vec2 _8099 = (_8652 / vec2(_8653)) + vec2(0.5);
                                        vec2 _8100 = floor(_8099);
                                        vec2 _8101 = _8099 - _8100;
                                        vec2 _8104 = (_8100 - vec2(0.5)) * _8653;
                                        float _8105 = _8101.x;
                                        if (_7960 == 3)
                                        {
                                            float _8220 = 2.0 * _8105;
                                            float _8221 = 3.0 - _8220;
                                            float _8222 = 1.0 + _8220;
                                            _8087 = vec4(_8221, _8222, 0.0, 0.0);
                                            _8088 = vec4(((2.0 - _8105) / _8221) - 1.0, (_8105 / _8222) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7960 == 5)
                                            {
                                                float _8205 = 3.0 * _8105;
                                                float _8206 = 4.0 - _8205;
                                                float _8207 = 1.0 + _8205;
                                                _8087 = vec4(_8206, 7.0, _8207, 0.0);
                                                _8088 = vec4(((3.0 - (2.0 * _8105)) / _8206) - 2.0, (3.0 + _8105) * 0.14285714924335479736328125, (_8105 / _8207) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8179 = 5.0 * _8105;
                                                float _8180 = _8179 - 6.0;
                                                float _8181 = 11.0 * _8105;
                                                float _8182 = _8181 - 28.0;
                                                float _8184 = (-17.0) - _8181;
                                                float _8186 = (-1.0) - _8179;
                                                _8087 = vec4(_8180, _8182, _8184, _8186);
                                                float _8188 = 4.0 * _8105;
                                                _8088 = vec4(((_8188 - 5.0) / _8180) - 3.0, ((_8188 - 16.0) / _8182) - 1.0, (((-5.0) - (7.0 * _8105)) / _8184) + 1.0, ((-_8105) / _8186) + 3.0);
                                            }
                                        }
                                        float _8107 = _8101.y;
                                        if (_7960 == 3)
                                        {
                                            float _8277 = 2.0 * _8107;
                                            float _8278 = 3.0 - _8277;
                                            float _8279 = 1.0 + _8277;
                                            _8089 = vec4(_8278, _8279, 0.0, 0.0);
                                            _8090 = vec4(((2.0 - _8107) / _8278) - 1.0, (_8107 / _8279) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7960 == 5)
                                            {
                                                float _8262 = 3.0 * _8107;
                                                float _8263 = 4.0 - _8262;
                                                float _8264 = 1.0 + _8262;
                                                _8089 = vec4(_8263, 7.0, _8264, 0.0);
                                                _8090 = vec4(((3.0 - (2.0 * _8107)) / _8263) - 2.0, (3.0 + _8107) * 0.14285714924335479736328125, (_8107 / _8264) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8236 = 5.0 * _8107;
                                                float _8237 = _8236 - 6.0;
                                                float _8238 = 11.0 * _8107;
                                                float _8239 = _8238 - 28.0;
                                                float _8241 = (-17.0) - _8238;
                                                float _8243 = (-1.0) - _8236;
                                                _8089 = vec4(_8237, _8239, _8241, _8243);
                                                float _8245 = 4.0 * _8107;
                                                _8090 = vec4(((_8245 - 5.0) / _8237) - 3.0, ((_8245 - 16.0) / _8239) - 1.0, (((-5.0) - (7.0 * _8107)) / _8241) + 1.0, ((-_8107) / _8243) + 3.0);
                                            }
                                        }
                                        int _8110 = (_7960 / 2) + 1;
                                        int _8091 = 0;
                                        float _8092 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8091 < 4))
                                            {
                                                break;
                                            }
                                            if (_8091 >= _8110)
                                            {
                                                break;
                                            }
                                            int _8093 = 0;
                                            for (;;)
                                            {
                                                if (!(_8093 < 4))
                                                {
                                                    break;
                                                }
                                                if (_8093 >= _8110)
                                                {
                                                    break;
                                                }
                                                int _8135 = _8093;
                                                do
                                                {
                                                    vec2 _8296 = clamp(_8104 + (vec2(_8088[_8135], _8090[_8091]) * _8653), _8742.xy, _8742.zw);
                                                    if (_8743 < 0.0)
                                                    {
                                                        _8289 = texture(tex8, vec3(_8296, _8744));
                                                        break;
                                                    }
                                                    _8289 = texture(tex9, vec4(vec3(_8296, _8743), _8744));
                                                    break;
                                                } while(false);
                                                _8093++;
                                                _8092 += ((_8087[_8135] * _8089[_8091]) * _8289);
                                                continue;
                                            }
                                            _8091++;
                                            continue;
                                        }
                                        _7877 = _8092 / (dot(_8087, vec4(1.0)) * dot(_8089, vec4(1.0)));
                                        break;
                                    }
                                    if (_8654 == 6)
                                    {
                                        int _7970 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7971 = _8655 * _8653;
                                        float _8315 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8310 = 0;
                                        float _8311 = 0.0;
                                        float _8316 = float(_7970);
                                        for (;;)
                                        {
                                            if (!(_8310 < 32))
                                            {
                                                break;
                                            }
                                            if (_8310 >= _7970)
                                            {
                                                break;
                                            }
                                            float _8337 = (float(_8310) * 2.3999631404876708984375) + _8315;
                                            do
                                            {
                                                vec2 _8370 = clamp(_8652 + (vec2(cos(_8337), sin(_8337)) * (sqrt((float(_8310) + 0.5) / _8316) * _7971)), _8742.xy, _8742.zw);
                                                if (_8743 < 0.0)
                                                {
                                                    _8363 = texture(tex8, vec3(_8370, _8744));
                                                    break;
                                                }
                                                _8363 = texture(tex9, vec4(vec3(_8370, _8743), _8744));
                                                break;
                                            } while(false);
                                            _8310++;
                                            _8311 += _8363;
                                            continue;
                                        }
                                        _7877 = _8311 / _8316;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8392 = clamp(_8652, _8742.xy, _8742.zw);
                                        if (_8743 < 0.0)
                                        {
                                            _8385 = texture(tex8, vec3(_8392, _8744));
                                            break;
                                        }
                                        _8385 = texture(tex9, vec4(vec3(_8392, _8743), _8744));
                                        break;
                                    } while(false);
                                    _7877 = _8385;
                                    break;
                                } while(false);
                                _7860 = _7877;
                                break;
                            } while(false);
                            _6599 = mix(_7313, _7860, _6597);
                        }
                        else
                        {
                            _6599 = _7313;
                        }
                        _6594 = mix(1.0, _6599, SceneLights_1.gObjectLights.data[_6191].shadow.y);
                        break;
                    } while(false);
                    _6192 = _6594;
                }
                else
                {
                    _6192 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6191].shadow.x + 0.5) - 1) == 16)
                {
                    _6190 = _6192;
                }
                do
                {
                    int _8414 = int(SceneLights_1.gObjectLights.data[_6191].color.w);
                    if (_8414 == 3)
                    {
                        _8409 = -SceneLights_1.gObjectLights.data[_6191].direction.xyz;
                        _8407 = 0.0;
                        _8408 = 1.0;
                    }
                    else
                    {
                        vec3 _8419 = SceneLights_1.gObjectLights.data[_6191].position.xyz - vView.xyz;
                        float _8421 = max(length(_8419), 9.9999999747524270787835121154785e-07);
                        if (_8421 >= SceneLights_1.gObjectLights.data[_6191].position.w)
                        {
                            break;
                        }
                        vec3 _8427 = _8419 / vec3(_8421);
                        float _8428 = _8421 / SceneLights_1.gObjectLights.data[_6191].position.w;
                        float _8433 = clamp(1.0 - (((_8428 * _8428) * _8428) * _8428), 0.0, 1.0);
                        float _8445 = (_8433 * _8433) / max((SceneLights_1.gObjectLights.data[_6191].attenuation.x + (SceneLights_1.gObjectLights.data[_6191].attenuation.y * _8421)) + ((SceneLights_1.gObjectLights.data[_6191].attenuation.z * _8421) * _8421), 9.9999999747524270787835121154785e-07);
                        if (_8414 == 2)
                        {
                            float _8487 = dot(-_8427, SceneLights_1.gObjectLights.data[_6191].direction.xyz);
                            if (_8487 <= SceneLights_1.gObjectLights.data[_6191].spot.y)
                            {
                                break;
                            }
                            if (_8487 < SceneLights_1.gObjectLights.data[_6191].spot.x)
                            {
                                _8408 = _8445 * pow(max((_8487 - SceneLights_1.gObjectLights.data[_6191].spot.y) / max(SceneLights_1.gObjectLights.data[_6191].spot.x - SceneLights_1.gObjectLights.data[_6191].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6191].direction.w);
                            }
                            else
                            {
                                _8408 = _8445;
                            }
                            _8407 = 0.0;
                        }
                        else
                        {
                            if (_8414 == 4)
                            {
                                vec3 _8452 = -_8419;
                                float _8455 = dot(_8452, SceneLights_1.gObjectLights.data[_6191].direction.xyz);
                                if (_8455 <= SceneLights_1.gObjectLights.data[_6191].attenuation.w)
                                {
                                    break;
                                }
                                float _8467 = sqrt(SceneLights_1.gObjectLights.data[_6191].attenuation.w * 0.5);
                                if (_8467 > 0.0)
                                {
                                    _8407 = smoothstep(SceneLights_1.gObjectLights.data[_6191].attenuation.w, SceneLights_1.gObjectLights.data[_6191].attenuation.w + _8467, _8455);
                                }
                                else
                                {
                                    _8407 = 1.0;
                                }
                                float _8475 = dot(_8452, cross(SceneLights_1.gObjectLights.data[_6191].direction.xyz, SceneLights_1.gObjectLights.data[_6191].up.xyz) * SceneLights_1.gObjectLights.data[_6191].up.w) / _8455;
                                float _8477 = dot(_8452, SceneLights_1.gObjectLights.data[_6191].up.xyz) / _8455;
                                float _8558 = SceneLights_1.gObjectLights.data[_6191].beam.y + (SceneLights_1.gObjectLights.data[_6191].beam.w * clamp(_8475 / SceneLights_1.gObjectLights.data[_6191].shape.z, 0.0, 1.0));
                                float _8575 = SceneLights_1.gObjectLights.data[_6191].spot.y / max(abs(_8477 - SceneLights_1.gObjectLights.data[_6191].spot.x), SceneLights_1.gObjectLights.data[_6191].spot.y);
                                float _8479 = _8407;
                                _8407 = max(0.0, SceneLights_1.gObjectLights.data[_6191].direction.w);
                                _8408 = _8445 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6191].shape.x, SceneLights_1.gObjectLights.data[_6191].beam.x, abs(_8475))) * (1.0 - smoothstep(_8558 - SceneLights_1.gObjectLights.data[_6191].spot.w, _8558 + SceneLights_1.gObjectLights.data[_6191].spot.w, _8477))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6191].shape.y, SceneLights_1.gObjectLights.data[_6191].beam.z, -_8477))) * mix(SceneLights_1.gObjectLights.data[_6191].shape.w, 1.0, _8575 * _8575)) * _8479);
                            }
                            else
                            {
                                _8407 = 0.0;
                                _8408 = _8445;
                            }
                        }
                        _8409 = _8427;
                    }
                    float _8513 = _8408 * _6192;
                    float _8515 = dot(_3011, _8409);
                    float _8520 = (_8515 + _8407) / (1.0 + _8407);
                    if (_8520 <= 0.0)
                    {
                        break;
                    }
                    _6188 += ((SceneLights_1.gObjectLights.data[_6191].color.xyz * _8520) * _8513);
                    if (_8515 <= 0.0)
                    {
                        break;
                    }
                    _6189 += ((SceneLights_1.gObjectLights.data[_6191].color.xyz * pow(max(dot(_3011, normalize(_8409 + _6236)), 0.0), _6240)) * _8513);
                    break;
                } while(false);
                _6191++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6192 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6192 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _6187 = max(_6579 - (_6534 * ((1.0 - _6190) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _6187 = _6579;
            }
            _6187 = (_6187 + (max(_6489 - _6534, vec3(0.0)) * min(_6188, vec3(1.0)))) + min(_6189 * _6192, vec3(1.0));
        }
        else
        {
            _6187 = _6489;
        }
        vec3 _8587 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8589 = _8587 * vec3(0.077399380505084991455078125);
        vec3 _8594 = pow((_8587 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8582;
        if (_8587.x <= 0.040449999272823333740234375)
        {
            _8582 = _8589.x;
        }
        else
        {
            _8582 = _8594.x;
        }
        float _8583;
        if (_8587.y <= 0.040449999272823333740234375)
        {
            _8583 = _8589.y;
        }
        else
        {
            _8583 = _8594.y;
        }
        float _8584;
        if (_8587.z <= 0.040449999272823333740234375)
        {
            _8584 = _8589.z;
        }
        else
        {
            _8584 = _8594.z;
        }
        _6186 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8582, _8583, _8584), _6187, vec3(_6335)), _8711.w);
        break;
    } while(false);
    rhi_FragColor = _6186;
}

