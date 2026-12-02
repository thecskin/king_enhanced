#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneForwardHdr.slang (PSForwardHdrVariant SCENE_MOTION=1), не править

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
    _MatrixStorage_float4x4_ColMajorstd140 gPrevWorld;
    vec4 gObjectMotion;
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

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    vec4 gViewMotion;
} SceneView_1;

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
in vec4 vMotionCur;
in vec4 vMotionPrev;
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;

void main()
{
    bool _6850 = false;
    vec3 _3102 = dFdx(vView.xyz);
    vec3 _3105 = dFdy(vView.xyz);
    vec3 _3077 = normalize(cross(_3102, _3105));
    vec3 _3071;
    if (dot(_3077, vView.xyz) > 0.0)
    {
        _3071 = -_3077;
    }
    else
    {
        _3071 = _3077;
    }
    float _3084 = length(vNormal.xyz);
    if (_3084 > 9.9999999747524270787835121154785e-07)
    {
        _3071 = vNormal.xyz / vec3(_3084);
    }
    else
    {
        _3071 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_3071, _3071) < (-0.89999997615814208984375))
    {
        _3071 = -_3071;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _3107;
    do
    {
        int _3108;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _3108 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _3108 = -1;
        }
        bool _3109;
        if (_3108 >= 0)
        {
            _3109 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _3109 = false;
        }
        if (_3109)
        {
            float _3143 = (SceneMaterial_1.gMatParams.z * float(_3108)) * 0.0039215688593685626983642578125;
            float _3110;
            if (_3143 > 0.9900000095367431640625)
            {
                _3110 = 1.0;
            }
            else
            {
                _3110 = _3143;
            }
            _3107 = _3110;
            break;
        }
        _3107 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _3107);
    bool _3169 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3170 = STAGES > 0;
    vec4 _3155;
    if (_3170)
    {
        if (S0_TEX != 0)
        {
            vec2 _3381;
            if (S0_UV == 1)
            {
                _3381 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3381 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3381 = vUv3;
                    }
                    else
                    {
                        _3381 = vUv0;
                    }
                }
            }
            _3155 = texture(tex0, _3381);
        }
        else
        {
            _3155 = vec4(1.0);
        }
    }
    else
    {
        _3155 = vec4(1.0);
    }
    bool _3182 = STAGES > 1;
    vec4 _3156;
    vec2 _3157;
    if (_3182)
    {
        if (S1_TEX != 0)
        {
            vec2 _3401;
            if (S1_UV == 1)
            {
                _3401 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3401 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3401 = vUv3;
                    }
                    else
                    {
                        _3401 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3421;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3440 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3443 = cos(_3440) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3445 = sin(_3440) * SceneMaterial_1.gStageBump.data[0].x;
                        _3421 = vec4(_3443, _3445, -_3445, _3443);
                    }
                    else
                    {
                        _3421 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3457 = ((_3155.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3459 = _3457.x;
                    float _3462 = _3457.y;
                    _3157 = _3401 + vec2((_3421.x * _3459) + (_3421.z * _3462), (_3421.y * _3459) + (_3421.w * _3462));
                }
                else
                {
                    _3157 = _3401;
                }
            }
            else
            {
                _3157 = _3401;
            }
            _3156 = texture(tex1, _3157);
        }
        else
        {
            _3156 = vec4(1.0);
        }
    }
    else
    {
        _3156 = vec4(1.0);
    }
    bool _3207 = STAGES > 2;
    vec4 _3158;
    if (_3207)
    {
        if (S2_TEX != 0)
        {
            vec2 _3471;
            if (S2_UV == 1)
            {
                _3471 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3471 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3471 = vUv3;
                    }
                    else
                    {
                        _3471 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3491;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3510 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3513 = cos(_3510) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3515 = sin(_3510) * SceneMaterial_1.gStageBump.data[1].x;
                        _3491 = vec4(_3513, _3515, -_3515, _3513);
                    }
                    else
                    {
                        _3491 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3527 = ((_3156.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3529 = _3527.x;
                    float _3532 = _3527.y;
                    _3157 = _3471 + vec2((_3491.x * _3529) + (_3491.z * _3532), (_3491.y * _3529) + (_3491.w * _3532));
                }
                else
                {
                    _3157 = _3471;
                }
            }
            else
            {
                _3157 = _3471;
            }
            _3158 = texture(tex2, _3157);
        }
        else
        {
            _3158 = vec4(1.0);
        }
    }
    else
    {
        _3158 = vec4(1.0);
    }
    bool _3232 = STAGES > 3;
    vec4 _3159;
    if (_3232)
    {
        if (S3_TEX != 0)
        {
            vec2 _3541;
            if (S3_UV == 1)
            {
                _3541 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3541 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3541 = vUv3;
                    }
                    else
                    {
                        _3541 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3561;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3580 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3583 = cos(_3580) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3585 = sin(_3580) * SceneMaterial_1.gStageBump.data[2].x;
                        _3561 = vec4(_3583, _3585, -_3585, _3583);
                    }
                    else
                    {
                        _3561 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3597 = ((_3158.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3599 = _3597.x;
                    float _3602 = _3597.y;
                    _3157 = _3541 + vec2((_3561.x * _3599) + (_3561.z * _3602), (_3561.y * _3599) + (_3561.w * _3602));
                }
                else
                {
                    _3157 = _3541;
                }
            }
            else
            {
                _3157 = _3541;
            }
            _3159 = texture(tex3, _3157);
        }
        else
        {
            _3159 = vec4(1.0);
        }
    }
    else
    {
        _3159 = vec4(1.0);
    }
    if (_3170)
    {
        if (S0_TEX == 2)
        {
            if (_3155.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3182)
    {
        if (S1_TEX == 2)
        {
            if (_3156.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3207)
    {
        if (S2_TEX == 2)
        {
            if (_3158.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3232)
    {
        if (S3_TEX == 2)
        {
            if (_3159.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3160;
    if (_3169)
    {
        _3160 = S0_COLOR_OP != 22;
    }
    else
    {
        _3160 = false;
    }
    vec4 _3611;
    if (_3160)
    {
        vec3 _3660 = clamp(_3155.xyz, vec3(0.0), vec3(1.0));
        vec3 _3628 = _3660 * 12.9200000762939453125;
        vec3 _3632 = (pow(_3660, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3622;
        if (_3660.x <= 0.003130800090730190277099609375)
        {
            _3622 = _3628.x;
        }
        else
        {
            _3622 = _3632.x;
        }
        float _3623;
        if (_3660.y <= 0.003130800090730190277099609375)
        {
            _3623 = _3628.y;
        }
        else
        {
            _3623 = _3632.y;
        }
        float _3624;
        if (_3660.z <= 0.003130800090730190277099609375)
        {
            _3624 = _3628.z;
        }
        else
        {
            _3624 = _3632.z;
        }
        _3611 = vec4(vec3(_3622, _3623, _3624), _3155.w);
    }
    else
    {
        _3611 = _3155;
    }
    bool _3661;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3661 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3661 = false;
    }
    vec4 _3662;
    if (_3661)
    {
        _3662 = vec4(0.0, 0.0, 0.0, _3611.w);
    }
    else
    {
        _3662 = _3611;
    }
    if (_3169)
    {
        _3160 = S1_COLOR_OP != 22;
    }
    else
    {
        _3160 = false;
    }
    vec4 _3689;
    if (_3160)
    {
        vec3 _3738 = clamp(_3156.xyz, vec3(0.0), vec3(1.0));
        vec3 _3706 = _3738 * 12.9200000762939453125;
        vec3 _3710 = (pow(_3738, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3700;
        if (_3738.x <= 0.003130800090730190277099609375)
        {
            _3700 = _3706.x;
        }
        else
        {
            _3700 = _3710.x;
        }
        float _3701;
        if (_3738.y <= 0.003130800090730190277099609375)
        {
            _3701 = _3706.y;
        }
        else
        {
            _3701 = _3710.y;
        }
        float _3702;
        if (_3738.z <= 0.003130800090730190277099609375)
        {
            _3702 = _3706.z;
        }
        else
        {
            _3702 = _3710.z;
        }
        _3689 = vec4(vec3(_3700, _3701, _3702), _3156.w);
    }
    else
    {
        _3689 = _3156;
    }
    bool _3739;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3739 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3739 = false;
    }
    vec4 _3740;
    if (_3739)
    {
        _3740 = vec4(0.0, 0.0, 0.0, _3689.w);
    }
    else
    {
        _3740 = _3689;
    }
    if (_3169)
    {
        _3160 = S2_COLOR_OP != 22;
    }
    else
    {
        _3160 = false;
    }
    vec4 _3767;
    if (_3160)
    {
        vec3 _3816 = clamp(_3158.xyz, vec3(0.0), vec3(1.0));
        vec3 _3784 = _3816 * 12.9200000762939453125;
        vec3 _3788 = (pow(_3816, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3778;
        if (_3816.x <= 0.003130800090730190277099609375)
        {
            _3778 = _3784.x;
        }
        else
        {
            _3778 = _3788.x;
        }
        float _3779;
        if (_3816.y <= 0.003130800090730190277099609375)
        {
            _3779 = _3784.y;
        }
        else
        {
            _3779 = _3788.y;
        }
        float _3780;
        if (_3816.z <= 0.003130800090730190277099609375)
        {
            _3780 = _3784.z;
        }
        else
        {
            _3780 = _3788.z;
        }
        _3767 = vec4(vec3(_3778, _3779, _3780), _3158.w);
    }
    else
    {
        _3767 = _3158;
    }
    bool _3817;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3817 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3817 = false;
    }
    vec4 _3818;
    if (_3817)
    {
        _3818 = vec4(0.0, 0.0, 0.0, _3767.w);
    }
    else
    {
        _3818 = _3767;
    }
    vec4 _3845;
    if (_3169)
    {
        vec3 _3894 = clamp(_3159.xyz, vec3(0.0), vec3(1.0));
        vec3 _3862 = _3894 * 12.9200000762939453125;
        vec3 _3866 = (pow(_3894, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3856;
        if (_3894.x <= 0.003130800090730190277099609375)
        {
            _3856 = _3862.x;
        }
        else
        {
            _3856 = _3866.x;
        }
        float _3857;
        if (_3894.y <= 0.003130800090730190277099609375)
        {
            _3857 = _3862.y;
        }
        else
        {
            _3857 = _3866.y;
        }
        float _3858;
        if (_3894.z <= 0.003130800090730190277099609375)
        {
            _3858 = _3862.z;
        }
        else
        {
            _3858 = _3866.z;
        }
        _3845 = vec4(vec3(_3856, _3857, _3858), _3159.w);
    }
    else
    {
        _3845 = _3159;
    }
    bool _3895;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3895 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3895 = false;
    }
    vec4 _3896;
    if (_3895)
    {
        _3896 = vec4(0.0, 0.0, 0.0, _3845.w);
    }
    else
    {
        _3896 = _3845;
    }
    if (_3182)
    {
        _3160 = S1_TEX != 0;
    }
    else
    {
        _3160 = false;
    }
    if (_3160)
    {
        _3160 = S1_COLOR_OP != 22;
    }
    else
    {
        _3160 = false;
    }
    if (_3160)
    {
        _3160 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _3160 = false;
    }
    vec4 _3161;
    if (_3160)
    {
        vec4 _3924;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _3924 = _3156;
                break;
            }
            bool _3937 = _3156.w > 0.5;
            vec3 _3925;
            if (_3937)
            {
                _3925 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _3925 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _3957 = _3925;
            vec3 _3958 = _3156.xyz * _3957;
            float _3964 = max(max(_3958.x, _3958.y), max(_3958.z, 0.001000000047497451305389404296875));
            vec3 _3971 = _3958 * ((0.800000011920928955078125 * (1.0 - exp(_3964 * (-1.25)))) / _3964);
            if (!_3937)
            {
                _3925 = _3971 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _3156.w) * (1.0 - dot(_3662.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _3925 = _3971;
            }
            _3924 = vec4(_3925 * SceneEnvironment_1.gDialTint.w, _3156.w);
            break;
        } while(false);
        _3161 = _3924;
    }
    else
    {
        _3161 = _3740;
    }
    if (lit)
    {
        _3155 = _207;
    }
    else
    {
        _3155 = vDiffuse;
    }
    vec4 _3997;
    if (STAGES > 0)
    {
        int _4037 = S0_COLOR_ARG1 & 15;
        vec4 _4034;
        if (_4037 == 0)
        {
            _4034 = _3155;
        }
        else
        {
            if (_4037 == 2)
            {
                _4034 = _3662;
            }
            else
            {
                if (_4037 == 3)
                {
                    _4034 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4034 = _3155;
                }
            }
        }
        int _4054 = S0_COLOR_ARG2 & 15;
        vec4 _4051;
        if (_4054 == 0)
        {
            _4051 = _3155;
        }
        else
        {
            if (_4054 == 2)
            {
                _4051 = _3662;
            }
            else
            {
                if (_4054 == 3)
                {
                    _4051 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4051 = _3155;
                }
            }
        }
        vec4 _4068;
        if (S0_COLOR_OP == 2)
        {
            _4068 = _4034;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _4068 = _4051;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _4068 = _4034 * _4051;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _4068 = (_4034 * _4051) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _4068 = _4034 + _4051;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _4068 = mix(_4051, _4034, vec4(_3662.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _4068 = mix(_4051, _4034, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _4068 = mix(_4051, _4034, vec4(_3155.w));
                                    }
                                    else
                                    {
                                        _4068 = _3155;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4120 = S0_ALPHA_ARG1 & 15;
        vec4 _4117;
        if (_4120 == 0)
        {
            _4117 = _3155;
        }
        else
        {
            if (_4120 == 2)
            {
                _4117 = _3662;
            }
            else
            {
                if (_4120 == 3)
                {
                    _4117 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4117 = _3155;
                }
            }
        }
        int _4137 = S0_ALPHA_ARG2 & 15;
        vec4 _4134;
        if (_4137 == 0)
        {
            _4134 = _3155;
        }
        else
        {
            if (_4137 == 2)
            {
                _4134 = _3662;
            }
            else
            {
                if (_4137 == 3)
                {
                    _4134 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4134 = _3155;
                }
            }
        }
        vec4 _4151;
        if (S0_ALPHA_OP == 2)
        {
            _4151 = _4117;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _4151 = _4134;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _4151 = _4117 * _4134;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _4151 = (_4117 * _4134) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _4151 = _4117 + _4134;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _4151 = mix(_4134, _4117, vec4(_3662.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _4151 = mix(_4134, _4117, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _4151 = mix(_4134, _4117, vec4(_3155.w));
                                    }
                                    else
                                    {
                                        _4151 = _3155;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3997 = vec4(_4068.xyz, _4151.w);
    }
    else
    {
        _3997 = _3155;
    }
    if (STAGES > 1)
    {
        int _4214 = S1_COLOR_ARG1 & 15;
        vec4 _4211;
        if (_4214 == 0)
        {
            _4211 = _3155;
        }
        else
        {
            if (_4214 == 2)
            {
                _4211 = _3161;
            }
            else
            {
                if (_4214 == 3)
                {
                    _4211 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4211 = _3997;
                }
            }
        }
        int _4231 = S1_COLOR_ARG2 & 15;
        vec4 _4228;
        if (_4231 == 0)
        {
            _4228 = _3155;
        }
        else
        {
            if (_4231 == 2)
            {
                _4228 = _3161;
            }
            else
            {
                if (_4231 == 3)
                {
                    _4228 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4228 = _3997;
                }
            }
        }
        vec4 _4245;
        if (S1_COLOR_OP == 2)
        {
            _4245 = _4211;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4245 = _4228;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4245 = _4211 * _4228;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4245 = (_4211 * _4228) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4245 = _4211 + _4228;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4245 = mix(_4228, _4211, vec4(_3161.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4245 = mix(_4228, _4211, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4245 = mix(_4228, _4211, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4245 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4297 = S1_ALPHA_ARG1 & 15;
        vec4 _4294;
        if (_4297 == 0)
        {
            _4294 = _3155;
        }
        else
        {
            if (_4297 == 2)
            {
                _4294 = _3161;
            }
            else
            {
                if (_4297 == 3)
                {
                    _4294 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4294 = _3997;
                }
            }
        }
        int _4314 = S1_ALPHA_ARG2 & 15;
        vec4 _4311;
        if (_4314 == 0)
        {
            _4311 = _3155;
        }
        else
        {
            if (_4314 == 2)
            {
                _4311 = _3161;
            }
            else
            {
                if (_4314 == 3)
                {
                    _4311 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4311 = _3997;
                }
            }
        }
        vec4 _4328;
        if (S1_ALPHA_OP == 2)
        {
            _4328 = _4294;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4328 = _4311;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4328 = _4294 * _4311;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4328 = (_4294 * _4311) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4328 = _4294 + _4311;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4328 = mix(_4311, _4294, vec4(_3161.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4328 = mix(_4311, _4294, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4328 = mix(_4311, _4294, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4328 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3997 = vec4(_4245.xyz, _4328.w);
    }
    if (STAGES > 2)
    {
        int _4391 = S2_COLOR_ARG1 & 15;
        vec4 _4388;
        if (_4391 == 0)
        {
            _4388 = _3155;
        }
        else
        {
            if (_4391 == 2)
            {
                _4388 = _3818;
            }
            else
            {
                if (_4391 == 3)
                {
                    _4388 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4388 = _3997;
                }
            }
        }
        int _4408 = S2_COLOR_ARG2 & 15;
        vec4 _4405;
        if (_4408 == 0)
        {
            _4405 = _3155;
        }
        else
        {
            if (_4408 == 2)
            {
                _4405 = _3818;
            }
            else
            {
                if (_4408 == 3)
                {
                    _4405 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4405 = _3997;
                }
            }
        }
        vec4 _4422;
        if (S2_COLOR_OP == 2)
        {
            _4422 = _4388;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4422 = _4405;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4422 = _4388 * _4405;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4422 = (_4388 * _4405) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4422 = _4388 + _4405;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4422 = mix(_4405, _4388, vec4(_3818.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4422 = mix(_4405, _4388, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4422 = mix(_4405, _4388, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4422 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4474 = S2_ALPHA_ARG1 & 15;
        vec4 _4471;
        if (_4474 == 0)
        {
            _4471 = _3155;
        }
        else
        {
            if (_4474 == 2)
            {
                _4471 = _3818;
            }
            else
            {
                if (_4474 == 3)
                {
                    _4471 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4471 = _3997;
                }
            }
        }
        int _4491 = S2_ALPHA_ARG2 & 15;
        vec4 _4488;
        if (_4491 == 0)
        {
            _4488 = _3155;
        }
        else
        {
            if (_4491 == 2)
            {
                _4488 = _3818;
            }
            else
            {
                if (_4491 == 3)
                {
                    _4488 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4488 = _3997;
                }
            }
        }
        vec4 _4505;
        if (S2_ALPHA_OP == 2)
        {
            _4505 = _4471;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4505 = _4488;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4505 = _4471 * _4488;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4505 = (_4471 * _4488) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4505 = _4471 + _4488;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4505 = mix(_4488, _4471, vec4(_3818.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4505 = mix(_4488, _4471, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4505 = mix(_4488, _4471, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4505 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3997 = vec4(_4422.xyz, _4505.w);
    }
    if (STAGES > 3)
    {
        int _4568 = S3_COLOR_ARG1 & 15;
        vec4 _4565;
        if (_4568 == 0)
        {
            _4565 = _3155;
        }
        else
        {
            if (_4568 == 2)
            {
                _4565 = _3896;
            }
            else
            {
                if (_4568 == 3)
                {
                    _4565 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4565 = _3997;
                }
            }
        }
        int _4585 = S3_COLOR_ARG2 & 15;
        vec4 _4582;
        if (_4585 == 0)
        {
            _4582 = _3155;
        }
        else
        {
            if (_4585 == 2)
            {
                _4582 = _3896;
            }
            else
            {
                if (_4585 == 3)
                {
                    _4582 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4582 = _3997;
                }
            }
        }
        vec4 _4599;
        if (S3_COLOR_OP == 2)
        {
            _4599 = _4565;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4599 = _4582;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4599 = _4565 * _4582;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4599 = (_4565 * _4582) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4599 = _4565 + _4582;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4599 = mix(_4582, _4565, vec4(_3896.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4599 = mix(_4582, _4565, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4599 = mix(_4582, _4565, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4599 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4651 = S3_ALPHA_ARG1 & 15;
        vec4 _4648;
        if (_4651 == 0)
        {
            _4648 = _3155;
        }
        else
        {
            if (_4651 == 2)
            {
                _4648 = _3896;
            }
            else
            {
                if (_4651 == 3)
                {
                    _4648 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4648 = _3997;
                }
            }
        }
        int _4668 = S3_ALPHA_ARG2 & 15;
        vec4 _4665;
        if (_4668 == 0)
        {
            _4665 = _3155;
        }
        else
        {
            if (_4668 == 2)
            {
                _4665 = _3896;
            }
            else
            {
                if (_4668 == 3)
                {
                    _4665 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4665 = _3997;
                }
            }
        }
        vec4 _4682;
        if (S3_ALPHA_OP == 2)
        {
            _4682 = _4648;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4682 = _4665;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4682 = _4648 * _4665;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4682 = (_4648 * _4665) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4682 = _4648 + _4665;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4682 = mix(_4665, _4648, vec4(_3896.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4682 = mix(_4665, _4648, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4682 = mix(_4665, _4648, vec4(_3997.w));
                                    }
                                    else
                                    {
                                        _4682 = _3997;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3997 = vec4(_4599.xyz, _4682.w);
    }
    vec4 _8808 = _3997;
    vec4 _8809 = _3997;
    vec4 _8810 = _3997;
    if (lit)
    {
        vec4 _3361 = vec4(0.0, 0.0, 0.0, _3107);
        vec4 _4731;
        if (STAGES > 0)
        {
            int _4771 = S0_COLOR_ARG1 & 15;
            vec4 _4768;
            if (_4771 == 0)
            {
                _4768 = _3361;
            }
            else
            {
                if (_4771 == 2)
                {
                    _4768 = _3662;
                }
                else
                {
                    if (_4771 == 3)
                    {
                        _4768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4768 = _3361;
                    }
                }
            }
            int _4788 = S0_COLOR_ARG2 & 15;
            vec4 _4785;
            if (_4788 == 0)
            {
                _4785 = _3361;
            }
            else
            {
                if (_4788 == 2)
                {
                    _4785 = _3662;
                }
                else
                {
                    if (_4788 == 3)
                    {
                        _4785 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4785 = _3361;
                    }
                }
            }
            vec4 _4802;
            if (S0_COLOR_OP == 2)
            {
                _4802 = _4768;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4802 = _4785;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4802 = _4768 * _4785;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4802 = (_4768 * _4785) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4802 = _4768 + _4785;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4802 = mix(_4785, _4768, vec4(_3662.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4802 = mix(_4785, _4768, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4802 = mix(_4785, _4768, vec4(_3107));
                                        }
                                        else
                                        {
                                            _4802 = _3361;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4854 = S0_ALPHA_ARG1 & 15;
            vec4 _4851;
            if (_4854 == 0)
            {
                _4851 = _3361;
            }
            else
            {
                if (_4854 == 2)
                {
                    _4851 = _3662;
                }
                else
                {
                    if (_4854 == 3)
                    {
                        _4851 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4851 = _3361;
                    }
                }
            }
            int _4871 = S0_ALPHA_ARG2 & 15;
            vec4 _4868;
            if (_4871 == 0)
            {
                _4868 = _3361;
            }
            else
            {
                if (_4871 == 2)
                {
                    _4868 = _3662;
                }
                else
                {
                    if (_4871 == 3)
                    {
                        _4868 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4868 = _3361;
                    }
                }
            }
            vec4 _4885;
            if (S0_ALPHA_OP == 2)
            {
                _4885 = _4851;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4885 = _4868;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4885 = _4851 * _4868;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4885 = (_4851 * _4868) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4885 = _4851 + _4868;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4885 = mix(_4868, _4851, vec4(_3662.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4885 = mix(_4868, _4851, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4885 = mix(_4868, _4851, vec4(_3107));
                                        }
                                        else
                                        {
                                            _4885 = _3361;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4731 = vec4(_4802.xyz, _4885.w);
        }
        else
        {
            _4731 = _3361;
        }
        if (STAGES > 1)
        {
            int _4948 = S1_COLOR_ARG1 & 15;
            vec4 _4945;
            if (_4948 == 0)
            {
                _4945 = _3361;
            }
            else
            {
                if (_4948 == 2)
                {
                    _4945 = _3161;
                }
                else
                {
                    if (_4948 == 3)
                    {
                        _4945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4945 = _4731;
                    }
                }
            }
            int _4965 = S1_COLOR_ARG2 & 15;
            vec4 _4962;
            if (_4965 == 0)
            {
                _4962 = _3361;
            }
            else
            {
                if (_4965 == 2)
                {
                    _4962 = _3161;
                }
                else
                {
                    if (_4965 == 3)
                    {
                        _4962 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4962 = _4731;
                    }
                }
            }
            vec4 _4979;
            if (S1_COLOR_OP == 2)
            {
                _4979 = _4945;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4979 = _4962;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4979 = _4945 * _4962;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4979 = (_4945 * _4962) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4979 = _4945 + _4962;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4979 = mix(_4962, _4945, vec4(_3161.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4979 = mix(_4962, _4945, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4979 = mix(_4962, _4945, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _4979 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5031 = S1_ALPHA_ARG1 & 15;
            vec4 _5028;
            if (_5031 == 0)
            {
                _5028 = _3361;
            }
            else
            {
                if (_5031 == 2)
                {
                    _5028 = _3161;
                }
                else
                {
                    if (_5031 == 3)
                    {
                        _5028 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5028 = _4731;
                    }
                }
            }
            int _5048 = S1_ALPHA_ARG2 & 15;
            vec4 _5045;
            if (_5048 == 0)
            {
                _5045 = _3361;
            }
            else
            {
                if (_5048 == 2)
                {
                    _5045 = _3161;
                }
                else
                {
                    if (_5048 == 3)
                    {
                        _5045 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5045 = _4731;
                    }
                }
            }
            vec4 _5062;
            if (S1_ALPHA_OP == 2)
            {
                _5062 = _5028;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5062 = _5045;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5062 = _5028 * _5045;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5062 = (_5028 * _5045) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5062 = _5028 + _5045;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5062 = mix(_5045, _5028, vec4(_3161.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5062 = mix(_5045, _5028, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5062 = mix(_5045, _5028, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _5062 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4731 = vec4(_4979.xyz, _5062.w);
        }
        if (STAGES > 2)
        {
            int _5125 = S2_COLOR_ARG1 & 15;
            vec4 _5122;
            if (_5125 == 0)
            {
                _5122 = _3361;
            }
            else
            {
                if (_5125 == 2)
                {
                    _5122 = _3818;
                }
                else
                {
                    if (_5125 == 3)
                    {
                        _5122 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5122 = _4731;
                    }
                }
            }
            int _5142 = S2_COLOR_ARG2 & 15;
            vec4 _5139;
            if (_5142 == 0)
            {
                _5139 = _3361;
            }
            else
            {
                if (_5142 == 2)
                {
                    _5139 = _3818;
                }
                else
                {
                    if (_5142 == 3)
                    {
                        _5139 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5139 = _4731;
                    }
                }
            }
            vec4 _5156;
            if (S2_COLOR_OP == 2)
            {
                _5156 = _5122;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5156 = _5139;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5156 = _5122 * _5139;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5156 = (_5122 * _5139) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5156 = _5122 + _5139;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5156 = mix(_5139, _5122, vec4(_3818.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5156 = mix(_5139, _5122, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5156 = mix(_5139, _5122, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _5156 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5208 = S2_ALPHA_ARG1 & 15;
            vec4 _5205;
            if (_5208 == 0)
            {
                _5205 = _3361;
            }
            else
            {
                if (_5208 == 2)
                {
                    _5205 = _3818;
                }
                else
                {
                    if (_5208 == 3)
                    {
                        _5205 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5205 = _4731;
                    }
                }
            }
            int _5225 = S2_ALPHA_ARG2 & 15;
            vec4 _5222;
            if (_5225 == 0)
            {
                _5222 = _3361;
            }
            else
            {
                if (_5225 == 2)
                {
                    _5222 = _3818;
                }
                else
                {
                    if (_5225 == 3)
                    {
                        _5222 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5222 = _4731;
                    }
                }
            }
            vec4 _5239;
            if (S2_ALPHA_OP == 2)
            {
                _5239 = _5205;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5239 = _5222;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5239 = _5205 * _5222;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5239 = (_5205 * _5222) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5239 = _5205 + _5222;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5239 = mix(_5222, _5205, vec4(_3818.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5239 = mix(_5222, _5205, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5239 = mix(_5222, _5205, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _5239 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4731 = vec4(_5156.xyz, _5239.w);
        }
        if (STAGES > 3)
        {
            int _5302 = S3_COLOR_ARG1 & 15;
            vec4 _5299;
            if (_5302 == 0)
            {
                _5299 = _3361;
            }
            else
            {
                if (_5302 == 2)
                {
                    _5299 = _3896;
                }
                else
                {
                    if (_5302 == 3)
                    {
                        _5299 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5299 = _4731;
                    }
                }
            }
            int _5319 = S3_COLOR_ARG2 & 15;
            vec4 _5316;
            if (_5319 == 0)
            {
                _5316 = _3361;
            }
            else
            {
                if (_5319 == 2)
                {
                    _5316 = _3896;
                }
                else
                {
                    if (_5319 == 3)
                    {
                        _5316 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5316 = _4731;
                    }
                }
            }
            vec4 _5333;
            if (S3_COLOR_OP == 2)
            {
                _5333 = _5299;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5333 = _5316;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5333 = _5299 * _5316;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5333 = (_5299 * _5316) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5333 = _5299 + _5316;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5333 = mix(_5316, _5299, vec4(_3896.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5333 = mix(_5316, _5299, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5333 = mix(_5316, _5299, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _5333 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5385 = S3_ALPHA_ARG1 & 15;
            vec4 _5382;
            if (_5385 == 0)
            {
                _5382 = _3361;
            }
            else
            {
                if (_5385 == 2)
                {
                    _5382 = _3896;
                }
                else
                {
                    if (_5385 == 3)
                    {
                        _5382 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5382 = _4731;
                    }
                }
            }
            int _5402 = S3_ALPHA_ARG2 & 15;
            vec4 _5399;
            if (_5402 == 0)
            {
                _5399 = _3361;
            }
            else
            {
                if (_5402 == 2)
                {
                    _5399 = _3896;
                }
                else
                {
                    if (_5402 == 3)
                    {
                        _5399 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5399 = _4731;
                    }
                }
            }
            vec4 _5416;
            if (S3_ALPHA_OP == 2)
            {
                _5416 = _5382;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5416 = _5399;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5416 = _5382 * _5399;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5416 = (_5382 * _5399) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5416 = _5382 + _5399;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5416 = mix(_5399, _5382, vec4(_3896.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5416 = mix(_5399, _5382, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5416 = mix(_5399, _5382, vec4(_4731.w));
                                        }
                                        else
                                        {
                                            _5416 = _4731;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4731 = vec4(_5333.xyz, _5416.w);
        }
        _8809 = _4731;
        vec4 _5466;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5466 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3107);
                break;
            }
            _5466 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3107);
            break;
        } while(false);
        vec4 _5510;
        if (STAGES > 0)
        {
            int _5550 = S0_COLOR_ARG1 & 15;
            vec4 _5547;
            if (_5550 == 0)
            {
                _5547 = _5466;
            }
            else
            {
                if (_5550 == 2)
                {
                    _5547 = _3662;
                }
                else
                {
                    if (_5550 == 3)
                    {
                        _5547 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5547 = _5466;
                    }
                }
            }
            int _5567 = S0_COLOR_ARG2 & 15;
            vec4 _5564;
            if (_5567 == 0)
            {
                _5564 = _5466;
            }
            else
            {
                if (_5567 == 2)
                {
                    _5564 = _3662;
                }
                else
                {
                    if (_5567 == 3)
                    {
                        _5564 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5564 = _5466;
                    }
                }
            }
            vec4 _5581;
            if (S0_COLOR_OP == 2)
            {
                _5581 = _5547;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5581 = _5564;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5581 = _5547 * _5564;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5581 = (_5547 * _5564) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5581 = _5547 + _5564;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5581 = mix(_5564, _5547, vec4(_3662.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5581 = mix(_5564, _5547, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5581 = mix(_5564, _5547, vec4(_5466.w));
                                        }
                                        else
                                        {
                                            _5581 = _5466;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5633 = S0_ALPHA_ARG1 & 15;
            vec4 _5630;
            if (_5633 == 0)
            {
                _5630 = _5466;
            }
            else
            {
                if (_5633 == 2)
                {
                    _5630 = _3662;
                }
                else
                {
                    if (_5633 == 3)
                    {
                        _5630 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5630 = _5466;
                    }
                }
            }
            int _5650 = S0_ALPHA_ARG2 & 15;
            vec4 _5647;
            if (_5650 == 0)
            {
                _5647 = _5466;
            }
            else
            {
                if (_5650 == 2)
                {
                    _5647 = _3662;
                }
                else
                {
                    if (_5650 == 3)
                    {
                        _5647 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5647 = _5466;
                    }
                }
            }
            vec4 _5664;
            if (S0_ALPHA_OP == 2)
            {
                _5664 = _5630;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5664 = _5647;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5664 = _5630 * _5647;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5664 = (_5630 * _5647) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5664 = _5630 + _5647;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5664 = mix(_5647, _5630, vec4(_3662.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5664 = mix(_5647, _5630, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5664 = mix(_5647, _5630, vec4(_5466.w));
                                        }
                                        else
                                        {
                                            _5664 = _5466;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5510 = vec4(_5581.xyz, _5664.w);
        }
        else
        {
            _5510 = _5466;
        }
        if (STAGES > 1)
        {
            int _5727 = S1_COLOR_ARG1 & 15;
            vec4 _5724;
            if (_5727 == 0)
            {
                _5724 = _5466;
            }
            else
            {
                if (_5727 == 2)
                {
                    _5724 = _3161;
                }
                else
                {
                    if (_5727 == 3)
                    {
                        _5724 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5724 = _5510;
                    }
                }
            }
            int _5744 = S1_COLOR_ARG2 & 15;
            vec4 _5741;
            if (_5744 == 0)
            {
                _5741 = _5466;
            }
            else
            {
                if (_5744 == 2)
                {
                    _5741 = _3161;
                }
                else
                {
                    if (_5744 == 3)
                    {
                        _5741 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5741 = _5510;
                    }
                }
            }
            vec4 _5758;
            if (S1_COLOR_OP == 2)
            {
                _5758 = _5724;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5758 = _5741;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5758 = _5724 * _5741;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5758 = (_5724 * _5741) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5758 = _5724 + _5741;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5758 = mix(_5741, _5724, vec4(_3161.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5758 = mix(_5741, _5724, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5758 = mix(_5741, _5724, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _5758 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5810 = S1_ALPHA_ARG1 & 15;
            vec4 _5807;
            if (_5810 == 0)
            {
                _5807 = _5466;
            }
            else
            {
                if (_5810 == 2)
                {
                    _5807 = _3161;
                }
                else
                {
                    if (_5810 == 3)
                    {
                        _5807 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5807 = _5510;
                    }
                }
            }
            int _5827 = S1_ALPHA_ARG2 & 15;
            vec4 _5824;
            if (_5827 == 0)
            {
                _5824 = _5466;
            }
            else
            {
                if (_5827 == 2)
                {
                    _5824 = _3161;
                }
                else
                {
                    if (_5827 == 3)
                    {
                        _5824 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5824 = _5510;
                    }
                }
            }
            vec4 _5841;
            if (S1_ALPHA_OP == 2)
            {
                _5841 = _5807;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5841 = _5824;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5841 = _5807 * _5824;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5841 = (_5807 * _5824) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5841 = _5807 + _5824;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5841 = mix(_5824, _5807, vec4(_3161.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5841 = mix(_5824, _5807, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5841 = mix(_5824, _5807, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _5841 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5510 = vec4(_5758.xyz, _5841.w);
        }
        if (STAGES > 2)
        {
            int _5904 = S2_COLOR_ARG1 & 15;
            vec4 _5901;
            if (_5904 == 0)
            {
                _5901 = _5466;
            }
            else
            {
                if (_5904 == 2)
                {
                    _5901 = _3818;
                }
                else
                {
                    if (_5904 == 3)
                    {
                        _5901 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5901 = _5510;
                    }
                }
            }
            int _5921 = S2_COLOR_ARG2 & 15;
            vec4 _5918;
            if (_5921 == 0)
            {
                _5918 = _5466;
            }
            else
            {
                if (_5921 == 2)
                {
                    _5918 = _3818;
                }
                else
                {
                    if (_5921 == 3)
                    {
                        _5918 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5918 = _5510;
                    }
                }
            }
            vec4 _5935;
            if (S2_COLOR_OP == 2)
            {
                _5935 = _5901;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5935 = _5918;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5935 = _5901 * _5918;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5935 = (_5901 * _5918) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5935 = _5901 + _5918;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5935 = mix(_5918, _5901, vec4(_3818.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5935 = mix(_5918, _5901, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5935 = mix(_5918, _5901, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _5935 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5987 = S2_ALPHA_ARG1 & 15;
            vec4 _5984;
            if (_5987 == 0)
            {
                _5984 = _5466;
            }
            else
            {
                if (_5987 == 2)
                {
                    _5984 = _3818;
                }
                else
                {
                    if (_5987 == 3)
                    {
                        _5984 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5984 = _5510;
                    }
                }
            }
            int _6004 = S2_ALPHA_ARG2 & 15;
            vec4 _6001;
            if (_6004 == 0)
            {
                _6001 = _5466;
            }
            else
            {
                if (_6004 == 2)
                {
                    _6001 = _3818;
                }
                else
                {
                    if (_6004 == 3)
                    {
                        _6001 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6001 = _5510;
                    }
                }
            }
            vec4 _6018;
            if (S2_ALPHA_OP == 2)
            {
                _6018 = _5984;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _6018 = _6001;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _6018 = _5984 * _6001;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _6018 = (_5984 * _6001) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _6018 = _5984 + _6001;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _6018 = mix(_6001, _5984, vec4(_3818.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _6018 = mix(_6001, _5984, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _6018 = mix(_6001, _5984, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _6018 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5510 = vec4(_5935.xyz, _6018.w);
        }
        if (STAGES > 3)
        {
            int _6081 = S3_COLOR_ARG1 & 15;
            vec4 _6078;
            if (_6081 == 0)
            {
                _6078 = _5466;
            }
            else
            {
                if (_6081 == 2)
                {
                    _6078 = _3896;
                }
                else
                {
                    if (_6081 == 3)
                    {
                        _6078 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6078 = _5510;
                    }
                }
            }
            int _6098 = S3_COLOR_ARG2 & 15;
            vec4 _6095;
            if (_6098 == 0)
            {
                _6095 = _5466;
            }
            else
            {
                if (_6098 == 2)
                {
                    _6095 = _3896;
                }
                else
                {
                    if (_6098 == 3)
                    {
                        _6095 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6095 = _5510;
                    }
                }
            }
            vec4 _6112;
            if (S3_COLOR_OP == 2)
            {
                _6112 = _6078;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _6112 = _6095;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _6112 = _6078 * _6095;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _6112 = (_6078 * _6095) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _6112 = _6078 + _6095;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _6112 = mix(_6095, _6078, vec4(_3896.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _6112 = mix(_6095, _6078, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _6112 = mix(_6095, _6078, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _6112 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _6164 = S3_ALPHA_ARG1 & 15;
            vec4 _6161;
            if (_6164 == 0)
            {
                _6161 = _5466;
            }
            else
            {
                if (_6164 == 2)
                {
                    _6161 = _3896;
                }
                else
                {
                    if (_6164 == 3)
                    {
                        _6161 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6161 = _5510;
                    }
                }
            }
            int _6181 = S3_ALPHA_ARG2 & 15;
            vec4 _6178;
            if (_6181 == 0)
            {
                _6178 = _5466;
            }
            else
            {
                if (_6181 == 2)
                {
                    _6178 = _3896;
                }
                else
                {
                    if (_6181 == 3)
                    {
                        _6178 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6178 = _5510;
                    }
                }
            }
            vec4 _6195;
            if (S3_ALPHA_OP == 2)
            {
                _6195 = _6161;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _6195 = _6178;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _6195 = _6161 * _6178;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _6195 = (_6161 * _6178) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _6195 = _6161 + _6178;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _6195 = mix(_6178, _6161, vec4(_3896.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _6195 = mix(_6178, _6161, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _6195 = mix(_6178, _6161, vec4(_5510.w));
                                        }
                                        else
                                        {
                                            _6195 = _5510;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5510 = vec4(_6112.xyz, _6195.w);
        }
        _8810 = _5510;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8808.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8815 = _8808;
    vec4 _8816 = _8809;
    vec4 _8817 = _8810;
    vec4 _6245;
    do
    {
        float _6394;
        if (vView.w != 0.0)
        {
            _6394 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6394 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6419 = clamp(_8815.xyz, vec3(0.0), vec3(1.0));
            vec3 _6267 = _6419 * clamp(_8815.w, 0.0, 1.0);
            vec3 _6425 = abs(_6267);
            vec3 _6427 = _6425 * vec3(0.077399380505084991455078125);
            vec3 _6432 = pow((_6425 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6420;
            if (_6425.x <= 0.040449999272823333740234375)
            {
                _6420 = _6427.x;
            }
            else
            {
                _6420 = _6432.x;
            }
            float _6421;
            if (_6425.y <= 0.040449999272823333740234375)
            {
                _6421 = _6427.y;
            }
            else
            {
                _6421 = _6432.y;
            }
            float _6422;
            if (_6425.z <= 0.040449999272823333740234375)
            {
                _6422 = _6427.z;
            }
            else
            {
                _6422 = _6432.z;
            }
            vec3 _6467 = abs(_6419);
            vec3 _6469 = _6467 * vec3(0.077399380505084991455078125);
            vec3 _6474 = pow((_6467 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6462;
            if (_6467.x <= 0.040449999272823333740234375)
            {
                _6462 = _6469.x;
            }
            else
            {
                _6462 = _6474.x;
            }
            float _6463;
            if (_6467.y <= 0.040449999272823333740234375)
            {
                _6463 = _6469.y;
            }
            else
            {
                _6463 = _6474.y;
            }
            float _6464;
            if (_6467.z <= 0.040449999272823333740234375)
            {
                _6464 = _6469.z;
            }
            else
            {
                _6464 = _6474.z;
            }
            _6245 = vec4(min((vec3(ivec3(sign(_6267))) * vec3(_6420, _6421, _6422)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6419))) * vec3(_6462, _6463, _6464)) * _6394, 1.0);
            break;
        }
        vec3 _6506 = clamp(_8815.xyz, vec3(0.0), vec3(1.0));
        vec3 _6512 = abs(_6506);
        vec3 _6514 = _6512 * vec3(0.077399380505084991455078125);
        vec3 _6519 = pow((_6512 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6507;
        if (_6512.x <= 0.040449999272823333740234375)
        {
            _6507 = _6514.x;
        }
        else
        {
            _6507 = _6519.x;
        }
        float _6508;
        if (_6512.y <= 0.040449999272823333740234375)
        {
            _6508 = _6514.y;
        }
        else
        {
            _6508 = _6519.y;
        }
        float _6509;
        if (_6512.z <= 0.040449999272823333740234375)
        {
            _6509 = _6514.z;
        }
        else
        {
            _6509 = _6519.z;
        }
        vec3 _6548 = vec3(ivec3(sign(_6506))) * vec3(_6507, _6508, _6509);
        vec3 _6246;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6551 = clamp(_8816.xyz, vec3(0.0), vec3(1.0));
            vec3 _6557 = abs(_6551);
            vec3 _6559 = _6557 * vec3(0.077399380505084991455078125);
            vec3 _6564 = pow((_6557 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6552;
            if (_6557.x <= 0.040449999272823333740234375)
            {
                _6552 = _6559.x;
            }
            else
            {
                _6552 = _6564.x;
            }
            float _6553;
            if (_6557.y <= 0.040449999272823333740234375)
            {
                _6553 = _6559.y;
            }
            else
            {
                _6553 = _6564.y;
            }
            float _6554;
            if (_6557.z <= 0.040449999272823333740234375)
            {
                _6554 = _6559.z;
            }
            else
            {
                _6554 = _6564.z;
            }
            vec3 _6593 = vec3(ivec3(sign(_6551))) * vec3(_6552, _6553, _6554);
            vec3 _6295 = normalize(-vView.xyz);
            float _6299 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6247 = vec3(0.0);
            vec3 _6248 = vec3(0.0);
            float _6249 = 1.0;
            int _6250 = 0;
            vec3 _6596 = clamp(_8817.xyz, vec3(0.0), vec3(1.0));
            vec3 _6602 = abs(_6596);
            vec3 _6604 = _6602 * vec3(0.077399380505084991455078125);
            vec3 _6609 = pow((_6602 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6597;
            if (_6602.x <= 0.040449999272823333740234375)
            {
                _6597 = _6604.x;
            }
            else
            {
                _6597 = _6609.x;
            }
            float _6598;
            if (_6602.y <= 0.040449999272823333740234375)
            {
                _6598 = _6604.y;
            }
            else
            {
                _6598 = _6609.y;
            }
            float _6599;
            if (_6602.z <= 0.040449999272823333740234375)
            {
                _6599 = _6604.z;
            }
            else
            {
                _6599 = _6609.z;
            }
            vec3 _6638 = vec3(ivec3(sign(_6596))) * vec3(_6597, _6598, _6599);
            float _6251;
            float _6653;
            bool _6657;
            float _6658;
            float _6808;
            bool _6809;
            float _6838;
            bool _6851;
            bool _6853;
            float _6854;
            float _6946;
            bool _6965;
            int _6966;
            float _6967;
            float _7052;
            bool _7053;
            float _7097;
            bool _7098;
            float _7127;
            bool _7168;
            int _7169;
            float _7170;
            float _7255;
            bool _7256;
            float _7300;
            bool _7301;
            float _7330;
            float _7372;
            float _7389;
            bool _7390;
            float _7490;
            float _7512;
            float _7534;
            float _7556;
            float _7578;
            vec4 _7599;
            vec4 _7600;
            vec4 _7601;
            vec4 _7602;
            float _7801;
            float _7875;
            float _7897;
            float _7919;
            float _7936;
            bool _7937;
            float _8037;
            float _8059;
            float _8081;
            float _8103;
            float _8125;
            vec4 _8146;
            vec4 _8147;
            vec4 _8148;
            vec4 _8149;
            float _8348;
            float _8422;
            float _8444;
            float _8466;
            float _8467;
            vec3 _8468;
            vec2 _8729;
            float _8730;
            int _8731;
            float _8732;
            float _8733;
            vec2 _8756;
            float _8757;
            int _8758;
            float _8759;
            float _8760;
            vec4 _8825;
            float _8826;
            float _8827;
            vec4 _8846;
            float _8847;
            float _8848;
            for (;;)
            {
                if (!(_6250 < 10))
                {
                    break;
                }
                if (_6250 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6250].shadow.x > 0.5)
                {
                    do
                    {
                        int _6666 = int(SceneLights_1.gObjectLights.data[_6250].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6250].shadow.y <= 0.0)
                        {
                            _6653 = 1.0;
                            break;
                        }
                        float _6656 = 0.0;
                        if (_6666 == 16)
                        {
                            _6850 = false;
                            do
                            {
                                int _6862 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6656 = 0.0;
                                int _6852 = 0;
                                for (;;)
                                {
                                    bool _6870_ladder_break = false;
                                    do
                                    {
                                        if (!(_6852 < 4))
                                        {
                                            _6870_ladder_break = true;
                                            break;
                                        }
                                        if (_6852 >= _6862)
                                        {
                                            _6870_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6946 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6852].xyz);
                                        }
                                        else
                                        {
                                            _6946 = vView.z;
                                        }
                                        if (_6946 > DeferredShadows_1.gCascadeSplit[_6852])
                                        {
                                            _6853 = true;
                                        }
                                        else
                                        {
                                            int _6974 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _7053 = true;
                                                }
                                                else
                                                {
                                                    _7053 = DeferredShadows_1.gCascadeTexel[_6852] <= 0.0;
                                                }
                                                if (_7053)
                                                {
                                                    _7052 = 1.0;
                                                    break;
                                                }
                                                _7052 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6852]);
                                                break;
                                            } while(false);
                                            if (_6974 >= 3)
                                            {
                                                _6965 = _6974 <= 5;
                                            }
                                            else
                                            {
                                                _6965 = false;
                                            }
                                            if (_6965)
                                            {
                                                _6966 = clamp(int(floor((((float(3 + (2 * (_6974 - 3))) * _7052) - 1.0) * 0.5) + 0.5)), 1, _6974 + (-2)) + 2;
                                                _6967 = 1.0;
                                            }
                                            else
                                            {
                                                _6966 = _6974;
                                                _6967 = _7052;
                                            }
                                            do
                                            {
                                                if (_6966 == 1)
                                                {
                                                    _7097 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6966 == 2)
                                                {
                                                    _7098 = true;
                                                }
                                                else
                                                {
                                                    _7098 = _6966 == 6;
                                                }
                                                if (_7098)
                                                {
                                                    _7097 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6966 >= 3)
                                                {
                                                    _7098 = _6966 <= 5;
                                                }
                                                else
                                                {
                                                    _7098 = false;
                                                }
                                                if (_7098)
                                                {
                                                    _7097 = float(_6966 - 3) + 1.5;
                                                    break;
                                                }
                                                _7097 = 0.0;
                                                break;
                                            } while(false);
                                            float _6990 = _6967;
                                            float _6991 = _7097 * _6990;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _7127 = max(1.0, _6991);
                                            }
                                            else
                                            {
                                                _7127 = 1.0;
                                            }
                                            vec3 _6999 = vView.xyz + (_3071 * ((SceneLights_1.gObjectLights.data[_6250].shadow.z * _7127) * DeferredShadows_1.gCascadeTexel[_6852]));
                                            int _7141 = _6852 * 4;
                                            vec3 _7167 = (((DeferredShadows_1.gCascadeMatrix.data[_7141].xyz * _6999.x) + (DeferredShadows_1.gCascadeMatrix.data[_7141 + 1].xyz * _6999.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7141 + 2].xyz * _6999.z)) + DeferredShadows_1.gCascadeMatrix.data[_7141 + 3].xyz;
                                            float _7005 = (_6991 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _7006 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _7008 = 1.0 - _7006;
                                            float _7011 = _7167.z;
                                            _8825 = vec4(_7006, _7006, _7008, _7008);
                                            _8826 = float(_6852);
                                            _8827 = _7011;
                                            _8729 = _7167.xy;
                                            _8730 = DeferredShadows_1.gCascadeParams.z * _6967;
                                            _8731 = _6966;
                                            _8732 = DeferredShadows_1.gCascadePcf.y;
                                            if (_7011 >= 1.0)
                                            {
                                                _6967 = 1.0;
                                            }
                                            else
                                            {
                                                _6967 = -1.0;
                                            }
                                            _8733 = _6967;
                                            float _7029 = _7167.x;
                                            if (_7029 < _7005)
                                            {
                                                _6965 = true;
                                            }
                                            else
                                            {
                                                _6965 = _7167.y < _7005;
                                            }
                                            if (_6965)
                                            {
                                                _6965 = true;
                                            }
                                            else
                                            {
                                                _6965 = _7029 > (1.0 - _7005);
                                            }
                                            if (_6965)
                                            {
                                                _6965 = true;
                                            }
                                            else
                                            {
                                                _6965 = _7167.y > (1.0 - _7005);
                                            }
                                            _6853 = !(!_6965);
                                        }
                                        if (_6853)
                                        {
                                            break;
                                        }
                                        _8846 = _8825;
                                        _8847 = _8826;
                                        _8848 = _8827;
                                        _8756 = _8729;
                                        _8757 = _8730;
                                        _8758 = _8731;
                                        _8759 = _8732;
                                        _8760 = _8733;
                                        if (_6852 > 0)
                                        {
                                            _6854 = DeferredShadows_1.gCascadeSplit[_6852 - 1];
                                        }
                                        else
                                        {
                                            _6854 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6911 = (DeferredShadows_1.gCascadeSplit[_6852] - _6854) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6911 > 0.0)
                                        {
                                            _6854 = clamp((_6946 - (DeferredShadows_1.gCascadeSplit[_6852] - _6911)) / _6911, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6854 = 0.0;
                                        }
                                        _6656 = _6854;
                                        if (_6854 > 0.0)
                                        {
                                            if ((_6852 + 1) >= _6862)
                                            {
                                                _8760 = 1.0;
                                            }
                                            else
                                            {
                                                int _6928 = _6852 + 1;
                                                int _7177 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7256 = true;
                                                    }
                                                    else
                                                    {
                                                        _7256 = DeferredShadows_1.gCascadeTexel[_6928] <= 0.0;
                                                    }
                                                    if (_7256)
                                                    {
                                                        _7255 = 1.0;
                                                        break;
                                                    }
                                                    _7255 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6928]);
                                                    break;
                                                } while(false);
                                                if (_7177 >= 3)
                                                {
                                                    _7168 = _7177 <= 5;
                                                }
                                                else
                                                {
                                                    _7168 = false;
                                                }
                                                if (_7168)
                                                {
                                                    _7169 = clamp(int(floor((((float(3 + (2 * (_7177 - 3))) * _7255) - 1.0) * 0.5) + 0.5)), 1, _7177 + (-2)) + 2;
                                                    _7170 = 1.0;
                                                }
                                                else
                                                {
                                                    _7169 = _7177;
                                                    _7170 = _7255;
                                                }
                                                do
                                                {
                                                    if (_7169 == 1)
                                                    {
                                                        _7300 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_7169 == 2)
                                                    {
                                                        _7301 = true;
                                                    }
                                                    else
                                                    {
                                                        _7301 = _7169 == 6;
                                                    }
                                                    if (_7301)
                                                    {
                                                        _7300 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_7169 >= 3)
                                                    {
                                                        _7301 = _7169 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7301 = false;
                                                    }
                                                    if (_7301)
                                                    {
                                                        _7300 = float(_7169 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7300 = 0.0;
                                                    break;
                                                } while(false);
                                                float _7193 = _7170;
                                                float _7194 = _7300 * _7193;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7330 = max(1.0, _7194);
                                                }
                                                else
                                                {
                                                    _7330 = 1.0;
                                                }
                                                vec3 _7202 = vView.xyz + (_3071 * ((SceneLights_1.gObjectLights.data[_6250].shadow.z * _7330) * DeferredShadows_1.gCascadeTexel[_6928]));
                                                int _7344 = _6928 * 4;
                                                vec3 _7370 = (((DeferredShadows_1.gCascadeMatrix.data[_7344].xyz * _7202.x) + (DeferredShadows_1.gCascadeMatrix.data[_7344 + 1].xyz * _7202.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7344 + 2].xyz * _7202.z)) + DeferredShadows_1.gCascadeMatrix.data[_7344 + 3].xyz;
                                                float _7208 = (_7194 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _7209 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _7211 = 1.0 - _7209;
                                                float _7214 = _7370.z;
                                                _8846 = vec4(_7209, _7209, _7211, _7211);
                                                _8847 = float(_6928);
                                                _8848 = _7214;
                                                _8756 = _7370.xy;
                                                _8757 = DeferredShadows_1.gCascadeParams.z * _7170;
                                                _8758 = _7169;
                                                _8759 = DeferredShadows_1.gCascadePcf.y;
                                                if (_7214 >= 1.0)
                                                {
                                                    _7170 = 1.0;
                                                }
                                                else
                                                {
                                                    _7170 = -1.0;
                                                }
                                                _8760 = _7170;
                                                float _7232 = _7370.x;
                                                if (_7232 < _7208)
                                                {
                                                    _7168 = true;
                                                }
                                                else
                                                {
                                                    _7168 = _7370.y < _7208;
                                                }
                                                if (_7168)
                                                {
                                                    _7168 = true;
                                                }
                                                else
                                                {
                                                    _7168 = _7232 > (1.0 - _7208);
                                                }
                                                if (_7168)
                                                {
                                                    _7168 = true;
                                                }
                                                else
                                                {
                                                    _7168 = _7370.y > (1.0 - _7208);
                                                }
                                                if (!(!_7168))
                                                {
                                                    _6656 = 0.0;
                                                }
                                            }
                                        }
                                        _6850 = true;
                                        _6851 = true;
                                        _6870_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6870_ladder_break)
                                    {
                                        break;
                                    }
                                    _6852++;
                                    continue;
                                }
                                if (_6850)
                                {
                                    break;
                                }
                                _6850 = true;
                                _6851 = false;
                                break;
                            } while(false);
                            if (!_6851)
                            {
                                _6653 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6666 < 0)
                            {
                                _6657 = true;
                            }
                            else
                            {
                                _6657 = _6666 >= 16;
                            }
                            if (_6657)
                            {
                                _6653 = 1.0;
                                break;
                            }
                            int _6685 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6685 == 1)
                                {
                                    _6808 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6685 == 2)
                                {
                                    _6809 = true;
                                }
                                else
                                {
                                    _6809 = _6685 == 6;
                                }
                                if (_6809)
                                {
                                    _6808 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6685 >= 3)
                                {
                                    _6809 = _6685 <= 5;
                                }
                                else
                                {
                                    _6809 = false;
                                }
                                if (_6809)
                                {
                                    _6808 = float(_6685 - 3) + 1.5;
                                    break;
                                }
                                _6808 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6838 = max(1.0, _6808);
                            }
                            else
                            {
                                _6838 = 1.0;
                            }
                            vec3 _6698 = vView.xyz + (_3071 * ((SceneLights_1.gObjectLights.data[_6250].shadow.z * _6838) * length(SceneLights_1.gObjectLights.data[_6250].position.xyz - vView.xyz)));
                            int _6699 = _6666 * 4;
                            vec4 _6721 = (((DeferredShadows_1.gShadowMatrix.data[_6699] * _6698.x) + (DeferredShadows_1.gShadowMatrix.data[_6699 + 1] * _6698.y)) + (DeferredShadows_1.gShadowMatrix.data[_6699 + 2] * _6698.z)) + DeferredShadows_1.gShadowMatrix.data[_6699 + 3];
                            float _6722 = _6721.w;
                            if (_6722 <= 0.0)
                            {
                                _6653 = 1.0;
                                break;
                            }
                            vec3 _6728 = _6721.xyz / vec3(_6722);
                            float _6733 = _6728.z;
                            if (_6733 >= 1.0)
                            {
                                _6657 = true;
                            }
                            else
                            {
                                _6657 = _6728.x < DeferredShadows_1.gShadowRect.data[_6666].x;
                            }
                            if (_6657)
                            {
                                _6657 = true;
                            }
                            else
                            {
                                _6657 = _6728.y < DeferredShadows_1.gShadowRect.data[_6666].y;
                            }
                            if (_6657)
                            {
                                _6657 = true;
                            }
                            else
                            {
                                _6657 = _6728.x > DeferredShadows_1.gShadowRect.data[_6666].z;
                            }
                            if (_6657)
                            {
                                _6657 = true;
                            }
                            else
                            {
                                _6657 = _6728.y > DeferredShadows_1.gShadowRect.data[_6666].w;
                            }
                            if (_6657)
                            {
                                _6653 = 1.0;
                                break;
                            }
                            float _6767 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6775 = vec4(DeferredShadows_1.gShadowRect.data[_6666].xy + vec2(_6767), DeferredShadows_1.gShadowRect.data[_6666].zw - vec2(_6767));
                            _8825 = _6775;
                            _8826 = -1.0;
                            _8827 = _6733;
                            vec2 _6778 = _6728.xy;
                            _8729 = _6778;
                            _8730 = DeferredShadows_1.gShadowParams.x;
                            _8731 = _6685;
                            _8732 = DeferredShadows_1.gShadowParams.z;
                            _8733 = -1.0;
                            _8846 = _6775;
                            _8847 = -1.0;
                            _8848 = _6733;
                            _8756 = _6778;
                            _8757 = DeferredShadows_1.gShadowParams.x;
                            _8758 = _6685;
                            _8759 = DeferredShadows_1.gShadowParams.z;
                            _8760 = -1.0;
                        }
                        do
                        {
                            if (_8733 >= 0.0)
                            {
                                _7372 = _8733;
                                break;
                            }
                            do
                            {
                                if (_8731 == 1)
                                {
                                    float _7399 = _8732 * _8730;
                                    float _7400 = _7399 * 0.5;
                                    float _7401 = _7399 * (-0.5);
                                    do
                                    {
                                        vec2 _7497 = clamp(_8729 + vec2(_7401), _8825.xy, _8825.zw);
                                        if (_8826 < 0.0)
                                        {
                                            _7490 = texture(tex8, vec3(_7497, _8827));
                                            break;
                                        }
                                        _7490 = texture(tex9, vec4(vec3(_7497, _8826), _8827));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7519 = clamp(_8729 + vec2(_7400, _7401), _8825.xy, _8825.zw);
                                        if (_8826 < 0.0)
                                        {
                                            _7512 = texture(tex8, vec3(_7519, _8827));
                                            break;
                                        }
                                        _7512 = texture(tex9, vec4(vec3(_7519, _8826), _8827));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7541 = clamp(_8729 + vec2(_7401, _7400), _8825.xy, _8825.zw);
                                        if (_8826 < 0.0)
                                        {
                                            _7534 = texture(tex8, vec3(_7541, _8827));
                                            break;
                                        }
                                        _7534 = texture(tex9, vec4(vec3(_7541, _8826), _8827));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7563 = clamp(_8729 + vec2(_7400), _8825.xy, _8825.zw);
                                        if (_8826 < 0.0)
                                        {
                                            _7556 = texture(tex8, vec3(_7563, _8827));
                                            break;
                                        }
                                        _7556 = texture(tex9, vec4(vec3(_7563, _8826), _8827));
                                        break;
                                    } while(false);
                                    _7389 = (((_7490 + _7512) + _7534) + _7556) * 0.25;
                                    break;
                                }
                                if (_8731 == 2)
                                {
                                    int _7391 = -1;
                                    float _7392 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7391 <= 1))
                                        {
                                            break;
                                        }
                                        int _7393 = -1;
                                        for (;;)
                                        {
                                            if (!(_7393 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7585 = clamp(_8729 + (vec2(float(_7393), float(_7391)) * (_8732 * _8730)), _8825.xy, _8825.zw);
                                                if (_8826 < 0.0)
                                                {
                                                    _7578 = texture(tex8, vec3(_7585, _8827));
                                                    break;
                                                }
                                                _7578 = texture(tex9, vec4(vec3(_7585, _8826), _8827));
                                                break;
                                            } while(false);
                                            _7393++;
                                            _7392 += _7578;
                                            continue;
                                        }
                                        _7391++;
                                        continue;
                                    }
                                    _7389 = _7392 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8731 >= 3)
                                {
                                    _7390 = _8731 <= 5;
                                }
                                else
                                {
                                    _7390 = false;
                                }
                                if (_7390)
                                {
                                    int _7472 = 3 + (2 * (_8731 - 3));
                                    vec2 _7611 = (_8729 / vec2(_8730)) + vec2(0.5);
                                    vec2 _7612 = floor(_7611);
                                    vec2 _7613 = _7611 - _7612;
                                    vec2 _7616 = (_7612 - vec2(0.5)) * _8730;
                                    float _7617 = _7613.x;
                                    if (_7472 == 3)
                                    {
                                        float _7732 = 2.0 * _7617;
                                        float _7733 = 3.0 - _7732;
                                        float _7734 = 1.0 + _7732;
                                        _7599 = vec4(_7733, _7734, 0.0, 0.0);
                                        _7600 = vec4(((2.0 - _7617) / _7733) - 1.0, (_7617 / _7734) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7472 == 5)
                                        {
                                            float _7717 = 3.0 * _7617;
                                            float _7718 = 4.0 - _7717;
                                            float _7719 = 1.0 + _7717;
                                            _7599 = vec4(_7718, 7.0, _7719, 0.0);
                                            _7600 = vec4(((3.0 - (2.0 * _7617)) / _7718) - 2.0, (3.0 + _7617) * 0.14285714924335479736328125, (_7617 / _7719) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7691 = 5.0 * _7617;
                                            float _7692 = _7691 - 6.0;
                                            float _7693 = 11.0 * _7617;
                                            float _7694 = _7693 - 28.0;
                                            float _7696 = (-17.0) - _7693;
                                            float _7698 = (-1.0) - _7691;
                                            _7599 = vec4(_7692, _7694, _7696, _7698);
                                            float _7700 = 4.0 * _7617;
                                            _7600 = vec4(((_7700 - 5.0) / _7692) - 3.0, ((_7700 - 16.0) / _7694) - 1.0, (((-5.0) - (7.0 * _7617)) / _7696) + 1.0, ((-_7617) / _7698) + 3.0);
                                        }
                                    }
                                    float _7619 = _7613.y;
                                    if (_7472 == 3)
                                    {
                                        float _7789 = 2.0 * _7619;
                                        float _7790 = 3.0 - _7789;
                                        float _7791 = 1.0 + _7789;
                                        _7601 = vec4(_7790, _7791, 0.0, 0.0);
                                        _7602 = vec4(((2.0 - _7619) / _7790) - 1.0, (_7619 / _7791) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7472 == 5)
                                        {
                                            float _7774 = 3.0 * _7619;
                                            float _7775 = 4.0 - _7774;
                                            float _7776 = 1.0 + _7774;
                                            _7601 = vec4(_7775, 7.0, _7776, 0.0);
                                            _7602 = vec4(((3.0 - (2.0 * _7619)) / _7775) - 2.0, (3.0 + _7619) * 0.14285714924335479736328125, (_7619 / _7776) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7748 = 5.0 * _7619;
                                            float _7749 = _7748 - 6.0;
                                            float _7750 = 11.0 * _7619;
                                            float _7751 = _7750 - 28.0;
                                            float _7753 = (-17.0) - _7750;
                                            float _7755 = (-1.0) - _7748;
                                            _7601 = vec4(_7749, _7751, _7753, _7755);
                                            float _7757 = 4.0 * _7619;
                                            _7602 = vec4(((_7757 - 5.0) / _7749) - 3.0, ((_7757 - 16.0) / _7751) - 1.0, (((-5.0) - (7.0 * _7619)) / _7753) + 1.0, ((-_7619) / _7755) + 3.0);
                                        }
                                    }
                                    int _7622 = (_7472 / 2) + 1;
                                    int _7603 = 0;
                                    float _7604 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7603 < 4))
                                        {
                                            break;
                                        }
                                        if (_7603 >= _7622)
                                        {
                                            break;
                                        }
                                        int _7605 = 0;
                                        for (;;)
                                        {
                                            if (!(_7605 < 4))
                                            {
                                                break;
                                            }
                                            if (_7605 >= _7622)
                                            {
                                                break;
                                            }
                                            int _7647 = _7605;
                                            do
                                            {
                                                vec2 _7808 = clamp(_7616 + (vec2(_7600[_7647], _7602[_7603]) * _8730), _8825.xy, _8825.zw);
                                                if (_8826 < 0.0)
                                                {
                                                    _7801 = texture(tex8, vec3(_7808, _8827));
                                                    break;
                                                }
                                                _7801 = texture(tex9, vec4(vec3(_7808, _8826), _8827));
                                                break;
                                            } while(false);
                                            _7605++;
                                            _7604 += ((_7599[_7647] * _7601[_7603]) * _7801);
                                            continue;
                                        }
                                        _7603++;
                                        continue;
                                    }
                                    _7389 = _7604 / (dot(_7599, vec4(1.0)) * dot(_7601, vec4(1.0)));
                                    break;
                                }
                                if (_8731 == 6)
                                {
                                    int _7482 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7483 = _8732 * _8730;
                                    float _7827 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7822 = 0;
                                    float _7823 = 0.0;
                                    float _7828 = float(_7482);
                                    for (;;)
                                    {
                                        if (!(_7822 < 32))
                                        {
                                            break;
                                        }
                                        if (_7822 >= _7482)
                                        {
                                            break;
                                        }
                                        float _7849 = (float(_7822) * 2.3999631404876708984375) + _7827;
                                        do
                                        {
                                            vec2 _7882 = clamp(_8729 + (vec2(cos(_7849), sin(_7849)) * (sqrt((float(_7822) + 0.5) / _7828) * _7483)), _8825.xy, _8825.zw);
                                            if (_8826 < 0.0)
                                            {
                                                _7875 = texture(tex8, vec3(_7882, _8827));
                                                break;
                                            }
                                            _7875 = texture(tex9, vec4(vec3(_7882, _8826), _8827));
                                            break;
                                        } while(false);
                                        _7822++;
                                        _7823 += _7875;
                                        continue;
                                    }
                                    _7389 = _7823 / _7828;
                                    break;
                                }
                                do
                                {
                                    vec2 _7904 = clamp(_8729, _8825.xy, _8825.zw);
                                    if (_8826 < 0.0)
                                    {
                                        _7897 = texture(tex8, vec3(_7904, _8827));
                                        break;
                                    }
                                    _7897 = texture(tex9, vec4(vec3(_7904, _8826), _8827));
                                    break;
                                } while(false);
                                _7389 = _7897;
                                break;
                            } while(false);
                            _7372 = _7389;
                            break;
                        } while(false);
                        if (_6656 > 0.0)
                        {
                            do
                            {
                                if (_8760 >= 0.0)
                                {
                                    _7919 = _8760;
                                    break;
                                }
                                do
                                {
                                    if (_8758 == 1)
                                    {
                                        float _7946 = _8759 * _8757;
                                        float _7947 = _7946 * 0.5;
                                        float _7948 = _7946 * (-0.5);
                                        do
                                        {
                                            vec2 _8044 = clamp(_8756 + vec2(_7948), _8846.xy, _8846.zw);
                                            if (_8847 < 0.0)
                                            {
                                                _8037 = texture(tex8, vec3(_8044, _8848));
                                                break;
                                            }
                                            _8037 = texture(tex9, vec4(vec3(_8044, _8847), _8848));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8066 = clamp(_8756 + vec2(_7947, _7948), _8846.xy, _8846.zw);
                                            if (_8847 < 0.0)
                                            {
                                                _8059 = texture(tex8, vec3(_8066, _8848));
                                                break;
                                            }
                                            _8059 = texture(tex9, vec4(vec3(_8066, _8847), _8848));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8088 = clamp(_8756 + vec2(_7948, _7947), _8846.xy, _8846.zw);
                                            if (_8847 < 0.0)
                                            {
                                                _8081 = texture(tex8, vec3(_8088, _8848));
                                                break;
                                            }
                                            _8081 = texture(tex9, vec4(vec3(_8088, _8847), _8848));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8110 = clamp(_8756 + vec2(_7947), _8846.xy, _8846.zw);
                                            if (_8847 < 0.0)
                                            {
                                                _8103 = texture(tex8, vec3(_8110, _8848));
                                                break;
                                            }
                                            _8103 = texture(tex9, vec4(vec3(_8110, _8847), _8848));
                                            break;
                                        } while(false);
                                        _7936 = (((_8037 + _8059) + _8081) + _8103) * 0.25;
                                        break;
                                    }
                                    if (_8758 == 2)
                                    {
                                        int _7938 = -1;
                                        float _7939 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7938 <= 1))
                                            {
                                                break;
                                            }
                                            int _7940 = -1;
                                            for (;;)
                                            {
                                                if (!(_7940 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _8132 = clamp(_8756 + (vec2(float(_7940), float(_7938)) * (_8759 * _8757)), _8846.xy, _8846.zw);
                                                    if (_8847 < 0.0)
                                                    {
                                                        _8125 = texture(tex8, vec3(_8132, _8848));
                                                        break;
                                                    }
                                                    _8125 = texture(tex9, vec4(vec3(_8132, _8847), _8848));
                                                    break;
                                                } while(false);
                                                _7940++;
                                                _7939 += _8125;
                                                continue;
                                            }
                                            _7938++;
                                            continue;
                                        }
                                        _7936 = _7939 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8758 >= 3)
                                    {
                                        _7937 = _8758 <= 5;
                                    }
                                    else
                                    {
                                        _7937 = false;
                                    }
                                    if (_7937)
                                    {
                                        int _8019 = 3 + (2 * (_8758 - 3));
                                        vec2 _8158 = (_8756 / vec2(_8757)) + vec2(0.5);
                                        vec2 _8159 = floor(_8158);
                                        vec2 _8160 = _8158 - _8159;
                                        vec2 _8163 = (_8159 - vec2(0.5)) * _8757;
                                        float _8164 = _8160.x;
                                        if (_8019 == 3)
                                        {
                                            float _8279 = 2.0 * _8164;
                                            float _8280 = 3.0 - _8279;
                                            float _8281 = 1.0 + _8279;
                                            _8146 = vec4(_8280, _8281, 0.0, 0.0);
                                            _8147 = vec4(((2.0 - _8164) / _8280) - 1.0, (_8164 / _8281) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_8019 == 5)
                                            {
                                                float _8264 = 3.0 * _8164;
                                                float _8265 = 4.0 - _8264;
                                                float _8266 = 1.0 + _8264;
                                                _8146 = vec4(_8265, 7.0, _8266, 0.0);
                                                _8147 = vec4(((3.0 - (2.0 * _8164)) / _8265) - 2.0, (3.0 + _8164) * 0.14285714924335479736328125, (_8164 / _8266) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8238 = 5.0 * _8164;
                                                float _8239 = _8238 - 6.0;
                                                float _8240 = 11.0 * _8164;
                                                float _8241 = _8240 - 28.0;
                                                float _8243 = (-17.0) - _8240;
                                                float _8245 = (-1.0) - _8238;
                                                _8146 = vec4(_8239, _8241, _8243, _8245);
                                                float _8247 = 4.0 * _8164;
                                                _8147 = vec4(((_8247 - 5.0) / _8239) - 3.0, ((_8247 - 16.0) / _8241) - 1.0, (((-5.0) - (7.0 * _8164)) / _8243) + 1.0, ((-_8164) / _8245) + 3.0);
                                            }
                                        }
                                        float _8166 = _8160.y;
                                        if (_8019 == 3)
                                        {
                                            float _8336 = 2.0 * _8166;
                                            float _8337 = 3.0 - _8336;
                                            float _8338 = 1.0 + _8336;
                                            _8148 = vec4(_8337, _8338, 0.0, 0.0);
                                            _8149 = vec4(((2.0 - _8166) / _8337) - 1.0, (_8166 / _8338) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_8019 == 5)
                                            {
                                                float _8321 = 3.0 * _8166;
                                                float _8322 = 4.0 - _8321;
                                                float _8323 = 1.0 + _8321;
                                                _8148 = vec4(_8322, 7.0, _8323, 0.0);
                                                _8149 = vec4(((3.0 - (2.0 * _8166)) / _8322) - 2.0, (3.0 + _8166) * 0.14285714924335479736328125, (_8166 / _8323) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8295 = 5.0 * _8166;
                                                float _8296 = _8295 - 6.0;
                                                float _8297 = 11.0 * _8166;
                                                float _8298 = _8297 - 28.0;
                                                float _8300 = (-17.0) - _8297;
                                                float _8302 = (-1.0) - _8295;
                                                _8148 = vec4(_8296, _8298, _8300, _8302);
                                                float _8304 = 4.0 * _8166;
                                                _8149 = vec4(((_8304 - 5.0) / _8296) - 3.0, ((_8304 - 16.0) / _8298) - 1.0, (((-5.0) - (7.0 * _8166)) / _8300) + 1.0, ((-_8166) / _8302) + 3.0);
                                            }
                                        }
                                        int _8169 = (_8019 / 2) + 1;
                                        int _8150 = 0;
                                        float _8151 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8150 < 4))
                                            {
                                                break;
                                            }
                                            if (_8150 >= _8169)
                                            {
                                                break;
                                            }
                                            int _8152 = 0;
                                            for (;;)
                                            {
                                                if (!(_8152 < 4))
                                                {
                                                    break;
                                                }
                                                if (_8152 >= _8169)
                                                {
                                                    break;
                                                }
                                                int _8194 = _8152;
                                                do
                                                {
                                                    vec2 _8355 = clamp(_8163 + (vec2(_8147[_8194], _8149[_8150]) * _8757), _8846.xy, _8846.zw);
                                                    if (_8847 < 0.0)
                                                    {
                                                        _8348 = texture(tex8, vec3(_8355, _8848));
                                                        break;
                                                    }
                                                    _8348 = texture(tex9, vec4(vec3(_8355, _8847), _8848));
                                                    break;
                                                } while(false);
                                                _8152++;
                                                _8151 += ((_8146[_8194] * _8148[_8150]) * _8348);
                                                continue;
                                            }
                                            _8150++;
                                            continue;
                                        }
                                        _7936 = _8151 / (dot(_8146, vec4(1.0)) * dot(_8148, vec4(1.0)));
                                        break;
                                    }
                                    if (_8758 == 6)
                                    {
                                        int _8029 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _8030 = _8759 * _8757;
                                        float _8374 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8369 = 0;
                                        float _8370 = 0.0;
                                        float _8375 = float(_8029);
                                        for (;;)
                                        {
                                            if (!(_8369 < 32))
                                            {
                                                break;
                                            }
                                            if (_8369 >= _8029)
                                            {
                                                break;
                                            }
                                            float _8396 = (float(_8369) * 2.3999631404876708984375) + _8374;
                                            do
                                            {
                                                vec2 _8429 = clamp(_8756 + (vec2(cos(_8396), sin(_8396)) * (sqrt((float(_8369) + 0.5) / _8375) * _8030)), _8846.xy, _8846.zw);
                                                if (_8847 < 0.0)
                                                {
                                                    _8422 = texture(tex8, vec3(_8429, _8848));
                                                    break;
                                                }
                                                _8422 = texture(tex9, vec4(vec3(_8429, _8847), _8848));
                                                break;
                                            } while(false);
                                            _8369++;
                                            _8370 += _8422;
                                            continue;
                                        }
                                        _7936 = _8370 / _8375;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8451 = clamp(_8756, _8846.xy, _8846.zw);
                                        if (_8847 < 0.0)
                                        {
                                            _8444 = texture(tex8, vec3(_8451, _8848));
                                            break;
                                        }
                                        _8444 = texture(tex9, vec4(vec3(_8451, _8847), _8848));
                                        break;
                                    } while(false);
                                    _7936 = _8444;
                                    break;
                                } while(false);
                                _7919 = _7936;
                                break;
                            } while(false);
                            _6658 = mix(_7372, _7919, _6656);
                        }
                        else
                        {
                            _6658 = _7372;
                        }
                        _6653 = mix(1.0, _6658, SceneLights_1.gObjectLights.data[_6250].shadow.y);
                        break;
                    } while(false);
                    _6251 = _6653;
                }
                else
                {
                    _6251 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6250].shadow.x + 0.5) - 1) == 16)
                {
                    _6249 = _6251;
                }
                do
                {
                    int _8473 = int(SceneLights_1.gObjectLights.data[_6250].color.w);
                    if (_8473 == 3)
                    {
                        _8468 = -SceneLights_1.gObjectLights.data[_6250].direction.xyz;
                        _8466 = 0.0;
                        _8467 = 1.0;
                    }
                    else
                    {
                        vec3 _8478 = SceneLights_1.gObjectLights.data[_6250].position.xyz - vView.xyz;
                        float _8480 = max(length(_8478), 9.9999999747524270787835121154785e-07);
                        if (_8480 >= SceneLights_1.gObjectLights.data[_6250].position.w)
                        {
                            break;
                        }
                        vec3 _8486 = _8478 / vec3(_8480);
                        float _8487 = _8480 / SceneLights_1.gObjectLights.data[_6250].position.w;
                        float _8492 = clamp(1.0 - (((_8487 * _8487) * _8487) * _8487), 0.0, 1.0);
                        float _8504 = (_8492 * _8492) / max((SceneLights_1.gObjectLights.data[_6250].attenuation.x + (SceneLights_1.gObjectLights.data[_6250].attenuation.y * _8480)) + ((SceneLights_1.gObjectLights.data[_6250].attenuation.z * _8480) * _8480), 9.9999999747524270787835121154785e-07);
                        if (_8473 == 2)
                        {
                            float _8546 = dot(-_8486, SceneLights_1.gObjectLights.data[_6250].direction.xyz);
                            if (_8546 <= SceneLights_1.gObjectLights.data[_6250].spot.y)
                            {
                                break;
                            }
                            if (_8546 < SceneLights_1.gObjectLights.data[_6250].spot.x)
                            {
                                _8467 = _8504 * pow(max((_8546 - SceneLights_1.gObjectLights.data[_6250].spot.y) / max(SceneLights_1.gObjectLights.data[_6250].spot.x - SceneLights_1.gObjectLights.data[_6250].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6250].direction.w);
                            }
                            else
                            {
                                _8467 = _8504;
                            }
                            _8466 = 0.0;
                        }
                        else
                        {
                            if (_8473 == 4)
                            {
                                vec3 _8511 = -_8478;
                                float _8514 = dot(_8511, SceneLights_1.gObjectLights.data[_6250].direction.xyz);
                                if (_8514 <= SceneLights_1.gObjectLights.data[_6250].attenuation.w)
                                {
                                    break;
                                }
                                float _8526 = sqrt(SceneLights_1.gObjectLights.data[_6250].attenuation.w * 0.5);
                                if (_8526 > 0.0)
                                {
                                    _8466 = smoothstep(SceneLights_1.gObjectLights.data[_6250].attenuation.w, SceneLights_1.gObjectLights.data[_6250].attenuation.w + _8526, _8514);
                                }
                                else
                                {
                                    _8466 = 1.0;
                                }
                                float _8534 = dot(_8511, cross(SceneLights_1.gObjectLights.data[_6250].direction.xyz, SceneLights_1.gObjectLights.data[_6250].up.xyz) * SceneLights_1.gObjectLights.data[_6250].up.w) / _8514;
                                float _8536 = dot(_8511, SceneLights_1.gObjectLights.data[_6250].up.xyz) / _8514;
                                float _8617 = SceneLights_1.gObjectLights.data[_6250].beam.y + (SceneLights_1.gObjectLights.data[_6250].beam.w * clamp(_8534 / SceneLights_1.gObjectLights.data[_6250].shape.z, 0.0, 1.0));
                                float _8634 = SceneLights_1.gObjectLights.data[_6250].spot.y / max(abs(_8536 - SceneLights_1.gObjectLights.data[_6250].spot.x), SceneLights_1.gObjectLights.data[_6250].spot.y);
                                float _8538 = _8466;
                                _8466 = max(0.0, SceneLights_1.gObjectLights.data[_6250].direction.w);
                                _8467 = _8504 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6250].shape.x, SceneLights_1.gObjectLights.data[_6250].beam.x, abs(_8534))) * (1.0 - smoothstep(_8617 - SceneLights_1.gObjectLights.data[_6250].spot.w, _8617 + SceneLights_1.gObjectLights.data[_6250].spot.w, _8536))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6250].shape.y, SceneLights_1.gObjectLights.data[_6250].beam.z, -_8536))) * mix(SceneLights_1.gObjectLights.data[_6250].shape.w, 1.0, _8634 * _8634)) * _8538);
                            }
                            else
                            {
                                _8466 = 0.0;
                                _8467 = _8504;
                            }
                        }
                        _8468 = _8486;
                    }
                    float _8572 = _8467 * _6251;
                    float _8574 = dot(_3071, _8468);
                    float _8579 = (_8574 + _8466) / (1.0 + _8466);
                    if (_8579 <= 0.0)
                    {
                        break;
                    }
                    _6247 += ((SceneLights_1.gObjectLights.data[_6250].color.xyz * _8579) * _8572);
                    if (_8574 <= 0.0)
                    {
                        break;
                    }
                    _6248 += ((SceneLights_1.gObjectLights.data[_6250].color.xyz * pow(max(dot(_3071, normalize(_8468 + _6295)), 0.0), _6299)) * _8572);
                    break;
                } while(false);
                _6250++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6251 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6251 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _6246 = max(_6638 - (_6593 * ((1.0 - _6249) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _6246 = _6638;
            }
            _6246 = (_6246 + (max(_6548 - _6593, vec3(0.0)) * min(_6247, vec3(1.0)))) + min(_6248 * _6251, vec3(1.0));
        }
        else
        {
            _6246 = _6548;
        }
        vec3 _8646 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8648 = _8646 * vec3(0.077399380505084991455078125);
        vec3 _8653 = pow((_8646 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8641;
        if (_8646.x <= 0.040449999272823333740234375)
        {
            _8641 = _8648.x;
        }
        else
        {
            _8641 = _8653.x;
        }
        float _8642;
        if (_8646.y <= 0.040449999272823333740234375)
        {
            _8642 = _8648.y;
        }
        else
        {
            _8642 = _8653.y;
        }
        float _8643;
        if (_8646.z <= 0.040449999272823333740234375)
        {
            _8643 = _8648.z;
        }
        else
        {
            _8643 = _8653.z;
        }
        _6245 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8641, _8642, _8643), _6246, vec3(_6394)), _8815.w);
        break;
    } while(false);
    rhi_FragColor = _6245;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _6245.w);
}

