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

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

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
    vec4 halo;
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
    _Array_std140_vector_float_4_6 gDials;
    vec4 gDialTint;
    _MatrixStorage_float4x4_ColMajorstd140 gDialClipToWorld;
    vec4 gDialViewport;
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
    bool _6565 = false;
    vec3 _2918 = dFdx(vView.xyz);
    vec3 _2921 = dFdy(vView.xyz);
    vec3 _2893 = normalize(cross(_2918, _2921));
    vec3 _2887;
    if (dot(_2893, vView.xyz) > 0.0)
    {
        _2887 = -_2893;
    }
    else
    {
        _2887 = _2893;
    }
    float _2900 = length(vNormal.xyz);
    if (_2900 > 9.9999999747524270787835121154785e-07)
    {
        _2887 = vNormal.xyz / vec3(_2900);
    }
    else
    {
        _2887 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2887, _2887) < (-0.89999997615814208984375))
    {
        _2887 = -_2887;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2923;
    do
    {
        int _2924;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2924 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2924 = -1;
        }
        bool _2925;
        if (_2924 >= 0)
        {
            _2925 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2925 = false;
        }
        if (_2925)
        {
            float _2959 = (SceneMaterial_1.gMatParams.z * float(_2924)) * 0.0039215688593685626983642578125;
            float _2926;
            if (_2959 > 0.9900000095367431640625)
            {
                _2926 = 1.0;
            }
            else
            {
                _2926 = _2959;
            }
            _2923 = _2926;
            break;
        }
        _2923 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2923);
    bool _2984 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2985 = STAGES > 0;
    vec4 _2971;
    if (_2985)
    {
        if (S0_TEX != 0)
        {
            vec2 _3169;
            if (S0_UV == 1)
            {
                _3169 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3169 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3169 = vUv3;
                    }
                    else
                    {
                        _3169 = vUv0;
                    }
                }
            }
            _2971 = texture(tex0, _3169);
        }
        else
        {
            _2971 = vec4(1.0);
        }
    }
    else
    {
        _2971 = vec4(1.0);
    }
    bool _2997 = STAGES > 1;
    vec4 _2972;
    vec2 _2973;
    if (_2997)
    {
        if (S1_TEX != 0)
        {
            vec2 _3189;
            if (S1_UV == 1)
            {
                _3189 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3189 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3189 = vUv3;
                    }
                    else
                    {
                        _3189 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3209;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3228 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3231 = cos(_3228) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3233 = sin(_3228) * SceneMaterial_1.gStageBump.data[0].x;
                        _3209 = vec4(_3231, _3233, -_3233, _3231);
                    }
                    else
                    {
                        _3209 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3245 = ((_2971.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3247 = _3245.x;
                    float _3250 = _3245.y;
                    _2973 = _3189 + vec2((_3209.x * _3247) + (_3209.z * _3250), (_3209.y * _3247) + (_3209.w * _3250));
                }
                else
                {
                    _2973 = _3189;
                }
            }
            else
            {
                _2973 = _3189;
            }
            _2972 = texture(tex1, _2973);
        }
        else
        {
            _2972 = vec4(1.0);
        }
    }
    else
    {
        _2972 = vec4(1.0);
    }
    bool _3022 = STAGES > 2;
    vec4 _2974;
    if (_3022)
    {
        if (S2_TEX != 0)
        {
            vec2 _3259;
            if (S2_UV == 1)
            {
                _3259 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3259 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3259 = vUv3;
                    }
                    else
                    {
                        _3259 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3279;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3298 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3301 = cos(_3298) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3303 = sin(_3298) * SceneMaterial_1.gStageBump.data[1].x;
                        _3279 = vec4(_3301, _3303, -_3303, _3301);
                    }
                    else
                    {
                        _3279 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3315 = ((_2972.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3317 = _3315.x;
                    float _3320 = _3315.y;
                    _2973 = _3259 + vec2((_3279.x * _3317) + (_3279.z * _3320), (_3279.y * _3317) + (_3279.w * _3320));
                }
                else
                {
                    _2973 = _3259;
                }
            }
            else
            {
                _2973 = _3259;
            }
            _2974 = texture(tex2, _2973);
        }
        else
        {
            _2974 = vec4(1.0);
        }
    }
    else
    {
        _2974 = vec4(1.0);
    }
    bool _3047 = STAGES > 3;
    vec4 _2975;
    if (_3047)
    {
        if (S3_TEX != 0)
        {
            vec2 _3329;
            if (S3_UV == 1)
            {
                _3329 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3329 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3329 = vUv3;
                    }
                    else
                    {
                        _3329 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3349;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3368 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3371 = cos(_3368) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3373 = sin(_3368) * SceneMaterial_1.gStageBump.data[2].x;
                        _3349 = vec4(_3371, _3373, -_3373, _3371);
                    }
                    else
                    {
                        _3349 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3385 = ((_2974.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3387 = _3385.x;
                    float _3390 = _3385.y;
                    _2973 = _3329 + vec2((_3349.x * _3387) + (_3349.z * _3390), (_3349.y * _3387) + (_3349.w * _3390));
                }
                else
                {
                    _2973 = _3329;
                }
            }
            else
            {
                _2973 = _3329;
            }
            _2975 = texture(tex3, _2973);
        }
        else
        {
            _2975 = vec4(1.0);
        }
    }
    else
    {
        _2975 = vec4(1.0);
    }
    if (_2985)
    {
        if (S0_TEX == 2)
        {
            if (_2971.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2997)
    {
        if (S1_TEX == 2)
        {
            if (_2972.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3022)
    {
        if (S2_TEX == 2)
        {
            if (_2974.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3047)
    {
        if (S3_TEX == 2)
        {
            if (_2975.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _2976;
    if (_2984)
    {
        _2976 = S0_COLOR_OP != 22;
    }
    else
    {
        _2976 = false;
    }
    vec4 _3399;
    if (_2976)
    {
        vec3 _3448 = clamp(_2971.xyz, vec3(0.0), vec3(1.0));
        vec3 _3416 = _3448 * 12.9200000762939453125;
        vec3 _3420 = (pow(_3448, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3410;
        if (_3448.x <= 0.003130800090730190277099609375)
        {
            _3410 = _3416.x;
        }
        else
        {
            _3410 = _3420.x;
        }
        float _3411;
        if (_3448.y <= 0.003130800090730190277099609375)
        {
            _3411 = _3416.y;
        }
        else
        {
            _3411 = _3420.y;
        }
        float _3412;
        if (_3448.z <= 0.003130800090730190277099609375)
        {
            _3412 = _3416.z;
        }
        else
        {
            _3412 = _3420.z;
        }
        _3399 = vec4(vec3(_3410, _3411, _3412), _2971.w);
    }
    else
    {
        _3399 = _2971;
    }
    bool _3449;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3449 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3449 = false;
    }
    vec4 _3450;
    if (_3449)
    {
        _3450 = vec4(0.0, 0.0, 0.0, _3399.w);
    }
    else
    {
        _3450 = _3399;
    }
    if (_2984)
    {
        _2976 = S1_COLOR_OP != 22;
    }
    else
    {
        _2976 = false;
    }
    vec4 _3477;
    if (_2976)
    {
        vec3 _3526 = clamp(_2972.xyz, vec3(0.0), vec3(1.0));
        vec3 _3494 = _3526 * 12.9200000762939453125;
        vec3 _3498 = (pow(_3526, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3488;
        if (_3526.x <= 0.003130800090730190277099609375)
        {
            _3488 = _3494.x;
        }
        else
        {
            _3488 = _3498.x;
        }
        float _3489;
        if (_3526.y <= 0.003130800090730190277099609375)
        {
            _3489 = _3494.y;
        }
        else
        {
            _3489 = _3498.y;
        }
        float _3490;
        if (_3526.z <= 0.003130800090730190277099609375)
        {
            _3490 = _3494.z;
        }
        else
        {
            _3490 = _3498.z;
        }
        _3477 = vec4(vec3(_3488, _3489, _3490), _2972.w);
    }
    else
    {
        _3477 = _2972;
    }
    bool _3527;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3527 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3527 = false;
    }
    vec4 _3528;
    if (_3527)
    {
        _3528 = vec4(0.0, 0.0, 0.0, _3477.w);
    }
    else
    {
        _3528 = _3477;
    }
    if (_2984)
    {
        _2976 = S2_COLOR_OP != 22;
    }
    else
    {
        _2976 = false;
    }
    vec4 _3555;
    if (_2976)
    {
        vec3 _3604 = clamp(_2974.xyz, vec3(0.0), vec3(1.0));
        vec3 _3572 = _3604 * 12.9200000762939453125;
        vec3 _3576 = (pow(_3604, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3566;
        if (_3604.x <= 0.003130800090730190277099609375)
        {
            _3566 = _3572.x;
        }
        else
        {
            _3566 = _3576.x;
        }
        float _3567;
        if (_3604.y <= 0.003130800090730190277099609375)
        {
            _3567 = _3572.y;
        }
        else
        {
            _3567 = _3576.y;
        }
        float _3568;
        if (_3604.z <= 0.003130800090730190277099609375)
        {
            _3568 = _3572.z;
        }
        else
        {
            _3568 = _3576.z;
        }
        _3555 = vec4(vec3(_3566, _3567, _3568), _2974.w);
    }
    else
    {
        _3555 = _2974;
    }
    bool _3605;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3605 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3605 = false;
    }
    vec4 _3606;
    if (_3605)
    {
        _3606 = vec4(0.0, 0.0, 0.0, _3555.w);
    }
    else
    {
        _3606 = _3555;
    }
    vec4 _3633;
    if (_2984)
    {
        vec3 _3682 = clamp(_2975.xyz, vec3(0.0), vec3(1.0));
        vec3 _3650 = _3682 * 12.9200000762939453125;
        vec3 _3654 = (pow(_3682, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3644;
        if (_3682.x <= 0.003130800090730190277099609375)
        {
            _3644 = _3650.x;
        }
        else
        {
            _3644 = _3654.x;
        }
        float _3645;
        if (_3682.y <= 0.003130800090730190277099609375)
        {
            _3645 = _3650.y;
        }
        else
        {
            _3645 = _3654.y;
        }
        float _3646;
        if (_3682.z <= 0.003130800090730190277099609375)
        {
            _3646 = _3650.z;
        }
        else
        {
            _3646 = _3654.z;
        }
        _3633 = vec4(vec3(_3644, _3645, _3646), _2975.w);
    }
    else
    {
        _3633 = _2975;
    }
    bool _3683;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3683 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3683 = false;
    }
    vec4 _3684;
    if (_3683)
    {
        _3684 = vec4(0.0, 0.0, 0.0, _3633.w);
    }
    else
    {
        _3684 = _3633;
    }
    if (lit)
    {
        _2971 = _203;
    }
    else
    {
        _2971 = vDiffuse;
    }
    vec4 _3711;
    if (STAGES > 0)
    {
        int _3751 = S0_COLOR_ARG1 & 15;
        vec4 _3748;
        if (_3751 == 0)
        {
            _3748 = _2971;
        }
        else
        {
            if (_3751 == 2)
            {
                _3748 = _3450;
            }
            else
            {
                if (_3751 == 3)
                {
                    _3748 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3748 = _2971;
                }
            }
        }
        int _3768 = S0_COLOR_ARG2 & 15;
        vec4 _3765;
        if (_3768 == 0)
        {
            _3765 = _2971;
        }
        else
        {
            if (_3768 == 2)
            {
                _3765 = _3450;
            }
            else
            {
                if (_3768 == 3)
                {
                    _3765 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3765 = _2971;
                }
            }
        }
        vec4 _3782;
        if (S0_COLOR_OP == 2)
        {
            _3782 = _3748;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3782 = _3765;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3782 = _3748 * _3765;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3782 = (_3748 * _3765) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3782 = _3748 + _3765;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3782 = mix(_3765, _3748, vec4(_3450.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3782 = mix(_3765, _3748, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3782 = mix(_3765, _3748, vec4(_2971.w));
                                    }
                                    else
                                    {
                                        _3782 = _2971;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3834 = S0_ALPHA_ARG1 & 15;
        vec4 _3831;
        if (_3834 == 0)
        {
            _3831 = _2971;
        }
        else
        {
            if (_3834 == 2)
            {
                _3831 = _3450;
            }
            else
            {
                if (_3834 == 3)
                {
                    _3831 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3831 = _2971;
                }
            }
        }
        int _3851 = S0_ALPHA_ARG2 & 15;
        vec4 _3848;
        if (_3851 == 0)
        {
            _3848 = _2971;
        }
        else
        {
            if (_3851 == 2)
            {
                _3848 = _3450;
            }
            else
            {
                if (_3851 == 3)
                {
                    _3848 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3848 = _2971;
                }
            }
        }
        vec4 _3865;
        if (S0_ALPHA_OP == 2)
        {
            _3865 = _3831;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3865 = _3848;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3865 = _3831 * _3848;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3865 = (_3831 * _3848) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3865 = _3831 + _3848;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3865 = mix(_3848, _3831, vec4(_3450.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3865 = mix(_3848, _3831, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3865 = mix(_3848, _3831, vec4(_2971.w));
                                    }
                                    else
                                    {
                                        _3865 = _2971;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3711 = vec4(_3782.xyz, _3865.w);
    }
    else
    {
        _3711 = _2971;
    }
    if (STAGES > 1)
    {
        int _3928 = S1_COLOR_ARG1 & 15;
        vec4 _3925;
        if (_3928 == 0)
        {
            _3925 = _2971;
        }
        else
        {
            if (_3928 == 2)
            {
                _3925 = _3528;
            }
            else
            {
                if (_3928 == 3)
                {
                    _3925 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3925 = _3711;
                }
            }
        }
        int _3945 = S1_COLOR_ARG2 & 15;
        vec4 _3942;
        if (_3945 == 0)
        {
            _3942 = _2971;
        }
        else
        {
            if (_3945 == 2)
            {
                _3942 = _3528;
            }
            else
            {
                if (_3945 == 3)
                {
                    _3942 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3942 = _3711;
                }
            }
        }
        vec4 _3959;
        if (S1_COLOR_OP == 2)
        {
            _3959 = _3925;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3959 = _3942;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3959 = _3925 * _3942;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3959 = (_3925 * _3942) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3959 = _3925 + _3942;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3959 = mix(_3942, _3925, vec4(_3528.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3959 = mix(_3942, _3925, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3959 = mix(_3942, _3925, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _3959 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4011 = S1_ALPHA_ARG1 & 15;
        vec4 _4008;
        if (_4011 == 0)
        {
            _4008 = _2971;
        }
        else
        {
            if (_4011 == 2)
            {
                _4008 = _3528;
            }
            else
            {
                if (_4011 == 3)
                {
                    _4008 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4008 = _3711;
                }
            }
        }
        int _4028 = S1_ALPHA_ARG2 & 15;
        vec4 _4025;
        if (_4028 == 0)
        {
            _4025 = _2971;
        }
        else
        {
            if (_4028 == 2)
            {
                _4025 = _3528;
            }
            else
            {
                if (_4028 == 3)
                {
                    _4025 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4025 = _3711;
                }
            }
        }
        vec4 _4042;
        if (S1_ALPHA_OP == 2)
        {
            _4042 = _4008;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4042 = _4025;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4042 = _4008 * _4025;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4042 = (_4008 * _4025) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4042 = _4008 + _4025;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4042 = mix(_4025, _4008, vec4(_3528.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4042 = mix(_4025, _4008, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4042 = mix(_4025, _4008, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _4042 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3711 = vec4(_3959.xyz, _4042.w);
    }
    if (STAGES > 2)
    {
        int _4105 = S2_COLOR_ARG1 & 15;
        vec4 _4102;
        if (_4105 == 0)
        {
            _4102 = _2971;
        }
        else
        {
            if (_4105 == 2)
            {
                _4102 = _3606;
            }
            else
            {
                if (_4105 == 3)
                {
                    _4102 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4102 = _3711;
                }
            }
        }
        int _4122 = S2_COLOR_ARG2 & 15;
        vec4 _4119;
        if (_4122 == 0)
        {
            _4119 = _2971;
        }
        else
        {
            if (_4122 == 2)
            {
                _4119 = _3606;
            }
            else
            {
                if (_4122 == 3)
                {
                    _4119 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4119 = _3711;
                }
            }
        }
        vec4 _4136;
        if (S2_COLOR_OP == 2)
        {
            _4136 = _4102;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4136 = _4119;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4136 = _4102 * _4119;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4136 = (_4102 * _4119) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4136 = _4102 + _4119;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4136 = mix(_4119, _4102, vec4(_3606.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4136 = mix(_4119, _4102, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4136 = mix(_4119, _4102, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _4136 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4188 = S2_ALPHA_ARG1 & 15;
        vec4 _4185;
        if (_4188 == 0)
        {
            _4185 = _2971;
        }
        else
        {
            if (_4188 == 2)
            {
                _4185 = _3606;
            }
            else
            {
                if (_4188 == 3)
                {
                    _4185 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4185 = _3711;
                }
            }
        }
        int _4205 = S2_ALPHA_ARG2 & 15;
        vec4 _4202;
        if (_4205 == 0)
        {
            _4202 = _2971;
        }
        else
        {
            if (_4205 == 2)
            {
                _4202 = _3606;
            }
            else
            {
                if (_4205 == 3)
                {
                    _4202 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4202 = _3711;
                }
            }
        }
        vec4 _4219;
        if (S2_ALPHA_OP == 2)
        {
            _4219 = _4185;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4219 = _4202;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4219 = _4185 * _4202;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4219 = (_4185 * _4202) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4219 = _4185 + _4202;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4219 = mix(_4202, _4185, vec4(_3606.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4219 = mix(_4202, _4185, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4219 = mix(_4202, _4185, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _4219 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3711 = vec4(_4136.xyz, _4219.w);
    }
    if (STAGES > 3)
    {
        int _4282 = S3_COLOR_ARG1 & 15;
        vec4 _4279;
        if (_4282 == 0)
        {
            _4279 = _2971;
        }
        else
        {
            if (_4282 == 2)
            {
                _4279 = _3684;
            }
            else
            {
                if (_4282 == 3)
                {
                    _4279 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4279 = _3711;
                }
            }
        }
        int _4299 = S3_COLOR_ARG2 & 15;
        vec4 _4296;
        if (_4299 == 0)
        {
            _4296 = _2971;
        }
        else
        {
            if (_4299 == 2)
            {
                _4296 = _3684;
            }
            else
            {
                if (_4299 == 3)
                {
                    _4296 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4296 = _3711;
                }
            }
        }
        vec4 _4313;
        if (S3_COLOR_OP == 2)
        {
            _4313 = _4279;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4313 = _4296;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4313 = _4279 * _4296;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4313 = (_4279 * _4296) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4313 = _4279 + _4296;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4313 = mix(_4296, _4279, vec4(_3684.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4313 = mix(_4296, _4279, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4313 = mix(_4296, _4279, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _4313 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4365 = S3_ALPHA_ARG1 & 15;
        vec4 _4362;
        if (_4365 == 0)
        {
            _4362 = _2971;
        }
        else
        {
            if (_4365 == 2)
            {
                _4362 = _3684;
            }
            else
            {
                if (_4365 == 3)
                {
                    _4362 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4362 = _3711;
                }
            }
        }
        int _4382 = S3_ALPHA_ARG2 & 15;
        vec4 _4379;
        if (_4382 == 0)
        {
            _4379 = _2971;
        }
        else
        {
            if (_4382 == 2)
            {
                _4379 = _3684;
            }
            else
            {
                if (_4382 == 3)
                {
                    _4379 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4379 = _3711;
                }
            }
        }
        vec4 _4396;
        if (S3_ALPHA_OP == 2)
        {
            _4396 = _4362;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4396 = _4379;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4396 = _4362 * _4379;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4396 = (_4362 * _4379) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4396 = _4362 + _4379;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4396 = mix(_4379, _4362, vec4(_3684.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4396 = mix(_4379, _4362, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4396 = mix(_4379, _4362, vec4(_3711.w));
                                    }
                                    else
                                    {
                                        _4396 = _3711;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3711 = vec4(_4313.xyz, _4396.w);
    }
    vec4 _8495 = _3711;
    vec4 _8496 = _3711;
    vec4 _8497 = _3711;
    if (lit)
    {
        vec4 _3151 = vec4(0.0, 0.0, 0.0, _2923);
        vec4 _4445;
        if (STAGES > 0)
        {
            int _4485 = S0_COLOR_ARG1 & 15;
            vec4 _4482;
            if (_4485 == 0)
            {
                _4482 = _3151;
            }
            else
            {
                if (_4485 == 2)
                {
                    _4482 = _3450;
                }
                else
                {
                    if (_4485 == 3)
                    {
                        _4482 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4482 = _3151;
                    }
                }
            }
            int _4502 = S0_COLOR_ARG2 & 15;
            vec4 _4499;
            if (_4502 == 0)
            {
                _4499 = _3151;
            }
            else
            {
                if (_4502 == 2)
                {
                    _4499 = _3450;
                }
                else
                {
                    if (_4502 == 3)
                    {
                        _4499 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4499 = _3151;
                    }
                }
            }
            vec4 _4516;
            if (S0_COLOR_OP == 2)
            {
                _4516 = _4482;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4516 = _4499;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4516 = _4482 * _4499;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4516 = (_4482 * _4499) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4516 = _4482 + _4499;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4516 = mix(_4499, _4482, vec4(_3450.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4516 = mix(_4499, _4482, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4516 = mix(_4499, _4482, vec4(_2923));
                                        }
                                        else
                                        {
                                            _4516 = _3151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4568 = S0_ALPHA_ARG1 & 15;
            vec4 _4565;
            if (_4568 == 0)
            {
                _4565 = _3151;
            }
            else
            {
                if (_4568 == 2)
                {
                    _4565 = _3450;
                }
                else
                {
                    if (_4568 == 3)
                    {
                        _4565 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4565 = _3151;
                    }
                }
            }
            int _4585 = S0_ALPHA_ARG2 & 15;
            vec4 _4582;
            if (_4585 == 0)
            {
                _4582 = _3151;
            }
            else
            {
                if (_4585 == 2)
                {
                    _4582 = _3450;
                }
                else
                {
                    if (_4585 == 3)
                    {
                        _4582 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4582 = _3151;
                    }
                }
            }
            vec4 _4599;
            if (S0_ALPHA_OP == 2)
            {
                _4599 = _4565;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4599 = _4582;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4599 = _4565 * _4582;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4599 = (_4565 * _4582) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4599 = _4565 + _4582;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4599 = mix(_4582, _4565, vec4(_3450.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4599 = mix(_4582, _4565, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4599 = mix(_4582, _4565, vec4(_2923));
                                        }
                                        else
                                        {
                                            _4599 = _3151;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4445 = vec4(_4516.xyz, _4599.w);
        }
        else
        {
            _4445 = _3151;
        }
        if (STAGES > 1)
        {
            int _4662 = S1_COLOR_ARG1 & 15;
            vec4 _4659;
            if (_4662 == 0)
            {
                _4659 = _3151;
            }
            else
            {
                if (_4662 == 2)
                {
                    _4659 = _3528;
                }
                else
                {
                    if (_4662 == 3)
                    {
                        _4659 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4659 = _4445;
                    }
                }
            }
            int _4679 = S1_COLOR_ARG2 & 15;
            vec4 _4676;
            if (_4679 == 0)
            {
                _4676 = _3151;
            }
            else
            {
                if (_4679 == 2)
                {
                    _4676 = _3528;
                }
                else
                {
                    if (_4679 == 3)
                    {
                        _4676 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4676 = _4445;
                    }
                }
            }
            vec4 _4693;
            if (S1_COLOR_OP == 2)
            {
                _4693 = _4659;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4693 = _4676;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4693 = _4659 * _4676;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4693 = (_4659 * _4676) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4693 = _4659 + _4676;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4693 = mix(_4676, _4659, vec4(_3528.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4693 = mix(_4676, _4659, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4693 = mix(_4676, _4659, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _4693 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4745 = S1_ALPHA_ARG1 & 15;
            vec4 _4742;
            if (_4745 == 0)
            {
                _4742 = _3151;
            }
            else
            {
                if (_4745 == 2)
                {
                    _4742 = _3528;
                }
                else
                {
                    if (_4745 == 3)
                    {
                        _4742 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4742 = _4445;
                    }
                }
            }
            int _4762 = S1_ALPHA_ARG2 & 15;
            vec4 _4759;
            if (_4762 == 0)
            {
                _4759 = _3151;
            }
            else
            {
                if (_4762 == 2)
                {
                    _4759 = _3528;
                }
                else
                {
                    if (_4762 == 3)
                    {
                        _4759 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4759 = _4445;
                    }
                }
            }
            vec4 _4776;
            if (S1_ALPHA_OP == 2)
            {
                _4776 = _4742;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4776 = _4759;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4776 = _4742 * _4759;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4776 = (_4742 * _4759) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4776 = _4742 + _4759;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4776 = mix(_4759, _4742, vec4(_3528.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4776 = mix(_4759, _4742, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4776 = mix(_4759, _4742, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _4776 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4445 = vec4(_4693.xyz, _4776.w);
        }
        if (STAGES > 2)
        {
            int _4839 = S2_COLOR_ARG1 & 15;
            vec4 _4836;
            if (_4839 == 0)
            {
                _4836 = _3151;
            }
            else
            {
                if (_4839 == 2)
                {
                    _4836 = _3606;
                }
                else
                {
                    if (_4839 == 3)
                    {
                        _4836 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4836 = _4445;
                    }
                }
            }
            int _4856 = S2_COLOR_ARG2 & 15;
            vec4 _4853;
            if (_4856 == 0)
            {
                _4853 = _3151;
            }
            else
            {
                if (_4856 == 2)
                {
                    _4853 = _3606;
                }
                else
                {
                    if (_4856 == 3)
                    {
                        _4853 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4853 = _4445;
                    }
                }
            }
            vec4 _4870;
            if (S2_COLOR_OP == 2)
            {
                _4870 = _4836;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4870 = _4853;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4870 = _4836 * _4853;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4870 = (_4836 * _4853) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4870 = _4836 + _4853;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4870 = mix(_4853, _4836, vec4(_3606.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4870 = mix(_4853, _4836, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4870 = mix(_4853, _4836, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _4870 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4922 = S2_ALPHA_ARG1 & 15;
            vec4 _4919;
            if (_4922 == 0)
            {
                _4919 = _3151;
            }
            else
            {
                if (_4922 == 2)
                {
                    _4919 = _3606;
                }
                else
                {
                    if (_4922 == 3)
                    {
                        _4919 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4919 = _4445;
                    }
                }
            }
            int _4939 = S2_ALPHA_ARG2 & 15;
            vec4 _4936;
            if (_4939 == 0)
            {
                _4936 = _3151;
            }
            else
            {
                if (_4939 == 2)
                {
                    _4936 = _3606;
                }
                else
                {
                    if (_4939 == 3)
                    {
                        _4936 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4936 = _4445;
                    }
                }
            }
            vec4 _4953;
            if (S2_ALPHA_OP == 2)
            {
                _4953 = _4919;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4953 = _4936;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4953 = _4919 * _4936;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4953 = (_4919 * _4936) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4953 = _4919 + _4936;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4953 = mix(_4936, _4919, vec4(_3606.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4953 = mix(_4936, _4919, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4953 = mix(_4936, _4919, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _4953 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4445 = vec4(_4870.xyz, _4953.w);
        }
        if (STAGES > 3)
        {
            int _5016 = S3_COLOR_ARG1 & 15;
            vec4 _5013;
            if (_5016 == 0)
            {
                _5013 = _3151;
            }
            else
            {
                if (_5016 == 2)
                {
                    _5013 = _3684;
                }
                else
                {
                    if (_5016 == 3)
                    {
                        _5013 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5013 = _4445;
                    }
                }
            }
            int _5033 = S3_COLOR_ARG2 & 15;
            vec4 _5030;
            if (_5033 == 0)
            {
                _5030 = _3151;
            }
            else
            {
                if (_5033 == 2)
                {
                    _5030 = _3684;
                }
                else
                {
                    if (_5033 == 3)
                    {
                        _5030 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5030 = _4445;
                    }
                }
            }
            vec4 _5047;
            if (S3_COLOR_OP == 2)
            {
                _5047 = _5013;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5047 = _5030;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5047 = _5013 * _5030;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5047 = (_5013 * _5030) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5047 = _5013 + _5030;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5047 = mix(_5030, _5013, vec4(_3684.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5047 = mix(_5030, _5013, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5047 = mix(_5030, _5013, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _5047 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5099 = S3_ALPHA_ARG1 & 15;
            vec4 _5096;
            if (_5099 == 0)
            {
                _5096 = _3151;
            }
            else
            {
                if (_5099 == 2)
                {
                    _5096 = _3684;
                }
                else
                {
                    if (_5099 == 3)
                    {
                        _5096 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5096 = _4445;
                    }
                }
            }
            int _5116 = S3_ALPHA_ARG2 & 15;
            vec4 _5113;
            if (_5116 == 0)
            {
                _5113 = _3151;
            }
            else
            {
                if (_5116 == 2)
                {
                    _5113 = _3684;
                }
                else
                {
                    if (_5116 == 3)
                    {
                        _5113 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5113 = _4445;
                    }
                }
            }
            vec4 _5130;
            if (S3_ALPHA_OP == 2)
            {
                _5130 = _5096;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5130 = _5113;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5130 = _5096 * _5113;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5130 = (_5096 * _5113) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5130 = _5096 + _5113;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5130 = mix(_5113, _5096, vec4(_3684.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5130 = mix(_5113, _5096, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5130 = mix(_5113, _5096, vec4(_4445.w));
                                        }
                                        else
                                        {
                                            _5130 = _4445;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4445 = vec4(_5047.xyz, _5130.w);
        }
        _8496 = _4445;
        vec4 _5180;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5180 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2923);
                break;
            }
            _5180 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2923);
            break;
        } while(false);
        vec4 _5224;
        if (STAGES > 0)
        {
            int _5264 = S0_COLOR_ARG1 & 15;
            vec4 _5261;
            if (_5264 == 0)
            {
                _5261 = _5180;
            }
            else
            {
                if (_5264 == 2)
                {
                    _5261 = _3450;
                }
                else
                {
                    if (_5264 == 3)
                    {
                        _5261 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5261 = _5180;
                    }
                }
            }
            int _5281 = S0_COLOR_ARG2 & 15;
            vec4 _5278;
            if (_5281 == 0)
            {
                _5278 = _5180;
            }
            else
            {
                if (_5281 == 2)
                {
                    _5278 = _3450;
                }
                else
                {
                    if (_5281 == 3)
                    {
                        _5278 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5278 = _5180;
                    }
                }
            }
            vec4 _5295;
            if (S0_COLOR_OP == 2)
            {
                _5295 = _5261;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5295 = _5278;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5295 = _5261 * _5278;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5295 = (_5261 * _5278) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5295 = _5261 + _5278;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5295 = mix(_5278, _5261, vec4(_3450.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5295 = mix(_5278, _5261, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5295 = mix(_5278, _5261, vec4(_5180.w));
                                        }
                                        else
                                        {
                                            _5295 = _5180;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5347 = S0_ALPHA_ARG1 & 15;
            vec4 _5344;
            if (_5347 == 0)
            {
                _5344 = _5180;
            }
            else
            {
                if (_5347 == 2)
                {
                    _5344 = _3450;
                }
                else
                {
                    if (_5347 == 3)
                    {
                        _5344 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5344 = _5180;
                    }
                }
            }
            int _5364 = S0_ALPHA_ARG2 & 15;
            vec4 _5361;
            if (_5364 == 0)
            {
                _5361 = _5180;
            }
            else
            {
                if (_5364 == 2)
                {
                    _5361 = _3450;
                }
                else
                {
                    if (_5364 == 3)
                    {
                        _5361 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5361 = _5180;
                    }
                }
            }
            vec4 _5378;
            if (S0_ALPHA_OP == 2)
            {
                _5378 = _5344;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5378 = _5361;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5378 = _5344 * _5361;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5378 = (_5344 * _5361) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5378 = _5344 + _5361;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5378 = mix(_5361, _5344, vec4(_3450.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5378 = mix(_5361, _5344, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5378 = mix(_5361, _5344, vec4(_5180.w));
                                        }
                                        else
                                        {
                                            _5378 = _5180;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5224 = vec4(_5295.xyz, _5378.w);
        }
        else
        {
            _5224 = _5180;
        }
        if (STAGES > 1)
        {
            int _5441 = S1_COLOR_ARG1 & 15;
            vec4 _5438;
            if (_5441 == 0)
            {
                _5438 = _5180;
            }
            else
            {
                if (_5441 == 2)
                {
                    _5438 = _3528;
                }
                else
                {
                    if (_5441 == 3)
                    {
                        _5438 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5438 = _5224;
                    }
                }
            }
            int _5458 = S1_COLOR_ARG2 & 15;
            vec4 _5455;
            if (_5458 == 0)
            {
                _5455 = _5180;
            }
            else
            {
                if (_5458 == 2)
                {
                    _5455 = _3528;
                }
                else
                {
                    if (_5458 == 3)
                    {
                        _5455 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5455 = _5224;
                    }
                }
            }
            vec4 _5472;
            if (S1_COLOR_OP == 2)
            {
                _5472 = _5438;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5472 = _5455;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5472 = _5438 * _5455;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5472 = (_5438 * _5455) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5472 = _5438 + _5455;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5472 = mix(_5455, _5438, vec4(_3528.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5472 = mix(_5455, _5438, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5472 = mix(_5455, _5438, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5472 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5524 = S1_ALPHA_ARG1 & 15;
            vec4 _5521;
            if (_5524 == 0)
            {
                _5521 = _5180;
            }
            else
            {
                if (_5524 == 2)
                {
                    _5521 = _3528;
                }
                else
                {
                    if (_5524 == 3)
                    {
                        _5521 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5521 = _5224;
                    }
                }
            }
            int _5541 = S1_ALPHA_ARG2 & 15;
            vec4 _5538;
            if (_5541 == 0)
            {
                _5538 = _5180;
            }
            else
            {
                if (_5541 == 2)
                {
                    _5538 = _3528;
                }
                else
                {
                    if (_5541 == 3)
                    {
                        _5538 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5538 = _5224;
                    }
                }
            }
            vec4 _5555;
            if (S1_ALPHA_OP == 2)
            {
                _5555 = _5521;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5555 = _5538;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5555 = _5521 * _5538;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5555 = (_5521 * _5538) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5555 = _5521 + _5538;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5555 = mix(_5538, _5521, vec4(_3528.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5555 = mix(_5538, _5521, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5555 = mix(_5538, _5521, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5555 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5224 = vec4(_5472.xyz, _5555.w);
        }
        if (STAGES > 2)
        {
            int _5618 = S2_COLOR_ARG1 & 15;
            vec4 _5615;
            if (_5618 == 0)
            {
                _5615 = _5180;
            }
            else
            {
                if (_5618 == 2)
                {
                    _5615 = _3606;
                }
                else
                {
                    if (_5618 == 3)
                    {
                        _5615 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5615 = _5224;
                    }
                }
            }
            int _5635 = S2_COLOR_ARG2 & 15;
            vec4 _5632;
            if (_5635 == 0)
            {
                _5632 = _5180;
            }
            else
            {
                if (_5635 == 2)
                {
                    _5632 = _3606;
                }
                else
                {
                    if (_5635 == 3)
                    {
                        _5632 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5632 = _5224;
                    }
                }
            }
            vec4 _5649;
            if (S2_COLOR_OP == 2)
            {
                _5649 = _5615;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5649 = _5632;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5649 = _5615 * _5632;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5649 = (_5615 * _5632) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5649 = _5615 + _5632;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5649 = mix(_5632, _5615, vec4(_3606.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5649 = mix(_5632, _5615, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5649 = mix(_5632, _5615, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5649 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5701 = S2_ALPHA_ARG1 & 15;
            vec4 _5698;
            if (_5701 == 0)
            {
                _5698 = _5180;
            }
            else
            {
                if (_5701 == 2)
                {
                    _5698 = _3606;
                }
                else
                {
                    if (_5701 == 3)
                    {
                        _5698 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5698 = _5224;
                    }
                }
            }
            int _5718 = S2_ALPHA_ARG2 & 15;
            vec4 _5715;
            if (_5718 == 0)
            {
                _5715 = _5180;
            }
            else
            {
                if (_5718 == 2)
                {
                    _5715 = _3606;
                }
                else
                {
                    if (_5718 == 3)
                    {
                        _5715 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5715 = _5224;
                    }
                }
            }
            vec4 _5732;
            if (S2_ALPHA_OP == 2)
            {
                _5732 = _5698;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5732 = _5715;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5732 = _5698 * _5715;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5732 = (_5698 * _5715) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5732 = _5698 + _5715;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5732 = mix(_5715, _5698, vec4(_3606.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5732 = mix(_5715, _5698, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5732 = mix(_5715, _5698, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5732 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5224 = vec4(_5649.xyz, _5732.w);
        }
        if (STAGES > 3)
        {
            int _5795 = S3_COLOR_ARG1 & 15;
            vec4 _5792;
            if (_5795 == 0)
            {
                _5792 = _5180;
            }
            else
            {
                if (_5795 == 2)
                {
                    _5792 = _3684;
                }
                else
                {
                    if (_5795 == 3)
                    {
                        _5792 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5792 = _5224;
                    }
                }
            }
            int _5812 = S3_COLOR_ARG2 & 15;
            vec4 _5809;
            if (_5812 == 0)
            {
                _5809 = _5180;
            }
            else
            {
                if (_5812 == 2)
                {
                    _5809 = _3684;
                }
                else
                {
                    if (_5812 == 3)
                    {
                        _5809 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5809 = _5224;
                    }
                }
            }
            vec4 _5826;
            if (S3_COLOR_OP == 2)
            {
                _5826 = _5792;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5826 = _5809;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5826 = _5792 * _5809;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5826 = (_5792 * _5809) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5826 = _5792 + _5809;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5826 = mix(_5809, _5792, vec4(_3684.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5826 = mix(_5809, _5792, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5826 = mix(_5809, _5792, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5826 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5878 = S3_ALPHA_ARG1 & 15;
            vec4 _5875;
            if (_5878 == 0)
            {
                _5875 = _5180;
            }
            else
            {
                if (_5878 == 2)
                {
                    _5875 = _3684;
                }
                else
                {
                    if (_5878 == 3)
                    {
                        _5875 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5875 = _5224;
                    }
                }
            }
            int _5895 = S3_ALPHA_ARG2 & 15;
            vec4 _5892;
            if (_5895 == 0)
            {
                _5892 = _5180;
            }
            else
            {
                if (_5895 == 2)
                {
                    _5892 = _3684;
                }
                else
                {
                    if (_5895 == 3)
                    {
                        _5892 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5892 = _5224;
                    }
                }
            }
            vec4 _5909;
            if (S3_ALPHA_OP == 2)
            {
                _5909 = _5875;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5909 = _5892;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5909 = _5875 * _5892;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5909 = (_5875 * _5892) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5909 = _5875 + _5892;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5909 = mix(_5892, _5875, vec4(_3684.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5909 = mix(_5892, _5875, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5909 = mix(_5892, _5875, vec4(_5224.w));
                                        }
                                        else
                                        {
                                            _5909 = _5224;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5224 = vec4(_5826.xyz, _5909.w);
        }
        _8497 = _5224;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8495.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8502 = _8495;
    vec4 _8503 = _8496;
    vec4 _8504 = _8497;
    vec4 _5959;
    do
    {
        float _6108;
        if (vView.w != 0.0)
        {
            _6108 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6108 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6133 = clamp(_8502.xyz, vec3(0.0), vec3(1.0));
            vec3 _5981 = _6133 * clamp(_8502.w, 0.0, 1.0);
            vec3 _6139 = abs(_5981);
            vec3 _6141 = _6139 * vec3(0.077399380505084991455078125);
            vec3 _6146 = pow((_6139 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6134;
            if (_6139.x <= 0.040449999272823333740234375)
            {
                _6134 = _6141.x;
            }
            else
            {
                _6134 = _6146.x;
            }
            float _6135;
            if (_6139.y <= 0.040449999272823333740234375)
            {
                _6135 = _6141.y;
            }
            else
            {
                _6135 = _6146.y;
            }
            float _6136;
            if (_6139.z <= 0.040449999272823333740234375)
            {
                _6136 = _6141.z;
            }
            else
            {
                _6136 = _6146.z;
            }
            vec3 _6181 = abs(_6133);
            vec3 _6183 = _6181 * vec3(0.077399380505084991455078125);
            vec3 _6188 = pow((_6181 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6176;
            if (_6181.x <= 0.040449999272823333740234375)
            {
                _6176 = _6183.x;
            }
            else
            {
                _6176 = _6188.x;
            }
            float _6177;
            if (_6181.y <= 0.040449999272823333740234375)
            {
                _6177 = _6183.y;
            }
            else
            {
                _6177 = _6188.y;
            }
            float _6178;
            if (_6181.z <= 0.040449999272823333740234375)
            {
                _6178 = _6183.z;
            }
            else
            {
                _6178 = _6188.z;
            }
            _5959 = vec4(min((vec3(ivec3(sign(_5981))) * vec3(_6134, _6135, _6136)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6133))) * vec3(_6176, _6177, _6178)) * _6108, 1.0);
            break;
        }
        vec3 _6220 = clamp(_8502.xyz, vec3(0.0), vec3(1.0));
        vec3 _6226 = abs(_6220);
        vec3 _6228 = _6226 * vec3(0.077399380505084991455078125);
        vec3 _6233 = pow((_6226 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6221;
        if (_6226.x <= 0.040449999272823333740234375)
        {
            _6221 = _6228.x;
        }
        else
        {
            _6221 = _6233.x;
        }
        float _6222;
        if (_6226.y <= 0.040449999272823333740234375)
        {
            _6222 = _6228.y;
        }
        else
        {
            _6222 = _6233.y;
        }
        float _6223;
        if (_6226.z <= 0.040449999272823333740234375)
        {
            _6223 = _6228.z;
        }
        else
        {
            _6223 = _6233.z;
        }
        vec3 _6262 = vec3(ivec3(sign(_6220))) * vec3(_6221, _6222, _6223);
        vec3 _5960;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6265 = clamp(_8503.xyz, vec3(0.0), vec3(1.0));
            vec3 _6271 = abs(_6265);
            vec3 _6273 = _6271 * vec3(0.077399380505084991455078125);
            vec3 _6278 = pow((_6271 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6266;
            if (_6271.x <= 0.040449999272823333740234375)
            {
                _6266 = _6273.x;
            }
            else
            {
                _6266 = _6278.x;
            }
            float _6267;
            if (_6271.y <= 0.040449999272823333740234375)
            {
                _6267 = _6273.y;
            }
            else
            {
                _6267 = _6278.y;
            }
            float _6268;
            if (_6271.z <= 0.040449999272823333740234375)
            {
                _6268 = _6273.z;
            }
            else
            {
                _6268 = _6278.z;
            }
            vec3 _6307 = vec3(ivec3(sign(_6265))) * vec3(_6266, _6267, _6268);
            vec3 _6009 = normalize(-vView.xyz);
            float _6013 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5961 = vec3(0.0);
            vec3 _5962 = vec3(0.0);
            float _5963 = 1.0;
            int _5964 = 0;
            vec3 _6310 = clamp(_8504.xyz, vec3(0.0), vec3(1.0));
            vec3 _6316 = abs(_6310);
            vec3 _6318 = _6316 * vec3(0.077399380505084991455078125);
            vec3 _6323 = pow((_6316 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6311;
            if (_6316.x <= 0.040449999272823333740234375)
            {
                _6311 = _6318.x;
            }
            else
            {
                _6311 = _6323.x;
            }
            float _6312;
            if (_6316.y <= 0.040449999272823333740234375)
            {
                _6312 = _6318.y;
            }
            else
            {
                _6312 = _6323.y;
            }
            float _6313;
            if (_6316.z <= 0.040449999272823333740234375)
            {
                _6313 = _6318.z;
            }
            else
            {
                _6313 = _6323.z;
            }
            vec3 _6352 = vec3(ivec3(sign(_6310))) * vec3(_6311, _6312, _6313);
            float _5965;
            float _6368;
            bool _6372;
            float _6373;
            float _6523;
            bool _6524;
            float _6553;
            bool _6566;
            bool _6568;
            float _6569;
            float _6661;
            bool _6680;
            int _6681;
            float _6682;
            float _6767;
            bool _6768;
            float _6812;
            bool _6813;
            float _6842;
            bool _6883;
            int _6884;
            float _6885;
            float _6970;
            bool _6971;
            float _7015;
            bool _7016;
            float _7045;
            float _7087;
            float _7104;
            bool _7105;
            float _7205;
            float _7227;
            float _7249;
            float _7271;
            float _7293;
            vec4 _7314;
            vec4 _7315;
            vec4 _7316;
            vec4 _7317;
            float _7516;
            float _7590;
            float _7612;
            float _7634;
            float _7651;
            bool _7652;
            float _7752;
            float _7774;
            float _7796;
            float _7818;
            float _7840;
            vec4 _7861;
            vec4 _7862;
            vec4 _7863;
            vec4 _7864;
            float _8063;
            float _8137;
            float _8159;
            float _8181;
            float _8182;
            vec3 _8183;
            vec2 _8413;
            float _8414;
            int _8415;
            float _8416;
            float _8417;
            vec2 _8440;
            float _8441;
            int _8442;
            float _8443;
            float _8444;
            vec4 _8512;
            float _8513;
            float _8514;
            vec4 _8533;
            float _8534;
            float _8535;
            for (;;)
            {
                if (!(_5964 < 10))
                {
                    break;
                }
                if (_5964 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5964].shadow.x > 0.5)
                {
                    do
                    {
                        int _6381 = int(SceneLights_1.gObjectLights.data[_5964].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5964].shadow.y <= 0.0)
                        {
                            _6368 = 1.0;
                            break;
                        }
                        float _6371 = 0.0;
                        if (_6381 == 16)
                        {
                            _6565 = false;
                            do
                            {
                                int _6577 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6371 = 0.0;
                                int _6567 = 0;
                                for (;;)
                                {
                                    bool _6585_ladder_break = false;
                                    do
                                    {
                                        if (!(_6567 < 4))
                                        {
                                            _6585_ladder_break = true;
                                            break;
                                        }
                                        if (_6567 >= _6577)
                                        {
                                            _6585_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6661 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6567].xyz);
                                        }
                                        else
                                        {
                                            _6661 = vView.z;
                                        }
                                        if (_6661 > DeferredShadows_1.gCascadeSplit[_6567])
                                        {
                                            _6568 = true;
                                        }
                                        else
                                        {
                                            int _6689 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6768 = true;
                                                }
                                                else
                                                {
                                                    _6768 = DeferredShadows_1.gCascadeTexel[_6567] <= 0.0;
                                                }
                                                if (_6768)
                                                {
                                                    _6767 = 1.0;
                                                    break;
                                                }
                                                _6767 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6567]);
                                                break;
                                            } while(false);
                                            if (_6689 >= 3)
                                            {
                                                _6680 = _6689 <= 5;
                                            }
                                            else
                                            {
                                                _6680 = false;
                                            }
                                            if (_6680)
                                            {
                                                _6681 = clamp(int(floor((((float(3 + (2 * (_6689 - 3))) * _6767) - 1.0) * 0.5) + 0.5)), 1, _6689 + (-2)) + 2;
                                                _6682 = 1.0;
                                            }
                                            else
                                            {
                                                _6681 = _6689;
                                                _6682 = _6767;
                                            }
                                            do
                                            {
                                                if (_6681 == 1)
                                                {
                                                    _6812 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6681 == 2)
                                                {
                                                    _6813 = true;
                                                }
                                                else
                                                {
                                                    _6813 = _6681 == 6;
                                                }
                                                if (_6813)
                                                {
                                                    _6812 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6681 >= 3)
                                                {
                                                    _6813 = _6681 <= 5;
                                                }
                                                else
                                                {
                                                    _6813 = false;
                                                }
                                                if (_6813)
                                                {
                                                    _6812 = float(_6681 - 3) + 1.5;
                                                    break;
                                                }
                                                _6812 = 0.0;
                                                break;
                                            } while(false);
                                            float _6705 = _6682;
                                            float _6706 = _6812 * _6705;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6842 = max(1.0, _6706);
                                            }
                                            else
                                            {
                                                _6842 = 1.0;
                                            }
                                            vec3 _6714 = vView.xyz + (_2887 * ((SceneLights_1.gObjectLights.data[_5964].shadow.z * _6842) * DeferredShadows_1.gCascadeTexel[_6567]));
                                            int _6856 = _6567 * 4;
                                            vec3 _6882 = (((DeferredShadows_1.gCascadeMatrix.data[_6856].xyz * _6714.x) + (DeferredShadows_1.gCascadeMatrix.data[_6856 + 1].xyz * _6714.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6856 + 2].xyz * _6714.z)) + DeferredShadows_1.gCascadeMatrix.data[_6856 + 3].xyz;
                                            float _6720 = (_6706 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6721 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6723 = 1.0 - _6721;
                                            float _6726 = _6882.z;
                                            _8512 = vec4(_6721, _6721, _6723, _6723);
                                            _8513 = float(_6567);
                                            _8514 = _6726;
                                            _8413 = _6882.xy;
                                            _8414 = DeferredShadows_1.gCascadeParams.z * _6682;
                                            _8415 = _6681;
                                            _8416 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6726 >= 1.0)
                                            {
                                                _6682 = 1.0;
                                            }
                                            else
                                            {
                                                _6682 = -1.0;
                                            }
                                            _8417 = _6682;
                                            float _6744 = _6882.x;
                                            if (_6744 < _6720)
                                            {
                                                _6680 = true;
                                            }
                                            else
                                            {
                                                _6680 = _6882.y < _6720;
                                            }
                                            if (_6680)
                                            {
                                                _6680 = true;
                                            }
                                            else
                                            {
                                                _6680 = _6744 > (1.0 - _6720);
                                            }
                                            if (_6680)
                                            {
                                                _6680 = true;
                                            }
                                            else
                                            {
                                                _6680 = _6882.y > (1.0 - _6720);
                                            }
                                            _6568 = !(!_6680);
                                        }
                                        if (_6568)
                                        {
                                            break;
                                        }
                                        _8533 = _8512;
                                        _8534 = _8513;
                                        _8535 = _8514;
                                        _8440 = _8413;
                                        _8441 = _8414;
                                        _8442 = _8415;
                                        _8443 = _8416;
                                        _8444 = _8417;
                                        if (_6567 > 0)
                                        {
                                            _6569 = DeferredShadows_1.gCascadeSplit[_6567 - 1];
                                        }
                                        else
                                        {
                                            _6569 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6626 = (DeferredShadows_1.gCascadeSplit[_6567] - _6569) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6626 > 0.0)
                                        {
                                            _6569 = clamp((_6661 - (DeferredShadows_1.gCascadeSplit[_6567] - _6626)) / _6626, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6569 = 0.0;
                                        }
                                        _6371 = _6569;
                                        if (_6569 > 0.0)
                                        {
                                            if ((_6567 + 1) >= _6577)
                                            {
                                                _8444 = 1.0;
                                            }
                                            else
                                            {
                                                int _6643 = _6567 + 1;
                                                int _6892 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6971 = true;
                                                    }
                                                    else
                                                    {
                                                        _6971 = DeferredShadows_1.gCascadeTexel[_6643] <= 0.0;
                                                    }
                                                    if (_6971)
                                                    {
                                                        _6970 = 1.0;
                                                        break;
                                                    }
                                                    _6970 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6643]);
                                                    break;
                                                } while(false);
                                                if (_6892 >= 3)
                                                {
                                                    _6883 = _6892 <= 5;
                                                }
                                                else
                                                {
                                                    _6883 = false;
                                                }
                                                if (_6883)
                                                {
                                                    _6884 = clamp(int(floor((((float(3 + (2 * (_6892 - 3))) * _6970) - 1.0) * 0.5) + 0.5)), 1, _6892 + (-2)) + 2;
                                                    _6885 = 1.0;
                                                }
                                                else
                                                {
                                                    _6884 = _6892;
                                                    _6885 = _6970;
                                                }
                                                do
                                                {
                                                    if (_6884 == 1)
                                                    {
                                                        _7015 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6884 == 2)
                                                    {
                                                        _7016 = true;
                                                    }
                                                    else
                                                    {
                                                        _7016 = _6884 == 6;
                                                    }
                                                    if (_7016)
                                                    {
                                                        _7015 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6884 >= 3)
                                                    {
                                                        _7016 = _6884 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7016 = false;
                                                    }
                                                    if (_7016)
                                                    {
                                                        _7015 = float(_6884 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7015 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6908 = _6885;
                                                float _6909 = _7015 * _6908;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7045 = max(1.0, _6909);
                                                }
                                                else
                                                {
                                                    _7045 = 1.0;
                                                }
                                                vec3 _6917 = vView.xyz + (_2887 * ((SceneLights_1.gObjectLights.data[_5964].shadow.z * _7045) * DeferredShadows_1.gCascadeTexel[_6643]));
                                                int _7059 = _6643 * 4;
                                                vec3 _7085 = (((DeferredShadows_1.gCascadeMatrix.data[_7059].xyz * _6917.x) + (DeferredShadows_1.gCascadeMatrix.data[_7059 + 1].xyz * _6917.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7059 + 2].xyz * _6917.z)) + DeferredShadows_1.gCascadeMatrix.data[_7059 + 3].xyz;
                                                float _6923 = (_6909 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6924 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6926 = 1.0 - _6924;
                                                float _6929 = _7085.z;
                                                _8533 = vec4(_6924, _6924, _6926, _6926);
                                                _8534 = float(_6643);
                                                _8535 = _6929;
                                                _8440 = _7085.xy;
                                                _8441 = DeferredShadows_1.gCascadeParams.z * _6885;
                                                _8442 = _6884;
                                                _8443 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6929 >= 1.0)
                                                {
                                                    _6885 = 1.0;
                                                }
                                                else
                                                {
                                                    _6885 = -1.0;
                                                }
                                                _8444 = _6885;
                                                float _6947 = _7085.x;
                                                if (_6947 < _6923)
                                                {
                                                    _6883 = true;
                                                }
                                                else
                                                {
                                                    _6883 = _7085.y < _6923;
                                                }
                                                if (_6883)
                                                {
                                                    _6883 = true;
                                                }
                                                else
                                                {
                                                    _6883 = _6947 > (1.0 - _6923);
                                                }
                                                if (_6883)
                                                {
                                                    _6883 = true;
                                                }
                                                else
                                                {
                                                    _6883 = _7085.y > (1.0 - _6923);
                                                }
                                                if (!(!_6883))
                                                {
                                                    _6371 = 0.0;
                                                }
                                            }
                                        }
                                        _6565 = true;
                                        _6566 = true;
                                        _6585_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6585_ladder_break)
                                    {
                                        break;
                                    }
                                    _6567++;
                                    continue;
                                }
                                if (_6565)
                                {
                                    break;
                                }
                                _6565 = true;
                                _6566 = false;
                                break;
                            } while(false);
                            if (!_6566)
                            {
                                _6368 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6381 < 0)
                            {
                                _6372 = true;
                            }
                            else
                            {
                                _6372 = _6381 >= 16;
                            }
                            if (_6372)
                            {
                                _6368 = 1.0;
                                break;
                            }
                            int _6400 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6400 == 1)
                                {
                                    _6523 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6400 == 2)
                                {
                                    _6524 = true;
                                }
                                else
                                {
                                    _6524 = _6400 == 6;
                                }
                                if (_6524)
                                {
                                    _6523 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6400 >= 3)
                                {
                                    _6524 = _6400 <= 5;
                                }
                                else
                                {
                                    _6524 = false;
                                }
                                if (_6524)
                                {
                                    _6523 = float(_6400 - 3) + 1.5;
                                    break;
                                }
                                _6523 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6553 = max(1.0, _6523);
                            }
                            else
                            {
                                _6553 = 1.0;
                            }
                            vec3 _6413 = vView.xyz + (_2887 * ((SceneLights_1.gObjectLights.data[_5964].shadow.z * _6553) * length(SceneLights_1.gObjectLights.data[_5964].position.xyz - vView.xyz)));
                            int _6414 = _6381 * 4;
                            vec4 _6436 = (((DeferredShadows_1.gShadowMatrix.data[_6414] * _6413.x) + (DeferredShadows_1.gShadowMatrix.data[_6414 + 1] * _6413.y)) + (DeferredShadows_1.gShadowMatrix.data[_6414 + 2] * _6413.z)) + DeferredShadows_1.gShadowMatrix.data[_6414 + 3];
                            float _6437 = _6436.w;
                            if (_6437 <= 0.0)
                            {
                                _6368 = 1.0;
                                break;
                            }
                            vec3 _6443 = _6436.xyz / vec3(_6437);
                            float _6448 = _6443.z;
                            if (_6448 >= 1.0)
                            {
                                _6372 = true;
                            }
                            else
                            {
                                _6372 = _6443.x < DeferredShadows_1.gShadowRect.data[_6381].x;
                            }
                            if (_6372)
                            {
                                _6372 = true;
                            }
                            else
                            {
                                _6372 = _6443.y < DeferredShadows_1.gShadowRect.data[_6381].y;
                            }
                            if (_6372)
                            {
                                _6372 = true;
                            }
                            else
                            {
                                _6372 = _6443.x > DeferredShadows_1.gShadowRect.data[_6381].z;
                            }
                            if (_6372)
                            {
                                _6372 = true;
                            }
                            else
                            {
                                _6372 = _6443.y > DeferredShadows_1.gShadowRect.data[_6381].w;
                            }
                            if (_6372)
                            {
                                _6368 = 1.0;
                                break;
                            }
                            float _6482 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6490 = vec4(DeferredShadows_1.gShadowRect.data[_6381].xy + vec2(_6482), DeferredShadows_1.gShadowRect.data[_6381].zw - vec2(_6482));
                            _8512 = _6490;
                            _8513 = -1.0;
                            _8514 = _6448;
                            vec2 _6493 = _6443.xy;
                            _8413 = _6493;
                            _8414 = DeferredShadows_1.gShadowParams.x;
                            _8415 = _6400;
                            _8416 = DeferredShadows_1.gShadowParams.z;
                            _8417 = -1.0;
                            _8533 = _6490;
                            _8534 = -1.0;
                            _8535 = _6448;
                            _8440 = _6493;
                            _8441 = DeferredShadows_1.gShadowParams.x;
                            _8442 = _6400;
                            _8443 = DeferredShadows_1.gShadowParams.z;
                            _8444 = -1.0;
                        }
                        do
                        {
                            if (_8417 >= 0.0)
                            {
                                _7087 = _8417;
                                break;
                            }
                            do
                            {
                                if (_8415 == 1)
                                {
                                    float _7114 = _8416 * _8414;
                                    float _7115 = _7114 * 0.5;
                                    float _7116 = _7114 * (-0.5);
                                    do
                                    {
                                        vec2 _7212 = clamp(_8413 + vec2(_7116), _8512.xy, _8512.zw);
                                        if (_8513 < 0.0)
                                        {
                                            _7205 = texture(tex8, vec3(_7212, _8514));
                                            break;
                                        }
                                        _7205 = texture(tex9, vec4(vec3(_7212, _8513), _8514));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7234 = clamp(_8413 + vec2(_7115, _7116), _8512.xy, _8512.zw);
                                        if (_8513 < 0.0)
                                        {
                                            _7227 = texture(tex8, vec3(_7234, _8514));
                                            break;
                                        }
                                        _7227 = texture(tex9, vec4(vec3(_7234, _8513), _8514));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7256 = clamp(_8413 + vec2(_7116, _7115), _8512.xy, _8512.zw);
                                        if (_8513 < 0.0)
                                        {
                                            _7249 = texture(tex8, vec3(_7256, _8514));
                                            break;
                                        }
                                        _7249 = texture(tex9, vec4(vec3(_7256, _8513), _8514));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7278 = clamp(_8413 + vec2(_7115), _8512.xy, _8512.zw);
                                        if (_8513 < 0.0)
                                        {
                                            _7271 = texture(tex8, vec3(_7278, _8514));
                                            break;
                                        }
                                        _7271 = texture(tex9, vec4(vec3(_7278, _8513), _8514));
                                        break;
                                    } while(false);
                                    _7104 = (((_7205 + _7227) + _7249) + _7271) * 0.25;
                                    break;
                                }
                                if (_8415 == 2)
                                {
                                    int _7106 = -1;
                                    float _7107 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7106 <= 1))
                                        {
                                            break;
                                        }
                                        int _7108 = -1;
                                        for (;;)
                                        {
                                            if (!(_7108 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7300 = clamp(_8413 + (vec2(float(_7108), float(_7106)) * (_8416 * _8414)), _8512.xy, _8512.zw);
                                                if (_8513 < 0.0)
                                                {
                                                    _7293 = texture(tex8, vec3(_7300, _8514));
                                                    break;
                                                }
                                                _7293 = texture(tex9, vec4(vec3(_7300, _8513), _8514));
                                                break;
                                            } while(false);
                                            _7108++;
                                            _7107 += _7293;
                                            continue;
                                        }
                                        _7106++;
                                        continue;
                                    }
                                    _7104 = _7107 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8415 >= 3)
                                {
                                    _7105 = _8415 <= 5;
                                }
                                else
                                {
                                    _7105 = false;
                                }
                                if (_7105)
                                {
                                    int _7187 = 3 + (2 * (_8415 - 3));
                                    vec2 _7326 = (_8413 / vec2(_8414)) + vec2(0.5);
                                    vec2 _7327 = floor(_7326);
                                    vec2 _7328 = _7326 - _7327;
                                    vec2 _7331 = (_7327 - vec2(0.5)) * _8414;
                                    float _7332 = _7328.x;
                                    if (_7187 == 3)
                                    {
                                        float _7447 = 2.0 * _7332;
                                        float _7448 = 3.0 - _7447;
                                        float _7449 = 1.0 + _7447;
                                        _7314 = vec4(_7448, _7449, 0.0, 0.0);
                                        _7315 = vec4(((2.0 - _7332) / _7448) - 1.0, (_7332 / _7449) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7187 == 5)
                                        {
                                            float _7432 = 3.0 * _7332;
                                            float _7433 = 4.0 - _7432;
                                            float _7434 = 1.0 + _7432;
                                            _7314 = vec4(_7433, 7.0, _7434, 0.0);
                                            _7315 = vec4(((3.0 - (2.0 * _7332)) / _7433) - 2.0, (3.0 + _7332) * 0.14285714924335479736328125, (_7332 / _7434) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7406 = 5.0 * _7332;
                                            float _7407 = _7406 - 6.0;
                                            float _7408 = 11.0 * _7332;
                                            float _7409 = _7408 - 28.0;
                                            float _7411 = (-17.0) - _7408;
                                            float _7413 = (-1.0) - _7406;
                                            _7314 = vec4(_7407, _7409, _7411, _7413);
                                            float _7415 = 4.0 * _7332;
                                            _7315 = vec4(((_7415 - 5.0) / _7407) - 3.0, ((_7415 - 16.0) / _7409) - 1.0, (((-5.0) - (7.0 * _7332)) / _7411) + 1.0, ((-_7332) / _7413) + 3.0);
                                        }
                                    }
                                    float _7334 = _7328.y;
                                    if (_7187 == 3)
                                    {
                                        float _7504 = 2.0 * _7334;
                                        float _7505 = 3.0 - _7504;
                                        float _7506 = 1.0 + _7504;
                                        _7316 = vec4(_7505, _7506, 0.0, 0.0);
                                        _7317 = vec4(((2.0 - _7334) / _7505) - 1.0, (_7334 / _7506) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7187 == 5)
                                        {
                                            float _7489 = 3.0 * _7334;
                                            float _7490 = 4.0 - _7489;
                                            float _7491 = 1.0 + _7489;
                                            _7316 = vec4(_7490, 7.0, _7491, 0.0);
                                            _7317 = vec4(((3.0 - (2.0 * _7334)) / _7490) - 2.0, (3.0 + _7334) * 0.14285714924335479736328125, (_7334 / _7491) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7463 = 5.0 * _7334;
                                            float _7464 = _7463 - 6.0;
                                            float _7465 = 11.0 * _7334;
                                            float _7466 = _7465 - 28.0;
                                            float _7468 = (-17.0) - _7465;
                                            float _7470 = (-1.0) - _7463;
                                            _7316 = vec4(_7464, _7466, _7468, _7470);
                                            float _7472 = 4.0 * _7334;
                                            _7317 = vec4(((_7472 - 5.0) / _7464) - 3.0, ((_7472 - 16.0) / _7466) - 1.0, (((-5.0) - (7.0 * _7334)) / _7468) + 1.0, ((-_7334) / _7470) + 3.0);
                                        }
                                    }
                                    int _7337 = (_7187 / 2) + 1;
                                    int _7318 = 0;
                                    float _7319 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7318 < 4))
                                        {
                                            break;
                                        }
                                        if (_7318 >= _7337)
                                        {
                                            break;
                                        }
                                        int _7320 = 0;
                                        for (;;)
                                        {
                                            if (!(_7320 < 4))
                                            {
                                                break;
                                            }
                                            if (_7320 >= _7337)
                                            {
                                                break;
                                            }
                                            int _7362 = _7320;
                                            do
                                            {
                                                vec2 _7523 = clamp(_7331 + (vec2(_7315[_7362], _7317[_7318]) * _8414), _8512.xy, _8512.zw);
                                                if (_8513 < 0.0)
                                                {
                                                    _7516 = texture(tex8, vec3(_7523, _8514));
                                                    break;
                                                }
                                                _7516 = texture(tex9, vec4(vec3(_7523, _8513), _8514));
                                                break;
                                            } while(false);
                                            _7320++;
                                            _7319 += ((_7314[_7362] * _7316[_7318]) * _7516);
                                            continue;
                                        }
                                        _7318++;
                                        continue;
                                    }
                                    _7104 = _7319 / (dot(_7314, vec4(1.0)) * dot(_7316, vec4(1.0)));
                                    break;
                                }
                                if (_8415 == 6)
                                {
                                    int _7197 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7198 = _8416 * _8414;
                                    float _7542 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7537 = 0;
                                    float _7538 = 0.0;
                                    float _7543 = float(_7197);
                                    for (;;)
                                    {
                                        if (!(_7537 < 32))
                                        {
                                            break;
                                        }
                                        if (_7537 >= _7197)
                                        {
                                            break;
                                        }
                                        float _7564 = (float(_7537) * 2.3999631404876708984375) + _7542;
                                        do
                                        {
                                            vec2 _7597 = clamp(_8413 + (vec2(cos(_7564), sin(_7564)) * (sqrt((float(_7537) + 0.5) / _7543) * _7198)), _8512.xy, _8512.zw);
                                            if (_8513 < 0.0)
                                            {
                                                _7590 = texture(tex8, vec3(_7597, _8514));
                                                break;
                                            }
                                            _7590 = texture(tex9, vec4(vec3(_7597, _8513), _8514));
                                            break;
                                        } while(false);
                                        _7537++;
                                        _7538 += _7590;
                                        continue;
                                    }
                                    _7104 = _7538 / _7543;
                                    break;
                                }
                                do
                                {
                                    vec2 _7619 = clamp(_8413, _8512.xy, _8512.zw);
                                    if (_8513 < 0.0)
                                    {
                                        _7612 = texture(tex8, vec3(_7619, _8514));
                                        break;
                                    }
                                    _7612 = texture(tex9, vec4(vec3(_7619, _8513), _8514));
                                    break;
                                } while(false);
                                _7104 = _7612;
                                break;
                            } while(false);
                            _7087 = _7104;
                            break;
                        } while(false);
                        if (_6371 > 0.0)
                        {
                            do
                            {
                                if (_8444 >= 0.0)
                                {
                                    _7634 = _8444;
                                    break;
                                }
                                do
                                {
                                    if (_8442 == 1)
                                    {
                                        float _7661 = _8443 * _8441;
                                        float _7662 = _7661 * 0.5;
                                        float _7663 = _7661 * (-0.5);
                                        do
                                        {
                                            vec2 _7759 = clamp(_8440 + vec2(_7663), _8533.xy, _8533.zw);
                                            if (_8534 < 0.0)
                                            {
                                                _7752 = texture(tex8, vec3(_7759, _8535));
                                                break;
                                            }
                                            _7752 = texture(tex9, vec4(vec3(_7759, _8534), _8535));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7781 = clamp(_8440 + vec2(_7662, _7663), _8533.xy, _8533.zw);
                                            if (_8534 < 0.0)
                                            {
                                                _7774 = texture(tex8, vec3(_7781, _8535));
                                                break;
                                            }
                                            _7774 = texture(tex9, vec4(vec3(_7781, _8534), _8535));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7803 = clamp(_8440 + vec2(_7663, _7662), _8533.xy, _8533.zw);
                                            if (_8534 < 0.0)
                                            {
                                                _7796 = texture(tex8, vec3(_7803, _8535));
                                                break;
                                            }
                                            _7796 = texture(tex9, vec4(vec3(_7803, _8534), _8535));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7825 = clamp(_8440 + vec2(_7662), _8533.xy, _8533.zw);
                                            if (_8534 < 0.0)
                                            {
                                                _7818 = texture(tex8, vec3(_7825, _8535));
                                                break;
                                            }
                                            _7818 = texture(tex9, vec4(vec3(_7825, _8534), _8535));
                                            break;
                                        } while(false);
                                        _7651 = (((_7752 + _7774) + _7796) + _7818) * 0.25;
                                        break;
                                    }
                                    if (_8442 == 2)
                                    {
                                        int _7653 = -1;
                                        float _7654 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7653 <= 1))
                                            {
                                                break;
                                            }
                                            int _7655 = -1;
                                            for (;;)
                                            {
                                                if (!(_7655 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7847 = clamp(_8440 + (vec2(float(_7655), float(_7653)) * (_8443 * _8441)), _8533.xy, _8533.zw);
                                                    if (_8534 < 0.0)
                                                    {
                                                        _7840 = texture(tex8, vec3(_7847, _8535));
                                                        break;
                                                    }
                                                    _7840 = texture(tex9, vec4(vec3(_7847, _8534), _8535));
                                                    break;
                                                } while(false);
                                                _7655++;
                                                _7654 += _7840;
                                                continue;
                                            }
                                            _7653++;
                                            continue;
                                        }
                                        _7651 = _7654 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8442 >= 3)
                                    {
                                        _7652 = _8442 <= 5;
                                    }
                                    else
                                    {
                                        _7652 = false;
                                    }
                                    if (_7652)
                                    {
                                        int _7734 = 3 + (2 * (_8442 - 3));
                                        vec2 _7873 = (_8440 / vec2(_8441)) + vec2(0.5);
                                        vec2 _7874 = floor(_7873);
                                        vec2 _7875 = _7873 - _7874;
                                        vec2 _7878 = (_7874 - vec2(0.5)) * _8441;
                                        float _7879 = _7875.x;
                                        if (_7734 == 3)
                                        {
                                            float _7994 = 2.0 * _7879;
                                            float _7995 = 3.0 - _7994;
                                            float _7996 = 1.0 + _7994;
                                            _7861 = vec4(_7995, _7996, 0.0, 0.0);
                                            _7862 = vec4(((2.0 - _7879) / _7995) - 1.0, (_7879 / _7996) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7734 == 5)
                                            {
                                                float _7979 = 3.0 * _7879;
                                                float _7980 = 4.0 - _7979;
                                                float _7981 = 1.0 + _7979;
                                                _7861 = vec4(_7980, 7.0, _7981, 0.0);
                                                _7862 = vec4(((3.0 - (2.0 * _7879)) / _7980) - 2.0, (3.0 + _7879) * 0.14285714924335479736328125, (_7879 / _7981) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7953 = 5.0 * _7879;
                                                float _7954 = _7953 - 6.0;
                                                float _7955 = 11.0 * _7879;
                                                float _7956 = _7955 - 28.0;
                                                float _7958 = (-17.0) - _7955;
                                                float _7960 = (-1.0) - _7953;
                                                _7861 = vec4(_7954, _7956, _7958, _7960);
                                                float _7962 = 4.0 * _7879;
                                                _7862 = vec4(((_7962 - 5.0) / _7954) - 3.0, ((_7962 - 16.0) / _7956) - 1.0, (((-5.0) - (7.0 * _7879)) / _7958) + 1.0, ((-_7879) / _7960) + 3.0);
                                            }
                                        }
                                        float _7881 = _7875.y;
                                        if (_7734 == 3)
                                        {
                                            float _8051 = 2.0 * _7881;
                                            float _8052 = 3.0 - _8051;
                                            float _8053 = 1.0 + _8051;
                                            _7863 = vec4(_8052, _8053, 0.0, 0.0);
                                            _7864 = vec4(((2.0 - _7881) / _8052) - 1.0, (_7881 / _8053) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7734 == 5)
                                            {
                                                float _8036 = 3.0 * _7881;
                                                float _8037 = 4.0 - _8036;
                                                float _8038 = 1.0 + _8036;
                                                _7863 = vec4(_8037, 7.0, _8038, 0.0);
                                                _7864 = vec4(((3.0 - (2.0 * _7881)) / _8037) - 2.0, (3.0 + _7881) * 0.14285714924335479736328125, (_7881 / _8038) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8010 = 5.0 * _7881;
                                                float _8011 = _8010 - 6.0;
                                                float _8012 = 11.0 * _7881;
                                                float _8013 = _8012 - 28.0;
                                                float _8015 = (-17.0) - _8012;
                                                float _8017 = (-1.0) - _8010;
                                                _7863 = vec4(_8011, _8013, _8015, _8017);
                                                float _8019 = 4.0 * _7881;
                                                _7864 = vec4(((_8019 - 5.0) / _8011) - 3.0, ((_8019 - 16.0) / _8013) - 1.0, (((-5.0) - (7.0 * _7881)) / _8015) + 1.0, ((-_7881) / _8017) + 3.0);
                                            }
                                        }
                                        int _7884 = (_7734 / 2) + 1;
                                        int _7865 = 0;
                                        float _7866 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7865 < 4))
                                            {
                                                break;
                                            }
                                            if (_7865 >= _7884)
                                            {
                                                break;
                                            }
                                            int _7867 = 0;
                                            for (;;)
                                            {
                                                if (!(_7867 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7867 >= _7884)
                                                {
                                                    break;
                                                }
                                                int _7909 = _7867;
                                                do
                                                {
                                                    vec2 _8070 = clamp(_7878 + (vec2(_7862[_7909], _7864[_7865]) * _8441), _8533.xy, _8533.zw);
                                                    if (_8534 < 0.0)
                                                    {
                                                        _8063 = texture(tex8, vec3(_8070, _8535));
                                                        break;
                                                    }
                                                    _8063 = texture(tex9, vec4(vec3(_8070, _8534), _8535));
                                                    break;
                                                } while(false);
                                                _7867++;
                                                _7866 += ((_7861[_7909] * _7863[_7865]) * _8063);
                                                continue;
                                            }
                                            _7865++;
                                            continue;
                                        }
                                        _7651 = _7866 / (dot(_7861, vec4(1.0)) * dot(_7863, vec4(1.0)));
                                        break;
                                    }
                                    if (_8442 == 6)
                                    {
                                        int _7744 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7745 = _8443 * _8441;
                                        float _8089 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8084 = 0;
                                        float _8085 = 0.0;
                                        float _8090 = float(_7744);
                                        for (;;)
                                        {
                                            if (!(_8084 < 32))
                                            {
                                                break;
                                            }
                                            if (_8084 >= _7744)
                                            {
                                                break;
                                            }
                                            float _8111 = (float(_8084) * 2.3999631404876708984375) + _8089;
                                            do
                                            {
                                                vec2 _8144 = clamp(_8440 + (vec2(cos(_8111), sin(_8111)) * (sqrt((float(_8084) + 0.5) / _8090) * _7745)), _8533.xy, _8533.zw);
                                                if (_8534 < 0.0)
                                                {
                                                    _8137 = texture(tex8, vec3(_8144, _8535));
                                                    break;
                                                }
                                                _8137 = texture(tex9, vec4(vec3(_8144, _8534), _8535));
                                                break;
                                            } while(false);
                                            _8084++;
                                            _8085 += _8137;
                                            continue;
                                        }
                                        _7651 = _8085 / _8090;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8166 = clamp(_8440, _8533.xy, _8533.zw);
                                        if (_8534 < 0.0)
                                        {
                                            _8159 = texture(tex8, vec3(_8166, _8535));
                                            break;
                                        }
                                        _8159 = texture(tex9, vec4(vec3(_8166, _8534), _8535));
                                        break;
                                    } while(false);
                                    _7651 = _8159;
                                    break;
                                } while(false);
                                _7634 = _7651;
                                break;
                            } while(false);
                            _6373 = mix(_7087, _7634, _6371);
                        }
                        else
                        {
                            _6373 = _7087;
                        }
                        _6368 = mix(1.0, _6373, SceneLights_1.gObjectLights.data[_5964].shadow.y);
                        break;
                    } while(false);
                    _5965 = _6368;
                }
                else
                {
                    _5965 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5964].shadow.x + 0.5) - 1) == 16)
                {
                    _5963 = _5965;
                }
                do
                {
                    int _8188 = int(SceneLights_1.gObjectLights.data[_5964].color.w);
                    if (_8188 == 3)
                    {
                        _8183 = -SceneLights_1.gObjectLights.data[_5964].direction.xyz;
                        _8181 = 0.0;
                        _8182 = 1.0;
                    }
                    else
                    {
                        vec3 _8193 = SceneLights_1.gObjectLights.data[_5964].position.xyz - vView.xyz;
                        float _8195 = max(length(_8193), 9.9999999747524270787835121154785e-07);
                        if (_8195 >= SceneLights_1.gObjectLights.data[_5964].position.w)
                        {
                            break;
                        }
                        vec3 _8201 = _8193 / vec3(_8195);
                        float _8202 = _8195 / SceneLights_1.gObjectLights.data[_5964].position.w;
                        float _8207 = clamp(1.0 - (((_8202 * _8202) * _8202) * _8202), 0.0, 1.0);
                        float _8219 = (_8207 * _8207) / max((SceneLights_1.gObjectLights.data[_5964].attenuation.x + (SceneLights_1.gObjectLights.data[_5964].attenuation.y * _8195)) + ((SceneLights_1.gObjectLights.data[_5964].attenuation.z * _8195) * _8195), 9.9999999747524270787835121154785e-07);
                        if (_8188 == 2)
                        {
                            float _8261 = dot(-_8201, SceneLights_1.gObjectLights.data[_5964].direction.xyz);
                            if (_8261 <= SceneLights_1.gObjectLights.data[_5964].spot.y)
                            {
                                break;
                            }
                            if (_8261 < SceneLights_1.gObjectLights.data[_5964].spot.x)
                            {
                                _8182 = _8219 * pow(max((_8261 - SceneLights_1.gObjectLights.data[_5964].spot.y) / max(SceneLights_1.gObjectLights.data[_5964].spot.x - SceneLights_1.gObjectLights.data[_5964].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5964].direction.w);
                            }
                            else
                            {
                                _8182 = _8219;
                            }
                            _8181 = 0.0;
                        }
                        else
                        {
                            if (_8188 == 4)
                            {
                                vec3 _8226 = -_8193;
                                float _8229 = dot(_8226, SceneLights_1.gObjectLights.data[_5964].direction.xyz);
                                if (_8229 <= SceneLights_1.gObjectLights.data[_5964].attenuation.w)
                                {
                                    break;
                                }
                                float _8241 = sqrt(SceneLights_1.gObjectLights.data[_5964].attenuation.w * 0.5);
                                if (_8241 > 0.0)
                                {
                                    _8181 = smoothstep(SceneLights_1.gObjectLights.data[_5964].attenuation.w, SceneLights_1.gObjectLights.data[_5964].attenuation.w + _8241, _8229);
                                }
                                else
                                {
                                    _8181 = 1.0;
                                }
                                float _8249 = dot(_8226, cross(SceneLights_1.gObjectLights.data[_5964].direction.xyz, SceneLights_1.gObjectLights.data[_5964].up.xyz) * SceneLights_1.gObjectLights.data[_5964].up.w) / _8229;
                                float _8251 = dot(_8226, SceneLights_1.gObjectLights.data[_5964].up.xyz) / _8229;
                                float _8332 = SceneLights_1.gObjectLights.data[_5964].beam.y + (SceneLights_1.gObjectLights.data[_5964].beam.w * clamp(_8249 / SceneLights_1.gObjectLights.data[_5964].shape.z, 0.0, 1.0));
                                float _8338 = 1.0 - smoothstep(_8332 - SceneLights_1.gObjectLights.data[_5964].spot.w, _8332 + SceneLights_1.gObjectLights.data[_5964].spot.w, _8251);
                                float _8341 = -_8251;
                                float _8349 = SceneLights_1.gObjectLights.data[_5964].spot.y / max(abs(_8251 - SceneLights_1.gObjectLights.data[_5964].spot.x), SceneLights_1.gObjectLights.data[_5964].spot.y);
                                float _8253 = _8181;
                                _8181 = max(0.0, SceneLights_1.gObjectLights.data[_5964].direction.w);
                                _8182 = _8219 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5964].shape.x, SceneLights_1.gObjectLights.data[_5964].beam.x, abs(_8249))) * _8338) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5964].shape.y, SceneLights_1.gObjectLights.data[_5964].beam.z, _8341))) * mix(SceneLights_1.gObjectLights.data[_5964].shape.w, 1.0, _8349 * _8349), SceneLights_1.gObjectLights.data[_5964].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_5964].halo.y, abs(_8249))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_5964].halo.y, _8341))) * _8338)) * _8253);
                            }
                            else
                            {
                                _8181 = 0.0;
                                _8182 = _8219;
                            }
                        }
                        _8183 = _8201;
                    }
                    float _8287 = _8182 * _5965;
                    float _8289 = dot(_2887, _8183);
                    float _8294 = (_8289 + _8181) / (1.0 + _8181);
                    if (_8294 <= 0.0)
                    {
                        break;
                    }
                    _5961 += ((SceneLights_1.gObjectLights.data[_5964].color.xyz * _8294) * _8287);
                    if (_8289 <= 0.0)
                    {
                        break;
                    }
                    _5962 += ((SceneLights_1.gObjectLights.data[_5964].color.xyz * pow(max(dot(_2887, normalize(_8183 + _6009)), 0.0), _6013)) * _8287);
                    break;
                } while(false);
                _5964++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5965 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5965 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5960 = max(_6352 - (_6307 * ((1.0 - _5963) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5960 = _6352;
            }
            _5960 = (_5960 + (max(_6262 - _6307, vec3(0.0)) * min(_5961, vec3(1.0)))) + min(_5962 * _5965, vec3(1.0));
        }
        else
        {
            _5960 = _6262;
        }
        vec3 _8373 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8375 = _8373 * vec3(0.077399380505084991455078125);
        vec3 _8380 = pow((_8373 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8368;
        if (_8373.x <= 0.040449999272823333740234375)
        {
            _8368 = _8375.x;
        }
        else
        {
            _8368 = _8380.x;
        }
        float _8369;
        if (_8373.y <= 0.040449999272823333740234375)
        {
            _8369 = _8375.y;
        }
        else
        {
            _8369 = _8380.y;
        }
        float _8370;
        if (_8373.z <= 0.040449999272823333740234375)
        {
            _8370 = _8375.z;
        }
        else
        {
            _8370 = _8380.z;
        }
        _5959 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8368, _8369, _8370), _5960, vec3(_6108)), _8502.w);
        break;
    } while(false);
    rhi_FragColor = _5959;
}

