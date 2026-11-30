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
    bool _6619 = false;
    vec3 _2972 = dFdx(vView.xyz);
    vec3 _2975 = dFdy(vView.xyz);
    vec3 _2947 = normalize(cross(_2972, _2975));
    vec3 _2941;
    if (dot(_2947, vView.xyz) > 0.0)
    {
        _2941 = -_2947;
    }
    else
    {
        _2941 = _2947;
    }
    float _2954 = length(vNormal.xyz);
    if (_2954 > 9.9999999747524270787835121154785e-07)
    {
        _2941 = vNormal.xyz / vec3(_2954);
    }
    else
    {
        _2941 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2941, _2941) < (-0.89999997615814208984375))
    {
        _2941 = -_2941;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2977;
    do
    {
        int _2978;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2978 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2978 = -1;
        }
        bool _2979;
        if (_2978 >= 0)
        {
            _2979 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2979 = false;
        }
        if (_2979)
        {
            float _3013 = (SceneMaterial_1.gMatParams.z * float(_2978)) * 0.0039215688593685626983642578125;
            float _2980;
            if (_3013 > 0.9900000095367431640625)
            {
                _2980 = 1.0;
            }
            else
            {
                _2980 = _3013;
            }
            _2977 = _2980;
            break;
        }
        _2977 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2977);
    bool _3038 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3039 = STAGES > 0;
    vec4 _3025;
    if (_3039)
    {
        if (S0_TEX != 0)
        {
            vec2 _3223;
            if (S0_UV == 1)
            {
                _3223 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3223 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3223 = vUv3;
                    }
                    else
                    {
                        _3223 = vUv0;
                    }
                }
            }
            _3025 = texture(tex0, _3223);
        }
        else
        {
            _3025 = vec4(1.0);
        }
    }
    else
    {
        _3025 = vec4(1.0);
    }
    bool _3051 = STAGES > 1;
    vec4 _3026;
    vec2 _3027;
    if (_3051)
    {
        if (S1_TEX != 0)
        {
            vec2 _3243;
            if (S1_UV == 1)
            {
                _3243 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3243 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3243 = vUv3;
                    }
                    else
                    {
                        _3243 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3263;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3282 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3285 = cos(_3282) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3287 = sin(_3282) * SceneMaterial_1.gStageBump.data[0].x;
                        _3263 = vec4(_3285, _3287, -_3287, _3285);
                    }
                    else
                    {
                        _3263 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3299 = ((_3025.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3301 = _3299.x;
                    float _3304 = _3299.y;
                    _3027 = _3243 + vec2((_3263.x * _3301) + (_3263.z * _3304), (_3263.y * _3301) + (_3263.w * _3304));
                }
                else
                {
                    _3027 = _3243;
                }
            }
            else
            {
                _3027 = _3243;
            }
            _3026 = texture(tex1, _3027);
        }
        else
        {
            _3026 = vec4(1.0);
        }
    }
    else
    {
        _3026 = vec4(1.0);
    }
    bool _3076 = STAGES > 2;
    vec4 _3028;
    if (_3076)
    {
        if (S2_TEX != 0)
        {
            vec2 _3313;
            if (S2_UV == 1)
            {
                _3313 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3313 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3313 = vUv3;
                    }
                    else
                    {
                        _3313 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3333;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3352 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3355 = cos(_3352) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3357 = sin(_3352) * SceneMaterial_1.gStageBump.data[1].x;
                        _3333 = vec4(_3355, _3357, -_3357, _3355);
                    }
                    else
                    {
                        _3333 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3369 = ((_3026.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3371 = _3369.x;
                    float _3374 = _3369.y;
                    _3027 = _3313 + vec2((_3333.x * _3371) + (_3333.z * _3374), (_3333.y * _3371) + (_3333.w * _3374));
                }
                else
                {
                    _3027 = _3313;
                }
            }
            else
            {
                _3027 = _3313;
            }
            _3028 = texture(tex2, _3027);
        }
        else
        {
            _3028 = vec4(1.0);
        }
    }
    else
    {
        _3028 = vec4(1.0);
    }
    bool _3101 = STAGES > 3;
    vec4 _3029;
    if (_3101)
    {
        if (S3_TEX != 0)
        {
            vec2 _3383;
            if (S3_UV == 1)
            {
                _3383 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3383 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3383 = vUv3;
                    }
                    else
                    {
                        _3383 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3403;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3422 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3425 = cos(_3422) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3427 = sin(_3422) * SceneMaterial_1.gStageBump.data[2].x;
                        _3403 = vec4(_3425, _3427, -_3427, _3425);
                    }
                    else
                    {
                        _3403 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3439 = ((_3028.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3441 = _3439.x;
                    float _3444 = _3439.y;
                    _3027 = _3383 + vec2((_3403.x * _3441) + (_3403.z * _3444), (_3403.y * _3441) + (_3403.w * _3444));
                }
                else
                {
                    _3027 = _3383;
                }
            }
            else
            {
                _3027 = _3383;
            }
            _3029 = texture(tex3, _3027);
        }
        else
        {
            _3029 = vec4(1.0);
        }
    }
    else
    {
        _3029 = vec4(1.0);
    }
    if (_3039)
    {
        if (S0_TEX == 2)
        {
            if (_3025.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3051)
    {
        if (S1_TEX == 2)
        {
            if (_3026.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3076)
    {
        if (S2_TEX == 2)
        {
            if (_3028.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3101)
    {
        if (S3_TEX == 2)
        {
            if (_3029.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3030;
    if (_3038)
    {
        _3030 = S0_COLOR_OP != 22;
    }
    else
    {
        _3030 = false;
    }
    vec4 _3453;
    if (_3030)
    {
        vec3 _3502 = clamp(_3025.xyz, vec3(0.0), vec3(1.0));
        vec3 _3470 = _3502 * 12.9200000762939453125;
        vec3 _3474 = (pow(_3502, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3464;
        if (_3502.x <= 0.003130800090730190277099609375)
        {
            _3464 = _3470.x;
        }
        else
        {
            _3464 = _3474.x;
        }
        float _3465;
        if (_3502.y <= 0.003130800090730190277099609375)
        {
            _3465 = _3470.y;
        }
        else
        {
            _3465 = _3474.y;
        }
        float _3466;
        if (_3502.z <= 0.003130800090730190277099609375)
        {
            _3466 = _3470.z;
        }
        else
        {
            _3466 = _3474.z;
        }
        _3453 = vec4(vec3(_3464, _3465, _3466), _3025.w);
    }
    else
    {
        _3453 = _3025;
    }
    bool _3503;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3503 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3503 = false;
    }
    vec4 _3504;
    if (_3503)
    {
        _3504 = vec4(0.0, 0.0, 0.0, _3453.w);
    }
    else
    {
        _3504 = _3453;
    }
    if (_3038)
    {
        _3030 = S1_COLOR_OP != 22;
    }
    else
    {
        _3030 = false;
    }
    vec4 _3531;
    if (_3030)
    {
        vec3 _3580 = clamp(_3026.xyz, vec3(0.0), vec3(1.0));
        vec3 _3548 = _3580 * 12.9200000762939453125;
        vec3 _3552 = (pow(_3580, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3542;
        if (_3580.x <= 0.003130800090730190277099609375)
        {
            _3542 = _3548.x;
        }
        else
        {
            _3542 = _3552.x;
        }
        float _3543;
        if (_3580.y <= 0.003130800090730190277099609375)
        {
            _3543 = _3548.y;
        }
        else
        {
            _3543 = _3552.y;
        }
        float _3544;
        if (_3580.z <= 0.003130800090730190277099609375)
        {
            _3544 = _3548.z;
        }
        else
        {
            _3544 = _3552.z;
        }
        _3531 = vec4(vec3(_3542, _3543, _3544), _3026.w);
    }
    else
    {
        _3531 = _3026;
    }
    bool _3581;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3581 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3581 = false;
    }
    vec4 _3582;
    if (_3581)
    {
        _3582 = vec4(0.0, 0.0, 0.0, _3531.w);
    }
    else
    {
        _3582 = _3531;
    }
    if (_3038)
    {
        _3030 = S2_COLOR_OP != 22;
    }
    else
    {
        _3030 = false;
    }
    vec4 _3609;
    if (_3030)
    {
        vec3 _3658 = clamp(_3028.xyz, vec3(0.0), vec3(1.0));
        vec3 _3626 = _3658 * 12.9200000762939453125;
        vec3 _3630 = (pow(_3658, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3620;
        if (_3658.x <= 0.003130800090730190277099609375)
        {
            _3620 = _3626.x;
        }
        else
        {
            _3620 = _3630.x;
        }
        float _3621;
        if (_3658.y <= 0.003130800090730190277099609375)
        {
            _3621 = _3626.y;
        }
        else
        {
            _3621 = _3630.y;
        }
        float _3622;
        if (_3658.z <= 0.003130800090730190277099609375)
        {
            _3622 = _3626.z;
        }
        else
        {
            _3622 = _3630.z;
        }
        _3609 = vec4(vec3(_3620, _3621, _3622), _3028.w);
    }
    else
    {
        _3609 = _3028;
    }
    bool _3659;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3659 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3659 = false;
    }
    vec4 _3660;
    if (_3659)
    {
        _3660 = vec4(0.0, 0.0, 0.0, _3609.w);
    }
    else
    {
        _3660 = _3609;
    }
    vec4 _3687;
    if (_3038)
    {
        vec3 _3736 = clamp(_3029.xyz, vec3(0.0), vec3(1.0));
        vec3 _3704 = _3736 * 12.9200000762939453125;
        vec3 _3708 = (pow(_3736, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3698;
        if (_3736.x <= 0.003130800090730190277099609375)
        {
            _3698 = _3704.x;
        }
        else
        {
            _3698 = _3708.x;
        }
        float _3699;
        if (_3736.y <= 0.003130800090730190277099609375)
        {
            _3699 = _3704.y;
        }
        else
        {
            _3699 = _3708.y;
        }
        float _3700;
        if (_3736.z <= 0.003130800090730190277099609375)
        {
            _3700 = _3704.z;
        }
        else
        {
            _3700 = _3708.z;
        }
        _3687 = vec4(vec3(_3698, _3699, _3700), _3029.w);
    }
    else
    {
        _3687 = _3029;
    }
    bool _3737;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3737 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3737 = false;
    }
    vec4 _3738;
    if (_3737)
    {
        _3738 = vec4(0.0, 0.0, 0.0, _3687.w);
    }
    else
    {
        _3738 = _3687;
    }
    if (lit)
    {
        _3025 = _207;
    }
    else
    {
        _3025 = vDiffuse;
    }
    vec4 _3765;
    if (STAGES > 0)
    {
        int _3805 = S0_COLOR_ARG1 & 15;
        vec4 _3802;
        if (_3805 == 0)
        {
            _3802 = _3025;
        }
        else
        {
            if (_3805 == 2)
            {
                _3802 = _3504;
            }
            else
            {
                if (_3805 == 3)
                {
                    _3802 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3802 = _3025;
                }
            }
        }
        int _3822 = S0_COLOR_ARG2 & 15;
        vec4 _3819;
        if (_3822 == 0)
        {
            _3819 = _3025;
        }
        else
        {
            if (_3822 == 2)
            {
                _3819 = _3504;
            }
            else
            {
                if (_3822 == 3)
                {
                    _3819 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3819 = _3025;
                }
            }
        }
        vec4 _3836;
        if (S0_COLOR_OP == 2)
        {
            _3836 = _3802;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3836 = _3819;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3836 = _3802 * _3819;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3836 = (_3802 * _3819) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3836 = _3802 + _3819;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3836 = mix(_3819, _3802, vec4(_3504.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3836 = mix(_3819, _3802, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3836 = mix(_3819, _3802, vec4(_3025.w));
                                    }
                                    else
                                    {
                                        _3836 = _3025;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3888 = S0_ALPHA_ARG1 & 15;
        vec4 _3885;
        if (_3888 == 0)
        {
            _3885 = _3025;
        }
        else
        {
            if (_3888 == 2)
            {
                _3885 = _3504;
            }
            else
            {
                if (_3888 == 3)
                {
                    _3885 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3885 = _3025;
                }
            }
        }
        int _3905 = S0_ALPHA_ARG2 & 15;
        vec4 _3902;
        if (_3905 == 0)
        {
            _3902 = _3025;
        }
        else
        {
            if (_3905 == 2)
            {
                _3902 = _3504;
            }
            else
            {
                if (_3905 == 3)
                {
                    _3902 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3902 = _3025;
                }
            }
        }
        vec4 _3919;
        if (S0_ALPHA_OP == 2)
        {
            _3919 = _3885;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3919 = _3902;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3919 = _3885 * _3902;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3919 = (_3885 * _3902) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3919 = _3885 + _3902;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3919 = mix(_3902, _3885, vec4(_3504.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3919 = mix(_3902, _3885, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3919 = mix(_3902, _3885, vec4(_3025.w));
                                    }
                                    else
                                    {
                                        _3919 = _3025;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3765 = vec4(_3836.xyz, _3919.w);
    }
    else
    {
        _3765 = _3025;
    }
    if (STAGES > 1)
    {
        int _3982 = S1_COLOR_ARG1 & 15;
        vec4 _3979;
        if (_3982 == 0)
        {
            _3979 = _3025;
        }
        else
        {
            if (_3982 == 2)
            {
                _3979 = _3582;
            }
            else
            {
                if (_3982 == 3)
                {
                    _3979 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3979 = _3765;
                }
            }
        }
        int _3999 = S1_COLOR_ARG2 & 15;
        vec4 _3996;
        if (_3999 == 0)
        {
            _3996 = _3025;
        }
        else
        {
            if (_3999 == 2)
            {
                _3996 = _3582;
            }
            else
            {
                if (_3999 == 3)
                {
                    _3996 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3996 = _3765;
                }
            }
        }
        vec4 _4013;
        if (S1_COLOR_OP == 2)
        {
            _4013 = _3979;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4013 = _3996;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4013 = _3979 * _3996;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4013 = (_3979 * _3996) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4013 = _3979 + _3996;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4013 = mix(_3996, _3979, vec4(_3582.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4013 = mix(_3996, _3979, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4013 = mix(_3996, _3979, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4013 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4065 = S1_ALPHA_ARG1 & 15;
        vec4 _4062;
        if (_4065 == 0)
        {
            _4062 = _3025;
        }
        else
        {
            if (_4065 == 2)
            {
                _4062 = _3582;
            }
            else
            {
                if (_4065 == 3)
                {
                    _4062 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4062 = _3765;
                }
            }
        }
        int _4082 = S1_ALPHA_ARG2 & 15;
        vec4 _4079;
        if (_4082 == 0)
        {
            _4079 = _3025;
        }
        else
        {
            if (_4082 == 2)
            {
                _4079 = _3582;
            }
            else
            {
                if (_4082 == 3)
                {
                    _4079 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4079 = _3765;
                }
            }
        }
        vec4 _4096;
        if (S1_ALPHA_OP == 2)
        {
            _4096 = _4062;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4096 = _4079;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4096 = _4062 * _4079;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4096 = (_4062 * _4079) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4096 = _4062 + _4079;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4096 = mix(_4079, _4062, vec4(_3582.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4096 = mix(_4079, _4062, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4096 = mix(_4079, _4062, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4096 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3765 = vec4(_4013.xyz, _4096.w);
    }
    if (STAGES > 2)
    {
        int _4159 = S2_COLOR_ARG1 & 15;
        vec4 _4156;
        if (_4159 == 0)
        {
            _4156 = _3025;
        }
        else
        {
            if (_4159 == 2)
            {
                _4156 = _3660;
            }
            else
            {
                if (_4159 == 3)
                {
                    _4156 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4156 = _3765;
                }
            }
        }
        int _4176 = S2_COLOR_ARG2 & 15;
        vec4 _4173;
        if (_4176 == 0)
        {
            _4173 = _3025;
        }
        else
        {
            if (_4176 == 2)
            {
                _4173 = _3660;
            }
            else
            {
                if (_4176 == 3)
                {
                    _4173 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4173 = _3765;
                }
            }
        }
        vec4 _4190;
        if (S2_COLOR_OP == 2)
        {
            _4190 = _4156;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4190 = _4173;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4190 = _4156 * _4173;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4190 = (_4156 * _4173) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4190 = _4156 + _4173;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4190 = mix(_4173, _4156, vec4(_3660.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4190 = mix(_4173, _4156, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4190 = mix(_4173, _4156, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4190 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4242 = S2_ALPHA_ARG1 & 15;
        vec4 _4239;
        if (_4242 == 0)
        {
            _4239 = _3025;
        }
        else
        {
            if (_4242 == 2)
            {
                _4239 = _3660;
            }
            else
            {
                if (_4242 == 3)
                {
                    _4239 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4239 = _3765;
                }
            }
        }
        int _4259 = S2_ALPHA_ARG2 & 15;
        vec4 _4256;
        if (_4259 == 0)
        {
            _4256 = _3025;
        }
        else
        {
            if (_4259 == 2)
            {
                _4256 = _3660;
            }
            else
            {
                if (_4259 == 3)
                {
                    _4256 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4256 = _3765;
                }
            }
        }
        vec4 _4273;
        if (S2_ALPHA_OP == 2)
        {
            _4273 = _4239;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4273 = _4256;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4273 = _4239 * _4256;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4273 = (_4239 * _4256) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4273 = _4239 + _4256;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4273 = mix(_4256, _4239, vec4(_3660.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4273 = mix(_4256, _4239, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4273 = mix(_4256, _4239, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4273 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3765 = vec4(_4190.xyz, _4273.w);
    }
    if (STAGES > 3)
    {
        int _4336 = S3_COLOR_ARG1 & 15;
        vec4 _4333;
        if (_4336 == 0)
        {
            _4333 = _3025;
        }
        else
        {
            if (_4336 == 2)
            {
                _4333 = _3738;
            }
            else
            {
                if (_4336 == 3)
                {
                    _4333 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4333 = _3765;
                }
            }
        }
        int _4353 = S3_COLOR_ARG2 & 15;
        vec4 _4350;
        if (_4353 == 0)
        {
            _4350 = _3025;
        }
        else
        {
            if (_4353 == 2)
            {
                _4350 = _3738;
            }
            else
            {
                if (_4353 == 3)
                {
                    _4350 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4350 = _3765;
                }
            }
        }
        vec4 _4367;
        if (S3_COLOR_OP == 2)
        {
            _4367 = _4333;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4367 = _4350;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4367 = _4333 * _4350;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4367 = (_4333 * _4350) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4367 = _4333 + _4350;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4367 = mix(_4350, _4333, vec4(_3738.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4367 = mix(_4350, _4333, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4367 = mix(_4350, _4333, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4367 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4419 = S3_ALPHA_ARG1 & 15;
        vec4 _4416;
        if (_4419 == 0)
        {
            _4416 = _3025;
        }
        else
        {
            if (_4419 == 2)
            {
                _4416 = _3738;
            }
            else
            {
                if (_4419 == 3)
                {
                    _4416 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4416 = _3765;
                }
            }
        }
        int _4436 = S3_ALPHA_ARG2 & 15;
        vec4 _4433;
        if (_4436 == 0)
        {
            _4433 = _3025;
        }
        else
        {
            if (_4436 == 2)
            {
                _4433 = _3738;
            }
            else
            {
                if (_4436 == 3)
                {
                    _4433 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4433 = _3765;
                }
            }
        }
        vec4 _4450;
        if (S3_ALPHA_OP == 2)
        {
            _4450 = _4416;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4450 = _4433;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4450 = _4416 * _4433;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4450 = (_4416 * _4433) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4450 = _4416 + _4433;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4450 = mix(_4433, _4416, vec4(_3738.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4450 = mix(_4433, _4416, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4450 = mix(_4433, _4416, vec4(_3765.w));
                                    }
                                    else
                                    {
                                        _4450 = _3765;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3765 = vec4(_4367.xyz, _4450.w);
    }
    vec4 _8592 = _3765;
    vec4 _8593 = _3765;
    vec4 _8594 = _3765;
    if (lit)
    {
        vec4 _3205 = vec4(0.0, 0.0, 0.0, _2977);
        vec4 _4499;
        if (STAGES > 0)
        {
            int _4539 = S0_COLOR_ARG1 & 15;
            vec4 _4536;
            if (_4539 == 0)
            {
                _4536 = _3205;
            }
            else
            {
                if (_4539 == 2)
                {
                    _4536 = _3504;
                }
                else
                {
                    if (_4539 == 3)
                    {
                        _4536 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4536 = _3205;
                    }
                }
            }
            int _4556 = S0_COLOR_ARG2 & 15;
            vec4 _4553;
            if (_4556 == 0)
            {
                _4553 = _3205;
            }
            else
            {
                if (_4556 == 2)
                {
                    _4553 = _3504;
                }
                else
                {
                    if (_4556 == 3)
                    {
                        _4553 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4553 = _3205;
                    }
                }
            }
            vec4 _4570;
            if (S0_COLOR_OP == 2)
            {
                _4570 = _4536;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4570 = _4553;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4570 = _4536 * _4553;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4570 = (_4536 * _4553) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4570 = _4536 + _4553;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4570 = mix(_4553, _4536, vec4(_3504.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4570 = mix(_4553, _4536, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4570 = mix(_4553, _4536, vec4(_2977));
                                        }
                                        else
                                        {
                                            _4570 = _3205;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4622 = S0_ALPHA_ARG1 & 15;
            vec4 _4619;
            if (_4622 == 0)
            {
                _4619 = _3205;
            }
            else
            {
                if (_4622 == 2)
                {
                    _4619 = _3504;
                }
                else
                {
                    if (_4622 == 3)
                    {
                        _4619 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4619 = _3205;
                    }
                }
            }
            int _4639 = S0_ALPHA_ARG2 & 15;
            vec4 _4636;
            if (_4639 == 0)
            {
                _4636 = _3205;
            }
            else
            {
                if (_4639 == 2)
                {
                    _4636 = _3504;
                }
                else
                {
                    if (_4639 == 3)
                    {
                        _4636 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4636 = _3205;
                    }
                }
            }
            vec4 _4653;
            if (S0_ALPHA_OP == 2)
            {
                _4653 = _4619;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4653 = _4636;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4653 = _4619 * _4636;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4653 = (_4619 * _4636) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4653 = _4619 + _4636;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4653 = mix(_4636, _4619, vec4(_3504.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4653 = mix(_4636, _4619, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4653 = mix(_4636, _4619, vec4(_2977));
                                        }
                                        else
                                        {
                                            _4653 = _3205;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4499 = vec4(_4570.xyz, _4653.w);
        }
        else
        {
            _4499 = _3205;
        }
        if (STAGES > 1)
        {
            int _4716 = S1_COLOR_ARG1 & 15;
            vec4 _4713;
            if (_4716 == 0)
            {
                _4713 = _3205;
            }
            else
            {
                if (_4716 == 2)
                {
                    _4713 = _3582;
                }
                else
                {
                    if (_4716 == 3)
                    {
                        _4713 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4713 = _4499;
                    }
                }
            }
            int _4733 = S1_COLOR_ARG2 & 15;
            vec4 _4730;
            if (_4733 == 0)
            {
                _4730 = _3205;
            }
            else
            {
                if (_4733 == 2)
                {
                    _4730 = _3582;
                }
                else
                {
                    if (_4733 == 3)
                    {
                        _4730 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4730 = _4499;
                    }
                }
            }
            vec4 _4747;
            if (S1_COLOR_OP == 2)
            {
                _4747 = _4713;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4747 = _4730;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4747 = _4713 * _4730;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4747 = (_4713 * _4730) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4747 = _4713 + _4730;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4747 = mix(_4730, _4713, vec4(_3582.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4747 = mix(_4730, _4713, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4747 = mix(_4730, _4713, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _4747 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4799 = S1_ALPHA_ARG1 & 15;
            vec4 _4796;
            if (_4799 == 0)
            {
                _4796 = _3205;
            }
            else
            {
                if (_4799 == 2)
                {
                    _4796 = _3582;
                }
                else
                {
                    if (_4799 == 3)
                    {
                        _4796 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4796 = _4499;
                    }
                }
            }
            int _4816 = S1_ALPHA_ARG2 & 15;
            vec4 _4813;
            if (_4816 == 0)
            {
                _4813 = _3205;
            }
            else
            {
                if (_4816 == 2)
                {
                    _4813 = _3582;
                }
                else
                {
                    if (_4816 == 3)
                    {
                        _4813 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4813 = _4499;
                    }
                }
            }
            vec4 _4830;
            if (S1_ALPHA_OP == 2)
            {
                _4830 = _4796;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4830 = _4813;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4830 = _4796 * _4813;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4830 = (_4796 * _4813) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4830 = _4796 + _4813;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4830 = mix(_4813, _4796, vec4(_3582.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4830 = mix(_4813, _4796, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4830 = mix(_4813, _4796, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _4830 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4499 = vec4(_4747.xyz, _4830.w);
        }
        if (STAGES > 2)
        {
            int _4893 = S2_COLOR_ARG1 & 15;
            vec4 _4890;
            if (_4893 == 0)
            {
                _4890 = _3205;
            }
            else
            {
                if (_4893 == 2)
                {
                    _4890 = _3660;
                }
                else
                {
                    if (_4893 == 3)
                    {
                        _4890 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4890 = _4499;
                    }
                }
            }
            int _4910 = S2_COLOR_ARG2 & 15;
            vec4 _4907;
            if (_4910 == 0)
            {
                _4907 = _3205;
            }
            else
            {
                if (_4910 == 2)
                {
                    _4907 = _3660;
                }
                else
                {
                    if (_4910 == 3)
                    {
                        _4907 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4907 = _4499;
                    }
                }
            }
            vec4 _4924;
            if (S2_COLOR_OP == 2)
            {
                _4924 = _4890;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4924 = _4907;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4924 = _4890 * _4907;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4924 = (_4890 * _4907) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4924 = _4890 + _4907;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4924 = mix(_4907, _4890, vec4(_3660.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4924 = mix(_4907, _4890, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4924 = mix(_4907, _4890, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _4924 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4976 = S2_ALPHA_ARG1 & 15;
            vec4 _4973;
            if (_4976 == 0)
            {
                _4973 = _3205;
            }
            else
            {
                if (_4976 == 2)
                {
                    _4973 = _3660;
                }
                else
                {
                    if (_4976 == 3)
                    {
                        _4973 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4973 = _4499;
                    }
                }
            }
            int _4993 = S2_ALPHA_ARG2 & 15;
            vec4 _4990;
            if (_4993 == 0)
            {
                _4990 = _3205;
            }
            else
            {
                if (_4993 == 2)
                {
                    _4990 = _3660;
                }
                else
                {
                    if (_4993 == 3)
                    {
                        _4990 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4990 = _4499;
                    }
                }
            }
            vec4 _5007;
            if (S2_ALPHA_OP == 2)
            {
                _5007 = _4973;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5007 = _4990;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5007 = _4973 * _4990;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5007 = (_4973 * _4990) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5007 = _4973 + _4990;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5007 = mix(_4990, _4973, vec4(_3660.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5007 = mix(_4990, _4973, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5007 = mix(_4990, _4973, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _5007 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4499 = vec4(_4924.xyz, _5007.w);
        }
        if (STAGES > 3)
        {
            int _5070 = S3_COLOR_ARG1 & 15;
            vec4 _5067;
            if (_5070 == 0)
            {
                _5067 = _3205;
            }
            else
            {
                if (_5070 == 2)
                {
                    _5067 = _3738;
                }
                else
                {
                    if (_5070 == 3)
                    {
                        _5067 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5067 = _4499;
                    }
                }
            }
            int _5087 = S3_COLOR_ARG2 & 15;
            vec4 _5084;
            if (_5087 == 0)
            {
                _5084 = _3205;
            }
            else
            {
                if (_5087 == 2)
                {
                    _5084 = _3738;
                }
                else
                {
                    if (_5087 == 3)
                    {
                        _5084 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5084 = _4499;
                    }
                }
            }
            vec4 _5101;
            if (S3_COLOR_OP == 2)
            {
                _5101 = _5067;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5101 = _5084;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5101 = _5067 * _5084;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5101 = (_5067 * _5084) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5101 = _5067 + _5084;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5101 = mix(_5084, _5067, vec4(_3738.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5101 = mix(_5084, _5067, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5101 = mix(_5084, _5067, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _5101 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5153 = S3_ALPHA_ARG1 & 15;
            vec4 _5150;
            if (_5153 == 0)
            {
                _5150 = _3205;
            }
            else
            {
                if (_5153 == 2)
                {
                    _5150 = _3738;
                }
                else
                {
                    if (_5153 == 3)
                    {
                        _5150 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5150 = _4499;
                    }
                }
            }
            int _5170 = S3_ALPHA_ARG2 & 15;
            vec4 _5167;
            if (_5170 == 0)
            {
                _5167 = _3205;
            }
            else
            {
                if (_5170 == 2)
                {
                    _5167 = _3738;
                }
                else
                {
                    if (_5170 == 3)
                    {
                        _5167 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5167 = _4499;
                    }
                }
            }
            vec4 _5184;
            if (S3_ALPHA_OP == 2)
            {
                _5184 = _5150;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5184 = _5167;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5184 = _5150 * _5167;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5184 = (_5150 * _5167) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5184 = _5150 + _5167;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5184 = mix(_5167, _5150, vec4(_3738.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5184 = mix(_5167, _5150, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5184 = mix(_5167, _5150, vec4(_4499.w));
                                        }
                                        else
                                        {
                                            _5184 = _4499;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4499 = vec4(_5101.xyz, _5184.w);
        }
        _8593 = _4499;
        vec4 _5234;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5234 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2977);
                break;
            }
            _5234 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2977);
            break;
        } while(false);
        vec4 _5278;
        if (STAGES > 0)
        {
            int _5318 = S0_COLOR_ARG1 & 15;
            vec4 _5315;
            if (_5318 == 0)
            {
                _5315 = _5234;
            }
            else
            {
                if (_5318 == 2)
                {
                    _5315 = _3504;
                }
                else
                {
                    if (_5318 == 3)
                    {
                        _5315 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5315 = _5234;
                    }
                }
            }
            int _5335 = S0_COLOR_ARG2 & 15;
            vec4 _5332;
            if (_5335 == 0)
            {
                _5332 = _5234;
            }
            else
            {
                if (_5335 == 2)
                {
                    _5332 = _3504;
                }
                else
                {
                    if (_5335 == 3)
                    {
                        _5332 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5332 = _5234;
                    }
                }
            }
            vec4 _5349;
            if (S0_COLOR_OP == 2)
            {
                _5349 = _5315;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5349 = _5332;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5349 = _5315 * _5332;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5349 = (_5315 * _5332) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5349 = _5315 + _5332;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5349 = mix(_5332, _5315, vec4(_3504.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5349 = mix(_5332, _5315, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5349 = mix(_5332, _5315, vec4(_5234.w));
                                        }
                                        else
                                        {
                                            _5349 = _5234;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5401 = S0_ALPHA_ARG1 & 15;
            vec4 _5398;
            if (_5401 == 0)
            {
                _5398 = _5234;
            }
            else
            {
                if (_5401 == 2)
                {
                    _5398 = _3504;
                }
                else
                {
                    if (_5401 == 3)
                    {
                        _5398 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5398 = _5234;
                    }
                }
            }
            int _5418 = S0_ALPHA_ARG2 & 15;
            vec4 _5415;
            if (_5418 == 0)
            {
                _5415 = _5234;
            }
            else
            {
                if (_5418 == 2)
                {
                    _5415 = _3504;
                }
                else
                {
                    if (_5418 == 3)
                    {
                        _5415 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5415 = _5234;
                    }
                }
            }
            vec4 _5432;
            if (S0_ALPHA_OP == 2)
            {
                _5432 = _5398;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5432 = _5415;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5432 = _5398 * _5415;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5432 = (_5398 * _5415) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5432 = _5398 + _5415;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5432 = mix(_5415, _5398, vec4(_3504.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5432 = mix(_5415, _5398, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5432 = mix(_5415, _5398, vec4(_5234.w));
                                        }
                                        else
                                        {
                                            _5432 = _5234;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5278 = vec4(_5349.xyz, _5432.w);
        }
        else
        {
            _5278 = _5234;
        }
        if (STAGES > 1)
        {
            int _5495 = S1_COLOR_ARG1 & 15;
            vec4 _5492;
            if (_5495 == 0)
            {
                _5492 = _5234;
            }
            else
            {
                if (_5495 == 2)
                {
                    _5492 = _3582;
                }
                else
                {
                    if (_5495 == 3)
                    {
                        _5492 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5492 = _5278;
                    }
                }
            }
            int _5512 = S1_COLOR_ARG2 & 15;
            vec4 _5509;
            if (_5512 == 0)
            {
                _5509 = _5234;
            }
            else
            {
                if (_5512 == 2)
                {
                    _5509 = _3582;
                }
                else
                {
                    if (_5512 == 3)
                    {
                        _5509 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5509 = _5278;
                    }
                }
            }
            vec4 _5526;
            if (S1_COLOR_OP == 2)
            {
                _5526 = _5492;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5526 = _5509;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5526 = _5492 * _5509;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5526 = (_5492 * _5509) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5526 = _5492 + _5509;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5526 = mix(_5509, _5492, vec4(_3582.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5526 = mix(_5509, _5492, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5526 = mix(_5509, _5492, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5526 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5578 = S1_ALPHA_ARG1 & 15;
            vec4 _5575;
            if (_5578 == 0)
            {
                _5575 = _5234;
            }
            else
            {
                if (_5578 == 2)
                {
                    _5575 = _3582;
                }
                else
                {
                    if (_5578 == 3)
                    {
                        _5575 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5575 = _5278;
                    }
                }
            }
            int _5595 = S1_ALPHA_ARG2 & 15;
            vec4 _5592;
            if (_5595 == 0)
            {
                _5592 = _5234;
            }
            else
            {
                if (_5595 == 2)
                {
                    _5592 = _3582;
                }
                else
                {
                    if (_5595 == 3)
                    {
                        _5592 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5592 = _5278;
                    }
                }
            }
            vec4 _5609;
            if (S1_ALPHA_OP == 2)
            {
                _5609 = _5575;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5609 = _5592;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5609 = _5575 * _5592;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5609 = (_5575 * _5592) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5609 = _5575 + _5592;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5609 = mix(_5592, _5575, vec4(_3582.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5609 = mix(_5592, _5575, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5609 = mix(_5592, _5575, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5609 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5278 = vec4(_5526.xyz, _5609.w);
        }
        if (STAGES > 2)
        {
            int _5672 = S2_COLOR_ARG1 & 15;
            vec4 _5669;
            if (_5672 == 0)
            {
                _5669 = _5234;
            }
            else
            {
                if (_5672 == 2)
                {
                    _5669 = _3660;
                }
                else
                {
                    if (_5672 == 3)
                    {
                        _5669 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5669 = _5278;
                    }
                }
            }
            int _5689 = S2_COLOR_ARG2 & 15;
            vec4 _5686;
            if (_5689 == 0)
            {
                _5686 = _5234;
            }
            else
            {
                if (_5689 == 2)
                {
                    _5686 = _3660;
                }
                else
                {
                    if (_5689 == 3)
                    {
                        _5686 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5686 = _5278;
                    }
                }
            }
            vec4 _5703;
            if (S2_COLOR_OP == 2)
            {
                _5703 = _5669;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5703 = _5686;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5703 = _5669 * _5686;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5703 = (_5669 * _5686) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5703 = _5669 + _5686;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5703 = mix(_5686, _5669, vec4(_3660.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5703 = mix(_5686, _5669, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5703 = mix(_5686, _5669, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5703 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5755 = S2_ALPHA_ARG1 & 15;
            vec4 _5752;
            if (_5755 == 0)
            {
                _5752 = _5234;
            }
            else
            {
                if (_5755 == 2)
                {
                    _5752 = _3660;
                }
                else
                {
                    if (_5755 == 3)
                    {
                        _5752 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5752 = _5278;
                    }
                }
            }
            int _5772 = S2_ALPHA_ARG2 & 15;
            vec4 _5769;
            if (_5772 == 0)
            {
                _5769 = _5234;
            }
            else
            {
                if (_5772 == 2)
                {
                    _5769 = _3660;
                }
                else
                {
                    if (_5772 == 3)
                    {
                        _5769 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5769 = _5278;
                    }
                }
            }
            vec4 _5786;
            if (S2_ALPHA_OP == 2)
            {
                _5786 = _5752;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5786 = _5769;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5786 = _5752 * _5769;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5786 = (_5752 * _5769) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5786 = _5752 + _5769;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5786 = mix(_5769, _5752, vec4(_3660.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5786 = mix(_5769, _5752, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5786 = mix(_5769, _5752, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5786 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5278 = vec4(_5703.xyz, _5786.w);
        }
        if (STAGES > 3)
        {
            int _5849 = S3_COLOR_ARG1 & 15;
            vec4 _5846;
            if (_5849 == 0)
            {
                _5846 = _5234;
            }
            else
            {
                if (_5849 == 2)
                {
                    _5846 = _3738;
                }
                else
                {
                    if (_5849 == 3)
                    {
                        _5846 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5846 = _5278;
                    }
                }
            }
            int _5866 = S3_COLOR_ARG2 & 15;
            vec4 _5863;
            if (_5866 == 0)
            {
                _5863 = _5234;
            }
            else
            {
                if (_5866 == 2)
                {
                    _5863 = _3738;
                }
                else
                {
                    if (_5866 == 3)
                    {
                        _5863 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5863 = _5278;
                    }
                }
            }
            vec4 _5880;
            if (S3_COLOR_OP == 2)
            {
                _5880 = _5846;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5880 = _5863;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5880 = _5846 * _5863;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5880 = (_5846 * _5863) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5880 = _5846 + _5863;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5880 = mix(_5863, _5846, vec4(_3738.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5880 = mix(_5863, _5846, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5880 = mix(_5863, _5846, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5880 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5932 = S3_ALPHA_ARG1 & 15;
            vec4 _5929;
            if (_5932 == 0)
            {
                _5929 = _5234;
            }
            else
            {
                if (_5932 == 2)
                {
                    _5929 = _3738;
                }
                else
                {
                    if (_5932 == 3)
                    {
                        _5929 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5929 = _5278;
                    }
                }
            }
            int _5949 = S3_ALPHA_ARG2 & 15;
            vec4 _5946;
            if (_5949 == 0)
            {
                _5946 = _5234;
            }
            else
            {
                if (_5949 == 2)
                {
                    _5946 = _3738;
                }
                else
                {
                    if (_5949 == 3)
                    {
                        _5946 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5946 = _5278;
                    }
                }
            }
            vec4 _5963;
            if (S3_ALPHA_OP == 2)
            {
                _5963 = _5929;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5963 = _5946;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5963 = _5929 * _5946;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5963 = (_5929 * _5946) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5963 = _5929 + _5946;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5963 = mix(_5946, _5929, vec4(_3738.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5963 = mix(_5946, _5929, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5963 = mix(_5946, _5929, vec4(_5278.w));
                                        }
                                        else
                                        {
                                            _5963 = _5278;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5278 = vec4(_5880.xyz, _5963.w);
        }
        _8594 = _5278;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8592.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8599 = _8592;
    vec4 _8600 = _8593;
    vec4 _8601 = _8594;
    vec4 _6013;
    do
    {
        float _6162;
        if (vView.w != 0.0)
        {
            _6162 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6162 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6187 = clamp(_8599.xyz, vec3(0.0), vec3(1.0));
            vec3 _6035 = _6187 * clamp(_8599.w, 0.0, 1.0);
            vec3 _6193 = abs(_6035);
            vec3 _6195 = _6193 * vec3(0.077399380505084991455078125);
            vec3 _6200 = pow((_6193 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6188;
            if (_6193.x <= 0.040449999272823333740234375)
            {
                _6188 = _6195.x;
            }
            else
            {
                _6188 = _6200.x;
            }
            float _6189;
            if (_6193.y <= 0.040449999272823333740234375)
            {
                _6189 = _6195.y;
            }
            else
            {
                _6189 = _6200.y;
            }
            float _6190;
            if (_6193.z <= 0.040449999272823333740234375)
            {
                _6190 = _6195.z;
            }
            else
            {
                _6190 = _6200.z;
            }
            vec3 _6235 = abs(_6187);
            vec3 _6237 = _6235 * vec3(0.077399380505084991455078125);
            vec3 _6242 = pow((_6235 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6230;
            if (_6235.x <= 0.040449999272823333740234375)
            {
                _6230 = _6237.x;
            }
            else
            {
                _6230 = _6242.x;
            }
            float _6231;
            if (_6235.y <= 0.040449999272823333740234375)
            {
                _6231 = _6237.y;
            }
            else
            {
                _6231 = _6242.y;
            }
            float _6232;
            if (_6235.z <= 0.040449999272823333740234375)
            {
                _6232 = _6237.z;
            }
            else
            {
                _6232 = _6242.z;
            }
            _6013 = vec4(min((vec3(ivec3(sign(_6035))) * vec3(_6188, _6189, _6190)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6187))) * vec3(_6230, _6231, _6232)) * _6162, 1.0);
            break;
        }
        vec3 _6274 = clamp(_8599.xyz, vec3(0.0), vec3(1.0));
        vec3 _6280 = abs(_6274);
        vec3 _6282 = _6280 * vec3(0.077399380505084991455078125);
        vec3 _6287 = pow((_6280 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6275;
        if (_6280.x <= 0.040449999272823333740234375)
        {
            _6275 = _6282.x;
        }
        else
        {
            _6275 = _6287.x;
        }
        float _6276;
        if (_6280.y <= 0.040449999272823333740234375)
        {
            _6276 = _6282.y;
        }
        else
        {
            _6276 = _6287.y;
        }
        float _6277;
        if (_6280.z <= 0.040449999272823333740234375)
        {
            _6277 = _6282.z;
        }
        else
        {
            _6277 = _6287.z;
        }
        vec3 _6316 = vec3(ivec3(sign(_6274))) * vec3(_6275, _6276, _6277);
        vec3 _6014;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6319 = clamp(_8600.xyz, vec3(0.0), vec3(1.0));
            vec3 _6325 = abs(_6319);
            vec3 _6327 = _6325 * vec3(0.077399380505084991455078125);
            vec3 _6332 = pow((_6325 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6320;
            if (_6325.x <= 0.040449999272823333740234375)
            {
                _6320 = _6327.x;
            }
            else
            {
                _6320 = _6332.x;
            }
            float _6321;
            if (_6325.y <= 0.040449999272823333740234375)
            {
                _6321 = _6327.y;
            }
            else
            {
                _6321 = _6332.y;
            }
            float _6322;
            if (_6325.z <= 0.040449999272823333740234375)
            {
                _6322 = _6327.z;
            }
            else
            {
                _6322 = _6332.z;
            }
            vec3 _6361 = vec3(ivec3(sign(_6319))) * vec3(_6320, _6321, _6322);
            vec3 _6063 = normalize(-vView.xyz);
            float _6067 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6015 = vec3(0.0);
            vec3 _6016 = vec3(0.0);
            float _6017 = 1.0;
            int _6018 = 0;
            vec3 _6364 = clamp(_8601.xyz, vec3(0.0), vec3(1.0));
            vec3 _6370 = abs(_6364);
            vec3 _6372 = _6370 * vec3(0.077399380505084991455078125);
            vec3 _6377 = pow((_6370 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6365;
            if (_6370.x <= 0.040449999272823333740234375)
            {
                _6365 = _6372.x;
            }
            else
            {
                _6365 = _6377.x;
            }
            float _6366;
            if (_6370.y <= 0.040449999272823333740234375)
            {
                _6366 = _6372.y;
            }
            else
            {
                _6366 = _6377.y;
            }
            float _6367;
            if (_6370.z <= 0.040449999272823333740234375)
            {
                _6367 = _6372.z;
            }
            else
            {
                _6367 = _6377.z;
            }
            vec3 _6406 = vec3(ivec3(sign(_6364))) * vec3(_6365, _6366, _6367);
            float _6019;
            float _6422;
            bool _6426;
            float _6427;
            float _6577;
            bool _6578;
            float _6607;
            bool _6620;
            bool _6622;
            float _6623;
            float _6715;
            bool _6734;
            int _6735;
            float _6736;
            float _6821;
            bool _6822;
            float _6866;
            bool _6867;
            float _6896;
            bool _6937;
            int _6938;
            float _6939;
            float _7024;
            bool _7025;
            float _7069;
            bool _7070;
            float _7099;
            float _7141;
            float _7158;
            bool _7159;
            float _7259;
            float _7281;
            float _7303;
            float _7325;
            float _7347;
            vec4 _7368;
            vec4 _7369;
            vec4 _7370;
            vec4 _7371;
            float _7570;
            float _7644;
            float _7666;
            float _7688;
            float _7705;
            bool _7706;
            float _7806;
            float _7828;
            float _7850;
            float _7872;
            float _7894;
            vec4 _7915;
            vec4 _7916;
            vec4 _7917;
            vec4 _7918;
            float _8117;
            float _8191;
            float _8213;
            float _8235;
            float _8236;
            vec3 _8237;
            vec2 _8510;
            float _8511;
            int _8512;
            float _8513;
            float _8514;
            vec2 _8537;
            float _8538;
            int _8539;
            float _8540;
            float _8541;
            vec4 _8609;
            float _8610;
            float _8611;
            vec4 _8630;
            float _8631;
            float _8632;
            for (;;)
            {
                if (!(_6018 < 10))
                {
                    break;
                }
                if (_6018 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6018].shadow.x > 0.5)
                {
                    do
                    {
                        int _6435 = int(SceneLights_1.gObjectLights.data[_6018].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6018].shadow.y <= 0.0)
                        {
                            _6422 = 1.0;
                            break;
                        }
                        float _6425 = 0.0;
                        if (_6435 == 16)
                        {
                            _6619 = false;
                            do
                            {
                                int _6631 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6425 = 0.0;
                                int _6621 = 0;
                                for (;;)
                                {
                                    bool _6639_ladder_break = false;
                                    do
                                    {
                                        if (!(_6621 < 4))
                                        {
                                            _6639_ladder_break = true;
                                            break;
                                        }
                                        if (_6621 >= _6631)
                                        {
                                            _6639_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6715 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6621].xyz);
                                        }
                                        else
                                        {
                                            _6715 = vView.z;
                                        }
                                        if (_6715 > DeferredShadows_1.gCascadeSplit[_6621])
                                        {
                                            _6622 = true;
                                        }
                                        else
                                        {
                                            int _6743 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6822 = true;
                                                }
                                                else
                                                {
                                                    _6822 = DeferredShadows_1.gCascadeTexel[_6621] <= 0.0;
                                                }
                                                if (_6822)
                                                {
                                                    _6821 = 1.0;
                                                    break;
                                                }
                                                _6821 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6621]);
                                                break;
                                            } while(false);
                                            if (_6743 >= 3)
                                            {
                                                _6734 = _6743 <= 5;
                                            }
                                            else
                                            {
                                                _6734 = false;
                                            }
                                            if (_6734)
                                            {
                                                _6735 = clamp(int(floor((((float(3 + (2 * (_6743 - 3))) * _6821) - 1.0) * 0.5) + 0.5)), 1, _6743 + (-2)) + 2;
                                                _6736 = 1.0;
                                            }
                                            else
                                            {
                                                _6735 = _6743;
                                                _6736 = _6821;
                                            }
                                            do
                                            {
                                                if (_6735 == 1)
                                                {
                                                    _6866 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6735 == 2)
                                                {
                                                    _6867 = true;
                                                }
                                                else
                                                {
                                                    _6867 = _6735 == 6;
                                                }
                                                if (_6867)
                                                {
                                                    _6866 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6735 >= 3)
                                                {
                                                    _6867 = _6735 <= 5;
                                                }
                                                else
                                                {
                                                    _6867 = false;
                                                }
                                                if (_6867)
                                                {
                                                    _6866 = float(_6735 - 3) + 1.5;
                                                    break;
                                                }
                                                _6866 = 0.0;
                                                break;
                                            } while(false);
                                            float _6759 = _6736;
                                            float _6760 = _6866 * _6759;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6896 = max(1.0, _6760);
                                            }
                                            else
                                            {
                                                _6896 = 1.0;
                                            }
                                            vec3 _6768 = vView.xyz + (_2941 * ((SceneLights_1.gObjectLights.data[_6018].shadow.z * _6896) * DeferredShadows_1.gCascadeTexel[_6621]));
                                            int _6910 = _6621 * 4;
                                            vec3 _6936 = (((DeferredShadows_1.gCascadeMatrix.data[_6910].xyz * _6768.x) + (DeferredShadows_1.gCascadeMatrix.data[_6910 + 1].xyz * _6768.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6910 + 2].xyz * _6768.z)) + DeferredShadows_1.gCascadeMatrix.data[_6910 + 3].xyz;
                                            float _6774 = (_6760 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6775 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6777 = 1.0 - _6775;
                                            float _6780 = _6936.z;
                                            _8609 = vec4(_6775, _6775, _6777, _6777);
                                            _8610 = float(_6621);
                                            _8611 = _6780;
                                            _8510 = _6936.xy;
                                            _8511 = DeferredShadows_1.gCascadeParams.z * _6736;
                                            _8512 = _6735;
                                            _8513 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6780 >= 1.0)
                                            {
                                                _6736 = 1.0;
                                            }
                                            else
                                            {
                                                _6736 = -1.0;
                                            }
                                            _8514 = _6736;
                                            float _6798 = _6936.x;
                                            if (_6798 < _6774)
                                            {
                                                _6734 = true;
                                            }
                                            else
                                            {
                                                _6734 = _6936.y < _6774;
                                            }
                                            if (_6734)
                                            {
                                                _6734 = true;
                                            }
                                            else
                                            {
                                                _6734 = _6798 > (1.0 - _6774);
                                            }
                                            if (_6734)
                                            {
                                                _6734 = true;
                                            }
                                            else
                                            {
                                                _6734 = _6936.y > (1.0 - _6774);
                                            }
                                            _6622 = !(!_6734);
                                        }
                                        if (_6622)
                                        {
                                            break;
                                        }
                                        _8630 = _8609;
                                        _8631 = _8610;
                                        _8632 = _8611;
                                        _8537 = _8510;
                                        _8538 = _8511;
                                        _8539 = _8512;
                                        _8540 = _8513;
                                        _8541 = _8514;
                                        if (_6621 > 0)
                                        {
                                            _6623 = DeferredShadows_1.gCascadeSplit[_6621 - 1];
                                        }
                                        else
                                        {
                                            _6623 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6680 = (DeferredShadows_1.gCascadeSplit[_6621] - _6623) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6680 > 0.0)
                                        {
                                            _6623 = clamp((_6715 - (DeferredShadows_1.gCascadeSplit[_6621] - _6680)) / _6680, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6623 = 0.0;
                                        }
                                        _6425 = _6623;
                                        if (_6623 > 0.0)
                                        {
                                            if ((_6621 + 1) >= _6631)
                                            {
                                                _8541 = 1.0;
                                            }
                                            else
                                            {
                                                int _6697 = _6621 + 1;
                                                int _6946 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7025 = true;
                                                    }
                                                    else
                                                    {
                                                        _7025 = DeferredShadows_1.gCascadeTexel[_6697] <= 0.0;
                                                    }
                                                    if (_7025)
                                                    {
                                                        _7024 = 1.0;
                                                        break;
                                                    }
                                                    _7024 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6697]);
                                                    break;
                                                } while(false);
                                                if (_6946 >= 3)
                                                {
                                                    _6937 = _6946 <= 5;
                                                }
                                                else
                                                {
                                                    _6937 = false;
                                                }
                                                if (_6937)
                                                {
                                                    _6938 = clamp(int(floor((((float(3 + (2 * (_6946 - 3))) * _7024) - 1.0) * 0.5) + 0.5)), 1, _6946 + (-2)) + 2;
                                                    _6939 = 1.0;
                                                }
                                                else
                                                {
                                                    _6938 = _6946;
                                                    _6939 = _7024;
                                                }
                                                do
                                                {
                                                    if (_6938 == 1)
                                                    {
                                                        _7069 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6938 == 2)
                                                    {
                                                        _7070 = true;
                                                    }
                                                    else
                                                    {
                                                        _7070 = _6938 == 6;
                                                    }
                                                    if (_7070)
                                                    {
                                                        _7069 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6938 >= 3)
                                                    {
                                                        _7070 = _6938 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7070 = false;
                                                    }
                                                    if (_7070)
                                                    {
                                                        _7069 = float(_6938 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7069 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6962 = _6939;
                                                float _6963 = _7069 * _6962;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7099 = max(1.0, _6963);
                                                }
                                                else
                                                {
                                                    _7099 = 1.0;
                                                }
                                                vec3 _6971 = vView.xyz + (_2941 * ((SceneLights_1.gObjectLights.data[_6018].shadow.z * _7099) * DeferredShadows_1.gCascadeTexel[_6697]));
                                                int _7113 = _6697 * 4;
                                                vec3 _7139 = (((DeferredShadows_1.gCascadeMatrix.data[_7113].xyz * _6971.x) + (DeferredShadows_1.gCascadeMatrix.data[_7113 + 1].xyz * _6971.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7113 + 2].xyz * _6971.z)) + DeferredShadows_1.gCascadeMatrix.data[_7113 + 3].xyz;
                                                float _6977 = (_6963 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6978 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6980 = 1.0 - _6978;
                                                float _6983 = _7139.z;
                                                _8630 = vec4(_6978, _6978, _6980, _6980);
                                                _8631 = float(_6697);
                                                _8632 = _6983;
                                                _8537 = _7139.xy;
                                                _8538 = DeferredShadows_1.gCascadeParams.z * _6939;
                                                _8539 = _6938;
                                                _8540 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6983 >= 1.0)
                                                {
                                                    _6939 = 1.0;
                                                }
                                                else
                                                {
                                                    _6939 = -1.0;
                                                }
                                                _8541 = _6939;
                                                float _7001 = _7139.x;
                                                if (_7001 < _6977)
                                                {
                                                    _6937 = true;
                                                }
                                                else
                                                {
                                                    _6937 = _7139.y < _6977;
                                                }
                                                if (_6937)
                                                {
                                                    _6937 = true;
                                                }
                                                else
                                                {
                                                    _6937 = _7001 > (1.0 - _6977);
                                                }
                                                if (_6937)
                                                {
                                                    _6937 = true;
                                                }
                                                else
                                                {
                                                    _6937 = _7139.y > (1.0 - _6977);
                                                }
                                                if (!(!_6937))
                                                {
                                                    _6425 = 0.0;
                                                }
                                            }
                                        }
                                        _6619 = true;
                                        _6620 = true;
                                        _6639_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6639_ladder_break)
                                    {
                                        break;
                                    }
                                    _6621++;
                                    continue;
                                }
                                if (_6619)
                                {
                                    break;
                                }
                                _6619 = true;
                                _6620 = false;
                                break;
                            } while(false);
                            if (!_6620)
                            {
                                _6422 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6435 < 0)
                            {
                                _6426 = true;
                            }
                            else
                            {
                                _6426 = _6435 >= 16;
                            }
                            if (_6426)
                            {
                                _6422 = 1.0;
                                break;
                            }
                            int _6454 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6454 == 1)
                                {
                                    _6577 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6454 == 2)
                                {
                                    _6578 = true;
                                }
                                else
                                {
                                    _6578 = _6454 == 6;
                                }
                                if (_6578)
                                {
                                    _6577 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6454 >= 3)
                                {
                                    _6578 = _6454 <= 5;
                                }
                                else
                                {
                                    _6578 = false;
                                }
                                if (_6578)
                                {
                                    _6577 = float(_6454 - 3) + 1.5;
                                    break;
                                }
                                _6577 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6607 = max(1.0, _6577);
                            }
                            else
                            {
                                _6607 = 1.0;
                            }
                            vec3 _6467 = vView.xyz + (_2941 * ((SceneLights_1.gObjectLights.data[_6018].shadow.z * _6607) * length(SceneLights_1.gObjectLights.data[_6018].position.xyz - vView.xyz)));
                            int _6468 = _6435 * 4;
                            vec4 _6490 = (((DeferredShadows_1.gShadowMatrix.data[_6468] * _6467.x) + (DeferredShadows_1.gShadowMatrix.data[_6468 + 1] * _6467.y)) + (DeferredShadows_1.gShadowMatrix.data[_6468 + 2] * _6467.z)) + DeferredShadows_1.gShadowMatrix.data[_6468 + 3];
                            float _6491 = _6490.w;
                            if (_6491 <= 0.0)
                            {
                                _6422 = 1.0;
                                break;
                            }
                            vec3 _6497 = _6490.xyz / vec3(_6491);
                            float _6502 = _6497.z;
                            if (_6502 >= 1.0)
                            {
                                _6426 = true;
                            }
                            else
                            {
                                _6426 = _6497.x < DeferredShadows_1.gShadowRect.data[_6435].x;
                            }
                            if (_6426)
                            {
                                _6426 = true;
                            }
                            else
                            {
                                _6426 = _6497.y < DeferredShadows_1.gShadowRect.data[_6435].y;
                            }
                            if (_6426)
                            {
                                _6426 = true;
                            }
                            else
                            {
                                _6426 = _6497.x > DeferredShadows_1.gShadowRect.data[_6435].z;
                            }
                            if (_6426)
                            {
                                _6426 = true;
                            }
                            else
                            {
                                _6426 = _6497.y > DeferredShadows_1.gShadowRect.data[_6435].w;
                            }
                            if (_6426)
                            {
                                _6422 = 1.0;
                                break;
                            }
                            float _6536 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6544 = vec4(DeferredShadows_1.gShadowRect.data[_6435].xy + vec2(_6536), DeferredShadows_1.gShadowRect.data[_6435].zw - vec2(_6536));
                            _8609 = _6544;
                            _8610 = -1.0;
                            _8611 = _6502;
                            vec2 _6547 = _6497.xy;
                            _8510 = _6547;
                            _8511 = DeferredShadows_1.gShadowParams.x;
                            _8512 = _6454;
                            _8513 = DeferredShadows_1.gShadowParams.z;
                            _8514 = -1.0;
                            _8630 = _6544;
                            _8631 = -1.0;
                            _8632 = _6502;
                            _8537 = _6547;
                            _8538 = DeferredShadows_1.gShadowParams.x;
                            _8539 = _6454;
                            _8540 = DeferredShadows_1.gShadowParams.z;
                            _8541 = -1.0;
                        }
                        do
                        {
                            if (_8514 >= 0.0)
                            {
                                _7141 = _8514;
                                break;
                            }
                            do
                            {
                                if (_8512 == 1)
                                {
                                    float _7168 = _8513 * _8511;
                                    float _7169 = _7168 * 0.5;
                                    float _7170 = _7168 * (-0.5);
                                    do
                                    {
                                        vec2 _7266 = clamp(_8510 + vec2(_7170), _8609.xy, _8609.zw);
                                        if (_8610 < 0.0)
                                        {
                                            _7259 = texture(tex8, vec3(_7266, _8611));
                                            break;
                                        }
                                        _7259 = texture(tex9, vec4(vec3(_7266, _8610), _8611));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7288 = clamp(_8510 + vec2(_7169, _7170), _8609.xy, _8609.zw);
                                        if (_8610 < 0.0)
                                        {
                                            _7281 = texture(tex8, vec3(_7288, _8611));
                                            break;
                                        }
                                        _7281 = texture(tex9, vec4(vec3(_7288, _8610), _8611));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7310 = clamp(_8510 + vec2(_7170, _7169), _8609.xy, _8609.zw);
                                        if (_8610 < 0.0)
                                        {
                                            _7303 = texture(tex8, vec3(_7310, _8611));
                                            break;
                                        }
                                        _7303 = texture(tex9, vec4(vec3(_7310, _8610), _8611));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7332 = clamp(_8510 + vec2(_7169), _8609.xy, _8609.zw);
                                        if (_8610 < 0.0)
                                        {
                                            _7325 = texture(tex8, vec3(_7332, _8611));
                                            break;
                                        }
                                        _7325 = texture(tex9, vec4(vec3(_7332, _8610), _8611));
                                        break;
                                    } while(false);
                                    _7158 = (((_7259 + _7281) + _7303) + _7325) * 0.25;
                                    break;
                                }
                                if (_8512 == 2)
                                {
                                    int _7160 = -1;
                                    float _7161 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7160 <= 1))
                                        {
                                            break;
                                        }
                                        int _7162 = -1;
                                        for (;;)
                                        {
                                            if (!(_7162 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7354 = clamp(_8510 + (vec2(float(_7162), float(_7160)) * (_8513 * _8511)), _8609.xy, _8609.zw);
                                                if (_8610 < 0.0)
                                                {
                                                    _7347 = texture(tex8, vec3(_7354, _8611));
                                                    break;
                                                }
                                                _7347 = texture(tex9, vec4(vec3(_7354, _8610), _8611));
                                                break;
                                            } while(false);
                                            _7162++;
                                            _7161 += _7347;
                                            continue;
                                        }
                                        _7160++;
                                        continue;
                                    }
                                    _7158 = _7161 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8512 >= 3)
                                {
                                    _7159 = _8512 <= 5;
                                }
                                else
                                {
                                    _7159 = false;
                                }
                                if (_7159)
                                {
                                    int _7241 = 3 + (2 * (_8512 - 3));
                                    vec2 _7380 = (_8510 / vec2(_8511)) + vec2(0.5);
                                    vec2 _7381 = floor(_7380);
                                    vec2 _7382 = _7380 - _7381;
                                    vec2 _7385 = (_7381 - vec2(0.5)) * _8511;
                                    float _7386 = _7382.x;
                                    if (_7241 == 3)
                                    {
                                        float _7501 = 2.0 * _7386;
                                        float _7502 = 3.0 - _7501;
                                        float _7503 = 1.0 + _7501;
                                        _7368 = vec4(_7502, _7503, 0.0, 0.0);
                                        _7369 = vec4(((2.0 - _7386) / _7502) - 1.0, (_7386 / _7503) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7241 == 5)
                                        {
                                            float _7486 = 3.0 * _7386;
                                            float _7487 = 4.0 - _7486;
                                            float _7488 = 1.0 + _7486;
                                            _7368 = vec4(_7487, 7.0, _7488, 0.0);
                                            _7369 = vec4(((3.0 - (2.0 * _7386)) / _7487) - 2.0, (3.0 + _7386) * 0.14285714924335479736328125, (_7386 / _7488) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7460 = 5.0 * _7386;
                                            float _7461 = _7460 - 6.0;
                                            float _7462 = 11.0 * _7386;
                                            float _7463 = _7462 - 28.0;
                                            float _7465 = (-17.0) - _7462;
                                            float _7467 = (-1.0) - _7460;
                                            _7368 = vec4(_7461, _7463, _7465, _7467);
                                            float _7469 = 4.0 * _7386;
                                            _7369 = vec4(((_7469 - 5.0) / _7461) - 3.0, ((_7469 - 16.0) / _7463) - 1.0, (((-5.0) - (7.0 * _7386)) / _7465) + 1.0, ((-_7386) / _7467) + 3.0);
                                        }
                                    }
                                    float _7388 = _7382.y;
                                    if (_7241 == 3)
                                    {
                                        float _7558 = 2.0 * _7388;
                                        float _7559 = 3.0 - _7558;
                                        float _7560 = 1.0 + _7558;
                                        _7370 = vec4(_7559, _7560, 0.0, 0.0);
                                        _7371 = vec4(((2.0 - _7388) / _7559) - 1.0, (_7388 / _7560) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7241 == 5)
                                        {
                                            float _7543 = 3.0 * _7388;
                                            float _7544 = 4.0 - _7543;
                                            float _7545 = 1.0 + _7543;
                                            _7370 = vec4(_7544, 7.0, _7545, 0.0);
                                            _7371 = vec4(((3.0 - (2.0 * _7388)) / _7544) - 2.0, (3.0 + _7388) * 0.14285714924335479736328125, (_7388 / _7545) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7517 = 5.0 * _7388;
                                            float _7518 = _7517 - 6.0;
                                            float _7519 = 11.0 * _7388;
                                            float _7520 = _7519 - 28.0;
                                            float _7522 = (-17.0) - _7519;
                                            float _7524 = (-1.0) - _7517;
                                            _7370 = vec4(_7518, _7520, _7522, _7524);
                                            float _7526 = 4.0 * _7388;
                                            _7371 = vec4(((_7526 - 5.0) / _7518) - 3.0, ((_7526 - 16.0) / _7520) - 1.0, (((-5.0) - (7.0 * _7388)) / _7522) + 1.0, ((-_7388) / _7524) + 3.0);
                                        }
                                    }
                                    int _7391 = (_7241 / 2) + 1;
                                    int _7372 = 0;
                                    float _7373 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7372 < 4))
                                        {
                                            break;
                                        }
                                        if (_7372 >= _7391)
                                        {
                                            break;
                                        }
                                        int _7374 = 0;
                                        for (;;)
                                        {
                                            if (!(_7374 < 4))
                                            {
                                                break;
                                            }
                                            if (_7374 >= _7391)
                                            {
                                                break;
                                            }
                                            int _7416 = _7374;
                                            do
                                            {
                                                vec2 _7577 = clamp(_7385 + (vec2(_7369[_7416], _7371[_7372]) * _8511), _8609.xy, _8609.zw);
                                                if (_8610 < 0.0)
                                                {
                                                    _7570 = texture(tex8, vec3(_7577, _8611));
                                                    break;
                                                }
                                                _7570 = texture(tex9, vec4(vec3(_7577, _8610), _8611));
                                                break;
                                            } while(false);
                                            _7374++;
                                            _7373 += ((_7368[_7416] * _7370[_7372]) * _7570);
                                            continue;
                                        }
                                        _7372++;
                                        continue;
                                    }
                                    _7158 = _7373 / (dot(_7368, vec4(1.0)) * dot(_7370, vec4(1.0)));
                                    break;
                                }
                                if (_8512 == 6)
                                {
                                    int _7251 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7252 = _8513 * _8511;
                                    float _7596 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7591 = 0;
                                    float _7592 = 0.0;
                                    float _7597 = float(_7251);
                                    for (;;)
                                    {
                                        if (!(_7591 < 32))
                                        {
                                            break;
                                        }
                                        if (_7591 >= _7251)
                                        {
                                            break;
                                        }
                                        float _7618 = (float(_7591) * 2.3999631404876708984375) + _7596;
                                        do
                                        {
                                            vec2 _7651 = clamp(_8510 + (vec2(cos(_7618), sin(_7618)) * (sqrt((float(_7591) + 0.5) / _7597) * _7252)), _8609.xy, _8609.zw);
                                            if (_8610 < 0.0)
                                            {
                                                _7644 = texture(tex8, vec3(_7651, _8611));
                                                break;
                                            }
                                            _7644 = texture(tex9, vec4(vec3(_7651, _8610), _8611));
                                            break;
                                        } while(false);
                                        _7591++;
                                        _7592 += _7644;
                                        continue;
                                    }
                                    _7158 = _7592 / _7597;
                                    break;
                                }
                                do
                                {
                                    vec2 _7673 = clamp(_8510, _8609.xy, _8609.zw);
                                    if (_8610 < 0.0)
                                    {
                                        _7666 = texture(tex8, vec3(_7673, _8611));
                                        break;
                                    }
                                    _7666 = texture(tex9, vec4(vec3(_7673, _8610), _8611));
                                    break;
                                } while(false);
                                _7158 = _7666;
                                break;
                            } while(false);
                            _7141 = _7158;
                            break;
                        } while(false);
                        if (_6425 > 0.0)
                        {
                            do
                            {
                                if (_8541 >= 0.0)
                                {
                                    _7688 = _8541;
                                    break;
                                }
                                do
                                {
                                    if (_8539 == 1)
                                    {
                                        float _7715 = _8540 * _8538;
                                        float _7716 = _7715 * 0.5;
                                        float _7717 = _7715 * (-0.5);
                                        do
                                        {
                                            vec2 _7813 = clamp(_8537 + vec2(_7717), _8630.xy, _8630.zw);
                                            if (_8631 < 0.0)
                                            {
                                                _7806 = texture(tex8, vec3(_7813, _8632));
                                                break;
                                            }
                                            _7806 = texture(tex9, vec4(vec3(_7813, _8631), _8632));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7835 = clamp(_8537 + vec2(_7716, _7717), _8630.xy, _8630.zw);
                                            if (_8631 < 0.0)
                                            {
                                                _7828 = texture(tex8, vec3(_7835, _8632));
                                                break;
                                            }
                                            _7828 = texture(tex9, vec4(vec3(_7835, _8631), _8632));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7857 = clamp(_8537 + vec2(_7717, _7716), _8630.xy, _8630.zw);
                                            if (_8631 < 0.0)
                                            {
                                                _7850 = texture(tex8, vec3(_7857, _8632));
                                                break;
                                            }
                                            _7850 = texture(tex9, vec4(vec3(_7857, _8631), _8632));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7879 = clamp(_8537 + vec2(_7716), _8630.xy, _8630.zw);
                                            if (_8631 < 0.0)
                                            {
                                                _7872 = texture(tex8, vec3(_7879, _8632));
                                                break;
                                            }
                                            _7872 = texture(tex9, vec4(vec3(_7879, _8631), _8632));
                                            break;
                                        } while(false);
                                        _7705 = (((_7806 + _7828) + _7850) + _7872) * 0.25;
                                        break;
                                    }
                                    if (_8539 == 2)
                                    {
                                        int _7707 = -1;
                                        float _7708 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7707 <= 1))
                                            {
                                                break;
                                            }
                                            int _7709 = -1;
                                            for (;;)
                                            {
                                                if (!(_7709 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7901 = clamp(_8537 + (vec2(float(_7709), float(_7707)) * (_8540 * _8538)), _8630.xy, _8630.zw);
                                                    if (_8631 < 0.0)
                                                    {
                                                        _7894 = texture(tex8, vec3(_7901, _8632));
                                                        break;
                                                    }
                                                    _7894 = texture(tex9, vec4(vec3(_7901, _8631), _8632));
                                                    break;
                                                } while(false);
                                                _7709++;
                                                _7708 += _7894;
                                                continue;
                                            }
                                            _7707++;
                                            continue;
                                        }
                                        _7705 = _7708 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8539 >= 3)
                                    {
                                        _7706 = _8539 <= 5;
                                    }
                                    else
                                    {
                                        _7706 = false;
                                    }
                                    if (_7706)
                                    {
                                        int _7788 = 3 + (2 * (_8539 - 3));
                                        vec2 _7927 = (_8537 / vec2(_8538)) + vec2(0.5);
                                        vec2 _7928 = floor(_7927);
                                        vec2 _7929 = _7927 - _7928;
                                        vec2 _7932 = (_7928 - vec2(0.5)) * _8538;
                                        float _7933 = _7929.x;
                                        if (_7788 == 3)
                                        {
                                            float _8048 = 2.0 * _7933;
                                            float _8049 = 3.0 - _8048;
                                            float _8050 = 1.0 + _8048;
                                            _7915 = vec4(_8049, _8050, 0.0, 0.0);
                                            _7916 = vec4(((2.0 - _7933) / _8049) - 1.0, (_7933 / _8050) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7788 == 5)
                                            {
                                                float _8033 = 3.0 * _7933;
                                                float _8034 = 4.0 - _8033;
                                                float _8035 = 1.0 + _8033;
                                                _7915 = vec4(_8034, 7.0, _8035, 0.0);
                                                _7916 = vec4(((3.0 - (2.0 * _7933)) / _8034) - 2.0, (3.0 + _7933) * 0.14285714924335479736328125, (_7933 / _8035) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8007 = 5.0 * _7933;
                                                float _8008 = _8007 - 6.0;
                                                float _8009 = 11.0 * _7933;
                                                float _8010 = _8009 - 28.0;
                                                float _8012 = (-17.0) - _8009;
                                                float _8014 = (-1.0) - _8007;
                                                _7915 = vec4(_8008, _8010, _8012, _8014);
                                                float _8016 = 4.0 * _7933;
                                                _7916 = vec4(((_8016 - 5.0) / _8008) - 3.0, ((_8016 - 16.0) / _8010) - 1.0, (((-5.0) - (7.0 * _7933)) / _8012) + 1.0, ((-_7933) / _8014) + 3.0);
                                            }
                                        }
                                        float _7935 = _7929.y;
                                        if (_7788 == 3)
                                        {
                                            float _8105 = 2.0 * _7935;
                                            float _8106 = 3.0 - _8105;
                                            float _8107 = 1.0 + _8105;
                                            _7917 = vec4(_8106, _8107, 0.0, 0.0);
                                            _7918 = vec4(((2.0 - _7935) / _8106) - 1.0, (_7935 / _8107) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7788 == 5)
                                            {
                                                float _8090 = 3.0 * _7935;
                                                float _8091 = 4.0 - _8090;
                                                float _8092 = 1.0 + _8090;
                                                _7917 = vec4(_8091, 7.0, _8092, 0.0);
                                                _7918 = vec4(((3.0 - (2.0 * _7935)) / _8091) - 2.0, (3.0 + _7935) * 0.14285714924335479736328125, (_7935 / _8092) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8064 = 5.0 * _7935;
                                                float _8065 = _8064 - 6.0;
                                                float _8066 = 11.0 * _7935;
                                                float _8067 = _8066 - 28.0;
                                                float _8069 = (-17.0) - _8066;
                                                float _8071 = (-1.0) - _8064;
                                                _7917 = vec4(_8065, _8067, _8069, _8071);
                                                float _8073 = 4.0 * _7935;
                                                _7918 = vec4(((_8073 - 5.0) / _8065) - 3.0, ((_8073 - 16.0) / _8067) - 1.0, (((-5.0) - (7.0 * _7935)) / _8069) + 1.0, ((-_7935) / _8071) + 3.0);
                                            }
                                        }
                                        int _7938 = (_7788 / 2) + 1;
                                        int _7919 = 0;
                                        float _7920 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7919 < 4))
                                            {
                                                break;
                                            }
                                            if (_7919 >= _7938)
                                            {
                                                break;
                                            }
                                            int _7921 = 0;
                                            for (;;)
                                            {
                                                if (!(_7921 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7921 >= _7938)
                                                {
                                                    break;
                                                }
                                                int _7963 = _7921;
                                                do
                                                {
                                                    vec2 _8124 = clamp(_7932 + (vec2(_7916[_7963], _7918[_7919]) * _8538), _8630.xy, _8630.zw);
                                                    if (_8631 < 0.0)
                                                    {
                                                        _8117 = texture(tex8, vec3(_8124, _8632));
                                                        break;
                                                    }
                                                    _8117 = texture(tex9, vec4(vec3(_8124, _8631), _8632));
                                                    break;
                                                } while(false);
                                                _7921++;
                                                _7920 += ((_7915[_7963] * _7917[_7919]) * _8117);
                                                continue;
                                            }
                                            _7919++;
                                            continue;
                                        }
                                        _7705 = _7920 / (dot(_7915, vec4(1.0)) * dot(_7917, vec4(1.0)));
                                        break;
                                    }
                                    if (_8539 == 6)
                                    {
                                        int _7798 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7799 = _8540 * _8538;
                                        float _8143 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8138 = 0;
                                        float _8139 = 0.0;
                                        float _8144 = float(_7798);
                                        for (;;)
                                        {
                                            if (!(_8138 < 32))
                                            {
                                                break;
                                            }
                                            if (_8138 >= _7798)
                                            {
                                                break;
                                            }
                                            float _8165 = (float(_8138) * 2.3999631404876708984375) + _8143;
                                            do
                                            {
                                                vec2 _8198 = clamp(_8537 + (vec2(cos(_8165), sin(_8165)) * (sqrt((float(_8138) + 0.5) / _8144) * _7799)), _8630.xy, _8630.zw);
                                                if (_8631 < 0.0)
                                                {
                                                    _8191 = texture(tex8, vec3(_8198, _8632));
                                                    break;
                                                }
                                                _8191 = texture(tex9, vec4(vec3(_8198, _8631), _8632));
                                                break;
                                            } while(false);
                                            _8138++;
                                            _8139 += _8191;
                                            continue;
                                        }
                                        _7705 = _8139 / _8144;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8220 = clamp(_8537, _8630.xy, _8630.zw);
                                        if (_8631 < 0.0)
                                        {
                                            _8213 = texture(tex8, vec3(_8220, _8632));
                                            break;
                                        }
                                        _8213 = texture(tex9, vec4(vec3(_8220, _8631), _8632));
                                        break;
                                    } while(false);
                                    _7705 = _8213;
                                    break;
                                } while(false);
                                _7688 = _7705;
                                break;
                            } while(false);
                            _6427 = mix(_7141, _7688, _6425);
                        }
                        else
                        {
                            _6427 = _7141;
                        }
                        _6422 = mix(1.0, _6427, SceneLights_1.gObjectLights.data[_6018].shadow.y);
                        break;
                    } while(false);
                    _6019 = _6422;
                }
                else
                {
                    _6019 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6018].shadow.x + 0.5) - 1) == 16)
                {
                    _6017 = _6019;
                }
                do
                {
                    int _8242 = int(SceneLights_1.gObjectLights.data[_6018].color.w);
                    if (_8242 == 3)
                    {
                        _8237 = -SceneLights_1.gObjectLights.data[_6018].direction.xyz;
                        _8235 = 0.0;
                        _8236 = 1.0;
                    }
                    else
                    {
                        vec3 _8247 = SceneLights_1.gObjectLights.data[_6018].position.xyz - vView.xyz;
                        float _8249 = max(length(_8247), 9.9999999747524270787835121154785e-07);
                        if (_8249 >= SceneLights_1.gObjectLights.data[_6018].position.w)
                        {
                            break;
                        }
                        vec3 _8255 = _8247 / vec3(_8249);
                        float _8256 = _8249 / SceneLights_1.gObjectLights.data[_6018].position.w;
                        float _8261 = clamp(1.0 - (((_8256 * _8256) * _8256) * _8256), 0.0, 1.0);
                        float _8273 = (_8261 * _8261) / max((SceneLights_1.gObjectLights.data[_6018].attenuation.x + (SceneLights_1.gObjectLights.data[_6018].attenuation.y * _8249)) + ((SceneLights_1.gObjectLights.data[_6018].attenuation.z * _8249) * _8249), 9.9999999747524270787835121154785e-07);
                        if (_8242 == 2)
                        {
                            float _8315 = dot(-_8255, SceneLights_1.gObjectLights.data[_6018].direction.xyz);
                            if (_8315 <= SceneLights_1.gObjectLights.data[_6018].spot.y)
                            {
                                break;
                            }
                            if (_8315 < SceneLights_1.gObjectLights.data[_6018].spot.x)
                            {
                                _8236 = _8273 * pow(max((_8315 - SceneLights_1.gObjectLights.data[_6018].spot.y) / max(SceneLights_1.gObjectLights.data[_6018].spot.x - SceneLights_1.gObjectLights.data[_6018].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6018].direction.w);
                            }
                            else
                            {
                                _8236 = _8273;
                            }
                            _8235 = 0.0;
                        }
                        else
                        {
                            if (_8242 == 4)
                            {
                                vec3 _8280 = -_8247;
                                float _8283 = dot(_8280, SceneLights_1.gObjectLights.data[_6018].direction.xyz);
                                if (_8283 <= SceneLights_1.gObjectLights.data[_6018].attenuation.w)
                                {
                                    break;
                                }
                                float _8295 = sqrt(SceneLights_1.gObjectLights.data[_6018].attenuation.w * 0.5);
                                if (_8295 > 0.0)
                                {
                                    _8235 = smoothstep(SceneLights_1.gObjectLights.data[_6018].attenuation.w, SceneLights_1.gObjectLights.data[_6018].attenuation.w + _8295, _8283);
                                }
                                else
                                {
                                    _8235 = 1.0;
                                }
                                float _8303 = dot(_8280, cross(SceneLights_1.gObjectLights.data[_6018].direction.xyz, SceneLights_1.gObjectLights.data[_6018].up.xyz) * SceneLights_1.gObjectLights.data[_6018].up.w) / _8283;
                                float _8305 = dot(_8280, SceneLights_1.gObjectLights.data[_6018].up.xyz) / _8283;
                                float _8386 = SceneLights_1.gObjectLights.data[_6018].beam.y + (SceneLights_1.gObjectLights.data[_6018].beam.w * clamp(_8303 / SceneLights_1.gObjectLights.data[_6018].shape.z, 0.0, 1.0));
                                float _8392 = 1.0 - smoothstep(_8386 - SceneLights_1.gObjectLights.data[_6018].spot.w, _8386 + SceneLights_1.gObjectLights.data[_6018].spot.w, _8305);
                                float _8395 = -_8305;
                                float _8403 = SceneLights_1.gObjectLights.data[_6018].spot.y / max(abs(_8305 - SceneLights_1.gObjectLights.data[_6018].spot.x), SceneLights_1.gObjectLights.data[_6018].spot.y);
                                float _8307 = _8235;
                                _8235 = max(0.0, SceneLights_1.gObjectLights.data[_6018].direction.w);
                                _8236 = _8273 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6018].shape.x, SceneLights_1.gObjectLights.data[_6018].beam.x, abs(_8303))) * _8392) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6018].shape.y, SceneLights_1.gObjectLights.data[_6018].beam.z, _8395))) * mix(SceneLights_1.gObjectLights.data[_6018].shape.w, 1.0, _8403 * _8403), SceneLights_1.gObjectLights.data[_6018].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_6018].halo.y, abs(_8303))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_6018].halo.y, _8395))) * _8392)) * _8307);
                            }
                            else
                            {
                                _8235 = 0.0;
                                _8236 = _8273;
                            }
                        }
                        _8237 = _8255;
                    }
                    float _8341 = _8236 * _6019;
                    float _8343 = dot(_2941, _8237);
                    float _8348 = (_8343 + _8235) / (1.0 + _8235);
                    if (_8348 <= 0.0)
                    {
                        break;
                    }
                    _6015 += ((SceneLights_1.gObjectLights.data[_6018].color.xyz * _8348) * _8341);
                    if (_8343 <= 0.0)
                    {
                        break;
                    }
                    _6016 += ((SceneLights_1.gObjectLights.data[_6018].color.xyz * pow(max(dot(_2941, normalize(_8237 + _6063)), 0.0), _6067)) * _8341);
                    break;
                } while(false);
                _6018++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6019 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6019 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _6014 = max(_6406 - (_6361 * ((1.0 - _6017) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _6014 = _6406;
            }
            _6014 = (_6014 + (max(_6316 - _6361, vec3(0.0)) * min(_6015, vec3(1.0)))) + min(_6016 * _6019, vec3(1.0));
        }
        else
        {
            _6014 = _6316;
        }
        vec3 _8427 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8429 = _8427 * vec3(0.077399380505084991455078125);
        vec3 _8434 = pow((_8427 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8422;
        if (_8427.x <= 0.040449999272823333740234375)
        {
            _8422 = _8429.x;
        }
        else
        {
            _8422 = _8434.x;
        }
        float _8423;
        if (_8427.y <= 0.040449999272823333740234375)
        {
            _8423 = _8429.y;
        }
        else
        {
            _8423 = _8434.y;
        }
        float _8424;
        if (_8427.z <= 0.040449999272823333740234375)
        {
            _8424 = _8429.z;
        }
        else
        {
            _8424 = _8434.z;
        }
        _6013 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8422, _8423, _8424), _6014, vec3(_6162)), _8599.w);
        break;
    } while(false);
    rhi_FragColor = _6013;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _6013.w);
}

