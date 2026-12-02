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
    bool _6603 = false;
    vec3 _2957 = dFdx(vView.xyz);
    vec3 _2960 = dFdy(vView.xyz);
    vec3 _2932 = normalize(cross(_2957, _2960));
    vec3 _2926;
    if (dot(_2932, vView.xyz) > 0.0)
    {
        _2926 = -_2932;
    }
    else
    {
        _2926 = _2932;
    }
    float _2939 = length(vNormal.xyz);
    if (_2939 > 9.9999999747524270787835121154785e-07)
    {
        _2926 = vNormal.xyz / vec3(_2939);
    }
    else
    {
        _2926 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2926, _2926) < (-0.89999997615814208984375))
    {
        _2926 = -_2926;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2962;
    do
    {
        int _2963;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2963 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2963 = -1;
        }
        bool _2964;
        if (_2963 >= 0)
        {
            _2964 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2964 = false;
        }
        if (_2964)
        {
            float _2998 = (SceneMaterial_1.gMatParams.z * float(_2963)) * 0.0039215688593685626983642578125;
            float _2965;
            if (_2998 > 0.9900000095367431640625)
            {
                _2965 = 1.0;
            }
            else
            {
                _2965 = _2998;
            }
            _2962 = _2965;
            break;
        }
        _2962 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2962);
    bool _3023 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3024 = STAGES > 0;
    vec4 _3010;
    if (_3024)
    {
        if (S0_TEX != 0)
        {
            vec2 _3208;
            if (S0_UV == 1)
            {
                _3208 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3208 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3208 = vUv3;
                    }
                    else
                    {
                        _3208 = vUv0;
                    }
                }
            }
            _3010 = texture(tex0, _3208);
        }
        else
        {
            _3010 = vec4(1.0);
        }
    }
    else
    {
        _3010 = vec4(1.0);
    }
    bool _3036 = STAGES > 1;
    vec4 _3011;
    vec2 _3012;
    if (_3036)
    {
        if (S1_TEX != 0)
        {
            vec2 _3228;
            if (S1_UV == 1)
            {
                _3228 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3228 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3228 = vUv3;
                    }
                    else
                    {
                        _3228 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3248;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3267 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3270 = cos(_3267) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3272 = sin(_3267) * SceneMaterial_1.gStageBump.data[0].x;
                        _3248 = vec4(_3270, _3272, -_3272, _3270);
                    }
                    else
                    {
                        _3248 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3284 = ((_3010.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3286 = _3284.x;
                    float _3289 = _3284.y;
                    _3012 = _3228 + vec2((_3248.x * _3286) + (_3248.z * _3289), (_3248.y * _3286) + (_3248.w * _3289));
                }
                else
                {
                    _3012 = _3228;
                }
            }
            else
            {
                _3012 = _3228;
            }
            _3011 = texture(tex1, _3012);
        }
        else
        {
            _3011 = vec4(1.0);
        }
    }
    else
    {
        _3011 = vec4(1.0);
    }
    bool _3061 = STAGES > 2;
    vec4 _3013;
    if (_3061)
    {
        if (S2_TEX != 0)
        {
            vec2 _3298;
            if (S2_UV == 1)
            {
                _3298 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3298 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3298 = vUv3;
                    }
                    else
                    {
                        _3298 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3318;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3337 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3340 = cos(_3337) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3342 = sin(_3337) * SceneMaterial_1.gStageBump.data[1].x;
                        _3318 = vec4(_3340, _3342, -_3342, _3340);
                    }
                    else
                    {
                        _3318 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3354 = ((_3011.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3356 = _3354.x;
                    float _3359 = _3354.y;
                    _3012 = _3298 + vec2((_3318.x * _3356) + (_3318.z * _3359), (_3318.y * _3356) + (_3318.w * _3359));
                }
                else
                {
                    _3012 = _3298;
                }
            }
            else
            {
                _3012 = _3298;
            }
            _3013 = texture(tex2, _3012);
        }
        else
        {
            _3013 = vec4(1.0);
        }
    }
    else
    {
        _3013 = vec4(1.0);
    }
    bool _3086 = STAGES > 3;
    vec4 _3014;
    if (_3086)
    {
        if (S3_TEX != 0)
        {
            vec2 _3368;
            if (S3_UV == 1)
            {
                _3368 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3368 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3368 = vUv3;
                    }
                    else
                    {
                        _3368 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3388;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3407 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3410 = cos(_3407) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3412 = sin(_3407) * SceneMaterial_1.gStageBump.data[2].x;
                        _3388 = vec4(_3410, _3412, -_3412, _3410);
                    }
                    else
                    {
                        _3388 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3424 = ((_3013.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3426 = _3424.x;
                    float _3429 = _3424.y;
                    _3012 = _3368 + vec2((_3388.x * _3426) + (_3388.z * _3429), (_3388.y * _3426) + (_3388.w * _3429));
                }
                else
                {
                    _3012 = _3368;
                }
            }
            else
            {
                _3012 = _3368;
            }
            _3014 = texture(tex3, _3012);
        }
        else
        {
            _3014 = vec4(1.0);
        }
    }
    else
    {
        _3014 = vec4(1.0);
    }
    if (_3024)
    {
        if (S0_TEX == 2)
        {
            if (_3010.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3036)
    {
        if (S1_TEX == 2)
        {
            if (_3011.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3061)
    {
        if (S2_TEX == 2)
        {
            if (_3013.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3086)
    {
        if (S3_TEX == 2)
        {
            if (_3014.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3015;
    if (_3023)
    {
        _3015 = S0_COLOR_OP != 22;
    }
    else
    {
        _3015 = false;
    }
    vec4 _3438;
    if (_3015)
    {
        vec3 _3487 = clamp(_3010.xyz, vec3(0.0), vec3(1.0));
        vec3 _3455 = _3487 * 12.9200000762939453125;
        vec3 _3459 = (pow(_3487, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3449;
        if (_3487.x <= 0.003130800090730190277099609375)
        {
            _3449 = _3455.x;
        }
        else
        {
            _3449 = _3459.x;
        }
        float _3450;
        if (_3487.y <= 0.003130800090730190277099609375)
        {
            _3450 = _3455.y;
        }
        else
        {
            _3450 = _3459.y;
        }
        float _3451;
        if (_3487.z <= 0.003130800090730190277099609375)
        {
            _3451 = _3455.z;
        }
        else
        {
            _3451 = _3459.z;
        }
        _3438 = vec4(vec3(_3449, _3450, _3451), _3010.w);
    }
    else
    {
        _3438 = _3010;
    }
    bool _3488;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3488 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3488 = false;
    }
    vec4 _3489;
    if (_3488)
    {
        _3489 = vec4(0.0, 0.0, 0.0, _3438.w);
    }
    else
    {
        _3489 = _3438;
    }
    if (_3023)
    {
        _3015 = S1_COLOR_OP != 22;
    }
    else
    {
        _3015 = false;
    }
    vec4 _3516;
    if (_3015)
    {
        vec3 _3565 = clamp(_3011.xyz, vec3(0.0), vec3(1.0));
        vec3 _3533 = _3565 * 12.9200000762939453125;
        vec3 _3537 = (pow(_3565, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3527;
        if (_3565.x <= 0.003130800090730190277099609375)
        {
            _3527 = _3533.x;
        }
        else
        {
            _3527 = _3537.x;
        }
        float _3528;
        if (_3565.y <= 0.003130800090730190277099609375)
        {
            _3528 = _3533.y;
        }
        else
        {
            _3528 = _3537.y;
        }
        float _3529;
        if (_3565.z <= 0.003130800090730190277099609375)
        {
            _3529 = _3533.z;
        }
        else
        {
            _3529 = _3537.z;
        }
        _3516 = vec4(vec3(_3527, _3528, _3529), _3011.w);
    }
    else
    {
        _3516 = _3011;
    }
    bool _3566;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3566 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3566 = false;
    }
    vec4 _3567;
    if (_3566)
    {
        _3567 = vec4(0.0, 0.0, 0.0, _3516.w);
    }
    else
    {
        _3567 = _3516;
    }
    if (_3023)
    {
        _3015 = S2_COLOR_OP != 22;
    }
    else
    {
        _3015 = false;
    }
    vec4 _3594;
    if (_3015)
    {
        vec3 _3643 = clamp(_3013.xyz, vec3(0.0), vec3(1.0));
        vec3 _3611 = _3643 * 12.9200000762939453125;
        vec3 _3615 = (pow(_3643, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3605;
        if (_3643.x <= 0.003130800090730190277099609375)
        {
            _3605 = _3611.x;
        }
        else
        {
            _3605 = _3615.x;
        }
        float _3606;
        if (_3643.y <= 0.003130800090730190277099609375)
        {
            _3606 = _3611.y;
        }
        else
        {
            _3606 = _3615.y;
        }
        float _3607;
        if (_3643.z <= 0.003130800090730190277099609375)
        {
            _3607 = _3611.z;
        }
        else
        {
            _3607 = _3615.z;
        }
        _3594 = vec4(vec3(_3605, _3606, _3607), _3013.w);
    }
    else
    {
        _3594 = _3013;
    }
    bool _3644;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3644 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3644 = false;
    }
    vec4 _3645;
    if (_3644)
    {
        _3645 = vec4(0.0, 0.0, 0.0, _3594.w);
    }
    else
    {
        _3645 = _3594;
    }
    vec4 _3672;
    if (_3023)
    {
        vec3 _3721 = clamp(_3014.xyz, vec3(0.0), vec3(1.0));
        vec3 _3689 = _3721 * 12.9200000762939453125;
        vec3 _3693 = (pow(_3721, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3683;
        if (_3721.x <= 0.003130800090730190277099609375)
        {
            _3683 = _3689.x;
        }
        else
        {
            _3683 = _3693.x;
        }
        float _3684;
        if (_3721.y <= 0.003130800090730190277099609375)
        {
            _3684 = _3689.y;
        }
        else
        {
            _3684 = _3693.y;
        }
        float _3685;
        if (_3721.z <= 0.003130800090730190277099609375)
        {
            _3685 = _3689.z;
        }
        else
        {
            _3685 = _3693.z;
        }
        _3672 = vec4(vec3(_3683, _3684, _3685), _3014.w);
    }
    else
    {
        _3672 = _3014;
    }
    bool _3722;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3722 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3722 = false;
    }
    vec4 _3723;
    if (_3722)
    {
        _3723 = vec4(0.0, 0.0, 0.0, _3672.w);
    }
    else
    {
        _3723 = _3672;
    }
    if (lit)
    {
        _3010 = _207;
    }
    else
    {
        _3010 = vDiffuse;
    }
    vec4 _3750;
    if (STAGES > 0)
    {
        int _3790 = S0_COLOR_ARG1 & 15;
        vec4 _3787;
        if (_3790 == 0)
        {
            _3787 = _3010;
        }
        else
        {
            if (_3790 == 2)
            {
                _3787 = _3489;
            }
            else
            {
                if (_3790 == 3)
                {
                    _3787 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3787 = _3010;
                }
            }
        }
        int _3807 = S0_COLOR_ARG2 & 15;
        vec4 _3804;
        if (_3807 == 0)
        {
            _3804 = _3010;
        }
        else
        {
            if (_3807 == 2)
            {
                _3804 = _3489;
            }
            else
            {
                if (_3807 == 3)
                {
                    _3804 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3804 = _3010;
                }
            }
        }
        vec4 _3821;
        if (S0_COLOR_OP == 2)
        {
            _3821 = _3787;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3821 = _3804;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3821 = _3787 * _3804;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3821 = (_3787 * _3804) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3821 = _3787 + _3804;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3821 = mix(_3804, _3787, vec4(_3489.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3821 = mix(_3804, _3787, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3821 = mix(_3804, _3787, vec4(_3010.w));
                                    }
                                    else
                                    {
                                        _3821 = _3010;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3873 = S0_ALPHA_ARG1 & 15;
        vec4 _3870;
        if (_3873 == 0)
        {
            _3870 = _3010;
        }
        else
        {
            if (_3873 == 2)
            {
                _3870 = _3489;
            }
            else
            {
                if (_3873 == 3)
                {
                    _3870 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3870 = _3010;
                }
            }
        }
        int _3890 = S0_ALPHA_ARG2 & 15;
        vec4 _3887;
        if (_3890 == 0)
        {
            _3887 = _3010;
        }
        else
        {
            if (_3890 == 2)
            {
                _3887 = _3489;
            }
            else
            {
                if (_3890 == 3)
                {
                    _3887 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3887 = _3010;
                }
            }
        }
        vec4 _3904;
        if (S0_ALPHA_OP == 2)
        {
            _3904 = _3870;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3904 = _3887;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3904 = _3870 * _3887;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3904 = (_3870 * _3887) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3904 = _3870 + _3887;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3904 = mix(_3887, _3870, vec4(_3489.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3904 = mix(_3887, _3870, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3904 = mix(_3887, _3870, vec4(_3010.w));
                                    }
                                    else
                                    {
                                        _3904 = _3010;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3750 = vec4(_3821.xyz, _3904.w);
    }
    else
    {
        _3750 = _3010;
    }
    if (STAGES > 1)
    {
        int _3967 = S1_COLOR_ARG1 & 15;
        vec4 _3964;
        if (_3967 == 0)
        {
            _3964 = _3010;
        }
        else
        {
            if (_3967 == 2)
            {
                _3964 = _3567;
            }
            else
            {
                if (_3967 == 3)
                {
                    _3964 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3964 = _3750;
                }
            }
        }
        int _3984 = S1_COLOR_ARG2 & 15;
        vec4 _3981;
        if (_3984 == 0)
        {
            _3981 = _3010;
        }
        else
        {
            if (_3984 == 2)
            {
                _3981 = _3567;
            }
            else
            {
                if (_3984 == 3)
                {
                    _3981 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3981 = _3750;
                }
            }
        }
        vec4 _3998;
        if (S1_COLOR_OP == 2)
        {
            _3998 = _3964;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3998 = _3981;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3998 = _3964 * _3981;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3998 = (_3964 * _3981) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3998 = _3964 + _3981;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3998 = mix(_3981, _3964, vec4(_3567.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3998 = mix(_3981, _3964, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3998 = mix(_3981, _3964, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _3998 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4050 = S1_ALPHA_ARG1 & 15;
        vec4 _4047;
        if (_4050 == 0)
        {
            _4047 = _3010;
        }
        else
        {
            if (_4050 == 2)
            {
                _4047 = _3567;
            }
            else
            {
                if (_4050 == 3)
                {
                    _4047 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4047 = _3750;
                }
            }
        }
        int _4067 = S1_ALPHA_ARG2 & 15;
        vec4 _4064;
        if (_4067 == 0)
        {
            _4064 = _3010;
        }
        else
        {
            if (_4067 == 2)
            {
                _4064 = _3567;
            }
            else
            {
                if (_4067 == 3)
                {
                    _4064 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4064 = _3750;
                }
            }
        }
        vec4 _4081;
        if (S1_ALPHA_OP == 2)
        {
            _4081 = _4047;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4081 = _4064;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4081 = _4047 * _4064;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4081 = (_4047 * _4064) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4081 = _4047 + _4064;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4081 = mix(_4064, _4047, vec4(_3567.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4081 = mix(_4064, _4047, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4081 = mix(_4064, _4047, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _4081 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3750 = vec4(_3998.xyz, _4081.w);
    }
    if (STAGES > 2)
    {
        int _4144 = S2_COLOR_ARG1 & 15;
        vec4 _4141;
        if (_4144 == 0)
        {
            _4141 = _3010;
        }
        else
        {
            if (_4144 == 2)
            {
                _4141 = _3645;
            }
            else
            {
                if (_4144 == 3)
                {
                    _4141 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4141 = _3750;
                }
            }
        }
        int _4161 = S2_COLOR_ARG2 & 15;
        vec4 _4158;
        if (_4161 == 0)
        {
            _4158 = _3010;
        }
        else
        {
            if (_4161 == 2)
            {
                _4158 = _3645;
            }
            else
            {
                if (_4161 == 3)
                {
                    _4158 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4158 = _3750;
                }
            }
        }
        vec4 _4175;
        if (S2_COLOR_OP == 2)
        {
            _4175 = _4141;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4175 = _4158;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4175 = _4141 * _4158;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4175 = (_4141 * _4158) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4175 = _4141 + _4158;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4175 = mix(_4158, _4141, vec4(_3645.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4175 = mix(_4158, _4141, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4175 = mix(_4158, _4141, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _4175 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4227 = S2_ALPHA_ARG1 & 15;
        vec4 _4224;
        if (_4227 == 0)
        {
            _4224 = _3010;
        }
        else
        {
            if (_4227 == 2)
            {
                _4224 = _3645;
            }
            else
            {
                if (_4227 == 3)
                {
                    _4224 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4224 = _3750;
                }
            }
        }
        int _4244 = S2_ALPHA_ARG2 & 15;
        vec4 _4241;
        if (_4244 == 0)
        {
            _4241 = _3010;
        }
        else
        {
            if (_4244 == 2)
            {
                _4241 = _3645;
            }
            else
            {
                if (_4244 == 3)
                {
                    _4241 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4241 = _3750;
                }
            }
        }
        vec4 _4258;
        if (S2_ALPHA_OP == 2)
        {
            _4258 = _4224;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4258 = _4241;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4258 = _4224 * _4241;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4258 = (_4224 * _4241) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4258 = _4224 + _4241;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4258 = mix(_4241, _4224, vec4(_3645.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4258 = mix(_4241, _4224, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4258 = mix(_4241, _4224, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _4258 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3750 = vec4(_4175.xyz, _4258.w);
    }
    if (STAGES > 3)
    {
        int _4321 = S3_COLOR_ARG1 & 15;
        vec4 _4318;
        if (_4321 == 0)
        {
            _4318 = _3010;
        }
        else
        {
            if (_4321 == 2)
            {
                _4318 = _3723;
            }
            else
            {
                if (_4321 == 3)
                {
                    _4318 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4318 = _3750;
                }
            }
        }
        int _4338 = S3_COLOR_ARG2 & 15;
        vec4 _4335;
        if (_4338 == 0)
        {
            _4335 = _3010;
        }
        else
        {
            if (_4338 == 2)
            {
                _4335 = _3723;
            }
            else
            {
                if (_4338 == 3)
                {
                    _4335 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4335 = _3750;
                }
            }
        }
        vec4 _4352;
        if (S3_COLOR_OP == 2)
        {
            _4352 = _4318;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4352 = _4335;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4352 = _4318 * _4335;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4352 = (_4318 * _4335) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4352 = _4318 + _4335;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4352 = mix(_4335, _4318, vec4(_3723.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4352 = mix(_4335, _4318, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4352 = mix(_4335, _4318, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _4352 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4404 = S3_ALPHA_ARG1 & 15;
        vec4 _4401;
        if (_4404 == 0)
        {
            _4401 = _3010;
        }
        else
        {
            if (_4404 == 2)
            {
                _4401 = _3723;
            }
            else
            {
                if (_4404 == 3)
                {
                    _4401 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4401 = _3750;
                }
            }
        }
        int _4421 = S3_ALPHA_ARG2 & 15;
        vec4 _4418;
        if (_4421 == 0)
        {
            _4418 = _3010;
        }
        else
        {
            if (_4421 == 2)
            {
                _4418 = _3723;
            }
            else
            {
                if (_4421 == 3)
                {
                    _4418 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4418 = _3750;
                }
            }
        }
        vec4 _4435;
        if (S3_ALPHA_OP == 2)
        {
            _4435 = _4401;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4435 = _4418;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4435 = _4401 * _4418;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4435 = (_4401 * _4418) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4435 = _4401 + _4418;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4435 = mix(_4418, _4401, vec4(_3723.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4435 = mix(_4418, _4401, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4435 = mix(_4418, _4401, vec4(_3750.w));
                                    }
                                    else
                                    {
                                        _4435 = _3750;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3750 = vec4(_4352.xyz, _4435.w);
    }
    vec4 _8561 = _3750;
    vec4 _8562 = _3750;
    vec4 _8563 = _3750;
    if (lit)
    {
        vec4 _3190 = vec4(0.0, 0.0, 0.0, _2962);
        vec4 _4484;
        if (STAGES > 0)
        {
            int _4524 = S0_COLOR_ARG1 & 15;
            vec4 _4521;
            if (_4524 == 0)
            {
                _4521 = _3190;
            }
            else
            {
                if (_4524 == 2)
                {
                    _4521 = _3489;
                }
                else
                {
                    if (_4524 == 3)
                    {
                        _4521 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4521 = _3190;
                    }
                }
            }
            int _4541 = S0_COLOR_ARG2 & 15;
            vec4 _4538;
            if (_4541 == 0)
            {
                _4538 = _3190;
            }
            else
            {
                if (_4541 == 2)
                {
                    _4538 = _3489;
                }
                else
                {
                    if (_4541 == 3)
                    {
                        _4538 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4538 = _3190;
                    }
                }
            }
            vec4 _4555;
            if (S0_COLOR_OP == 2)
            {
                _4555 = _4521;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4555 = _4538;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4555 = _4521 * _4538;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4555 = (_4521 * _4538) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4555 = _4521 + _4538;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4555 = mix(_4538, _4521, vec4(_3489.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4555 = mix(_4538, _4521, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4555 = mix(_4538, _4521, vec4(_2962));
                                        }
                                        else
                                        {
                                            _4555 = _3190;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4607 = S0_ALPHA_ARG1 & 15;
            vec4 _4604;
            if (_4607 == 0)
            {
                _4604 = _3190;
            }
            else
            {
                if (_4607 == 2)
                {
                    _4604 = _3489;
                }
                else
                {
                    if (_4607 == 3)
                    {
                        _4604 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4604 = _3190;
                    }
                }
            }
            int _4624 = S0_ALPHA_ARG2 & 15;
            vec4 _4621;
            if (_4624 == 0)
            {
                _4621 = _3190;
            }
            else
            {
                if (_4624 == 2)
                {
                    _4621 = _3489;
                }
                else
                {
                    if (_4624 == 3)
                    {
                        _4621 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4621 = _3190;
                    }
                }
            }
            vec4 _4638;
            if (S0_ALPHA_OP == 2)
            {
                _4638 = _4604;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4638 = _4621;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4638 = _4604 * _4621;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4638 = (_4604 * _4621) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4638 = _4604 + _4621;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4638 = mix(_4621, _4604, vec4(_3489.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4638 = mix(_4621, _4604, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4638 = mix(_4621, _4604, vec4(_2962));
                                        }
                                        else
                                        {
                                            _4638 = _3190;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4484 = vec4(_4555.xyz, _4638.w);
        }
        else
        {
            _4484 = _3190;
        }
        if (STAGES > 1)
        {
            int _4701 = S1_COLOR_ARG1 & 15;
            vec4 _4698;
            if (_4701 == 0)
            {
                _4698 = _3190;
            }
            else
            {
                if (_4701 == 2)
                {
                    _4698 = _3567;
                }
                else
                {
                    if (_4701 == 3)
                    {
                        _4698 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4698 = _4484;
                    }
                }
            }
            int _4718 = S1_COLOR_ARG2 & 15;
            vec4 _4715;
            if (_4718 == 0)
            {
                _4715 = _3190;
            }
            else
            {
                if (_4718 == 2)
                {
                    _4715 = _3567;
                }
                else
                {
                    if (_4718 == 3)
                    {
                        _4715 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4715 = _4484;
                    }
                }
            }
            vec4 _4732;
            if (S1_COLOR_OP == 2)
            {
                _4732 = _4698;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4732 = _4715;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4732 = _4698 * _4715;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4732 = (_4698 * _4715) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4732 = _4698 + _4715;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4732 = mix(_4715, _4698, vec4(_3567.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4732 = mix(_4715, _4698, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4732 = mix(_4715, _4698, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _4732 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4784 = S1_ALPHA_ARG1 & 15;
            vec4 _4781;
            if (_4784 == 0)
            {
                _4781 = _3190;
            }
            else
            {
                if (_4784 == 2)
                {
                    _4781 = _3567;
                }
                else
                {
                    if (_4784 == 3)
                    {
                        _4781 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4781 = _4484;
                    }
                }
            }
            int _4801 = S1_ALPHA_ARG2 & 15;
            vec4 _4798;
            if (_4801 == 0)
            {
                _4798 = _3190;
            }
            else
            {
                if (_4801 == 2)
                {
                    _4798 = _3567;
                }
                else
                {
                    if (_4801 == 3)
                    {
                        _4798 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4798 = _4484;
                    }
                }
            }
            vec4 _4815;
            if (S1_ALPHA_OP == 2)
            {
                _4815 = _4781;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4815 = _4798;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4815 = _4781 * _4798;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4815 = (_4781 * _4798) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4815 = _4781 + _4798;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4815 = mix(_4798, _4781, vec4(_3567.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4815 = mix(_4798, _4781, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4815 = mix(_4798, _4781, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _4815 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4484 = vec4(_4732.xyz, _4815.w);
        }
        if (STAGES > 2)
        {
            int _4878 = S2_COLOR_ARG1 & 15;
            vec4 _4875;
            if (_4878 == 0)
            {
                _4875 = _3190;
            }
            else
            {
                if (_4878 == 2)
                {
                    _4875 = _3645;
                }
                else
                {
                    if (_4878 == 3)
                    {
                        _4875 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4875 = _4484;
                    }
                }
            }
            int _4895 = S2_COLOR_ARG2 & 15;
            vec4 _4892;
            if (_4895 == 0)
            {
                _4892 = _3190;
            }
            else
            {
                if (_4895 == 2)
                {
                    _4892 = _3645;
                }
                else
                {
                    if (_4895 == 3)
                    {
                        _4892 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4892 = _4484;
                    }
                }
            }
            vec4 _4909;
            if (S2_COLOR_OP == 2)
            {
                _4909 = _4875;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4909 = _4892;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4909 = _4875 * _4892;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4909 = (_4875 * _4892) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4909 = _4875 + _4892;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4909 = mix(_4892, _4875, vec4(_3645.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4909 = mix(_4892, _4875, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4909 = mix(_4892, _4875, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _4909 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4961 = S2_ALPHA_ARG1 & 15;
            vec4 _4958;
            if (_4961 == 0)
            {
                _4958 = _3190;
            }
            else
            {
                if (_4961 == 2)
                {
                    _4958 = _3645;
                }
                else
                {
                    if (_4961 == 3)
                    {
                        _4958 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4958 = _4484;
                    }
                }
            }
            int _4978 = S2_ALPHA_ARG2 & 15;
            vec4 _4975;
            if (_4978 == 0)
            {
                _4975 = _3190;
            }
            else
            {
                if (_4978 == 2)
                {
                    _4975 = _3645;
                }
                else
                {
                    if (_4978 == 3)
                    {
                        _4975 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4975 = _4484;
                    }
                }
            }
            vec4 _4992;
            if (S2_ALPHA_OP == 2)
            {
                _4992 = _4958;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4992 = _4975;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4992 = _4958 * _4975;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4992 = (_4958 * _4975) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4992 = _4958 + _4975;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4992 = mix(_4975, _4958, vec4(_3645.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4992 = mix(_4975, _4958, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4992 = mix(_4975, _4958, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _4992 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4484 = vec4(_4909.xyz, _4992.w);
        }
        if (STAGES > 3)
        {
            int _5055 = S3_COLOR_ARG1 & 15;
            vec4 _5052;
            if (_5055 == 0)
            {
                _5052 = _3190;
            }
            else
            {
                if (_5055 == 2)
                {
                    _5052 = _3723;
                }
                else
                {
                    if (_5055 == 3)
                    {
                        _5052 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5052 = _4484;
                    }
                }
            }
            int _5072 = S3_COLOR_ARG2 & 15;
            vec4 _5069;
            if (_5072 == 0)
            {
                _5069 = _3190;
            }
            else
            {
                if (_5072 == 2)
                {
                    _5069 = _3723;
                }
                else
                {
                    if (_5072 == 3)
                    {
                        _5069 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5069 = _4484;
                    }
                }
            }
            vec4 _5086;
            if (S3_COLOR_OP == 2)
            {
                _5086 = _5052;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5086 = _5069;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5086 = _5052 * _5069;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5086 = (_5052 * _5069) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5086 = _5052 + _5069;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5086 = mix(_5069, _5052, vec4(_3723.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5086 = mix(_5069, _5052, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5086 = mix(_5069, _5052, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _5086 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5138 = S3_ALPHA_ARG1 & 15;
            vec4 _5135;
            if (_5138 == 0)
            {
                _5135 = _3190;
            }
            else
            {
                if (_5138 == 2)
                {
                    _5135 = _3723;
                }
                else
                {
                    if (_5138 == 3)
                    {
                        _5135 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5135 = _4484;
                    }
                }
            }
            int _5155 = S3_ALPHA_ARG2 & 15;
            vec4 _5152;
            if (_5155 == 0)
            {
                _5152 = _3190;
            }
            else
            {
                if (_5155 == 2)
                {
                    _5152 = _3723;
                }
                else
                {
                    if (_5155 == 3)
                    {
                        _5152 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5152 = _4484;
                    }
                }
            }
            vec4 _5169;
            if (S3_ALPHA_OP == 2)
            {
                _5169 = _5135;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5169 = _5152;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5169 = _5135 * _5152;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5169 = (_5135 * _5152) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5169 = _5135 + _5152;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5169 = mix(_5152, _5135, vec4(_3723.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5169 = mix(_5152, _5135, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5169 = mix(_5152, _5135, vec4(_4484.w));
                                        }
                                        else
                                        {
                                            _5169 = _4484;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4484 = vec4(_5086.xyz, _5169.w);
        }
        _8562 = _4484;
        vec4 _5219;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5219 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2962);
                break;
            }
            _5219 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2962);
            break;
        } while(false);
        vec4 _5263;
        if (STAGES > 0)
        {
            int _5303 = S0_COLOR_ARG1 & 15;
            vec4 _5300;
            if (_5303 == 0)
            {
                _5300 = _5219;
            }
            else
            {
                if (_5303 == 2)
                {
                    _5300 = _3489;
                }
                else
                {
                    if (_5303 == 3)
                    {
                        _5300 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5300 = _5219;
                    }
                }
            }
            int _5320 = S0_COLOR_ARG2 & 15;
            vec4 _5317;
            if (_5320 == 0)
            {
                _5317 = _5219;
            }
            else
            {
                if (_5320 == 2)
                {
                    _5317 = _3489;
                }
                else
                {
                    if (_5320 == 3)
                    {
                        _5317 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5317 = _5219;
                    }
                }
            }
            vec4 _5334;
            if (S0_COLOR_OP == 2)
            {
                _5334 = _5300;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5334 = _5317;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5334 = _5300 * _5317;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5334 = (_5300 * _5317) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5334 = _5300 + _5317;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5334 = mix(_5317, _5300, vec4(_3489.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5334 = mix(_5317, _5300, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5334 = mix(_5317, _5300, vec4(_5219.w));
                                        }
                                        else
                                        {
                                            _5334 = _5219;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5386 = S0_ALPHA_ARG1 & 15;
            vec4 _5383;
            if (_5386 == 0)
            {
                _5383 = _5219;
            }
            else
            {
                if (_5386 == 2)
                {
                    _5383 = _3489;
                }
                else
                {
                    if (_5386 == 3)
                    {
                        _5383 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5383 = _5219;
                    }
                }
            }
            int _5403 = S0_ALPHA_ARG2 & 15;
            vec4 _5400;
            if (_5403 == 0)
            {
                _5400 = _5219;
            }
            else
            {
                if (_5403 == 2)
                {
                    _5400 = _3489;
                }
                else
                {
                    if (_5403 == 3)
                    {
                        _5400 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5400 = _5219;
                    }
                }
            }
            vec4 _5417;
            if (S0_ALPHA_OP == 2)
            {
                _5417 = _5383;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5417 = _5400;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5417 = _5383 * _5400;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5417 = (_5383 * _5400) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5417 = _5383 + _5400;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5417 = mix(_5400, _5383, vec4(_3489.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5417 = mix(_5400, _5383, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5417 = mix(_5400, _5383, vec4(_5219.w));
                                        }
                                        else
                                        {
                                            _5417 = _5219;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5263 = vec4(_5334.xyz, _5417.w);
        }
        else
        {
            _5263 = _5219;
        }
        if (STAGES > 1)
        {
            int _5480 = S1_COLOR_ARG1 & 15;
            vec4 _5477;
            if (_5480 == 0)
            {
                _5477 = _5219;
            }
            else
            {
                if (_5480 == 2)
                {
                    _5477 = _3567;
                }
                else
                {
                    if (_5480 == 3)
                    {
                        _5477 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5477 = _5263;
                    }
                }
            }
            int _5497 = S1_COLOR_ARG2 & 15;
            vec4 _5494;
            if (_5497 == 0)
            {
                _5494 = _5219;
            }
            else
            {
                if (_5497 == 2)
                {
                    _5494 = _3567;
                }
                else
                {
                    if (_5497 == 3)
                    {
                        _5494 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5494 = _5263;
                    }
                }
            }
            vec4 _5511;
            if (S1_COLOR_OP == 2)
            {
                _5511 = _5477;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5511 = _5494;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5511 = _5477 * _5494;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5511 = (_5477 * _5494) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5511 = _5477 + _5494;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5511 = mix(_5494, _5477, vec4(_3567.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5511 = mix(_5494, _5477, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5511 = mix(_5494, _5477, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5511 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5563 = S1_ALPHA_ARG1 & 15;
            vec4 _5560;
            if (_5563 == 0)
            {
                _5560 = _5219;
            }
            else
            {
                if (_5563 == 2)
                {
                    _5560 = _3567;
                }
                else
                {
                    if (_5563 == 3)
                    {
                        _5560 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5560 = _5263;
                    }
                }
            }
            int _5580 = S1_ALPHA_ARG2 & 15;
            vec4 _5577;
            if (_5580 == 0)
            {
                _5577 = _5219;
            }
            else
            {
                if (_5580 == 2)
                {
                    _5577 = _3567;
                }
                else
                {
                    if (_5580 == 3)
                    {
                        _5577 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5577 = _5263;
                    }
                }
            }
            vec4 _5594;
            if (S1_ALPHA_OP == 2)
            {
                _5594 = _5560;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5594 = _5577;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5594 = _5560 * _5577;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5594 = (_5560 * _5577) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5594 = _5560 + _5577;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5594 = mix(_5577, _5560, vec4(_3567.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5594 = mix(_5577, _5560, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5594 = mix(_5577, _5560, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5594 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5263 = vec4(_5511.xyz, _5594.w);
        }
        if (STAGES > 2)
        {
            int _5657 = S2_COLOR_ARG1 & 15;
            vec4 _5654;
            if (_5657 == 0)
            {
                _5654 = _5219;
            }
            else
            {
                if (_5657 == 2)
                {
                    _5654 = _3645;
                }
                else
                {
                    if (_5657 == 3)
                    {
                        _5654 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5654 = _5263;
                    }
                }
            }
            int _5674 = S2_COLOR_ARG2 & 15;
            vec4 _5671;
            if (_5674 == 0)
            {
                _5671 = _5219;
            }
            else
            {
                if (_5674 == 2)
                {
                    _5671 = _3645;
                }
                else
                {
                    if (_5674 == 3)
                    {
                        _5671 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5671 = _5263;
                    }
                }
            }
            vec4 _5688;
            if (S2_COLOR_OP == 2)
            {
                _5688 = _5654;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5688 = _5671;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5688 = _5654 * _5671;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5688 = (_5654 * _5671) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5688 = _5654 + _5671;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5688 = mix(_5671, _5654, vec4(_3645.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5688 = mix(_5671, _5654, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5688 = mix(_5671, _5654, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5688 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5740 = S2_ALPHA_ARG1 & 15;
            vec4 _5737;
            if (_5740 == 0)
            {
                _5737 = _5219;
            }
            else
            {
                if (_5740 == 2)
                {
                    _5737 = _3645;
                }
                else
                {
                    if (_5740 == 3)
                    {
                        _5737 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5737 = _5263;
                    }
                }
            }
            int _5757 = S2_ALPHA_ARG2 & 15;
            vec4 _5754;
            if (_5757 == 0)
            {
                _5754 = _5219;
            }
            else
            {
                if (_5757 == 2)
                {
                    _5754 = _3645;
                }
                else
                {
                    if (_5757 == 3)
                    {
                        _5754 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5754 = _5263;
                    }
                }
            }
            vec4 _5771;
            if (S2_ALPHA_OP == 2)
            {
                _5771 = _5737;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5771 = _5754;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5771 = _5737 * _5754;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5771 = (_5737 * _5754) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5771 = _5737 + _5754;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5771 = mix(_5754, _5737, vec4(_3645.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5771 = mix(_5754, _5737, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5771 = mix(_5754, _5737, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5771 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5263 = vec4(_5688.xyz, _5771.w);
        }
        if (STAGES > 3)
        {
            int _5834 = S3_COLOR_ARG1 & 15;
            vec4 _5831;
            if (_5834 == 0)
            {
                _5831 = _5219;
            }
            else
            {
                if (_5834 == 2)
                {
                    _5831 = _3723;
                }
                else
                {
                    if (_5834 == 3)
                    {
                        _5831 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5831 = _5263;
                    }
                }
            }
            int _5851 = S3_COLOR_ARG2 & 15;
            vec4 _5848;
            if (_5851 == 0)
            {
                _5848 = _5219;
            }
            else
            {
                if (_5851 == 2)
                {
                    _5848 = _3723;
                }
                else
                {
                    if (_5851 == 3)
                    {
                        _5848 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5848 = _5263;
                    }
                }
            }
            vec4 _5865;
            if (S3_COLOR_OP == 2)
            {
                _5865 = _5831;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5865 = _5848;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5865 = _5831 * _5848;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5865 = (_5831 * _5848) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5865 = _5831 + _5848;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5865 = mix(_5848, _5831, vec4(_3723.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5865 = mix(_5848, _5831, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5865 = mix(_5848, _5831, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5865 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5917 = S3_ALPHA_ARG1 & 15;
            vec4 _5914;
            if (_5917 == 0)
            {
                _5914 = _5219;
            }
            else
            {
                if (_5917 == 2)
                {
                    _5914 = _3723;
                }
                else
                {
                    if (_5917 == 3)
                    {
                        _5914 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5914 = _5263;
                    }
                }
            }
            int _5934 = S3_ALPHA_ARG2 & 15;
            vec4 _5931;
            if (_5934 == 0)
            {
                _5931 = _5219;
            }
            else
            {
                if (_5934 == 2)
                {
                    _5931 = _3723;
                }
                else
                {
                    if (_5934 == 3)
                    {
                        _5931 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5931 = _5263;
                    }
                }
            }
            vec4 _5948;
            if (S3_ALPHA_OP == 2)
            {
                _5948 = _5914;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5948 = _5931;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5948 = _5914 * _5931;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5948 = (_5914 * _5931) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5948 = _5914 + _5931;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5948 = mix(_5931, _5914, vec4(_3723.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5948 = mix(_5931, _5914, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5948 = mix(_5931, _5914, vec4(_5263.w));
                                        }
                                        else
                                        {
                                            _5948 = _5263;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5263 = vec4(_5865.xyz, _5948.w);
        }
        _8563 = _5263;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8561.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8568 = _8561;
    vec4 _8569 = _8562;
    vec4 _8570 = _8563;
    vec4 _5998;
    do
    {
        float _6147;
        if (vView.w != 0.0)
        {
            _6147 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6147 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6172 = clamp(_8568.xyz, vec3(0.0), vec3(1.0));
            vec3 _6020 = _6172 * clamp(_8568.w, 0.0, 1.0);
            vec3 _6178 = abs(_6020);
            vec3 _6180 = _6178 * vec3(0.077399380505084991455078125);
            vec3 _6185 = pow((_6178 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6173;
            if (_6178.x <= 0.040449999272823333740234375)
            {
                _6173 = _6180.x;
            }
            else
            {
                _6173 = _6185.x;
            }
            float _6174;
            if (_6178.y <= 0.040449999272823333740234375)
            {
                _6174 = _6180.y;
            }
            else
            {
                _6174 = _6185.y;
            }
            float _6175;
            if (_6178.z <= 0.040449999272823333740234375)
            {
                _6175 = _6180.z;
            }
            else
            {
                _6175 = _6185.z;
            }
            vec3 _6220 = abs(_6172);
            vec3 _6222 = _6220 * vec3(0.077399380505084991455078125);
            vec3 _6227 = pow((_6220 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6215;
            if (_6220.x <= 0.040449999272823333740234375)
            {
                _6215 = _6222.x;
            }
            else
            {
                _6215 = _6227.x;
            }
            float _6216;
            if (_6220.y <= 0.040449999272823333740234375)
            {
                _6216 = _6222.y;
            }
            else
            {
                _6216 = _6227.y;
            }
            float _6217;
            if (_6220.z <= 0.040449999272823333740234375)
            {
                _6217 = _6222.z;
            }
            else
            {
                _6217 = _6227.z;
            }
            _5998 = vec4(min((vec3(ivec3(sign(_6020))) * vec3(_6173, _6174, _6175)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6172))) * vec3(_6215, _6216, _6217)) * _6147, 1.0);
            break;
        }
        vec3 _6259 = clamp(_8568.xyz, vec3(0.0), vec3(1.0));
        vec3 _6265 = abs(_6259);
        vec3 _6267 = _6265 * vec3(0.077399380505084991455078125);
        vec3 _6272 = pow((_6265 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6260;
        if (_6265.x <= 0.040449999272823333740234375)
        {
            _6260 = _6267.x;
        }
        else
        {
            _6260 = _6272.x;
        }
        float _6261;
        if (_6265.y <= 0.040449999272823333740234375)
        {
            _6261 = _6267.y;
        }
        else
        {
            _6261 = _6272.y;
        }
        float _6262;
        if (_6265.z <= 0.040449999272823333740234375)
        {
            _6262 = _6267.z;
        }
        else
        {
            _6262 = _6272.z;
        }
        vec3 _6301 = vec3(ivec3(sign(_6259))) * vec3(_6260, _6261, _6262);
        vec3 _5999;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6304 = clamp(_8569.xyz, vec3(0.0), vec3(1.0));
            vec3 _6310 = abs(_6304);
            vec3 _6312 = _6310 * vec3(0.077399380505084991455078125);
            vec3 _6317 = pow((_6310 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6305;
            if (_6310.x <= 0.040449999272823333740234375)
            {
                _6305 = _6312.x;
            }
            else
            {
                _6305 = _6317.x;
            }
            float _6306;
            if (_6310.y <= 0.040449999272823333740234375)
            {
                _6306 = _6312.y;
            }
            else
            {
                _6306 = _6317.y;
            }
            float _6307;
            if (_6310.z <= 0.040449999272823333740234375)
            {
                _6307 = _6312.z;
            }
            else
            {
                _6307 = _6317.z;
            }
            vec3 _6346 = vec3(ivec3(sign(_6304))) * vec3(_6305, _6306, _6307);
            vec3 _6048 = normalize(-vView.xyz);
            float _6052 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6000 = vec3(0.0);
            vec3 _6001 = vec3(0.0);
            float _6002 = 1.0;
            int _6003 = 0;
            vec3 _6349 = clamp(_8570.xyz, vec3(0.0), vec3(1.0));
            vec3 _6355 = abs(_6349);
            vec3 _6357 = _6355 * vec3(0.077399380505084991455078125);
            vec3 _6362 = pow((_6355 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6350;
            if (_6355.x <= 0.040449999272823333740234375)
            {
                _6350 = _6357.x;
            }
            else
            {
                _6350 = _6362.x;
            }
            float _6351;
            if (_6355.y <= 0.040449999272823333740234375)
            {
                _6351 = _6357.y;
            }
            else
            {
                _6351 = _6362.y;
            }
            float _6352;
            if (_6355.z <= 0.040449999272823333740234375)
            {
                _6352 = _6357.z;
            }
            else
            {
                _6352 = _6362.z;
            }
            vec3 _6391 = vec3(ivec3(sign(_6349))) * vec3(_6350, _6351, _6352);
            float _6004;
            float _6406;
            bool _6410;
            float _6411;
            float _6561;
            bool _6562;
            float _6591;
            bool _6604;
            bool _6606;
            float _6607;
            float _6699;
            bool _6718;
            int _6719;
            float _6720;
            float _6805;
            bool _6806;
            float _6850;
            bool _6851;
            float _6880;
            bool _6921;
            int _6922;
            float _6923;
            float _7008;
            bool _7009;
            float _7053;
            bool _7054;
            float _7083;
            float _7125;
            float _7142;
            bool _7143;
            float _7243;
            float _7265;
            float _7287;
            float _7309;
            float _7331;
            vec4 _7352;
            vec4 _7353;
            vec4 _7354;
            vec4 _7355;
            float _7554;
            float _7628;
            float _7650;
            float _7672;
            float _7689;
            bool _7690;
            float _7790;
            float _7812;
            float _7834;
            float _7856;
            float _7878;
            vec4 _7899;
            vec4 _7900;
            vec4 _7901;
            vec4 _7902;
            float _8101;
            float _8175;
            float _8197;
            float _8219;
            float _8220;
            vec3 _8221;
            vec2 _8482;
            float _8483;
            int _8484;
            float _8485;
            float _8486;
            vec2 _8509;
            float _8510;
            int _8511;
            float _8512;
            float _8513;
            vec4 _8578;
            float _8579;
            float _8580;
            vec4 _8599;
            float _8600;
            float _8601;
            for (;;)
            {
                if (!(_6003 < 10))
                {
                    break;
                }
                if (_6003 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6003].shadow.x > 0.5)
                {
                    do
                    {
                        int _6419 = int(SceneLights_1.gObjectLights.data[_6003].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6003].shadow.y <= 0.0)
                        {
                            _6406 = 1.0;
                            break;
                        }
                        float _6409 = 0.0;
                        if (_6419 == 16)
                        {
                            _6603 = false;
                            do
                            {
                                int _6615 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6409 = 0.0;
                                int _6605 = 0;
                                for (;;)
                                {
                                    bool _6623_ladder_break = false;
                                    do
                                    {
                                        if (!(_6605 < 4))
                                        {
                                            _6623_ladder_break = true;
                                            break;
                                        }
                                        if (_6605 >= _6615)
                                        {
                                            _6623_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6699 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6605].xyz);
                                        }
                                        else
                                        {
                                            _6699 = vView.z;
                                        }
                                        if (_6699 > DeferredShadows_1.gCascadeSplit[_6605])
                                        {
                                            _6606 = true;
                                        }
                                        else
                                        {
                                            int _6727 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6806 = true;
                                                }
                                                else
                                                {
                                                    _6806 = DeferredShadows_1.gCascadeTexel[_6605] <= 0.0;
                                                }
                                                if (_6806)
                                                {
                                                    _6805 = 1.0;
                                                    break;
                                                }
                                                _6805 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6605]);
                                                break;
                                            } while(false);
                                            if (_6727 >= 3)
                                            {
                                                _6718 = _6727 <= 5;
                                            }
                                            else
                                            {
                                                _6718 = false;
                                            }
                                            if (_6718)
                                            {
                                                _6719 = clamp(int(floor((((float(3 + (2 * (_6727 - 3))) * _6805) - 1.0) * 0.5) + 0.5)), 1, _6727 + (-2)) + 2;
                                                _6720 = 1.0;
                                            }
                                            else
                                            {
                                                _6719 = _6727;
                                                _6720 = _6805;
                                            }
                                            do
                                            {
                                                if (_6719 == 1)
                                                {
                                                    _6850 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6719 == 2)
                                                {
                                                    _6851 = true;
                                                }
                                                else
                                                {
                                                    _6851 = _6719 == 6;
                                                }
                                                if (_6851)
                                                {
                                                    _6850 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6719 >= 3)
                                                {
                                                    _6851 = _6719 <= 5;
                                                }
                                                else
                                                {
                                                    _6851 = false;
                                                }
                                                if (_6851)
                                                {
                                                    _6850 = float(_6719 - 3) + 1.5;
                                                    break;
                                                }
                                                _6850 = 0.0;
                                                break;
                                            } while(false);
                                            float _6743 = _6720;
                                            float _6744 = _6850 * _6743;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6880 = max(1.0, _6744);
                                            }
                                            else
                                            {
                                                _6880 = 1.0;
                                            }
                                            vec3 _6752 = vView.xyz + (_2926 * ((SceneLights_1.gObjectLights.data[_6003].shadow.z * _6880) * DeferredShadows_1.gCascadeTexel[_6605]));
                                            int _6894 = _6605 * 4;
                                            vec3 _6920 = (((DeferredShadows_1.gCascadeMatrix.data[_6894].xyz * _6752.x) + (DeferredShadows_1.gCascadeMatrix.data[_6894 + 1].xyz * _6752.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6894 + 2].xyz * _6752.z)) + DeferredShadows_1.gCascadeMatrix.data[_6894 + 3].xyz;
                                            float _6758 = (_6744 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6759 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6761 = 1.0 - _6759;
                                            float _6764 = _6920.z;
                                            _8578 = vec4(_6759, _6759, _6761, _6761);
                                            _8579 = float(_6605);
                                            _8580 = _6764;
                                            _8482 = _6920.xy;
                                            _8483 = DeferredShadows_1.gCascadeParams.z * _6720;
                                            _8484 = _6719;
                                            _8485 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6764 >= 1.0)
                                            {
                                                _6720 = 1.0;
                                            }
                                            else
                                            {
                                                _6720 = -1.0;
                                            }
                                            _8486 = _6720;
                                            float _6782 = _6920.x;
                                            if (_6782 < _6758)
                                            {
                                                _6718 = true;
                                            }
                                            else
                                            {
                                                _6718 = _6920.y < _6758;
                                            }
                                            if (_6718)
                                            {
                                                _6718 = true;
                                            }
                                            else
                                            {
                                                _6718 = _6782 > (1.0 - _6758);
                                            }
                                            if (_6718)
                                            {
                                                _6718 = true;
                                            }
                                            else
                                            {
                                                _6718 = _6920.y > (1.0 - _6758);
                                            }
                                            _6606 = !(!_6718);
                                        }
                                        if (_6606)
                                        {
                                            break;
                                        }
                                        _8599 = _8578;
                                        _8600 = _8579;
                                        _8601 = _8580;
                                        _8509 = _8482;
                                        _8510 = _8483;
                                        _8511 = _8484;
                                        _8512 = _8485;
                                        _8513 = _8486;
                                        if (_6605 > 0)
                                        {
                                            _6607 = DeferredShadows_1.gCascadeSplit[_6605 - 1];
                                        }
                                        else
                                        {
                                            _6607 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6664 = (DeferredShadows_1.gCascadeSplit[_6605] - _6607) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6664 > 0.0)
                                        {
                                            _6607 = clamp((_6699 - (DeferredShadows_1.gCascadeSplit[_6605] - _6664)) / _6664, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6607 = 0.0;
                                        }
                                        _6409 = _6607;
                                        if (_6607 > 0.0)
                                        {
                                            if ((_6605 + 1) >= _6615)
                                            {
                                                _8513 = 1.0;
                                            }
                                            else
                                            {
                                                int _6681 = _6605 + 1;
                                                int _6930 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7009 = true;
                                                    }
                                                    else
                                                    {
                                                        _7009 = DeferredShadows_1.gCascadeTexel[_6681] <= 0.0;
                                                    }
                                                    if (_7009)
                                                    {
                                                        _7008 = 1.0;
                                                        break;
                                                    }
                                                    _7008 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6681]);
                                                    break;
                                                } while(false);
                                                if (_6930 >= 3)
                                                {
                                                    _6921 = _6930 <= 5;
                                                }
                                                else
                                                {
                                                    _6921 = false;
                                                }
                                                if (_6921)
                                                {
                                                    _6922 = clamp(int(floor((((float(3 + (2 * (_6930 - 3))) * _7008) - 1.0) * 0.5) + 0.5)), 1, _6930 + (-2)) + 2;
                                                    _6923 = 1.0;
                                                }
                                                else
                                                {
                                                    _6922 = _6930;
                                                    _6923 = _7008;
                                                }
                                                do
                                                {
                                                    if (_6922 == 1)
                                                    {
                                                        _7053 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6922 == 2)
                                                    {
                                                        _7054 = true;
                                                    }
                                                    else
                                                    {
                                                        _7054 = _6922 == 6;
                                                    }
                                                    if (_7054)
                                                    {
                                                        _7053 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6922 >= 3)
                                                    {
                                                        _7054 = _6922 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7054 = false;
                                                    }
                                                    if (_7054)
                                                    {
                                                        _7053 = float(_6922 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7053 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6946 = _6923;
                                                float _6947 = _7053 * _6946;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7083 = max(1.0, _6947);
                                                }
                                                else
                                                {
                                                    _7083 = 1.0;
                                                }
                                                vec3 _6955 = vView.xyz + (_2926 * ((SceneLights_1.gObjectLights.data[_6003].shadow.z * _7083) * DeferredShadows_1.gCascadeTexel[_6681]));
                                                int _7097 = _6681 * 4;
                                                vec3 _7123 = (((DeferredShadows_1.gCascadeMatrix.data[_7097].xyz * _6955.x) + (DeferredShadows_1.gCascadeMatrix.data[_7097 + 1].xyz * _6955.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7097 + 2].xyz * _6955.z)) + DeferredShadows_1.gCascadeMatrix.data[_7097 + 3].xyz;
                                                float _6961 = (_6947 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6962 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6964 = 1.0 - _6962;
                                                float _6967 = _7123.z;
                                                _8599 = vec4(_6962, _6962, _6964, _6964);
                                                _8600 = float(_6681);
                                                _8601 = _6967;
                                                _8509 = _7123.xy;
                                                _8510 = DeferredShadows_1.gCascadeParams.z * _6923;
                                                _8511 = _6922;
                                                _8512 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6967 >= 1.0)
                                                {
                                                    _6923 = 1.0;
                                                }
                                                else
                                                {
                                                    _6923 = -1.0;
                                                }
                                                _8513 = _6923;
                                                float _6985 = _7123.x;
                                                if (_6985 < _6961)
                                                {
                                                    _6921 = true;
                                                }
                                                else
                                                {
                                                    _6921 = _7123.y < _6961;
                                                }
                                                if (_6921)
                                                {
                                                    _6921 = true;
                                                }
                                                else
                                                {
                                                    _6921 = _6985 > (1.0 - _6961);
                                                }
                                                if (_6921)
                                                {
                                                    _6921 = true;
                                                }
                                                else
                                                {
                                                    _6921 = _7123.y > (1.0 - _6961);
                                                }
                                                if (!(!_6921))
                                                {
                                                    _6409 = 0.0;
                                                }
                                            }
                                        }
                                        _6603 = true;
                                        _6604 = true;
                                        _6623_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6623_ladder_break)
                                    {
                                        break;
                                    }
                                    _6605++;
                                    continue;
                                }
                                if (_6603)
                                {
                                    break;
                                }
                                _6603 = true;
                                _6604 = false;
                                break;
                            } while(false);
                            if (!_6604)
                            {
                                _6406 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6419 < 0)
                            {
                                _6410 = true;
                            }
                            else
                            {
                                _6410 = _6419 >= 16;
                            }
                            if (_6410)
                            {
                                _6406 = 1.0;
                                break;
                            }
                            int _6438 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6438 == 1)
                                {
                                    _6561 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6438 == 2)
                                {
                                    _6562 = true;
                                }
                                else
                                {
                                    _6562 = _6438 == 6;
                                }
                                if (_6562)
                                {
                                    _6561 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6438 >= 3)
                                {
                                    _6562 = _6438 <= 5;
                                }
                                else
                                {
                                    _6562 = false;
                                }
                                if (_6562)
                                {
                                    _6561 = float(_6438 - 3) + 1.5;
                                    break;
                                }
                                _6561 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6591 = max(1.0, _6561);
                            }
                            else
                            {
                                _6591 = 1.0;
                            }
                            vec3 _6451 = vView.xyz + (_2926 * ((SceneLights_1.gObjectLights.data[_6003].shadow.z * _6591) * length(SceneLights_1.gObjectLights.data[_6003].position.xyz - vView.xyz)));
                            int _6452 = _6419 * 4;
                            vec4 _6474 = (((DeferredShadows_1.gShadowMatrix.data[_6452] * _6451.x) + (DeferredShadows_1.gShadowMatrix.data[_6452 + 1] * _6451.y)) + (DeferredShadows_1.gShadowMatrix.data[_6452 + 2] * _6451.z)) + DeferredShadows_1.gShadowMatrix.data[_6452 + 3];
                            float _6475 = _6474.w;
                            if (_6475 <= 0.0)
                            {
                                _6406 = 1.0;
                                break;
                            }
                            vec3 _6481 = _6474.xyz / vec3(_6475);
                            float _6486 = _6481.z;
                            if (_6486 >= 1.0)
                            {
                                _6410 = true;
                            }
                            else
                            {
                                _6410 = _6481.x < DeferredShadows_1.gShadowRect.data[_6419].x;
                            }
                            if (_6410)
                            {
                                _6410 = true;
                            }
                            else
                            {
                                _6410 = _6481.y < DeferredShadows_1.gShadowRect.data[_6419].y;
                            }
                            if (_6410)
                            {
                                _6410 = true;
                            }
                            else
                            {
                                _6410 = _6481.x > DeferredShadows_1.gShadowRect.data[_6419].z;
                            }
                            if (_6410)
                            {
                                _6410 = true;
                            }
                            else
                            {
                                _6410 = _6481.y > DeferredShadows_1.gShadowRect.data[_6419].w;
                            }
                            if (_6410)
                            {
                                _6406 = 1.0;
                                break;
                            }
                            float _6520 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6528 = vec4(DeferredShadows_1.gShadowRect.data[_6419].xy + vec2(_6520), DeferredShadows_1.gShadowRect.data[_6419].zw - vec2(_6520));
                            _8578 = _6528;
                            _8579 = -1.0;
                            _8580 = _6486;
                            vec2 _6531 = _6481.xy;
                            _8482 = _6531;
                            _8483 = DeferredShadows_1.gShadowParams.x;
                            _8484 = _6438;
                            _8485 = DeferredShadows_1.gShadowParams.z;
                            _8486 = -1.0;
                            _8599 = _6528;
                            _8600 = -1.0;
                            _8601 = _6486;
                            _8509 = _6531;
                            _8510 = DeferredShadows_1.gShadowParams.x;
                            _8511 = _6438;
                            _8512 = DeferredShadows_1.gShadowParams.z;
                            _8513 = -1.0;
                        }
                        do
                        {
                            if (_8486 >= 0.0)
                            {
                                _7125 = _8486;
                                break;
                            }
                            do
                            {
                                if (_8484 == 1)
                                {
                                    float _7152 = _8485 * _8483;
                                    float _7153 = _7152 * 0.5;
                                    float _7154 = _7152 * (-0.5);
                                    do
                                    {
                                        vec2 _7250 = clamp(_8482 + vec2(_7154), _8578.xy, _8578.zw);
                                        if (_8579 < 0.0)
                                        {
                                            _7243 = texture(tex8, vec3(_7250, _8580));
                                            break;
                                        }
                                        _7243 = texture(tex9, vec4(vec3(_7250, _8579), _8580));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7272 = clamp(_8482 + vec2(_7153, _7154), _8578.xy, _8578.zw);
                                        if (_8579 < 0.0)
                                        {
                                            _7265 = texture(tex8, vec3(_7272, _8580));
                                            break;
                                        }
                                        _7265 = texture(tex9, vec4(vec3(_7272, _8579), _8580));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7294 = clamp(_8482 + vec2(_7154, _7153), _8578.xy, _8578.zw);
                                        if (_8579 < 0.0)
                                        {
                                            _7287 = texture(tex8, vec3(_7294, _8580));
                                            break;
                                        }
                                        _7287 = texture(tex9, vec4(vec3(_7294, _8579), _8580));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7316 = clamp(_8482 + vec2(_7153), _8578.xy, _8578.zw);
                                        if (_8579 < 0.0)
                                        {
                                            _7309 = texture(tex8, vec3(_7316, _8580));
                                            break;
                                        }
                                        _7309 = texture(tex9, vec4(vec3(_7316, _8579), _8580));
                                        break;
                                    } while(false);
                                    _7142 = (((_7243 + _7265) + _7287) + _7309) * 0.25;
                                    break;
                                }
                                if (_8484 == 2)
                                {
                                    int _7144 = -1;
                                    float _7145 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7144 <= 1))
                                        {
                                            break;
                                        }
                                        int _7146 = -1;
                                        for (;;)
                                        {
                                            if (!(_7146 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7338 = clamp(_8482 + (vec2(float(_7146), float(_7144)) * (_8485 * _8483)), _8578.xy, _8578.zw);
                                                if (_8579 < 0.0)
                                                {
                                                    _7331 = texture(tex8, vec3(_7338, _8580));
                                                    break;
                                                }
                                                _7331 = texture(tex9, vec4(vec3(_7338, _8579), _8580));
                                                break;
                                            } while(false);
                                            _7146++;
                                            _7145 += _7331;
                                            continue;
                                        }
                                        _7144++;
                                        continue;
                                    }
                                    _7142 = _7145 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8484 >= 3)
                                {
                                    _7143 = _8484 <= 5;
                                }
                                else
                                {
                                    _7143 = false;
                                }
                                if (_7143)
                                {
                                    int _7225 = 3 + (2 * (_8484 - 3));
                                    vec2 _7364 = (_8482 / vec2(_8483)) + vec2(0.5);
                                    vec2 _7365 = floor(_7364);
                                    vec2 _7366 = _7364 - _7365;
                                    vec2 _7369 = (_7365 - vec2(0.5)) * _8483;
                                    float _7370 = _7366.x;
                                    if (_7225 == 3)
                                    {
                                        float _7485 = 2.0 * _7370;
                                        float _7486 = 3.0 - _7485;
                                        float _7487 = 1.0 + _7485;
                                        _7352 = vec4(_7486, _7487, 0.0, 0.0);
                                        _7353 = vec4(((2.0 - _7370) / _7486) - 1.0, (_7370 / _7487) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7225 == 5)
                                        {
                                            float _7470 = 3.0 * _7370;
                                            float _7471 = 4.0 - _7470;
                                            float _7472 = 1.0 + _7470;
                                            _7352 = vec4(_7471, 7.0, _7472, 0.0);
                                            _7353 = vec4(((3.0 - (2.0 * _7370)) / _7471) - 2.0, (3.0 + _7370) * 0.14285714924335479736328125, (_7370 / _7472) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7444 = 5.0 * _7370;
                                            float _7445 = _7444 - 6.0;
                                            float _7446 = 11.0 * _7370;
                                            float _7447 = _7446 - 28.0;
                                            float _7449 = (-17.0) - _7446;
                                            float _7451 = (-1.0) - _7444;
                                            _7352 = vec4(_7445, _7447, _7449, _7451);
                                            float _7453 = 4.0 * _7370;
                                            _7353 = vec4(((_7453 - 5.0) / _7445) - 3.0, ((_7453 - 16.0) / _7447) - 1.0, (((-5.0) - (7.0 * _7370)) / _7449) + 1.0, ((-_7370) / _7451) + 3.0);
                                        }
                                    }
                                    float _7372 = _7366.y;
                                    if (_7225 == 3)
                                    {
                                        float _7542 = 2.0 * _7372;
                                        float _7543 = 3.0 - _7542;
                                        float _7544 = 1.0 + _7542;
                                        _7354 = vec4(_7543, _7544, 0.0, 0.0);
                                        _7355 = vec4(((2.0 - _7372) / _7543) - 1.0, (_7372 / _7544) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7225 == 5)
                                        {
                                            float _7527 = 3.0 * _7372;
                                            float _7528 = 4.0 - _7527;
                                            float _7529 = 1.0 + _7527;
                                            _7354 = vec4(_7528, 7.0, _7529, 0.0);
                                            _7355 = vec4(((3.0 - (2.0 * _7372)) / _7528) - 2.0, (3.0 + _7372) * 0.14285714924335479736328125, (_7372 / _7529) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7501 = 5.0 * _7372;
                                            float _7502 = _7501 - 6.0;
                                            float _7503 = 11.0 * _7372;
                                            float _7504 = _7503 - 28.0;
                                            float _7506 = (-17.0) - _7503;
                                            float _7508 = (-1.0) - _7501;
                                            _7354 = vec4(_7502, _7504, _7506, _7508);
                                            float _7510 = 4.0 * _7372;
                                            _7355 = vec4(((_7510 - 5.0) / _7502) - 3.0, ((_7510 - 16.0) / _7504) - 1.0, (((-5.0) - (7.0 * _7372)) / _7506) + 1.0, ((-_7372) / _7508) + 3.0);
                                        }
                                    }
                                    int _7375 = (_7225 / 2) + 1;
                                    int _7356 = 0;
                                    float _7357 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7356 < 4))
                                        {
                                            break;
                                        }
                                        if (_7356 >= _7375)
                                        {
                                            break;
                                        }
                                        int _7358 = 0;
                                        for (;;)
                                        {
                                            if (!(_7358 < 4))
                                            {
                                                break;
                                            }
                                            if (_7358 >= _7375)
                                            {
                                                break;
                                            }
                                            int _7400 = _7358;
                                            do
                                            {
                                                vec2 _7561 = clamp(_7369 + (vec2(_7353[_7400], _7355[_7356]) * _8483), _8578.xy, _8578.zw);
                                                if (_8579 < 0.0)
                                                {
                                                    _7554 = texture(tex8, vec3(_7561, _8580));
                                                    break;
                                                }
                                                _7554 = texture(tex9, vec4(vec3(_7561, _8579), _8580));
                                                break;
                                            } while(false);
                                            _7358++;
                                            _7357 += ((_7352[_7400] * _7354[_7356]) * _7554);
                                            continue;
                                        }
                                        _7356++;
                                        continue;
                                    }
                                    _7142 = _7357 / (dot(_7352, vec4(1.0)) * dot(_7354, vec4(1.0)));
                                    break;
                                }
                                if (_8484 == 6)
                                {
                                    int _7235 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7236 = _8485 * _8483;
                                    float _7580 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7575 = 0;
                                    float _7576 = 0.0;
                                    float _7581 = float(_7235);
                                    for (;;)
                                    {
                                        if (!(_7575 < 32))
                                        {
                                            break;
                                        }
                                        if (_7575 >= _7235)
                                        {
                                            break;
                                        }
                                        float _7602 = (float(_7575) * 2.3999631404876708984375) + _7580;
                                        do
                                        {
                                            vec2 _7635 = clamp(_8482 + (vec2(cos(_7602), sin(_7602)) * (sqrt((float(_7575) + 0.5) / _7581) * _7236)), _8578.xy, _8578.zw);
                                            if (_8579 < 0.0)
                                            {
                                                _7628 = texture(tex8, vec3(_7635, _8580));
                                                break;
                                            }
                                            _7628 = texture(tex9, vec4(vec3(_7635, _8579), _8580));
                                            break;
                                        } while(false);
                                        _7575++;
                                        _7576 += _7628;
                                        continue;
                                    }
                                    _7142 = _7576 / _7581;
                                    break;
                                }
                                do
                                {
                                    vec2 _7657 = clamp(_8482, _8578.xy, _8578.zw);
                                    if (_8579 < 0.0)
                                    {
                                        _7650 = texture(tex8, vec3(_7657, _8580));
                                        break;
                                    }
                                    _7650 = texture(tex9, vec4(vec3(_7657, _8579), _8580));
                                    break;
                                } while(false);
                                _7142 = _7650;
                                break;
                            } while(false);
                            _7125 = _7142;
                            break;
                        } while(false);
                        if (_6409 > 0.0)
                        {
                            do
                            {
                                if (_8513 >= 0.0)
                                {
                                    _7672 = _8513;
                                    break;
                                }
                                do
                                {
                                    if (_8511 == 1)
                                    {
                                        float _7699 = _8512 * _8510;
                                        float _7700 = _7699 * 0.5;
                                        float _7701 = _7699 * (-0.5);
                                        do
                                        {
                                            vec2 _7797 = clamp(_8509 + vec2(_7701), _8599.xy, _8599.zw);
                                            if (_8600 < 0.0)
                                            {
                                                _7790 = texture(tex8, vec3(_7797, _8601));
                                                break;
                                            }
                                            _7790 = texture(tex9, vec4(vec3(_7797, _8600), _8601));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7819 = clamp(_8509 + vec2(_7700, _7701), _8599.xy, _8599.zw);
                                            if (_8600 < 0.0)
                                            {
                                                _7812 = texture(tex8, vec3(_7819, _8601));
                                                break;
                                            }
                                            _7812 = texture(tex9, vec4(vec3(_7819, _8600), _8601));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7841 = clamp(_8509 + vec2(_7701, _7700), _8599.xy, _8599.zw);
                                            if (_8600 < 0.0)
                                            {
                                                _7834 = texture(tex8, vec3(_7841, _8601));
                                                break;
                                            }
                                            _7834 = texture(tex9, vec4(vec3(_7841, _8600), _8601));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7863 = clamp(_8509 + vec2(_7700), _8599.xy, _8599.zw);
                                            if (_8600 < 0.0)
                                            {
                                                _7856 = texture(tex8, vec3(_7863, _8601));
                                                break;
                                            }
                                            _7856 = texture(tex9, vec4(vec3(_7863, _8600), _8601));
                                            break;
                                        } while(false);
                                        _7689 = (((_7790 + _7812) + _7834) + _7856) * 0.25;
                                        break;
                                    }
                                    if (_8511 == 2)
                                    {
                                        int _7691 = -1;
                                        float _7692 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7691 <= 1))
                                            {
                                                break;
                                            }
                                            int _7693 = -1;
                                            for (;;)
                                            {
                                                if (!(_7693 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7885 = clamp(_8509 + (vec2(float(_7693), float(_7691)) * (_8512 * _8510)), _8599.xy, _8599.zw);
                                                    if (_8600 < 0.0)
                                                    {
                                                        _7878 = texture(tex8, vec3(_7885, _8601));
                                                        break;
                                                    }
                                                    _7878 = texture(tex9, vec4(vec3(_7885, _8600), _8601));
                                                    break;
                                                } while(false);
                                                _7693++;
                                                _7692 += _7878;
                                                continue;
                                            }
                                            _7691++;
                                            continue;
                                        }
                                        _7689 = _7692 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8511 >= 3)
                                    {
                                        _7690 = _8511 <= 5;
                                    }
                                    else
                                    {
                                        _7690 = false;
                                    }
                                    if (_7690)
                                    {
                                        int _7772 = 3 + (2 * (_8511 - 3));
                                        vec2 _7911 = (_8509 / vec2(_8510)) + vec2(0.5);
                                        vec2 _7912 = floor(_7911);
                                        vec2 _7913 = _7911 - _7912;
                                        vec2 _7916 = (_7912 - vec2(0.5)) * _8510;
                                        float _7917 = _7913.x;
                                        if (_7772 == 3)
                                        {
                                            float _8032 = 2.0 * _7917;
                                            float _8033 = 3.0 - _8032;
                                            float _8034 = 1.0 + _8032;
                                            _7899 = vec4(_8033, _8034, 0.0, 0.0);
                                            _7900 = vec4(((2.0 - _7917) / _8033) - 1.0, (_7917 / _8034) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7772 == 5)
                                            {
                                                float _8017 = 3.0 * _7917;
                                                float _8018 = 4.0 - _8017;
                                                float _8019 = 1.0 + _8017;
                                                _7899 = vec4(_8018, 7.0, _8019, 0.0);
                                                _7900 = vec4(((3.0 - (2.0 * _7917)) / _8018) - 2.0, (3.0 + _7917) * 0.14285714924335479736328125, (_7917 / _8019) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7991 = 5.0 * _7917;
                                                float _7992 = _7991 - 6.0;
                                                float _7993 = 11.0 * _7917;
                                                float _7994 = _7993 - 28.0;
                                                float _7996 = (-17.0) - _7993;
                                                float _7998 = (-1.0) - _7991;
                                                _7899 = vec4(_7992, _7994, _7996, _7998);
                                                float _8000 = 4.0 * _7917;
                                                _7900 = vec4(((_8000 - 5.0) / _7992) - 3.0, ((_8000 - 16.0) / _7994) - 1.0, (((-5.0) - (7.0 * _7917)) / _7996) + 1.0, ((-_7917) / _7998) + 3.0);
                                            }
                                        }
                                        float _7919 = _7913.y;
                                        if (_7772 == 3)
                                        {
                                            float _8089 = 2.0 * _7919;
                                            float _8090 = 3.0 - _8089;
                                            float _8091 = 1.0 + _8089;
                                            _7901 = vec4(_8090, _8091, 0.0, 0.0);
                                            _7902 = vec4(((2.0 - _7919) / _8090) - 1.0, (_7919 / _8091) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7772 == 5)
                                            {
                                                float _8074 = 3.0 * _7919;
                                                float _8075 = 4.0 - _8074;
                                                float _8076 = 1.0 + _8074;
                                                _7901 = vec4(_8075, 7.0, _8076, 0.0);
                                                _7902 = vec4(((3.0 - (2.0 * _7919)) / _8075) - 2.0, (3.0 + _7919) * 0.14285714924335479736328125, (_7919 / _8076) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8048 = 5.0 * _7919;
                                                float _8049 = _8048 - 6.0;
                                                float _8050 = 11.0 * _7919;
                                                float _8051 = _8050 - 28.0;
                                                float _8053 = (-17.0) - _8050;
                                                float _8055 = (-1.0) - _8048;
                                                _7901 = vec4(_8049, _8051, _8053, _8055);
                                                float _8057 = 4.0 * _7919;
                                                _7902 = vec4(((_8057 - 5.0) / _8049) - 3.0, ((_8057 - 16.0) / _8051) - 1.0, (((-5.0) - (7.0 * _7919)) / _8053) + 1.0, ((-_7919) / _8055) + 3.0);
                                            }
                                        }
                                        int _7922 = (_7772 / 2) + 1;
                                        int _7903 = 0;
                                        float _7904 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7903 < 4))
                                            {
                                                break;
                                            }
                                            if (_7903 >= _7922)
                                            {
                                                break;
                                            }
                                            int _7905 = 0;
                                            for (;;)
                                            {
                                                if (!(_7905 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7905 >= _7922)
                                                {
                                                    break;
                                                }
                                                int _7947 = _7905;
                                                do
                                                {
                                                    vec2 _8108 = clamp(_7916 + (vec2(_7900[_7947], _7902[_7903]) * _8510), _8599.xy, _8599.zw);
                                                    if (_8600 < 0.0)
                                                    {
                                                        _8101 = texture(tex8, vec3(_8108, _8601));
                                                        break;
                                                    }
                                                    _8101 = texture(tex9, vec4(vec3(_8108, _8600), _8601));
                                                    break;
                                                } while(false);
                                                _7905++;
                                                _7904 += ((_7899[_7947] * _7901[_7903]) * _8101);
                                                continue;
                                            }
                                            _7903++;
                                            continue;
                                        }
                                        _7689 = _7904 / (dot(_7899, vec4(1.0)) * dot(_7901, vec4(1.0)));
                                        break;
                                    }
                                    if (_8511 == 6)
                                    {
                                        int _7782 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7783 = _8512 * _8510;
                                        float _8127 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8122 = 0;
                                        float _8123 = 0.0;
                                        float _8128 = float(_7782);
                                        for (;;)
                                        {
                                            if (!(_8122 < 32))
                                            {
                                                break;
                                            }
                                            if (_8122 >= _7782)
                                            {
                                                break;
                                            }
                                            float _8149 = (float(_8122) * 2.3999631404876708984375) + _8127;
                                            do
                                            {
                                                vec2 _8182 = clamp(_8509 + (vec2(cos(_8149), sin(_8149)) * (sqrt((float(_8122) + 0.5) / _8128) * _7783)), _8599.xy, _8599.zw);
                                                if (_8600 < 0.0)
                                                {
                                                    _8175 = texture(tex8, vec3(_8182, _8601));
                                                    break;
                                                }
                                                _8175 = texture(tex9, vec4(vec3(_8182, _8600), _8601));
                                                break;
                                            } while(false);
                                            _8122++;
                                            _8123 += _8175;
                                            continue;
                                        }
                                        _7689 = _8123 / _8128;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8204 = clamp(_8509, _8599.xy, _8599.zw);
                                        if (_8600 < 0.0)
                                        {
                                            _8197 = texture(tex8, vec3(_8204, _8601));
                                            break;
                                        }
                                        _8197 = texture(tex9, vec4(vec3(_8204, _8600), _8601));
                                        break;
                                    } while(false);
                                    _7689 = _8197;
                                    break;
                                } while(false);
                                _7672 = _7689;
                                break;
                            } while(false);
                            _6411 = mix(_7125, _7672, _6409);
                        }
                        else
                        {
                            _6411 = _7125;
                        }
                        _6406 = mix(1.0, _6411, SceneLights_1.gObjectLights.data[_6003].shadow.y);
                        break;
                    } while(false);
                    _6004 = _6406;
                }
                else
                {
                    _6004 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6003].shadow.x + 0.5) - 1) == 16)
                {
                    _6002 = _6004;
                }
                do
                {
                    int _8226 = int(SceneLights_1.gObjectLights.data[_6003].color.w);
                    if (_8226 == 3)
                    {
                        _8221 = -SceneLights_1.gObjectLights.data[_6003].direction.xyz;
                        _8219 = 0.0;
                        _8220 = 1.0;
                    }
                    else
                    {
                        vec3 _8231 = SceneLights_1.gObjectLights.data[_6003].position.xyz - vView.xyz;
                        float _8233 = max(length(_8231), 9.9999999747524270787835121154785e-07);
                        if (_8233 >= SceneLights_1.gObjectLights.data[_6003].position.w)
                        {
                            break;
                        }
                        vec3 _8239 = _8231 / vec3(_8233);
                        float _8240 = _8233 / SceneLights_1.gObjectLights.data[_6003].position.w;
                        float _8245 = clamp(1.0 - (((_8240 * _8240) * _8240) * _8240), 0.0, 1.0);
                        float _8257 = (_8245 * _8245) / max((SceneLights_1.gObjectLights.data[_6003].attenuation.x + (SceneLights_1.gObjectLights.data[_6003].attenuation.y * _8233)) + ((SceneLights_1.gObjectLights.data[_6003].attenuation.z * _8233) * _8233), 9.9999999747524270787835121154785e-07);
                        if (_8226 == 2)
                        {
                            float _8299 = dot(-_8239, SceneLights_1.gObjectLights.data[_6003].direction.xyz);
                            if (_8299 <= SceneLights_1.gObjectLights.data[_6003].spot.y)
                            {
                                break;
                            }
                            if (_8299 < SceneLights_1.gObjectLights.data[_6003].spot.x)
                            {
                                _8220 = _8257 * pow(max((_8299 - SceneLights_1.gObjectLights.data[_6003].spot.y) / max(SceneLights_1.gObjectLights.data[_6003].spot.x - SceneLights_1.gObjectLights.data[_6003].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6003].direction.w);
                            }
                            else
                            {
                                _8220 = _8257;
                            }
                            _8219 = 0.0;
                        }
                        else
                        {
                            if (_8226 == 4)
                            {
                                vec3 _8264 = -_8231;
                                float _8267 = dot(_8264, SceneLights_1.gObjectLights.data[_6003].direction.xyz);
                                if (_8267 <= SceneLights_1.gObjectLights.data[_6003].attenuation.w)
                                {
                                    break;
                                }
                                float _8279 = sqrt(SceneLights_1.gObjectLights.data[_6003].attenuation.w * 0.5);
                                if (_8279 > 0.0)
                                {
                                    _8219 = smoothstep(SceneLights_1.gObjectLights.data[_6003].attenuation.w, SceneLights_1.gObjectLights.data[_6003].attenuation.w + _8279, _8267);
                                }
                                else
                                {
                                    _8219 = 1.0;
                                }
                                float _8287 = dot(_8264, cross(SceneLights_1.gObjectLights.data[_6003].direction.xyz, SceneLights_1.gObjectLights.data[_6003].up.xyz) * SceneLights_1.gObjectLights.data[_6003].up.w) / _8267;
                                float _8289 = dot(_8264, SceneLights_1.gObjectLights.data[_6003].up.xyz) / _8267;
                                float _8370 = SceneLights_1.gObjectLights.data[_6003].beam.y + (SceneLights_1.gObjectLights.data[_6003].beam.w * clamp(_8287 / SceneLights_1.gObjectLights.data[_6003].shape.z, 0.0, 1.0));
                                float _8387 = SceneLights_1.gObjectLights.data[_6003].spot.y / max(abs(_8289 - SceneLights_1.gObjectLights.data[_6003].spot.x), SceneLights_1.gObjectLights.data[_6003].spot.y);
                                float _8291 = _8219;
                                _8219 = max(0.0, SceneLights_1.gObjectLights.data[_6003].direction.w);
                                _8220 = _8257 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6003].shape.x, SceneLights_1.gObjectLights.data[_6003].beam.x, abs(_8287))) * (1.0 - smoothstep(_8370 - SceneLights_1.gObjectLights.data[_6003].spot.w, _8370 + SceneLights_1.gObjectLights.data[_6003].spot.w, _8289))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6003].shape.y, SceneLights_1.gObjectLights.data[_6003].beam.z, -_8289))) * mix(SceneLights_1.gObjectLights.data[_6003].shape.w, 1.0, _8387 * _8387)) * _8291);
                            }
                            else
                            {
                                _8219 = 0.0;
                                _8220 = _8257;
                            }
                        }
                        _8221 = _8239;
                    }
                    float _8325 = _8220 * _6004;
                    float _8327 = dot(_2926, _8221);
                    float _8332 = (_8327 + _8219) / (1.0 + _8219);
                    if (_8332 <= 0.0)
                    {
                        break;
                    }
                    _6000 += ((SceneLights_1.gObjectLights.data[_6003].color.xyz * _8332) * _8325);
                    if (_8327 <= 0.0)
                    {
                        break;
                    }
                    _6001 += ((SceneLights_1.gObjectLights.data[_6003].color.xyz * pow(max(dot(_2926, normalize(_8221 + _6048)), 0.0), _6052)) * _8325);
                    break;
                } while(false);
                _6003++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6004 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6004 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5999 = max(_6391 - (_6346 * ((1.0 - _6002) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5999 = _6391;
            }
            _5999 = (_5999 + (max(_6301 - _6346, vec3(0.0)) * min(_6000, vec3(1.0)))) + min(_6001 * _6004, vec3(1.0));
        }
        else
        {
            _5999 = _6301;
        }
        vec3 _8399 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8401 = _8399 * vec3(0.077399380505084991455078125);
        vec3 _8406 = pow((_8399 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8394;
        if (_8399.x <= 0.040449999272823333740234375)
        {
            _8394 = _8401.x;
        }
        else
        {
            _8394 = _8406.x;
        }
        float _8395;
        if (_8399.y <= 0.040449999272823333740234375)
        {
            _8395 = _8401.y;
        }
        else
        {
            _8395 = _8406.y;
        }
        float _8396;
        if (_8399.z <= 0.040449999272823333740234375)
        {
            _8396 = _8401.z;
        }
        else
        {
            _8396 = _8406.z;
        }
        _5998 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8394, _8395, _8396), _5999, vec3(_6147)), _8568.w);
        break;
    } while(false);
    rhi_FragColor = _5998;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _5998.w);
}

