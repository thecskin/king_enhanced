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
    bool _6549 = false;
    vec3 _2903 = dFdx(vView.xyz);
    vec3 _2906 = dFdy(vView.xyz);
    vec3 _2878 = normalize(cross(_2903, _2906));
    vec3 _2872;
    if (dot(_2878, vView.xyz) > 0.0)
    {
        _2872 = -_2878;
    }
    else
    {
        _2872 = _2878;
    }
    float _2885 = length(vNormal.xyz);
    if (_2885 > 9.9999999747524270787835121154785e-07)
    {
        _2872 = vNormal.xyz / vec3(_2885);
    }
    else
    {
        _2872 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2872, _2872) < (-0.89999997615814208984375))
    {
        _2872 = -_2872;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2908;
    do
    {
        int _2909;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2909 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2909 = -1;
        }
        bool _2910;
        if (_2909 >= 0)
        {
            _2910 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2910 = false;
        }
        if (_2910)
        {
            float _2944 = (SceneMaterial_1.gMatParams.z * float(_2909)) * 0.0039215688593685626983642578125;
            float _2911;
            if (_2944 > 0.9900000095367431640625)
            {
                _2911 = 1.0;
            }
            else
            {
                _2911 = _2944;
            }
            _2908 = _2911;
            break;
        }
        _2908 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2908);
    bool _2969 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2970 = STAGES > 0;
    vec4 _2956;
    if (_2970)
    {
        if (S0_TEX != 0)
        {
            vec2 _3154;
            if (S0_UV == 1)
            {
                _3154 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3154 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3154 = vUv3;
                    }
                    else
                    {
                        _3154 = vUv0;
                    }
                }
            }
            _2956 = texture(tex0, _3154);
        }
        else
        {
            _2956 = vec4(1.0);
        }
    }
    else
    {
        _2956 = vec4(1.0);
    }
    bool _2982 = STAGES > 1;
    vec4 _2957;
    vec2 _2958;
    if (_2982)
    {
        if (S1_TEX != 0)
        {
            vec2 _3174;
            if (S1_UV == 1)
            {
                _3174 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3174 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3174 = vUv3;
                    }
                    else
                    {
                        _3174 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3194;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3213 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3216 = cos(_3213) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3218 = sin(_3213) * SceneMaterial_1.gStageBump.data[0].x;
                        _3194 = vec4(_3216, _3218, -_3218, _3216);
                    }
                    else
                    {
                        _3194 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3230 = ((_2956.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3232 = _3230.x;
                    float _3235 = _3230.y;
                    _2958 = _3174 + vec2((_3194.x * _3232) + (_3194.z * _3235), (_3194.y * _3232) + (_3194.w * _3235));
                }
                else
                {
                    _2958 = _3174;
                }
            }
            else
            {
                _2958 = _3174;
            }
            _2957 = texture(tex1, _2958);
        }
        else
        {
            _2957 = vec4(1.0);
        }
    }
    else
    {
        _2957 = vec4(1.0);
    }
    bool _3007 = STAGES > 2;
    vec4 _2959;
    if (_3007)
    {
        if (S2_TEX != 0)
        {
            vec2 _3244;
            if (S2_UV == 1)
            {
                _3244 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3244 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3244 = vUv3;
                    }
                    else
                    {
                        _3244 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3264;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3283 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3286 = cos(_3283) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3288 = sin(_3283) * SceneMaterial_1.gStageBump.data[1].x;
                        _3264 = vec4(_3286, _3288, -_3288, _3286);
                    }
                    else
                    {
                        _3264 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3300 = ((_2957.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3302 = _3300.x;
                    float _3305 = _3300.y;
                    _2958 = _3244 + vec2((_3264.x * _3302) + (_3264.z * _3305), (_3264.y * _3302) + (_3264.w * _3305));
                }
                else
                {
                    _2958 = _3244;
                }
            }
            else
            {
                _2958 = _3244;
            }
            _2959 = texture(tex2, _2958);
        }
        else
        {
            _2959 = vec4(1.0);
        }
    }
    else
    {
        _2959 = vec4(1.0);
    }
    bool _3032 = STAGES > 3;
    vec4 _2960;
    if (_3032)
    {
        if (S3_TEX != 0)
        {
            vec2 _3314;
            if (S3_UV == 1)
            {
                _3314 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3314 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3314 = vUv3;
                    }
                    else
                    {
                        _3314 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3334;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3353 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3356 = cos(_3353) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3358 = sin(_3353) * SceneMaterial_1.gStageBump.data[2].x;
                        _3334 = vec4(_3356, _3358, -_3358, _3356);
                    }
                    else
                    {
                        _3334 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3370 = ((_2959.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3372 = _3370.x;
                    float _3375 = _3370.y;
                    _2958 = _3314 + vec2((_3334.x * _3372) + (_3334.z * _3375), (_3334.y * _3372) + (_3334.w * _3375));
                }
                else
                {
                    _2958 = _3314;
                }
            }
            else
            {
                _2958 = _3314;
            }
            _2960 = texture(tex3, _2958);
        }
        else
        {
            _2960 = vec4(1.0);
        }
    }
    else
    {
        _2960 = vec4(1.0);
    }
    if (_2970)
    {
        if (S0_TEX == 2)
        {
            if (_2956.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2982)
    {
        if (S1_TEX == 2)
        {
            if (_2957.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3007)
    {
        if (S2_TEX == 2)
        {
            if (_2959.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3032)
    {
        if (S3_TEX == 2)
        {
            if (_2960.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _2961;
    if (_2969)
    {
        _2961 = S0_COLOR_OP != 22;
    }
    else
    {
        _2961 = false;
    }
    vec4 _3384;
    if (_2961)
    {
        vec3 _3433 = clamp(_2956.xyz, vec3(0.0), vec3(1.0));
        vec3 _3401 = _3433 * 12.9200000762939453125;
        vec3 _3405 = (pow(_3433, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3395;
        if (_3433.x <= 0.003130800090730190277099609375)
        {
            _3395 = _3401.x;
        }
        else
        {
            _3395 = _3405.x;
        }
        float _3396;
        if (_3433.y <= 0.003130800090730190277099609375)
        {
            _3396 = _3401.y;
        }
        else
        {
            _3396 = _3405.y;
        }
        float _3397;
        if (_3433.z <= 0.003130800090730190277099609375)
        {
            _3397 = _3401.z;
        }
        else
        {
            _3397 = _3405.z;
        }
        _3384 = vec4(vec3(_3395, _3396, _3397), _2956.w);
    }
    else
    {
        _3384 = _2956;
    }
    bool _3434;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3434 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3434 = false;
    }
    vec4 _3435;
    if (_3434)
    {
        _3435 = vec4(0.0, 0.0, 0.0, _3384.w);
    }
    else
    {
        _3435 = _3384;
    }
    if (_2969)
    {
        _2961 = S1_COLOR_OP != 22;
    }
    else
    {
        _2961 = false;
    }
    vec4 _3462;
    if (_2961)
    {
        vec3 _3511 = clamp(_2957.xyz, vec3(0.0), vec3(1.0));
        vec3 _3479 = _3511 * 12.9200000762939453125;
        vec3 _3483 = (pow(_3511, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3473;
        if (_3511.x <= 0.003130800090730190277099609375)
        {
            _3473 = _3479.x;
        }
        else
        {
            _3473 = _3483.x;
        }
        float _3474;
        if (_3511.y <= 0.003130800090730190277099609375)
        {
            _3474 = _3479.y;
        }
        else
        {
            _3474 = _3483.y;
        }
        float _3475;
        if (_3511.z <= 0.003130800090730190277099609375)
        {
            _3475 = _3479.z;
        }
        else
        {
            _3475 = _3483.z;
        }
        _3462 = vec4(vec3(_3473, _3474, _3475), _2957.w);
    }
    else
    {
        _3462 = _2957;
    }
    bool _3512;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3512 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3512 = false;
    }
    vec4 _3513;
    if (_3512)
    {
        _3513 = vec4(0.0, 0.0, 0.0, _3462.w);
    }
    else
    {
        _3513 = _3462;
    }
    if (_2969)
    {
        _2961 = S2_COLOR_OP != 22;
    }
    else
    {
        _2961 = false;
    }
    vec4 _3540;
    if (_2961)
    {
        vec3 _3589 = clamp(_2959.xyz, vec3(0.0), vec3(1.0));
        vec3 _3557 = _3589 * 12.9200000762939453125;
        vec3 _3561 = (pow(_3589, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3551;
        if (_3589.x <= 0.003130800090730190277099609375)
        {
            _3551 = _3557.x;
        }
        else
        {
            _3551 = _3561.x;
        }
        float _3552;
        if (_3589.y <= 0.003130800090730190277099609375)
        {
            _3552 = _3557.y;
        }
        else
        {
            _3552 = _3561.y;
        }
        float _3553;
        if (_3589.z <= 0.003130800090730190277099609375)
        {
            _3553 = _3557.z;
        }
        else
        {
            _3553 = _3561.z;
        }
        _3540 = vec4(vec3(_3551, _3552, _3553), _2959.w);
    }
    else
    {
        _3540 = _2959;
    }
    bool _3590;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3590 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3590 = false;
    }
    vec4 _3591;
    if (_3590)
    {
        _3591 = vec4(0.0, 0.0, 0.0, _3540.w);
    }
    else
    {
        _3591 = _3540;
    }
    vec4 _3618;
    if (_2969)
    {
        vec3 _3667 = clamp(_2960.xyz, vec3(0.0), vec3(1.0));
        vec3 _3635 = _3667 * 12.9200000762939453125;
        vec3 _3639 = (pow(_3667, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3629;
        if (_3667.x <= 0.003130800090730190277099609375)
        {
            _3629 = _3635.x;
        }
        else
        {
            _3629 = _3639.x;
        }
        float _3630;
        if (_3667.y <= 0.003130800090730190277099609375)
        {
            _3630 = _3635.y;
        }
        else
        {
            _3630 = _3639.y;
        }
        float _3631;
        if (_3667.z <= 0.003130800090730190277099609375)
        {
            _3631 = _3635.z;
        }
        else
        {
            _3631 = _3639.z;
        }
        _3618 = vec4(vec3(_3629, _3630, _3631), _2960.w);
    }
    else
    {
        _3618 = _2960;
    }
    bool _3668;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3668 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3668 = false;
    }
    vec4 _3669;
    if (_3668)
    {
        _3669 = vec4(0.0, 0.0, 0.0, _3618.w);
    }
    else
    {
        _3669 = _3618;
    }
    if (lit)
    {
        _2956 = _203;
    }
    else
    {
        _2956 = vDiffuse;
    }
    vec4 _3696;
    if (STAGES > 0)
    {
        int _3736 = S0_COLOR_ARG1 & 15;
        vec4 _3733;
        if (_3736 == 0)
        {
            _3733 = _2956;
        }
        else
        {
            if (_3736 == 2)
            {
                _3733 = _3435;
            }
            else
            {
                if (_3736 == 3)
                {
                    _3733 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3733 = _2956;
                }
            }
        }
        int _3753 = S0_COLOR_ARG2 & 15;
        vec4 _3750;
        if (_3753 == 0)
        {
            _3750 = _2956;
        }
        else
        {
            if (_3753 == 2)
            {
                _3750 = _3435;
            }
            else
            {
                if (_3753 == 3)
                {
                    _3750 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3750 = _2956;
                }
            }
        }
        vec4 _3767;
        if (S0_COLOR_OP == 2)
        {
            _3767 = _3733;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3767 = _3750;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3767 = _3733 * _3750;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3767 = (_3733 * _3750) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3767 = _3733 + _3750;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3767 = mix(_3750, _3733, vec4(_3435.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3767 = mix(_3750, _3733, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3767 = mix(_3750, _3733, vec4(_2956.w));
                                    }
                                    else
                                    {
                                        _3767 = _2956;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3819 = S0_ALPHA_ARG1 & 15;
        vec4 _3816;
        if (_3819 == 0)
        {
            _3816 = _2956;
        }
        else
        {
            if (_3819 == 2)
            {
                _3816 = _3435;
            }
            else
            {
                if (_3819 == 3)
                {
                    _3816 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3816 = _2956;
                }
            }
        }
        int _3836 = S0_ALPHA_ARG2 & 15;
        vec4 _3833;
        if (_3836 == 0)
        {
            _3833 = _2956;
        }
        else
        {
            if (_3836 == 2)
            {
                _3833 = _3435;
            }
            else
            {
                if (_3836 == 3)
                {
                    _3833 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3833 = _2956;
                }
            }
        }
        vec4 _3850;
        if (S0_ALPHA_OP == 2)
        {
            _3850 = _3816;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3850 = _3833;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3850 = _3816 * _3833;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3850 = (_3816 * _3833) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3850 = _3816 + _3833;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3850 = mix(_3833, _3816, vec4(_3435.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3850 = mix(_3833, _3816, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3850 = mix(_3833, _3816, vec4(_2956.w));
                                    }
                                    else
                                    {
                                        _3850 = _2956;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3696 = vec4(_3767.xyz, _3850.w);
    }
    else
    {
        _3696 = _2956;
    }
    if (STAGES > 1)
    {
        int _3913 = S1_COLOR_ARG1 & 15;
        vec4 _3910;
        if (_3913 == 0)
        {
            _3910 = _2956;
        }
        else
        {
            if (_3913 == 2)
            {
                _3910 = _3513;
            }
            else
            {
                if (_3913 == 3)
                {
                    _3910 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3910 = _3696;
                }
            }
        }
        int _3930 = S1_COLOR_ARG2 & 15;
        vec4 _3927;
        if (_3930 == 0)
        {
            _3927 = _2956;
        }
        else
        {
            if (_3930 == 2)
            {
                _3927 = _3513;
            }
            else
            {
                if (_3930 == 3)
                {
                    _3927 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3927 = _3696;
                }
            }
        }
        vec4 _3944;
        if (S1_COLOR_OP == 2)
        {
            _3944 = _3910;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3944 = _3927;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3944 = _3910 * _3927;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3944 = (_3910 * _3927) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3944 = _3910 + _3927;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3944 = mix(_3927, _3910, vec4(_3513.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3944 = mix(_3927, _3910, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3944 = mix(_3927, _3910, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _3944 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3996 = S1_ALPHA_ARG1 & 15;
        vec4 _3993;
        if (_3996 == 0)
        {
            _3993 = _2956;
        }
        else
        {
            if (_3996 == 2)
            {
                _3993 = _3513;
            }
            else
            {
                if (_3996 == 3)
                {
                    _3993 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3993 = _3696;
                }
            }
        }
        int _4013 = S1_ALPHA_ARG2 & 15;
        vec4 _4010;
        if (_4013 == 0)
        {
            _4010 = _2956;
        }
        else
        {
            if (_4013 == 2)
            {
                _4010 = _3513;
            }
            else
            {
                if (_4013 == 3)
                {
                    _4010 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4010 = _3696;
                }
            }
        }
        vec4 _4027;
        if (S1_ALPHA_OP == 2)
        {
            _4027 = _3993;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4027 = _4010;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4027 = _3993 * _4010;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4027 = (_3993 * _4010) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4027 = _3993 + _4010;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4027 = mix(_4010, _3993, vec4(_3513.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4027 = mix(_4010, _3993, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4027 = mix(_4010, _3993, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _4027 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3696 = vec4(_3944.xyz, _4027.w);
    }
    if (STAGES > 2)
    {
        int _4090 = S2_COLOR_ARG1 & 15;
        vec4 _4087;
        if (_4090 == 0)
        {
            _4087 = _2956;
        }
        else
        {
            if (_4090 == 2)
            {
                _4087 = _3591;
            }
            else
            {
                if (_4090 == 3)
                {
                    _4087 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4087 = _3696;
                }
            }
        }
        int _4107 = S2_COLOR_ARG2 & 15;
        vec4 _4104;
        if (_4107 == 0)
        {
            _4104 = _2956;
        }
        else
        {
            if (_4107 == 2)
            {
                _4104 = _3591;
            }
            else
            {
                if (_4107 == 3)
                {
                    _4104 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4104 = _3696;
                }
            }
        }
        vec4 _4121;
        if (S2_COLOR_OP == 2)
        {
            _4121 = _4087;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4121 = _4104;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4121 = _4087 * _4104;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4121 = (_4087 * _4104) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4121 = _4087 + _4104;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4121 = mix(_4104, _4087, vec4(_3591.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4121 = mix(_4104, _4087, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4121 = mix(_4104, _4087, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _4121 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4173 = S2_ALPHA_ARG1 & 15;
        vec4 _4170;
        if (_4173 == 0)
        {
            _4170 = _2956;
        }
        else
        {
            if (_4173 == 2)
            {
                _4170 = _3591;
            }
            else
            {
                if (_4173 == 3)
                {
                    _4170 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4170 = _3696;
                }
            }
        }
        int _4190 = S2_ALPHA_ARG2 & 15;
        vec4 _4187;
        if (_4190 == 0)
        {
            _4187 = _2956;
        }
        else
        {
            if (_4190 == 2)
            {
                _4187 = _3591;
            }
            else
            {
                if (_4190 == 3)
                {
                    _4187 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4187 = _3696;
                }
            }
        }
        vec4 _4204;
        if (S2_ALPHA_OP == 2)
        {
            _4204 = _4170;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4204 = _4187;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4204 = _4170 * _4187;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4204 = (_4170 * _4187) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4204 = _4170 + _4187;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4204 = mix(_4187, _4170, vec4(_3591.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4204 = mix(_4187, _4170, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4204 = mix(_4187, _4170, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _4204 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3696 = vec4(_4121.xyz, _4204.w);
    }
    if (STAGES > 3)
    {
        int _4267 = S3_COLOR_ARG1 & 15;
        vec4 _4264;
        if (_4267 == 0)
        {
            _4264 = _2956;
        }
        else
        {
            if (_4267 == 2)
            {
                _4264 = _3669;
            }
            else
            {
                if (_4267 == 3)
                {
                    _4264 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4264 = _3696;
                }
            }
        }
        int _4284 = S3_COLOR_ARG2 & 15;
        vec4 _4281;
        if (_4284 == 0)
        {
            _4281 = _2956;
        }
        else
        {
            if (_4284 == 2)
            {
                _4281 = _3669;
            }
            else
            {
                if (_4284 == 3)
                {
                    _4281 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4281 = _3696;
                }
            }
        }
        vec4 _4298;
        if (S3_COLOR_OP == 2)
        {
            _4298 = _4264;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4298 = _4281;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4298 = _4264 * _4281;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4298 = (_4264 * _4281) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4298 = _4264 + _4281;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4298 = mix(_4281, _4264, vec4(_3669.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4298 = mix(_4281, _4264, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4298 = mix(_4281, _4264, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _4298 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4350 = S3_ALPHA_ARG1 & 15;
        vec4 _4347;
        if (_4350 == 0)
        {
            _4347 = _2956;
        }
        else
        {
            if (_4350 == 2)
            {
                _4347 = _3669;
            }
            else
            {
                if (_4350 == 3)
                {
                    _4347 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4347 = _3696;
                }
            }
        }
        int _4367 = S3_ALPHA_ARG2 & 15;
        vec4 _4364;
        if (_4367 == 0)
        {
            _4364 = _2956;
        }
        else
        {
            if (_4367 == 2)
            {
                _4364 = _3669;
            }
            else
            {
                if (_4367 == 3)
                {
                    _4364 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4364 = _3696;
                }
            }
        }
        vec4 _4381;
        if (S3_ALPHA_OP == 2)
        {
            _4381 = _4347;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4381 = _4364;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4381 = _4347 * _4364;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4381 = (_4347 * _4364) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4381 = _4347 + _4364;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4381 = mix(_4364, _4347, vec4(_3669.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4381 = mix(_4364, _4347, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4381 = mix(_4364, _4347, vec4(_3696.w));
                                    }
                                    else
                                    {
                                        _4381 = _3696;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3696 = vec4(_4298.xyz, _4381.w);
    }
    vec4 _8464 = _3696;
    vec4 _8465 = _3696;
    vec4 _8466 = _3696;
    if (lit)
    {
        vec4 _3136 = vec4(0.0, 0.0, 0.0, _2908);
        vec4 _4430;
        if (STAGES > 0)
        {
            int _4470 = S0_COLOR_ARG1 & 15;
            vec4 _4467;
            if (_4470 == 0)
            {
                _4467 = _3136;
            }
            else
            {
                if (_4470 == 2)
                {
                    _4467 = _3435;
                }
                else
                {
                    if (_4470 == 3)
                    {
                        _4467 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4467 = _3136;
                    }
                }
            }
            int _4487 = S0_COLOR_ARG2 & 15;
            vec4 _4484;
            if (_4487 == 0)
            {
                _4484 = _3136;
            }
            else
            {
                if (_4487 == 2)
                {
                    _4484 = _3435;
                }
                else
                {
                    if (_4487 == 3)
                    {
                        _4484 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4484 = _3136;
                    }
                }
            }
            vec4 _4501;
            if (S0_COLOR_OP == 2)
            {
                _4501 = _4467;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4501 = _4484;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4501 = _4467 * _4484;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4501 = (_4467 * _4484) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4501 = _4467 + _4484;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4501 = mix(_4484, _4467, vec4(_3435.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4501 = mix(_4484, _4467, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4501 = mix(_4484, _4467, vec4(_2908));
                                        }
                                        else
                                        {
                                            _4501 = _3136;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4553 = S0_ALPHA_ARG1 & 15;
            vec4 _4550;
            if (_4553 == 0)
            {
                _4550 = _3136;
            }
            else
            {
                if (_4553 == 2)
                {
                    _4550 = _3435;
                }
                else
                {
                    if (_4553 == 3)
                    {
                        _4550 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4550 = _3136;
                    }
                }
            }
            int _4570 = S0_ALPHA_ARG2 & 15;
            vec4 _4567;
            if (_4570 == 0)
            {
                _4567 = _3136;
            }
            else
            {
                if (_4570 == 2)
                {
                    _4567 = _3435;
                }
                else
                {
                    if (_4570 == 3)
                    {
                        _4567 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4567 = _3136;
                    }
                }
            }
            vec4 _4584;
            if (S0_ALPHA_OP == 2)
            {
                _4584 = _4550;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4584 = _4567;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4584 = _4550 * _4567;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4584 = (_4550 * _4567) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4584 = _4550 + _4567;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4584 = mix(_4567, _4550, vec4(_3435.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4584 = mix(_4567, _4550, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4584 = mix(_4567, _4550, vec4(_2908));
                                        }
                                        else
                                        {
                                            _4584 = _3136;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4430 = vec4(_4501.xyz, _4584.w);
        }
        else
        {
            _4430 = _3136;
        }
        if (STAGES > 1)
        {
            int _4647 = S1_COLOR_ARG1 & 15;
            vec4 _4644;
            if (_4647 == 0)
            {
                _4644 = _3136;
            }
            else
            {
                if (_4647 == 2)
                {
                    _4644 = _3513;
                }
                else
                {
                    if (_4647 == 3)
                    {
                        _4644 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4644 = _4430;
                    }
                }
            }
            int _4664 = S1_COLOR_ARG2 & 15;
            vec4 _4661;
            if (_4664 == 0)
            {
                _4661 = _3136;
            }
            else
            {
                if (_4664 == 2)
                {
                    _4661 = _3513;
                }
                else
                {
                    if (_4664 == 3)
                    {
                        _4661 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4661 = _4430;
                    }
                }
            }
            vec4 _4678;
            if (S1_COLOR_OP == 2)
            {
                _4678 = _4644;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4678 = _4661;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4678 = _4644 * _4661;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4678 = (_4644 * _4661) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4678 = _4644 + _4661;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4678 = mix(_4661, _4644, vec4(_3513.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4678 = mix(_4661, _4644, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4678 = mix(_4661, _4644, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _4678 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4730 = S1_ALPHA_ARG1 & 15;
            vec4 _4727;
            if (_4730 == 0)
            {
                _4727 = _3136;
            }
            else
            {
                if (_4730 == 2)
                {
                    _4727 = _3513;
                }
                else
                {
                    if (_4730 == 3)
                    {
                        _4727 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4727 = _4430;
                    }
                }
            }
            int _4747 = S1_ALPHA_ARG2 & 15;
            vec4 _4744;
            if (_4747 == 0)
            {
                _4744 = _3136;
            }
            else
            {
                if (_4747 == 2)
                {
                    _4744 = _3513;
                }
                else
                {
                    if (_4747 == 3)
                    {
                        _4744 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4744 = _4430;
                    }
                }
            }
            vec4 _4761;
            if (S1_ALPHA_OP == 2)
            {
                _4761 = _4727;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4761 = _4744;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4761 = _4727 * _4744;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4761 = (_4727 * _4744) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4761 = _4727 + _4744;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4761 = mix(_4744, _4727, vec4(_3513.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4761 = mix(_4744, _4727, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4761 = mix(_4744, _4727, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _4761 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4430 = vec4(_4678.xyz, _4761.w);
        }
        if (STAGES > 2)
        {
            int _4824 = S2_COLOR_ARG1 & 15;
            vec4 _4821;
            if (_4824 == 0)
            {
                _4821 = _3136;
            }
            else
            {
                if (_4824 == 2)
                {
                    _4821 = _3591;
                }
                else
                {
                    if (_4824 == 3)
                    {
                        _4821 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4821 = _4430;
                    }
                }
            }
            int _4841 = S2_COLOR_ARG2 & 15;
            vec4 _4838;
            if (_4841 == 0)
            {
                _4838 = _3136;
            }
            else
            {
                if (_4841 == 2)
                {
                    _4838 = _3591;
                }
                else
                {
                    if (_4841 == 3)
                    {
                        _4838 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4838 = _4430;
                    }
                }
            }
            vec4 _4855;
            if (S2_COLOR_OP == 2)
            {
                _4855 = _4821;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4855 = _4838;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4855 = _4821 * _4838;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4855 = (_4821 * _4838) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4855 = _4821 + _4838;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4855 = mix(_4838, _4821, vec4(_3591.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4855 = mix(_4838, _4821, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4855 = mix(_4838, _4821, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _4855 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4907 = S2_ALPHA_ARG1 & 15;
            vec4 _4904;
            if (_4907 == 0)
            {
                _4904 = _3136;
            }
            else
            {
                if (_4907 == 2)
                {
                    _4904 = _3591;
                }
                else
                {
                    if (_4907 == 3)
                    {
                        _4904 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4904 = _4430;
                    }
                }
            }
            int _4924 = S2_ALPHA_ARG2 & 15;
            vec4 _4921;
            if (_4924 == 0)
            {
                _4921 = _3136;
            }
            else
            {
                if (_4924 == 2)
                {
                    _4921 = _3591;
                }
                else
                {
                    if (_4924 == 3)
                    {
                        _4921 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4921 = _4430;
                    }
                }
            }
            vec4 _4938;
            if (S2_ALPHA_OP == 2)
            {
                _4938 = _4904;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4938 = _4921;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4938 = _4904 * _4921;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4938 = (_4904 * _4921) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4938 = _4904 + _4921;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4938 = mix(_4921, _4904, vec4(_3591.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4938 = mix(_4921, _4904, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4938 = mix(_4921, _4904, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _4938 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4430 = vec4(_4855.xyz, _4938.w);
        }
        if (STAGES > 3)
        {
            int _5001 = S3_COLOR_ARG1 & 15;
            vec4 _4998;
            if (_5001 == 0)
            {
                _4998 = _3136;
            }
            else
            {
                if (_5001 == 2)
                {
                    _4998 = _3669;
                }
                else
                {
                    if (_5001 == 3)
                    {
                        _4998 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4998 = _4430;
                    }
                }
            }
            int _5018 = S3_COLOR_ARG2 & 15;
            vec4 _5015;
            if (_5018 == 0)
            {
                _5015 = _3136;
            }
            else
            {
                if (_5018 == 2)
                {
                    _5015 = _3669;
                }
                else
                {
                    if (_5018 == 3)
                    {
                        _5015 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5015 = _4430;
                    }
                }
            }
            vec4 _5032;
            if (S3_COLOR_OP == 2)
            {
                _5032 = _4998;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5032 = _5015;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5032 = _4998 * _5015;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5032 = (_4998 * _5015) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5032 = _4998 + _5015;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5032 = mix(_5015, _4998, vec4(_3669.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5032 = mix(_5015, _4998, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5032 = mix(_5015, _4998, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _5032 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5084 = S3_ALPHA_ARG1 & 15;
            vec4 _5081;
            if (_5084 == 0)
            {
                _5081 = _3136;
            }
            else
            {
                if (_5084 == 2)
                {
                    _5081 = _3669;
                }
                else
                {
                    if (_5084 == 3)
                    {
                        _5081 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5081 = _4430;
                    }
                }
            }
            int _5101 = S3_ALPHA_ARG2 & 15;
            vec4 _5098;
            if (_5101 == 0)
            {
                _5098 = _3136;
            }
            else
            {
                if (_5101 == 2)
                {
                    _5098 = _3669;
                }
                else
                {
                    if (_5101 == 3)
                    {
                        _5098 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5098 = _4430;
                    }
                }
            }
            vec4 _5115;
            if (S3_ALPHA_OP == 2)
            {
                _5115 = _5081;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5115 = _5098;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5115 = _5081 * _5098;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5115 = (_5081 * _5098) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5115 = _5081 + _5098;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5115 = mix(_5098, _5081, vec4(_3669.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5115 = mix(_5098, _5081, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5115 = mix(_5098, _5081, vec4(_4430.w));
                                        }
                                        else
                                        {
                                            _5115 = _4430;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4430 = vec4(_5032.xyz, _5115.w);
        }
        _8465 = _4430;
        vec4 _5165;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5165 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2908);
                break;
            }
            _5165 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2908);
            break;
        } while(false);
        vec4 _5209;
        if (STAGES > 0)
        {
            int _5249 = S0_COLOR_ARG1 & 15;
            vec4 _5246;
            if (_5249 == 0)
            {
                _5246 = _5165;
            }
            else
            {
                if (_5249 == 2)
                {
                    _5246 = _3435;
                }
                else
                {
                    if (_5249 == 3)
                    {
                        _5246 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5246 = _5165;
                    }
                }
            }
            int _5266 = S0_COLOR_ARG2 & 15;
            vec4 _5263;
            if (_5266 == 0)
            {
                _5263 = _5165;
            }
            else
            {
                if (_5266 == 2)
                {
                    _5263 = _3435;
                }
                else
                {
                    if (_5266 == 3)
                    {
                        _5263 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5263 = _5165;
                    }
                }
            }
            vec4 _5280;
            if (S0_COLOR_OP == 2)
            {
                _5280 = _5246;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5280 = _5263;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5280 = _5246 * _5263;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5280 = (_5246 * _5263) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5280 = _5246 + _5263;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5280 = mix(_5263, _5246, vec4(_3435.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5280 = mix(_5263, _5246, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5280 = mix(_5263, _5246, vec4(_5165.w));
                                        }
                                        else
                                        {
                                            _5280 = _5165;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5332 = S0_ALPHA_ARG1 & 15;
            vec4 _5329;
            if (_5332 == 0)
            {
                _5329 = _5165;
            }
            else
            {
                if (_5332 == 2)
                {
                    _5329 = _3435;
                }
                else
                {
                    if (_5332 == 3)
                    {
                        _5329 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5329 = _5165;
                    }
                }
            }
            int _5349 = S0_ALPHA_ARG2 & 15;
            vec4 _5346;
            if (_5349 == 0)
            {
                _5346 = _5165;
            }
            else
            {
                if (_5349 == 2)
                {
                    _5346 = _3435;
                }
                else
                {
                    if (_5349 == 3)
                    {
                        _5346 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5346 = _5165;
                    }
                }
            }
            vec4 _5363;
            if (S0_ALPHA_OP == 2)
            {
                _5363 = _5329;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5363 = _5346;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5363 = _5329 * _5346;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5363 = (_5329 * _5346) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5363 = _5329 + _5346;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5363 = mix(_5346, _5329, vec4(_3435.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5363 = mix(_5346, _5329, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5363 = mix(_5346, _5329, vec4(_5165.w));
                                        }
                                        else
                                        {
                                            _5363 = _5165;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5209 = vec4(_5280.xyz, _5363.w);
        }
        else
        {
            _5209 = _5165;
        }
        if (STAGES > 1)
        {
            int _5426 = S1_COLOR_ARG1 & 15;
            vec4 _5423;
            if (_5426 == 0)
            {
                _5423 = _5165;
            }
            else
            {
                if (_5426 == 2)
                {
                    _5423 = _3513;
                }
                else
                {
                    if (_5426 == 3)
                    {
                        _5423 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5423 = _5209;
                    }
                }
            }
            int _5443 = S1_COLOR_ARG2 & 15;
            vec4 _5440;
            if (_5443 == 0)
            {
                _5440 = _5165;
            }
            else
            {
                if (_5443 == 2)
                {
                    _5440 = _3513;
                }
                else
                {
                    if (_5443 == 3)
                    {
                        _5440 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5440 = _5209;
                    }
                }
            }
            vec4 _5457;
            if (S1_COLOR_OP == 2)
            {
                _5457 = _5423;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5457 = _5440;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5457 = _5423 * _5440;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5457 = (_5423 * _5440) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5457 = _5423 + _5440;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5457 = mix(_5440, _5423, vec4(_3513.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5457 = mix(_5440, _5423, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5457 = mix(_5440, _5423, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5457 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5509 = S1_ALPHA_ARG1 & 15;
            vec4 _5506;
            if (_5509 == 0)
            {
                _5506 = _5165;
            }
            else
            {
                if (_5509 == 2)
                {
                    _5506 = _3513;
                }
                else
                {
                    if (_5509 == 3)
                    {
                        _5506 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5506 = _5209;
                    }
                }
            }
            int _5526 = S1_ALPHA_ARG2 & 15;
            vec4 _5523;
            if (_5526 == 0)
            {
                _5523 = _5165;
            }
            else
            {
                if (_5526 == 2)
                {
                    _5523 = _3513;
                }
                else
                {
                    if (_5526 == 3)
                    {
                        _5523 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5523 = _5209;
                    }
                }
            }
            vec4 _5540;
            if (S1_ALPHA_OP == 2)
            {
                _5540 = _5506;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5540 = _5523;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5540 = _5506 * _5523;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5540 = (_5506 * _5523) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5540 = _5506 + _5523;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5540 = mix(_5523, _5506, vec4(_3513.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5540 = mix(_5523, _5506, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5540 = mix(_5523, _5506, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5540 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5209 = vec4(_5457.xyz, _5540.w);
        }
        if (STAGES > 2)
        {
            int _5603 = S2_COLOR_ARG1 & 15;
            vec4 _5600;
            if (_5603 == 0)
            {
                _5600 = _5165;
            }
            else
            {
                if (_5603 == 2)
                {
                    _5600 = _3591;
                }
                else
                {
                    if (_5603 == 3)
                    {
                        _5600 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5600 = _5209;
                    }
                }
            }
            int _5620 = S2_COLOR_ARG2 & 15;
            vec4 _5617;
            if (_5620 == 0)
            {
                _5617 = _5165;
            }
            else
            {
                if (_5620 == 2)
                {
                    _5617 = _3591;
                }
                else
                {
                    if (_5620 == 3)
                    {
                        _5617 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5617 = _5209;
                    }
                }
            }
            vec4 _5634;
            if (S2_COLOR_OP == 2)
            {
                _5634 = _5600;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5634 = _5617;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5634 = _5600 * _5617;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5634 = (_5600 * _5617) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5634 = _5600 + _5617;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5634 = mix(_5617, _5600, vec4(_3591.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5634 = mix(_5617, _5600, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5634 = mix(_5617, _5600, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5634 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5686 = S2_ALPHA_ARG1 & 15;
            vec4 _5683;
            if (_5686 == 0)
            {
                _5683 = _5165;
            }
            else
            {
                if (_5686 == 2)
                {
                    _5683 = _3591;
                }
                else
                {
                    if (_5686 == 3)
                    {
                        _5683 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5683 = _5209;
                    }
                }
            }
            int _5703 = S2_ALPHA_ARG2 & 15;
            vec4 _5700;
            if (_5703 == 0)
            {
                _5700 = _5165;
            }
            else
            {
                if (_5703 == 2)
                {
                    _5700 = _3591;
                }
                else
                {
                    if (_5703 == 3)
                    {
                        _5700 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5700 = _5209;
                    }
                }
            }
            vec4 _5717;
            if (S2_ALPHA_OP == 2)
            {
                _5717 = _5683;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5717 = _5700;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5717 = _5683 * _5700;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5717 = (_5683 * _5700) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5717 = _5683 + _5700;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5717 = mix(_5700, _5683, vec4(_3591.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5717 = mix(_5700, _5683, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5717 = mix(_5700, _5683, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5717 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5209 = vec4(_5634.xyz, _5717.w);
        }
        if (STAGES > 3)
        {
            int _5780 = S3_COLOR_ARG1 & 15;
            vec4 _5777;
            if (_5780 == 0)
            {
                _5777 = _5165;
            }
            else
            {
                if (_5780 == 2)
                {
                    _5777 = _3669;
                }
                else
                {
                    if (_5780 == 3)
                    {
                        _5777 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5777 = _5209;
                    }
                }
            }
            int _5797 = S3_COLOR_ARG2 & 15;
            vec4 _5794;
            if (_5797 == 0)
            {
                _5794 = _5165;
            }
            else
            {
                if (_5797 == 2)
                {
                    _5794 = _3669;
                }
                else
                {
                    if (_5797 == 3)
                    {
                        _5794 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5794 = _5209;
                    }
                }
            }
            vec4 _5811;
            if (S3_COLOR_OP == 2)
            {
                _5811 = _5777;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5811 = _5794;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5811 = _5777 * _5794;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5811 = (_5777 * _5794) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5811 = _5777 + _5794;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5811 = mix(_5794, _5777, vec4(_3669.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5811 = mix(_5794, _5777, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5811 = mix(_5794, _5777, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5811 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5863 = S3_ALPHA_ARG1 & 15;
            vec4 _5860;
            if (_5863 == 0)
            {
                _5860 = _5165;
            }
            else
            {
                if (_5863 == 2)
                {
                    _5860 = _3669;
                }
                else
                {
                    if (_5863 == 3)
                    {
                        _5860 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5860 = _5209;
                    }
                }
            }
            int _5880 = S3_ALPHA_ARG2 & 15;
            vec4 _5877;
            if (_5880 == 0)
            {
                _5877 = _5165;
            }
            else
            {
                if (_5880 == 2)
                {
                    _5877 = _3669;
                }
                else
                {
                    if (_5880 == 3)
                    {
                        _5877 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5877 = _5209;
                    }
                }
            }
            vec4 _5894;
            if (S3_ALPHA_OP == 2)
            {
                _5894 = _5860;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5894 = _5877;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5894 = _5860 * _5877;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5894 = (_5860 * _5877) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5894 = _5860 + _5877;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5894 = mix(_5877, _5860, vec4(_3669.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5894 = mix(_5877, _5860, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5894 = mix(_5877, _5860, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5894 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5209 = vec4(_5811.xyz, _5894.w);
        }
        _8466 = _5209;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8464.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8471 = _8464;
    vec4 _8472 = _8465;
    vec4 _8473 = _8466;
    vec4 _5944;
    do
    {
        float _6093;
        if (vView.w != 0.0)
        {
            _6093 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6093 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6118 = clamp(_8471.xyz, vec3(0.0), vec3(1.0));
            vec3 _5966 = _6118 * clamp(_8471.w, 0.0, 1.0);
            vec3 _6124 = abs(_5966);
            vec3 _6126 = _6124 * vec3(0.077399380505084991455078125);
            vec3 _6131 = pow((_6124 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6119;
            if (_6124.x <= 0.040449999272823333740234375)
            {
                _6119 = _6126.x;
            }
            else
            {
                _6119 = _6131.x;
            }
            float _6120;
            if (_6124.y <= 0.040449999272823333740234375)
            {
                _6120 = _6126.y;
            }
            else
            {
                _6120 = _6131.y;
            }
            float _6121;
            if (_6124.z <= 0.040449999272823333740234375)
            {
                _6121 = _6126.z;
            }
            else
            {
                _6121 = _6131.z;
            }
            vec3 _6166 = abs(_6118);
            vec3 _6168 = _6166 * vec3(0.077399380505084991455078125);
            vec3 _6173 = pow((_6166 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6161;
            if (_6166.x <= 0.040449999272823333740234375)
            {
                _6161 = _6168.x;
            }
            else
            {
                _6161 = _6173.x;
            }
            float _6162;
            if (_6166.y <= 0.040449999272823333740234375)
            {
                _6162 = _6168.y;
            }
            else
            {
                _6162 = _6173.y;
            }
            float _6163;
            if (_6166.z <= 0.040449999272823333740234375)
            {
                _6163 = _6168.z;
            }
            else
            {
                _6163 = _6173.z;
            }
            _5944 = vec4(min((vec3(ivec3(sign(_5966))) * vec3(_6119, _6120, _6121)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6118))) * vec3(_6161, _6162, _6163)) * _6093, 1.0);
            break;
        }
        vec3 _6205 = clamp(_8471.xyz, vec3(0.0), vec3(1.0));
        vec3 _6211 = abs(_6205);
        vec3 _6213 = _6211 * vec3(0.077399380505084991455078125);
        vec3 _6218 = pow((_6211 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6206;
        if (_6211.x <= 0.040449999272823333740234375)
        {
            _6206 = _6213.x;
        }
        else
        {
            _6206 = _6218.x;
        }
        float _6207;
        if (_6211.y <= 0.040449999272823333740234375)
        {
            _6207 = _6213.y;
        }
        else
        {
            _6207 = _6218.y;
        }
        float _6208;
        if (_6211.z <= 0.040449999272823333740234375)
        {
            _6208 = _6213.z;
        }
        else
        {
            _6208 = _6218.z;
        }
        vec3 _6247 = vec3(ivec3(sign(_6205))) * vec3(_6206, _6207, _6208);
        vec3 _5945;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6250 = clamp(_8472.xyz, vec3(0.0), vec3(1.0));
            vec3 _6256 = abs(_6250);
            vec3 _6258 = _6256 * vec3(0.077399380505084991455078125);
            vec3 _6263 = pow((_6256 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6251;
            if (_6256.x <= 0.040449999272823333740234375)
            {
                _6251 = _6258.x;
            }
            else
            {
                _6251 = _6263.x;
            }
            float _6252;
            if (_6256.y <= 0.040449999272823333740234375)
            {
                _6252 = _6258.y;
            }
            else
            {
                _6252 = _6263.y;
            }
            float _6253;
            if (_6256.z <= 0.040449999272823333740234375)
            {
                _6253 = _6258.z;
            }
            else
            {
                _6253 = _6263.z;
            }
            vec3 _6292 = vec3(ivec3(sign(_6250))) * vec3(_6251, _6252, _6253);
            vec3 _5994 = normalize(-vView.xyz);
            float _5998 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5946 = vec3(0.0);
            vec3 _5947 = vec3(0.0);
            float _5948 = 1.0;
            int _5949 = 0;
            vec3 _6295 = clamp(_8473.xyz, vec3(0.0), vec3(1.0));
            vec3 _6301 = abs(_6295);
            vec3 _6303 = _6301 * vec3(0.077399380505084991455078125);
            vec3 _6308 = pow((_6301 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6296;
            if (_6301.x <= 0.040449999272823333740234375)
            {
                _6296 = _6303.x;
            }
            else
            {
                _6296 = _6308.x;
            }
            float _6297;
            if (_6301.y <= 0.040449999272823333740234375)
            {
                _6297 = _6303.y;
            }
            else
            {
                _6297 = _6308.y;
            }
            float _6298;
            if (_6301.z <= 0.040449999272823333740234375)
            {
                _6298 = _6303.z;
            }
            else
            {
                _6298 = _6308.z;
            }
            vec3 _6337 = vec3(ivec3(sign(_6295))) * vec3(_6296, _6297, _6298);
            float _5950;
            float _6352;
            bool _6356;
            float _6357;
            float _6507;
            bool _6508;
            float _6537;
            bool _6550;
            bool _6552;
            float _6553;
            float _6645;
            bool _6664;
            int _6665;
            float _6666;
            float _6751;
            bool _6752;
            float _6796;
            bool _6797;
            float _6826;
            bool _6867;
            int _6868;
            float _6869;
            float _6954;
            bool _6955;
            float _6999;
            bool _7000;
            float _7029;
            float _7071;
            float _7088;
            bool _7089;
            float _7189;
            float _7211;
            float _7233;
            float _7255;
            float _7277;
            vec4 _7298;
            vec4 _7299;
            vec4 _7300;
            vec4 _7301;
            float _7500;
            float _7574;
            float _7596;
            float _7618;
            float _7635;
            bool _7636;
            float _7736;
            float _7758;
            float _7780;
            float _7802;
            float _7824;
            vec4 _7845;
            vec4 _7846;
            vec4 _7847;
            vec4 _7848;
            float _8047;
            float _8121;
            float _8143;
            float _8165;
            float _8166;
            vec3 _8167;
            vec2 _8385;
            float _8386;
            int _8387;
            float _8388;
            float _8389;
            vec2 _8412;
            float _8413;
            int _8414;
            float _8415;
            float _8416;
            vec4 _8481;
            float _8482;
            float _8483;
            vec4 _8502;
            float _8503;
            float _8504;
            for (;;)
            {
                if (!(_5949 < 10))
                {
                    break;
                }
                if (_5949 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5949].shadow.x > 0.5)
                {
                    do
                    {
                        int _6365 = int(SceneLights_1.gObjectLights.data[_5949].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5949].shadow.y <= 0.0)
                        {
                            _6352 = 1.0;
                            break;
                        }
                        float _6355 = 0.0;
                        if (_6365 == 16)
                        {
                            _6549 = false;
                            do
                            {
                                int _6561 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6355 = 0.0;
                                int _6551 = 0;
                                for (;;)
                                {
                                    bool _6569_ladder_break = false;
                                    do
                                    {
                                        if (!(_6551 < 4))
                                        {
                                            _6569_ladder_break = true;
                                            break;
                                        }
                                        if (_6551 >= _6561)
                                        {
                                            _6569_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6645 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6551].xyz);
                                        }
                                        else
                                        {
                                            _6645 = vView.z;
                                        }
                                        if (_6645 > DeferredShadows_1.gCascadeSplit[_6551])
                                        {
                                            _6552 = true;
                                        }
                                        else
                                        {
                                            int _6673 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6752 = true;
                                                }
                                                else
                                                {
                                                    _6752 = DeferredShadows_1.gCascadeTexel[_6551] <= 0.0;
                                                }
                                                if (_6752)
                                                {
                                                    _6751 = 1.0;
                                                    break;
                                                }
                                                _6751 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6551]);
                                                break;
                                            } while(false);
                                            if (_6673 >= 3)
                                            {
                                                _6664 = _6673 <= 5;
                                            }
                                            else
                                            {
                                                _6664 = false;
                                            }
                                            if (_6664)
                                            {
                                                _6665 = clamp(int(floor((((float(3 + (2 * (_6673 - 3))) * _6751) - 1.0) * 0.5) + 0.5)), 1, _6673 + (-2)) + 2;
                                                _6666 = 1.0;
                                            }
                                            else
                                            {
                                                _6665 = _6673;
                                                _6666 = _6751;
                                            }
                                            do
                                            {
                                                if (_6665 == 1)
                                                {
                                                    _6796 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6665 == 2)
                                                {
                                                    _6797 = true;
                                                }
                                                else
                                                {
                                                    _6797 = _6665 == 6;
                                                }
                                                if (_6797)
                                                {
                                                    _6796 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6665 >= 3)
                                                {
                                                    _6797 = _6665 <= 5;
                                                }
                                                else
                                                {
                                                    _6797 = false;
                                                }
                                                if (_6797)
                                                {
                                                    _6796 = float(_6665 - 3) + 1.5;
                                                    break;
                                                }
                                                _6796 = 0.0;
                                                break;
                                            } while(false);
                                            float _6689 = _6666;
                                            float _6690 = _6796 * _6689;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6826 = max(1.0, _6690);
                                            }
                                            else
                                            {
                                                _6826 = 1.0;
                                            }
                                            vec3 _6698 = vView.xyz + (_2872 * ((SceneLights_1.gObjectLights.data[_5949].shadow.z * _6826) * DeferredShadows_1.gCascadeTexel[_6551]));
                                            int _6840 = _6551 * 4;
                                            vec3 _6866 = (((DeferredShadows_1.gCascadeMatrix.data[_6840].xyz * _6698.x) + (DeferredShadows_1.gCascadeMatrix.data[_6840 + 1].xyz * _6698.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6840 + 2].xyz * _6698.z)) + DeferredShadows_1.gCascadeMatrix.data[_6840 + 3].xyz;
                                            float _6704 = (_6690 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6705 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6707 = 1.0 - _6705;
                                            float _6710 = _6866.z;
                                            _8481 = vec4(_6705, _6705, _6707, _6707);
                                            _8482 = float(_6551);
                                            _8483 = _6710;
                                            _8385 = _6866.xy;
                                            _8386 = DeferredShadows_1.gCascadeParams.z * _6666;
                                            _8387 = _6665;
                                            _8388 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6710 >= 1.0)
                                            {
                                                _6666 = 1.0;
                                            }
                                            else
                                            {
                                                _6666 = -1.0;
                                            }
                                            _8389 = _6666;
                                            float _6728 = _6866.x;
                                            if (_6728 < _6704)
                                            {
                                                _6664 = true;
                                            }
                                            else
                                            {
                                                _6664 = _6866.y < _6704;
                                            }
                                            if (_6664)
                                            {
                                                _6664 = true;
                                            }
                                            else
                                            {
                                                _6664 = _6728 > (1.0 - _6704);
                                            }
                                            if (_6664)
                                            {
                                                _6664 = true;
                                            }
                                            else
                                            {
                                                _6664 = _6866.y > (1.0 - _6704);
                                            }
                                            _6552 = !(!_6664);
                                        }
                                        if (_6552)
                                        {
                                            break;
                                        }
                                        _8502 = _8481;
                                        _8503 = _8482;
                                        _8504 = _8483;
                                        _8412 = _8385;
                                        _8413 = _8386;
                                        _8414 = _8387;
                                        _8415 = _8388;
                                        _8416 = _8389;
                                        if (_6551 > 0)
                                        {
                                            _6553 = DeferredShadows_1.gCascadeSplit[_6551 - 1];
                                        }
                                        else
                                        {
                                            _6553 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6610 = (DeferredShadows_1.gCascadeSplit[_6551] - _6553) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6610 > 0.0)
                                        {
                                            _6553 = clamp((_6645 - (DeferredShadows_1.gCascadeSplit[_6551] - _6610)) / _6610, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6553 = 0.0;
                                        }
                                        _6355 = _6553;
                                        if (_6553 > 0.0)
                                        {
                                            if ((_6551 + 1) >= _6561)
                                            {
                                                _8416 = 1.0;
                                            }
                                            else
                                            {
                                                int _6627 = _6551 + 1;
                                                int _6876 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6955 = true;
                                                    }
                                                    else
                                                    {
                                                        _6955 = DeferredShadows_1.gCascadeTexel[_6627] <= 0.0;
                                                    }
                                                    if (_6955)
                                                    {
                                                        _6954 = 1.0;
                                                        break;
                                                    }
                                                    _6954 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6627]);
                                                    break;
                                                } while(false);
                                                if (_6876 >= 3)
                                                {
                                                    _6867 = _6876 <= 5;
                                                }
                                                else
                                                {
                                                    _6867 = false;
                                                }
                                                if (_6867)
                                                {
                                                    _6868 = clamp(int(floor((((float(3 + (2 * (_6876 - 3))) * _6954) - 1.0) * 0.5) + 0.5)), 1, _6876 + (-2)) + 2;
                                                    _6869 = 1.0;
                                                }
                                                else
                                                {
                                                    _6868 = _6876;
                                                    _6869 = _6954;
                                                }
                                                do
                                                {
                                                    if (_6868 == 1)
                                                    {
                                                        _6999 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6868 == 2)
                                                    {
                                                        _7000 = true;
                                                    }
                                                    else
                                                    {
                                                        _7000 = _6868 == 6;
                                                    }
                                                    if (_7000)
                                                    {
                                                        _6999 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6868 >= 3)
                                                    {
                                                        _7000 = _6868 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7000 = false;
                                                    }
                                                    if (_7000)
                                                    {
                                                        _6999 = float(_6868 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _6999 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6892 = _6869;
                                                float _6893 = _6999 * _6892;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7029 = max(1.0, _6893);
                                                }
                                                else
                                                {
                                                    _7029 = 1.0;
                                                }
                                                vec3 _6901 = vView.xyz + (_2872 * ((SceneLights_1.gObjectLights.data[_5949].shadow.z * _7029) * DeferredShadows_1.gCascadeTexel[_6627]));
                                                int _7043 = _6627 * 4;
                                                vec3 _7069 = (((DeferredShadows_1.gCascadeMatrix.data[_7043].xyz * _6901.x) + (DeferredShadows_1.gCascadeMatrix.data[_7043 + 1].xyz * _6901.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7043 + 2].xyz * _6901.z)) + DeferredShadows_1.gCascadeMatrix.data[_7043 + 3].xyz;
                                                float _6907 = (_6893 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6908 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6910 = 1.0 - _6908;
                                                float _6913 = _7069.z;
                                                _8502 = vec4(_6908, _6908, _6910, _6910);
                                                _8503 = float(_6627);
                                                _8504 = _6913;
                                                _8412 = _7069.xy;
                                                _8413 = DeferredShadows_1.gCascadeParams.z * _6869;
                                                _8414 = _6868;
                                                _8415 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6913 >= 1.0)
                                                {
                                                    _6869 = 1.0;
                                                }
                                                else
                                                {
                                                    _6869 = -1.0;
                                                }
                                                _8416 = _6869;
                                                float _6931 = _7069.x;
                                                if (_6931 < _6907)
                                                {
                                                    _6867 = true;
                                                }
                                                else
                                                {
                                                    _6867 = _7069.y < _6907;
                                                }
                                                if (_6867)
                                                {
                                                    _6867 = true;
                                                }
                                                else
                                                {
                                                    _6867 = _6931 > (1.0 - _6907);
                                                }
                                                if (_6867)
                                                {
                                                    _6867 = true;
                                                }
                                                else
                                                {
                                                    _6867 = _7069.y > (1.0 - _6907);
                                                }
                                                if (!(!_6867))
                                                {
                                                    _6355 = 0.0;
                                                }
                                            }
                                        }
                                        _6549 = true;
                                        _6550 = true;
                                        _6569_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6569_ladder_break)
                                    {
                                        break;
                                    }
                                    _6551++;
                                    continue;
                                }
                                if (_6549)
                                {
                                    break;
                                }
                                _6549 = true;
                                _6550 = false;
                                break;
                            } while(false);
                            if (!_6550)
                            {
                                _6352 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6365 < 0)
                            {
                                _6356 = true;
                            }
                            else
                            {
                                _6356 = _6365 >= 16;
                            }
                            if (_6356)
                            {
                                _6352 = 1.0;
                                break;
                            }
                            int _6384 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6384 == 1)
                                {
                                    _6507 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6384 == 2)
                                {
                                    _6508 = true;
                                }
                                else
                                {
                                    _6508 = _6384 == 6;
                                }
                                if (_6508)
                                {
                                    _6507 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6384 >= 3)
                                {
                                    _6508 = _6384 <= 5;
                                }
                                else
                                {
                                    _6508 = false;
                                }
                                if (_6508)
                                {
                                    _6507 = float(_6384 - 3) + 1.5;
                                    break;
                                }
                                _6507 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6537 = max(1.0, _6507);
                            }
                            else
                            {
                                _6537 = 1.0;
                            }
                            vec3 _6397 = vView.xyz + (_2872 * ((SceneLights_1.gObjectLights.data[_5949].shadow.z * _6537) * length(SceneLights_1.gObjectLights.data[_5949].position.xyz - vView.xyz)));
                            int _6398 = _6365 * 4;
                            vec4 _6420 = (((DeferredShadows_1.gShadowMatrix.data[_6398] * _6397.x) + (DeferredShadows_1.gShadowMatrix.data[_6398 + 1] * _6397.y)) + (DeferredShadows_1.gShadowMatrix.data[_6398 + 2] * _6397.z)) + DeferredShadows_1.gShadowMatrix.data[_6398 + 3];
                            float _6421 = _6420.w;
                            if (_6421 <= 0.0)
                            {
                                _6352 = 1.0;
                                break;
                            }
                            vec3 _6427 = _6420.xyz / vec3(_6421);
                            float _6432 = _6427.z;
                            if (_6432 >= 1.0)
                            {
                                _6356 = true;
                            }
                            else
                            {
                                _6356 = _6427.x < DeferredShadows_1.gShadowRect.data[_6365].x;
                            }
                            if (_6356)
                            {
                                _6356 = true;
                            }
                            else
                            {
                                _6356 = _6427.y < DeferredShadows_1.gShadowRect.data[_6365].y;
                            }
                            if (_6356)
                            {
                                _6356 = true;
                            }
                            else
                            {
                                _6356 = _6427.x > DeferredShadows_1.gShadowRect.data[_6365].z;
                            }
                            if (_6356)
                            {
                                _6356 = true;
                            }
                            else
                            {
                                _6356 = _6427.y > DeferredShadows_1.gShadowRect.data[_6365].w;
                            }
                            if (_6356)
                            {
                                _6352 = 1.0;
                                break;
                            }
                            float _6466 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6474 = vec4(DeferredShadows_1.gShadowRect.data[_6365].xy + vec2(_6466), DeferredShadows_1.gShadowRect.data[_6365].zw - vec2(_6466));
                            _8481 = _6474;
                            _8482 = -1.0;
                            _8483 = _6432;
                            vec2 _6477 = _6427.xy;
                            _8385 = _6477;
                            _8386 = DeferredShadows_1.gShadowParams.x;
                            _8387 = _6384;
                            _8388 = DeferredShadows_1.gShadowParams.z;
                            _8389 = -1.0;
                            _8502 = _6474;
                            _8503 = -1.0;
                            _8504 = _6432;
                            _8412 = _6477;
                            _8413 = DeferredShadows_1.gShadowParams.x;
                            _8414 = _6384;
                            _8415 = DeferredShadows_1.gShadowParams.z;
                            _8416 = -1.0;
                        }
                        do
                        {
                            if (_8389 >= 0.0)
                            {
                                _7071 = _8389;
                                break;
                            }
                            do
                            {
                                if (_8387 == 1)
                                {
                                    float _7098 = _8388 * _8386;
                                    float _7099 = _7098 * 0.5;
                                    float _7100 = _7098 * (-0.5);
                                    do
                                    {
                                        vec2 _7196 = clamp(_8385 + vec2(_7100), _8481.xy, _8481.zw);
                                        if (_8482 < 0.0)
                                        {
                                            _7189 = texture(tex8, vec3(_7196, _8483));
                                            break;
                                        }
                                        _7189 = texture(tex9, vec4(vec3(_7196, _8482), _8483));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7218 = clamp(_8385 + vec2(_7099, _7100), _8481.xy, _8481.zw);
                                        if (_8482 < 0.0)
                                        {
                                            _7211 = texture(tex8, vec3(_7218, _8483));
                                            break;
                                        }
                                        _7211 = texture(tex9, vec4(vec3(_7218, _8482), _8483));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7240 = clamp(_8385 + vec2(_7100, _7099), _8481.xy, _8481.zw);
                                        if (_8482 < 0.0)
                                        {
                                            _7233 = texture(tex8, vec3(_7240, _8483));
                                            break;
                                        }
                                        _7233 = texture(tex9, vec4(vec3(_7240, _8482), _8483));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7262 = clamp(_8385 + vec2(_7099), _8481.xy, _8481.zw);
                                        if (_8482 < 0.0)
                                        {
                                            _7255 = texture(tex8, vec3(_7262, _8483));
                                            break;
                                        }
                                        _7255 = texture(tex9, vec4(vec3(_7262, _8482), _8483));
                                        break;
                                    } while(false);
                                    _7088 = (((_7189 + _7211) + _7233) + _7255) * 0.25;
                                    break;
                                }
                                if (_8387 == 2)
                                {
                                    int _7090 = -1;
                                    float _7091 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7090 <= 1))
                                        {
                                            break;
                                        }
                                        int _7092 = -1;
                                        for (;;)
                                        {
                                            if (!(_7092 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7284 = clamp(_8385 + (vec2(float(_7092), float(_7090)) * (_8388 * _8386)), _8481.xy, _8481.zw);
                                                if (_8482 < 0.0)
                                                {
                                                    _7277 = texture(tex8, vec3(_7284, _8483));
                                                    break;
                                                }
                                                _7277 = texture(tex9, vec4(vec3(_7284, _8482), _8483));
                                                break;
                                            } while(false);
                                            _7092++;
                                            _7091 += _7277;
                                            continue;
                                        }
                                        _7090++;
                                        continue;
                                    }
                                    _7088 = _7091 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8387 >= 3)
                                {
                                    _7089 = _8387 <= 5;
                                }
                                else
                                {
                                    _7089 = false;
                                }
                                if (_7089)
                                {
                                    int _7171 = 3 + (2 * (_8387 - 3));
                                    vec2 _7310 = (_8385 / vec2(_8386)) + vec2(0.5);
                                    vec2 _7311 = floor(_7310);
                                    vec2 _7312 = _7310 - _7311;
                                    vec2 _7315 = (_7311 - vec2(0.5)) * _8386;
                                    float _7316 = _7312.x;
                                    if (_7171 == 3)
                                    {
                                        float _7431 = 2.0 * _7316;
                                        float _7432 = 3.0 - _7431;
                                        float _7433 = 1.0 + _7431;
                                        _7298 = vec4(_7432, _7433, 0.0, 0.0);
                                        _7299 = vec4(((2.0 - _7316) / _7432) - 1.0, (_7316 / _7433) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7171 == 5)
                                        {
                                            float _7416 = 3.0 * _7316;
                                            float _7417 = 4.0 - _7416;
                                            float _7418 = 1.0 + _7416;
                                            _7298 = vec4(_7417, 7.0, _7418, 0.0);
                                            _7299 = vec4(((3.0 - (2.0 * _7316)) / _7417) - 2.0, (3.0 + _7316) * 0.14285714924335479736328125, (_7316 / _7418) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7390 = 5.0 * _7316;
                                            float _7391 = _7390 - 6.0;
                                            float _7392 = 11.0 * _7316;
                                            float _7393 = _7392 - 28.0;
                                            float _7395 = (-17.0) - _7392;
                                            float _7397 = (-1.0) - _7390;
                                            _7298 = vec4(_7391, _7393, _7395, _7397);
                                            float _7399 = 4.0 * _7316;
                                            _7299 = vec4(((_7399 - 5.0) / _7391) - 3.0, ((_7399 - 16.0) / _7393) - 1.0, (((-5.0) - (7.0 * _7316)) / _7395) + 1.0, ((-_7316) / _7397) + 3.0);
                                        }
                                    }
                                    float _7318 = _7312.y;
                                    if (_7171 == 3)
                                    {
                                        float _7488 = 2.0 * _7318;
                                        float _7489 = 3.0 - _7488;
                                        float _7490 = 1.0 + _7488;
                                        _7300 = vec4(_7489, _7490, 0.0, 0.0);
                                        _7301 = vec4(((2.0 - _7318) / _7489) - 1.0, (_7318 / _7490) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7171 == 5)
                                        {
                                            float _7473 = 3.0 * _7318;
                                            float _7474 = 4.0 - _7473;
                                            float _7475 = 1.0 + _7473;
                                            _7300 = vec4(_7474, 7.0, _7475, 0.0);
                                            _7301 = vec4(((3.0 - (2.0 * _7318)) / _7474) - 2.0, (3.0 + _7318) * 0.14285714924335479736328125, (_7318 / _7475) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7447 = 5.0 * _7318;
                                            float _7448 = _7447 - 6.0;
                                            float _7449 = 11.0 * _7318;
                                            float _7450 = _7449 - 28.0;
                                            float _7452 = (-17.0) - _7449;
                                            float _7454 = (-1.0) - _7447;
                                            _7300 = vec4(_7448, _7450, _7452, _7454);
                                            float _7456 = 4.0 * _7318;
                                            _7301 = vec4(((_7456 - 5.0) / _7448) - 3.0, ((_7456 - 16.0) / _7450) - 1.0, (((-5.0) - (7.0 * _7318)) / _7452) + 1.0, ((-_7318) / _7454) + 3.0);
                                        }
                                    }
                                    int _7321 = (_7171 / 2) + 1;
                                    int _7302 = 0;
                                    float _7303 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7302 < 4))
                                        {
                                            break;
                                        }
                                        if (_7302 >= _7321)
                                        {
                                            break;
                                        }
                                        int _7304 = 0;
                                        for (;;)
                                        {
                                            if (!(_7304 < 4))
                                            {
                                                break;
                                            }
                                            if (_7304 >= _7321)
                                            {
                                                break;
                                            }
                                            int _7346 = _7304;
                                            do
                                            {
                                                vec2 _7507 = clamp(_7315 + (vec2(_7299[_7346], _7301[_7302]) * _8386), _8481.xy, _8481.zw);
                                                if (_8482 < 0.0)
                                                {
                                                    _7500 = texture(tex8, vec3(_7507, _8483));
                                                    break;
                                                }
                                                _7500 = texture(tex9, vec4(vec3(_7507, _8482), _8483));
                                                break;
                                            } while(false);
                                            _7304++;
                                            _7303 += ((_7298[_7346] * _7300[_7302]) * _7500);
                                            continue;
                                        }
                                        _7302++;
                                        continue;
                                    }
                                    _7088 = _7303 / (dot(_7298, vec4(1.0)) * dot(_7300, vec4(1.0)));
                                    break;
                                }
                                if (_8387 == 6)
                                {
                                    int _7181 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7182 = _8388 * _8386;
                                    float _7526 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7521 = 0;
                                    float _7522 = 0.0;
                                    float _7527 = float(_7181);
                                    for (;;)
                                    {
                                        if (!(_7521 < 32))
                                        {
                                            break;
                                        }
                                        if (_7521 >= _7181)
                                        {
                                            break;
                                        }
                                        float _7548 = (float(_7521) * 2.3999631404876708984375) + _7526;
                                        do
                                        {
                                            vec2 _7581 = clamp(_8385 + (vec2(cos(_7548), sin(_7548)) * (sqrt((float(_7521) + 0.5) / _7527) * _7182)), _8481.xy, _8481.zw);
                                            if (_8482 < 0.0)
                                            {
                                                _7574 = texture(tex8, vec3(_7581, _8483));
                                                break;
                                            }
                                            _7574 = texture(tex9, vec4(vec3(_7581, _8482), _8483));
                                            break;
                                        } while(false);
                                        _7521++;
                                        _7522 += _7574;
                                        continue;
                                    }
                                    _7088 = _7522 / _7527;
                                    break;
                                }
                                do
                                {
                                    vec2 _7603 = clamp(_8385, _8481.xy, _8481.zw);
                                    if (_8482 < 0.0)
                                    {
                                        _7596 = texture(tex8, vec3(_7603, _8483));
                                        break;
                                    }
                                    _7596 = texture(tex9, vec4(vec3(_7603, _8482), _8483));
                                    break;
                                } while(false);
                                _7088 = _7596;
                                break;
                            } while(false);
                            _7071 = _7088;
                            break;
                        } while(false);
                        if (_6355 > 0.0)
                        {
                            do
                            {
                                if (_8416 >= 0.0)
                                {
                                    _7618 = _8416;
                                    break;
                                }
                                do
                                {
                                    if (_8414 == 1)
                                    {
                                        float _7645 = _8415 * _8413;
                                        float _7646 = _7645 * 0.5;
                                        float _7647 = _7645 * (-0.5);
                                        do
                                        {
                                            vec2 _7743 = clamp(_8412 + vec2(_7647), _8502.xy, _8502.zw);
                                            if (_8503 < 0.0)
                                            {
                                                _7736 = texture(tex8, vec3(_7743, _8504));
                                                break;
                                            }
                                            _7736 = texture(tex9, vec4(vec3(_7743, _8503), _8504));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7765 = clamp(_8412 + vec2(_7646, _7647), _8502.xy, _8502.zw);
                                            if (_8503 < 0.0)
                                            {
                                                _7758 = texture(tex8, vec3(_7765, _8504));
                                                break;
                                            }
                                            _7758 = texture(tex9, vec4(vec3(_7765, _8503), _8504));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7787 = clamp(_8412 + vec2(_7647, _7646), _8502.xy, _8502.zw);
                                            if (_8503 < 0.0)
                                            {
                                                _7780 = texture(tex8, vec3(_7787, _8504));
                                                break;
                                            }
                                            _7780 = texture(tex9, vec4(vec3(_7787, _8503), _8504));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7809 = clamp(_8412 + vec2(_7646), _8502.xy, _8502.zw);
                                            if (_8503 < 0.0)
                                            {
                                                _7802 = texture(tex8, vec3(_7809, _8504));
                                                break;
                                            }
                                            _7802 = texture(tex9, vec4(vec3(_7809, _8503), _8504));
                                            break;
                                        } while(false);
                                        _7635 = (((_7736 + _7758) + _7780) + _7802) * 0.25;
                                        break;
                                    }
                                    if (_8414 == 2)
                                    {
                                        int _7637 = -1;
                                        float _7638 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7637 <= 1))
                                            {
                                                break;
                                            }
                                            int _7639 = -1;
                                            for (;;)
                                            {
                                                if (!(_7639 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7831 = clamp(_8412 + (vec2(float(_7639), float(_7637)) * (_8415 * _8413)), _8502.xy, _8502.zw);
                                                    if (_8503 < 0.0)
                                                    {
                                                        _7824 = texture(tex8, vec3(_7831, _8504));
                                                        break;
                                                    }
                                                    _7824 = texture(tex9, vec4(vec3(_7831, _8503), _8504));
                                                    break;
                                                } while(false);
                                                _7639++;
                                                _7638 += _7824;
                                                continue;
                                            }
                                            _7637++;
                                            continue;
                                        }
                                        _7635 = _7638 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8414 >= 3)
                                    {
                                        _7636 = _8414 <= 5;
                                    }
                                    else
                                    {
                                        _7636 = false;
                                    }
                                    if (_7636)
                                    {
                                        int _7718 = 3 + (2 * (_8414 - 3));
                                        vec2 _7857 = (_8412 / vec2(_8413)) + vec2(0.5);
                                        vec2 _7858 = floor(_7857);
                                        vec2 _7859 = _7857 - _7858;
                                        vec2 _7862 = (_7858 - vec2(0.5)) * _8413;
                                        float _7863 = _7859.x;
                                        if (_7718 == 3)
                                        {
                                            float _7978 = 2.0 * _7863;
                                            float _7979 = 3.0 - _7978;
                                            float _7980 = 1.0 + _7978;
                                            _7845 = vec4(_7979, _7980, 0.0, 0.0);
                                            _7846 = vec4(((2.0 - _7863) / _7979) - 1.0, (_7863 / _7980) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7718 == 5)
                                            {
                                                float _7963 = 3.0 * _7863;
                                                float _7964 = 4.0 - _7963;
                                                float _7965 = 1.0 + _7963;
                                                _7845 = vec4(_7964, 7.0, _7965, 0.0);
                                                _7846 = vec4(((3.0 - (2.0 * _7863)) / _7964) - 2.0, (3.0 + _7863) * 0.14285714924335479736328125, (_7863 / _7965) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7937 = 5.0 * _7863;
                                                float _7938 = _7937 - 6.0;
                                                float _7939 = 11.0 * _7863;
                                                float _7940 = _7939 - 28.0;
                                                float _7942 = (-17.0) - _7939;
                                                float _7944 = (-1.0) - _7937;
                                                _7845 = vec4(_7938, _7940, _7942, _7944);
                                                float _7946 = 4.0 * _7863;
                                                _7846 = vec4(((_7946 - 5.0) / _7938) - 3.0, ((_7946 - 16.0) / _7940) - 1.0, (((-5.0) - (7.0 * _7863)) / _7942) + 1.0, ((-_7863) / _7944) + 3.0);
                                            }
                                        }
                                        float _7865 = _7859.y;
                                        if (_7718 == 3)
                                        {
                                            float _8035 = 2.0 * _7865;
                                            float _8036 = 3.0 - _8035;
                                            float _8037 = 1.0 + _8035;
                                            _7847 = vec4(_8036, _8037, 0.0, 0.0);
                                            _7848 = vec4(((2.0 - _7865) / _8036) - 1.0, (_7865 / _8037) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7718 == 5)
                                            {
                                                float _8020 = 3.0 * _7865;
                                                float _8021 = 4.0 - _8020;
                                                float _8022 = 1.0 + _8020;
                                                _7847 = vec4(_8021, 7.0, _8022, 0.0);
                                                _7848 = vec4(((3.0 - (2.0 * _7865)) / _8021) - 2.0, (3.0 + _7865) * 0.14285714924335479736328125, (_7865 / _8022) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7994 = 5.0 * _7865;
                                                float _7995 = _7994 - 6.0;
                                                float _7996 = 11.0 * _7865;
                                                float _7997 = _7996 - 28.0;
                                                float _7999 = (-17.0) - _7996;
                                                float _8001 = (-1.0) - _7994;
                                                _7847 = vec4(_7995, _7997, _7999, _8001);
                                                float _8003 = 4.0 * _7865;
                                                _7848 = vec4(((_8003 - 5.0) / _7995) - 3.0, ((_8003 - 16.0) / _7997) - 1.0, (((-5.0) - (7.0 * _7865)) / _7999) + 1.0, ((-_7865) / _8001) + 3.0);
                                            }
                                        }
                                        int _7868 = (_7718 / 2) + 1;
                                        int _7849 = 0;
                                        float _7850 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7849 < 4))
                                            {
                                                break;
                                            }
                                            if (_7849 >= _7868)
                                            {
                                                break;
                                            }
                                            int _7851 = 0;
                                            for (;;)
                                            {
                                                if (!(_7851 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7851 >= _7868)
                                                {
                                                    break;
                                                }
                                                int _7893 = _7851;
                                                do
                                                {
                                                    vec2 _8054 = clamp(_7862 + (vec2(_7846[_7893], _7848[_7849]) * _8413), _8502.xy, _8502.zw);
                                                    if (_8503 < 0.0)
                                                    {
                                                        _8047 = texture(tex8, vec3(_8054, _8504));
                                                        break;
                                                    }
                                                    _8047 = texture(tex9, vec4(vec3(_8054, _8503), _8504));
                                                    break;
                                                } while(false);
                                                _7851++;
                                                _7850 += ((_7845[_7893] * _7847[_7849]) * _8047);
                                                continue;
                                            }
                                            _7849++;
                                            continue;
                                        }
                                        _7635 = _7850 / (dot(_7845, vec4(1.0)) * dot(_7847, vec4(1.0)));
                                        break;
                                    }
                                    if (_8414 == 6)
                                    {
                                        int _7728 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7729 = _8415 * _8413;
                                        float _8073 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8068 = 0;
                                        float _8069 = 0.0;
                                        float _8074 = float(_7728);
                                        for (;;)
                                        {
                                            if (!(_8068 < 32))
                                            {
                                                break;
                                            }
                                            if (_8068 >= _7728)
                                            {
                                                break;
                                            }
                                            float _8095 = (float(_8068) * 2.3999631404876708984375) + _8073;
                                            do
                                            {
                                                vec2 _8128 = clamp(_8412 + (vec2(cos(_8095), sin(_8095)) * (sqrt((float(_8068) + 0.5) / _8074) * _7729)), _8502.xy, _8502.zw);
                                                if (_8503 < 0.0)
                                                {
                                                    _8121 = texture(tex8, vec3(_8128, _8504));
                                                    break;
                                                }
                                                _8121 = texture(tex9, vec4(vec3(_8128, _8503), _8504));
                                                break;
                                            } while(false);
                                            _8068++;
                                            _8069 += _8121;
                                            continue;
                                        }
                                        _7635 = _8069 / _8074;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8150 = clamp(_8412, _8502.xy, _8502.zw);
                                        if (_8503 < 0.0)
                                        {
                                            _8143 = texture(tex8, vec3(_8150, _8504));
                                            break;
                                        }
                                        _8143 = texture(tex9, vec4(vec3(_8150, _8503), _8504));
                                        break;
                                    } while(false);
                                    _7635 = _8143;
                                    break;
                                } while(false);
                                _7618 = _7635;
                                break;
                            } while(false);
                            _6357 = mix(_7071, _7618, _6355);
                        }
                        else
                        {
                            _6357 = _7071;
                        }
                        _6352 = mix(1.0, _6357, SceneLights_1.gObjectLights.data[_5949].shadow.y);
                        break;
                    } while(false);
                    _5950 = _6352;
                }
                else
                {
                    _5950 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5949].shadow.x + 0.5) - 1) == 16)
                {
                    _5948 = _5950;
                }
                do
                {
                    int _8172 = int(SceneLights_1.gObjectLights.data[_5949].color.w);
                    if (_8172 == 3)
                    {
                        _8167 = -SceneLights_1.gObjectLights.data[_5949].direction.xyz;
                        _8165 = 0.0;
                        _8166 = 1.0;
                    }
                    else
                    {
                        vec3 _8177 = SceneLights_1.gObjectLights.data[_5949].position.xyz - vView.xyz;
                        float _8179 = max(length(_8177), 9.9999999747524270787835121154785e-07);
                        if (_8179 >= SceneLights_1.gObjectLights.data[_5949].position.w)
                        {
                            break;
                        }
                        vec3 _8185 = _8177 / vec3(_8179);
                        float _8186 = _8179 / SceneLights_1.gObjectLights.data[_5949].position.w;
                        float _8191 = clamp(1.0 - (((_8186 * _8186) * _8186) * _8186), 0.0, 1.0);
                        float _8203 = (_8191 * _8191) / max((SceneLights_1.gObjectLights.data[_5949].attenuation.x + (SceneLights_1.gObjectLights.data[_5949].attenuation.y * _8179)) + ((SceneLights_1.gObjectLights.data[_5949].attenuation.z * _8179) * _8179), 9.9999999747524270787835121154785e-07);
                        if (_8172 == 2)
                        {
                            float _8245 = dot(-_8185, SceneLights_1.gObjectLights.data[_5949].direction.xyz);
                            if (_8245 <= SceneLights_1.gObjectLights.data[_5949].spot.y)
                            {
                                break;
                            }
                            if (_8245 < SceneLights_1.gObjectLights.data[_5949].spot.x)
                            {
                                _8166 = _8203 * pow(max((_8245 - SceneLights_1.gObjectLights.data[_5949].spot.y) / max(SceneLights_1.gObjectLights.data[_5949].spot.x - SceneLights_1.gObjectLights.data[_5949].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5949].direction.w);
                            }
                            else
                            {
                                _8166 = _8203;
                            }
                            _8165 = 0.0;
                        }
                        else
                        {
                            if (_8172 == 4)
                            {
                                vec3 _8210 = -_8177;
                                float _8213 = dot(_8210, SceneLights_1.gObjectLights.data[_5949].direction.xyz);
                                if (_8213 <= SceneLights_1.gObjectLights.data[_5949].attenuation.w)
                                {
                                    break;
                                }
                                float _8225 = sqrt(SceneLights_1.gObjectLights.data[_5949].attenuation.w * 0.5);
                                if (_8225 > 0.0)
                                {
                                    _8165 = smoothstep(SceneLights_1.gObjectLights.data[_5949].attenuation.w, SceneLights_1.gObjectLights.data[_5949].attenuation.w + _8225, _8213);
                                }
                                else
                                {
                                    _8165 = 1.0;
                                }
                                float _8233 = dot(_8210, cross(SceneLights_1.gObjectLights.data[_5949].direction.xyz, SceneLights_1.gObjectLights.data[_5949].up.xyz) * SceneLights_1.gObjectLights.data[_5949].up.w) / _8213;
                                float _8235 = dot(_8210, SceneLights_1.gObjectLights.data[_5949].up.xyz) / _8213;
                                float _8316 = SceneLights_1.gObjectLights.data[_5949].beam.y + (SceneLights_1.gObjectLights.data[_5949].beam.w * clamp(_8233 / SceneLights_1.gObjectLights.data[_5949].shape.z, 0.0, 1.0));
                                float _8333 = SceneLights_1.gObjectLights.data[_5949].spot.y / max(abs(_8235 - SceneLights_1.gObjectLights.data[_5949].spot.x), SceneLights_1.gObjectLights.data[_5949].spot.y);
                                float _8237 = _8165;
                                _8165 = max(0.0, SceneLights_1.gObjectLights.data[_5949].direction.w);
                                _8166 = _8203 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5949].shape.x, SceneLights_1.gObjectLights.data[_5949].beam.x, abs(_8233))) * (1.0 - smoothstep(_8316 - SceneLights_1.gObjectLights.data[_5949].spot.w, _8316 + SceneLights_1.gObjectLights.data[_5949].spot.w, _8235))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5949].shape.y, SceneLights_1.gObjectLights.data[_5949].beam.z, -_8235))) * mix(SceneLights_1.gObjectLights.data[_5949].shape.w, 1.0, _8333 * _8333)) * _8237);
                            }
                            else
                            {
                                _8165 = 0.0;
                                _8166 = _8203;
                            }
                        }
                        _8167 = _8185;
                    }
                    float _8271 = _8166 * _5950;
                    float _8273 = dot(_2872, _8167);
                    float _8278 = (_8273 + _8165) / (1.0 + _8165);
                    if (_8278 <= 0.0)
                    {
                        break;
                    }
                    _5946 += ((SceneLights_1.gObjectLights.data[_5949].color.xyz * _8278) * _8271);
                    if (_8273 <= 0.0)
                    {
                        break;
                    }
                    _5947 += ((SceneLights_1.gObjectLights.data[_5949].color.xyz * pow(max(dot(_2872, normalize(_8167 + _5994)), 0.0), _5998)) * _8271);
                    break;
                } while(false);
                _5949++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5950 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5950 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5945 = max(_6337 - (_6292 * ((1.0 - _5948) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5945 = _6337;
            }
            _5945 = (_5945 + (max(_6247 - _6292, vec3(0.0)) * min(_5946, vec3(1.0)))) + min(_5947 * _5950, vec3(1.0));
        }
        else
        {
            _5945 = _6247;
        }
        vec3 _8345 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8347 = _8345 * vec3(0.077399380505084991455078125);
        vec3 _8352 = pow((_8345 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8340;
        if (_8345.x <= 0.040449999272823333740234375)
        {
            _8340 = _8347.x;
        }
        else
        {
            _8340 = _8352.x;
        }
        float _8341;
        if (_8345.y <= 0.040449999272823333740234375)
        {
            _8341 = _8347.y;
        }
        else
        {
            _8341 = _8352.y;
        }
        float _8342;
        if (_8345.z <= 0.040449999272823333740234375)
        {
            _8342 = _8347.z;
        }
        else
        {
            _8342 = _8352.z;
        }
        _5944 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8340, _8341, _8342), _5945, vec3(_6093)), _8471.w);
        break;
    } while(false);
    rhi_FragColor = _5944;
}

