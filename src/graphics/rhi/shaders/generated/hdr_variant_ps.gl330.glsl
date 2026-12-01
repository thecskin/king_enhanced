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
    bool _6551 = false;
    vec3 _2905 = dFdx(vView.xyz);
    vec3 _2908 = dFdy(vView.xyz);
    vec3 _2880 = normalize(cross(_2905, _2908));
    vec3 _2874;
    if (dot(_2880, vView.xyz) > 0.0)
    {
        _2874 = -_2880;
    }
    else
    {
        _2874 = _2880;
    }
    float _2887 = length(vNormal.xyz);
    if (_2887 > 9.9999999747524270787835121154785e-07)
    {
        _2874 = vNormal.xyz / vec3(_2887);
    }
    else
    {
        _2874 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2874, _2874) < (-0.89999997615814208984375))
    {
        _2874 = -_2874;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2910;
    do
    {
        int _2911;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2911 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2911 = -1;
        }
        bool _2912;
        if (_2911 >= 0)
        {
            _2912 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2912 = false;
        }
        if (_2912)
        {
            float _2946 = (SceneMaterial_1.gMatParams.z * float(_2911)) * 0.0039215688593685626983642578125;
            float _2913;
            if (_2946 > 0.9900000095367431640625)
            {
                _2913 = 1.0;
            }
            else
            {
                _2913 = _2946;
            }
            _2910 = _2913;
            break;
        }
        _2910 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2910);
    bool _2971 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2972 = STAGES > 0;
    vec4 _2958;
    if (_2972)
    {
        if (S0_TEX != 0)
        {
            vec2 _3156;
            if (S0_UV == 1)
            {
                _3156 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3156 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3156 = vUv3;
                    }
                    else
                    {
                        _3156 = vUv0;
                    }
                }
            }
            _2958 = texture(tex0, _3156);
        }
        else
        {
            _2958 = vec4(1.0);
        }
    }
    else
    {
        _2958 = vec4(1.0);
    }
    bool _2984 = STAGES > 1;
    vec4 _2959;
    vec2 _2960;
    if (_2984)
    {
        if (S1_TEX != 0)
        {
            vec2 _3176;
            if (S1_UV == 1)
            {
                _3176 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3176 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3176 = vUv3;
                    }
                    else
                    {
                        _3176 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3196;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3215 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3218 = cos(_3215) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3220 = sin(_3215) * SceneMaterial_1.gStageBump.data[0].x;
                        _3196 = vec4(_3218, _3220, -_3220, _3218);
                    }
                    else
                    {
                        _3196 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3232 = ((_2958.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3234 = _3232.x;
                    float _3237 = _3232.y;
                    _2960 = _3176 + vec2((_3196.x * _3234) + (_3196.z * _3237), (_3196.y * _3234) + (_3196.w * _3237));
                }
                else
                {
                    _2960 = _3176;
                }
            }
            else
            {
                _2960 = _3176;
            }
            _2959 = texture(tex1, _2960);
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
    bool _3009 = STAGES > 2;
    vec4 _2961;
    if (_3009)
    {
        if (S2_TEX != 0)
        {
            vec2 _3246;
            if (S2_UV == 1)
            {
                _3246 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3246 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3246 = vUv3;
                    }
                    else
                    {
                        _3246 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3266;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3285 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3288 = cos(_3285) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3290 = sin(_3285) * SceneMaterial_1.gStageBump.data[1].x;
                        _3266 = vec4(_3288, _3290, -_3290, _3288);
                    }
                    else
                    {
                        _3266 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3302 = ((_2959.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3304 = _3302.x;
                    float _3307 = _3302.y;
                    _2960 = _3246 + vec2((_3266.x * _3304) + (_3266.z * _3307), (_3266.y * _3304) + (_3266.w * _3307));
                }
                else
                {
                    _2960 = _3246;
                }
            }
            else
            {
                _2960 = _3246;
            }
            _2961 = texture(tex2, _2960);
        }
        else
        {
            _2961 = vec4(1.0);
        }
    }
    else
    {
        _2961 = vec4(1.0);
    }
    bool _3034 = STAGES > 3;
    vec4 _2962;
    if (_3034)
    {
        if (S3_TEX != 0)
        {
            vec2 _3316;
            if (S3_UV == 1)
            {
                _3316 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3316 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3316 = vUv3;
                    }
                    else
                    {
                        _3316 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3336;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3355 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3358 = cos(_3355) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3360 = sin(_3355) * SceneMaterial_1.gStageBump.data[2].x;
                        _3336 = vec4(_3358, _3360, -_3360, _3358);
                    }
                    else
                    {
                        _3336 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3372 = ((_2961.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3374 = _3372.x;
                    float _3377 = _3372.y;
                    _2960 = _3316 + vec2((_3336.x * _3374) + (_3336.z * _3377), (_3336.y * _3374) + (_3336.w * _3377));
                }
                else
                {
                    _2960 = _3316;
                }
            }
            else
            {
                _2960 = _3316;
            }
            _2962 = texture(tex3, _2960);
        }
        else
        {
            _2962 = vec4(1.0);
        }
    }
    else
    {
        _2962 = vec4(1.0);
    }
    if (_2972)
    {
        if (S0_TEX == 2)
        {
            if (_2958.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2984)
    {
        if (S1_TEX == 2)
        {
            if (_2959.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3009)
    {
        if (S2_TEX == 2)
        {
            if (_2961.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3034)
    {
        if (S3_TEX == 2)
        {
            if (_2962.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _2963;
    if (_2971)
    {
        _2963 = S0_COLOR_OP != 22;
    }
    else
    {
        _2963 = false;
    }
    vec4 _3386;
    if (_2963)
    {
        vec3 _3435 = clamp(_2958.xyz, vec3(0.0), vec3(1.0));
        vec3 _3403 = _3435 * 12.9200000762939453125;
        vec3 _3407 = (pow(_3435, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3397;
        if (_3435.x <= 0.003130800090730190277099609375)
        {
            _3397 = _3403.x;
        }
        else
        {
            _3397 = _3407.x;
        }
        float _3398;
        if (_3435.y <= 0.003130800090730190277099609375)
        {
            _3398 = _3403.y;
        }
        else
        {
            _3398 = _3407.y;
        }
        float _3399;
        if (_3435.z <= 0.003130800090730190277099609375)
        {
            _3399 = _3403.z;
        }
        else
        {
            _3399 = _3407.z;
        }
        _3386 = vec4(vec3(_3397, _3398, _3399), _2958.w);
    }
    else
    {
        _3386 = _2958;
    }
    bool _3436;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3436 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3436 = false;
    }
    vec4 _3437;
    if (_3436)
    {
        _3437 = vec4(0.0, 0.0, 0.0, _3386.w);
    }
    else
    {
        _3437 = _3386;
    }
    if (_2971)
    {
        _2963 = S1_COLOR_OP != 22;
    }
    else
    {
        _2963 = false;
    }
    vec4 _3464;
    if (_2963)
    {
        vec3 _3513 = clamp(_2959.xyz, vec3(0.0), vec3(1.0));
        vec3 _3481 = _3513 * 12.9200000762939453125;
        vec3 _3485 = (pow(_3513, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3475;
        if (_3513.x <= 0.003130800090730190277099609375)
        {
            _3475 = _3481.x;
        }
        else
        {
            _3475 = _3485.x;
        }
        float _3476;
        if (_3513.y <= 0.003130800090730190277099609375)
        {
            _3476 = _3481.y;
        }
        else
        {
            _3476 = _3485.y;
        }
        float _3477;
        if (_3513.z <= 0.003130800090730190277099609375)
        {
            _3477 = _3481.z;
        }
        else
        {
            _3477 = _3485.z;
        }
        _3464 = vec4(vec3(_3475, _3476, _3477), _2959.w);
    }
    else
    {
        _3464 = _2959;
    }
    bool _3514;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3514 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3514 = false;
    }
    vec4 _3515;
    if (_3514)
    {
        _3515 = vec4(0.0, 0.0, 0.0, _3464.w);
    }
    else
    {
        _3515 = _3464;
    }
    if (_2971)
    {
        _2963 = S2_COLOR_OP != 22;
    }
    else
    {
        _2963 = false;
    }
    vec4 _3542;
    if (_2963)
    {
        vec3 _3591 = clamp(_2961.xyz, vec3(0.0), vec3(1.0));
        vec3 _3559 = _3591 * 12.9200000762939453125;
        vec3 _3563 = (pow(_3591, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3553;
        if (_3591.x <= 0.003130800090730190277099609375)
        {
            _3553 = _3559.x;
        }
        else
        {
            _3553 = _3563.x;
        }
        float _3554;
        if (_3591.y <= 0.003130800090730190277099609375)
        {
            _3554 = _3559.y;
        }
        else
        {
            _3554 = _3563.y;
        }
        float _3555;
        if (_3591.z <= 0.003130800090730190277099609375)
        {
            _3555 = _3559.z;
        }
        else
        {
            _3555 = _3563.z;
        }
        _3542 = vec4(vec3(_3553, _3554, _3555), _2961.w);
    }
    else
    {
        _3542 = _2961;
    }
    bool _3592;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3592 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3592 = false;
    }
    vec4 _3593;
    if (_3592)
    {
        _3593 = vec4(0.0, 0.0, 0.0, _3542.w);
    }
    else
    {
        _3593 = _3542;
    }
    vec4 _3620;
    if (_2971)
    {
        vec3 _3669 = clamp(_2962.xyz, vec3(0.0), vec3(1.0));
        vec3 _3637 = _3669 * 12.9200000762939453125;
        vec3 _3641 = (pow(_3669, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3631;
        if (_3669.x <= 0.003130800090730190277099609375)
        {
            _3631 = _3637.x;
        }
        else
        {
            _3631 = _3641.x;
        }
        float _3632;
        if (_3669.y <= 0.003130800090730190277099609375)
        {
            _3632 = _3637.y;
        }
        else
        {
            _3632 = _3641.y;
        }
        float _3633;
        if (_3669.z <= 0.003130800090730190277099609375)
        {
            _3633 = _3637.z;
        }
        else
        {
            _3633 = _3641.z;
        }
        _3620 = vec4(vec3(_3631, _3632, _3633), _2962.w);
    }
    else
    {
        _3620 = _2962;
    }
    bool _3670;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3670 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3670 = false;
    }
    vec4 _3671;
    if (_3670)
    {
        _3671 = vec4(0.0, 0.0, 0.0, _3620.w);
    }
    else
    {
        _3671 = _3620;
    }
    if (lit)
    {
        _2958 = _203;
    }
    else
    {
        _2958 = vDiffuse;
    }
    vec4 _3698;
    if (STAGES > 0)
    {
        int _3738 = S0_COLOR_ARG1 & 15;
        vec4 _3735;
        if (_3738 == 0)
        {
            _3735 = _2958;
        }
        else
        {
            if (_3738 == 2)
            {
                _3735 = _3437;
            }
            else
            {
                if (_3738 == 3)
                {
                    _3735 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3735 = _2958;
                }
            }
        }
        int _3755 = S0_COLOR_ARG2 & 15;
        vec4 _3752;
        if (_3755 == 0)
        {
            _3752 = _2958;
        }
        else
        {
            if (_3755 == 2)
            {
                _3752 = _3437;
            }
            else
            {
                if (_3755 == 3)
                {
                    _3752 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3752 = _2958;
                }
            }
        }
        vec4 _3769;
        if (S0_COLOR_OP == 2)
        {
            _3769 = _3735;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3769 = _3752;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3769 = _3735 * _3752;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3769 = (_3735 * _3752) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3769 = _3735 + _3752;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3769 = mix(_3752, _3735, vec4(_3437.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3769 = mix(_3752, _3735, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3769 = mix(_3752, _3735, vec4(_2958.w));
                                    }
                                    else
                                    {
                                        _3769 = _2958;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3821 = S0_ALPHA_ARG1 & 15;
        vec4 _3818;
        if (_3821 == 0)
        {
            _3818 = _2958;
        }
        else
        {
            if (_3821 == 2)
            {
                _3818 = _3437;
            }
            else
            {
                if (_3821 == 3)
                {
                    _3818 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3818 = _2958;
                }
            }
        }
        int _3838 = S0_ALPHA_ARG2 & 15;
        vec4 _3835;
        if (_3838 == 0)
        {
            _3835 = _2958;
        }
        else
        {
            if (_3838 == 2)
            {
                _3835 = _3437;
            }
            else
            {
                if (_3838 == 3)
                {
                    _3835 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3835 = _2958;
                }
            }
        }
        vec4 _3852;
        if (S0_ALPHA_OP == 2)
        {
            _3852 = _3818;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3852 = _3835;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3852 = _3818 * _3835;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3852 = (_3818 * _3835) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3852 = _3818 + _3835;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3852 = mix(_3835, _3818, vec4(_3437.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3852 = mix(_3835, _3818, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3852 = mix(_3835, _3818, vec4(_2958.w));
                                    }
                                    else
                                    {
                                        _3852 = _2958;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3698 = vec4(_3769.xyz, _3852.w);
    }
    else
    {
        _3698 = _2958;
    }
    if (STAGES > 1)
    {
        int _3915 = S1_COLOR_ARG1 & 15;
        vec4 _3912;
        if (_3915 == 0)
        {
            _3912 = _2958;
        }
        else
        {
            if (_3915 == 2)
            {
                _3912 = _3515;
            }
            else
            {
                if (_3915 == 3)
                {
                    _3912 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3912 = _3698;
                }
            }
        }
        int _3932 = S1_COLOR_ARG2 & 15;
        vec4 _3929;
        if (_3932 == 0)
        {
            _3929 = _2958;
        }
        else
        {
            if (_3932 == 2)
            {
                _3929 = _3515;
            }
            else
            {
                if (_3932 == 3)
                {
                    _3929 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3929 = _3698;
                }
            }
        }
        vec4 _3946;
        if (S1_COLOR_OP == 2)
        {
            _3946 = _3912;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3946 = _3929;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3946 = _3912 * _3929;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3946 = (_3912 * _3929) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3946 = _3912 + _3929;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3946 = mix(_3929, _3912, vec4(_3515.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3946 = mix(_3929, _3912, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3946 = mix(_3929, _3912, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _3946 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3998 = S1_ALPHA_ARG1 & 15;
        vec4 _3995;
        if (_3998 == 0)
        {
            _3995 = _2958;
        }
        else
        {
            if (_3998 == 2)
            {
                _3995 = _3515;
            }
            else
            {
                if (_3998 == 3)
                {
                    _3995 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3995 = _3698;
                }
            }
        }
        int _4015 = S1_ALPHA_ARG2 & 15;
        vec4 _4012;
        if (_4015 == 0)
        {
            _4012 = _2958;
        }
        else
        {
            if (_4015 == 2)
            {
                _4012 = _3515;
            }
            else
            {
                if (_4015 == 3)
                {
                    _4012 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4012 = _3698;
                }
            }
        }
        vec4 _4029;
        if (S1_ALPHA_OP == 2)
        {
            _4029 = _3995;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4029 = _4012;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4029 = _3995 * _4012;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4029 = (_3995 * _4012) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4029 = _3995 + _4012;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4029 = mix(_4012, _3995, vec4(_3515.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4029 = mix(_4012, _3995, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4029 = mix(_4012, _3995, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _4029 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3698 = vec4(_3946.xyz, _4029.w);
    }
    if (STAGES > 2)
    {
        int _4092 = S2_COLOR_ARG1 & 15;
        vec4 _4089;
        if (_4092 == 0)
        {
            _4089 = _2958;
        }
        else
        {
            if (_4092 == 2)
            {
                _4089 = _3593;
            }
            else
            {
                if (_4092 == 3)
                {
                    _4089 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4089 = _3698;
                }
            }
        }
        int _4109 = S2_COLOR_ARG2 & 15;
        vec4 _4106;
        if (_4109 == 0)
        {
            _4106 = _2958;
        }
        else
        {
            if (_4109 == 2)
            {
                _4106 = _3593;
            }
            else
            {
                if (_4109 == 3)
                {
                    _4106 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4106 = _3698;
                }
            }
        }
        vec4 _4123;
        if (S2_COLOR_OP == 2)
        {
            _4123 = _4089;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4123 = _4106;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4123 = _4089 * _4106;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4123 = (_4089 * _4106) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4123 = _4089 + _4106;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4123 = mix(_4106, _4089, vec4(_3593.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4123 = mix(_4106, _4089, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4123 = mix(_4106, _4089, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _4123 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4175 = S2_ALPHA_ARG1 & 15;
        vec4 _4172;
        if (_4175 == 0)
        {
            _4172 = _2958;
        }
        else
        {
            if (_4175 == 2)
            {
                _4172 = _3593;
            }
            else
            {
                if (_4175 == 3)
                {
                    _4172 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4172 = _3698;
                }
            }
        }
        int _4192 = S2_ALPHA_ARG2 & 15;
        vec4 _4189;
        if (_4192 == 0)
        {
            _4189 = _2958;
        }
        else
        {
            if (_4192 == 2)
            {
                _4189 = _3593;
            }
            else
            {
                if (_4192 == 3)
                {
                    _4189 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4189 = _3698;
                }
            }
        }
        vec4 _4206;
        if (S2_ALPHA_OP == 2)
        {
            _4206 = _4172;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4206 = _4189;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4206 = _4172 * _4189;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4206 = (_4172 * _4189) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4206 = _4172 + _4189;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4206 = mix(_4189, _4172, vec4(_3593.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4206 = mix(_4189, _4172, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4206 = mix(_4189, _4172, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _4206 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3698 = vec4(_4123.xyz, _4206.w);
    }
    if (STAGES > 3)
    {
        int _4269 = S3_COLOR_ARG1 & 15;
        vec4 _4266;
        if (_4269 == 0)
        {
            _4266 = _2958;
        }
        else
        {
            if (_4269 == 2)
            {
                _4266 = _3671;
            }
            else
            {
                if (_4269 == 3)
                {
                    _4266 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4266 = _3698;
                }
            }
        }
        int _4286 = S3_COLOR_ARG2 & 15;
        vec4 _4283;
        if (_4286 == 0)
        {
            _4283 = _2958;
        }
        else
        {
            if (_4286 == 2)
            {
                _4283 = _3671;
            }
            else
            {
                if (_4286 == 3)
                {
                    _4283 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4283 = _3698;
                }
            }
        }
        vec4 _4300;
        if (S3_COLOR_OP == 2)
        {
            _4300 = _4266;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4300 = _4283;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4300 = _4266 * _4283;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4300 = (_4266 * _4283) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4300 = _4266 + _4283;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4300 = mix(_4283, _4266, vec4(_3671.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4300 = mix(_4283, _4266, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4300 = mix(_4283, _4266, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _4300 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4352 = S3_ALPHA_ARG1 & 15;
        vec4 _4349;
        if (_4352 == 0)
        {
            _4349 = _2958;
        }
        else
        {
            if (_4352 == 2)
            {
                _4349 = _3671;
            }
            else
            {
                if (_4352 == 3)
                {
                    _4349 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4349 = _3698;
                }
            }
        }
        int _4369 = S3_ALPHA_ARG2 & 15;
        vec4 _4366;
        if (_4369 == 0)
        {
            _4366 = _2958;
        }
        else
        {
            if (_4369 == 2)
            {
                _4366 = _3671;
            }
            else
            {
                if (_4369 == 3)
                {
                    _4366 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4366 = _3698;
                }
            }
        }
        vec4 _4383;
        if (S3_ALPHA_OP == 2)
        {
            _4383 = _4349;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4383 = _4366;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4383 = _4349 * _4366;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4383 = (_4349 * _4366) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4383 = _4349 + _4366;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4383 = mix(_4366, _4349, vec4(_3671.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4383 = mix(_4366, _4349, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4383 = mix(_4366, _4349, vec4(_3698.w));
                                    }
                                    else
                                    {
                                        _4383 = _3698;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3698 = vec4(_4300.xyz, _4383.w);
    }
    vec4 _8466 = _3698;
    vec4 _8467 = _3698;
    vec4 _8468 = _3698;
    if (lit)
    {
        vec4 _3138 = vec4(0.0, 0.0, 0.0, _2910);
        vec4 _4432;
        if (STAGES > 0)
        {
            int _4472 = S0_COLOR_ARG1 & 15;
            vec4 _4469;
            if (_4472 == 0)
            {
                _4469 = _3138;
            }
            else
            {
                if (_4472 == 2)
                {
                    _4469 = _3437;
                }
                else
                {
                    if (_4472 == 3)
                    {
                        _4469 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4469 = _3138;
                    }
                }
            }
            int _4489 = S0_COLOR_ARG2 & 15;
            vec4 _4486;
            if (_4489 == 0)
            {
                _4486 = _3138;
            }
            else
            {
                if (_4489 == 2)
                {
                    _4486 = _3437;
                }
                else
                {
                    if (_4489 == 3)
                    {
                        _4486 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4486 = _3138;
                    }
                }
            }
            vec4 _4503;
            if (S0_COLOR_OP == 2)
            {
                _4503 = _4469;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4503 = _4486;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4503 = _4469 * _4486;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4503 = (_4469 * _4486) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4503 = _4469 + _4486;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4503 = mix(_4486, _4469, vec4(_3437.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4503 = mix(_4486, _4469, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4503 = mix(_4486, _4469, vec4(_2910));
                                        }
                                        else
                                        {
                                            _4503 = _3138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4555 = S0_ALPHA_ARG1 & 15;
            vec4 _4552;
            if (_4555 == 0)
            {
                _4552 = _3138;
            }
            else
            {
                if (_4555 == 2)
                {
                    _4552 = _3437;
                }
                else
                {
                    if (_4555 == 3)
                    {
                        _4552 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4552 = _3138;
                    }
                }
            }
            int _4572 = S0_ALPHA_ARG2 & 15;
            vec4 _4569;
            if (_4572 == 0)
            {
                _4569 = _3138;
            }
            else
            {
                if (_4572 == 2)
                {
                    _4569 = _3437;
                }
                else
                {
                    if (_4572 == 3)
                    {
                        _4569 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4569 = _3138;
                    }
                }
            }
            vec4 _4586;
            if (S0_ALPHA_OP == 2)
            {
                _4586 = _4552;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4586 = _4569;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4586 = _4552 * _4569;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4586 = (_4552 * _4569) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4586 = _4552 + _4569;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4586 = mix(_4569, _4552, vec4(_3437.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4586 = mix(_4569, _4552, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4586 = mix(_4569, _4552, vec4(_2910));
                                        }
                                        else
                                        {
                                            _4586 = _3138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4432 = vec4(_4503.xyz, _4586.w);
        }
        else
        {
            _4432 = _3138;
        }
        if (STAGES > 1)
        {
            int _4649 = S1_COLOR_ARG1 & 15;
            vec4 _4646;
            if (_4649 == 0)
            {
                _4646 = _3138;
            }
            else
            {
                if (_4649 == 2)
                {
                    _4646 = _3515;
                }
                else
                {
                    if (_4649 == 3)
                    {
                        _4646 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4646 = _4432;
                    }
                }
            }
            int _4666 = S1_COLOR_ARG2 & 15;
            vec4 _4663;
            if (_4666 == 0)
            {
                _4663 = _3138;
            }
            else
            {
                if (_4666 == 2)
                {
                    _4663 = _3515;
                }
                else
                {
                    if (_4666 == 3)
                    {
                        _4663 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4663 = _4432;
                    }
                }
            }
            vec4 _4680;
            if (S1_COLOR_OP == 2)
            {
                _4680 = _4646;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4680 = _4663;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4680 = _4646 * _4663;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4680 = (_4646 * _4663) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4680 = _4646 + _4663;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4680 = mix(_4663, _4646, vec4(_3515.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4680 = mix(_4663, _4646, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4680 = mix(_4663, _4646, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _4680 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4732 = S1_ALPHA_ARG1 & 15;
            vec4 _4729;
            if (_4732 == 0)
            {
                _4729 = _3138;
            }
            else
            {
                if (_4732 == 2)
                {
                    _4729 = _3515;
                }
                else
                {
                    if (_4732 == 3)
                    {
                        _4729 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4729 = _4432;
                    }
                }
            }
            int _4749 = S1_ALPHA_ARG2 & 15;
            vec4 _4746;
            if (_4749 == 0)
            {
                _4746 = _3138;
            }
            else
            {
                if (_4749 == 2)
                {
                    _4746 = _3515;
                }
                else
                {
                    if (_4749 == 3)
                    {
                        _4746 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4746 = _4432;
                    }
                }
            }
            vec4 _4763;
            if (S1_ALPHA_OP == 2)
            {
                _4763 = _4729;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4763 = _4746;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4763 = _4729 * _4746;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4763 = (_4729 * _4746) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4763 = _4729 + _4746;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4763 = mix(_4746, _4729, vec4(_3515.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4763 = mix(_4746, _4729, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4763 = mix(_4746, _4729, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _4763 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4432 = vec4(_4680.xyz, _4763.w);
        }
        if (STAGES > 2)
        {
            int _4826 = S2_COLOR_ARG1 & 15;
            vec4 _4823;
            if (_4826 == 0)
            {
                _4823 = _3138;
            }
            else
            {
                if (_4826 == 2)
                {
                    _4823 = _3593;
                }
                else
                {
                    if (_4826 == 3)
                    {
                        _4823 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4823 = _4432;
                    }
                }
            }
            int _4843 = S2_COLOR_ARG2 & 15;
            vec4 _4840;
            if (_4843 == 0)
            {
                _4840 = _3138;
            }
            else
            {
                if (_4843 == 2)
                {
                    _4840 = _3593;
                }
                else
                {
                    if (_4843 == 3)
                    {
                        _4840 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4840 = _4432;
                    }
                }
            }
            vec4 _4857;
            if (S2_COLOR_OP == 2)
            {
                _4857 = _4823;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4857 = _4840;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4857 = _4823 * _4840;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4857 = (_4823 * _4840) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4857 = _4823 + _4840;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4857 = mix(_4840, _4823, vec4(_3593.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4857 = mix(_4840, _4823, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4857 = mix(_4840, _4823, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _4857 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4909 = S2_ALPHA_ARG1 & 15;
            vec4 _4906;
            if (_4909 == 0)
            {
                _4906 = _3138;
            }
            else
            {
                if (_4909 == 2)
                {
                    _4906 = _3593;
                }
                else
                {
                    if (_4909 == 3)
                    {
                        _4906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4906 = _4432;
                    }
                }
            }
            int _4926 = S2_ALPHA_ARG2 & 15;
            vec4 _4923;
            if (_4926 == 0)
            {
                _4923 = _3138;
            }
            else
            {
                if (_4926 == 2)
                {
                    _4923 = _3593;
                }
                else
                {
                    if (_4926 == 3)
                    {
                        _4923 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4923 = _4432;
                    }
                }
            }
            vec4 _4940;
            if (S2_ALPHA_OP == 2)
            {
                _4940 = _4906;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4940 = _4923;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4940 = _4906 * _4923;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4940 = (_4906 * _4923) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4940 = _4906 + _4923;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4940 = mix(_4923, _4906, vec4(_3593.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4940 = mix(_4923, _4906, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4940 = mix(_4923, _4906, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _4940 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4432 = vec4(_4857.xyz, _4940.w);
        }
        if (STAGES > 3)
        {
            int _5003 = S3_COLOR_ARG1 & 15;
            vec4 _5000;
            if (_5003 == 0)
            {
                _5000 = _3138;
            }
            else
            {
                if (_5003 == 2)
                {
                    _5000 = _3671;
                }
                else
                {
                    if (_5003 == 3)
                    {
                        _5000 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5000 = _4432;
                    }
                }
            }
            int _5020 = S3_COLOR_ARG2 & 15;
            vec4 _5017;
            if (_5020 == 0)
            {
                _5017 = _3138;
            }
            else
            {
                if (_5020 == 2)
                {
                    _5017 = _3671;
                }
                else
                {
                    if (_5020 == 3)
                    {
                        _5017 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5017 = _4432;
                    }
                }
            }
            vec4 _5034;
            if (S3_COLOR_OP == 2)
            {
                _5034 = _5000;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5034 = _5017;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5034 = _5000 * _5017;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5034 = (_5000 * _5017) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5034 = _5000 + _5017;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5034 = mix(_5017, _5000, vec4(_3671.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5034 = mix(_5017, _5000, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5034 = mix(_5017, _5000, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _5034 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5086 = S3_ALPHA_ARG1 & 15;
            vec4 _5083;
            if (_5086 == 0)
            {
                _5083 = _3138;
            }
            else
            {
                if (_5086 == 2)
                {
                    _5083 = _3671;
                }
                else
                {
                    if (_5086 == 3)
                    {
                        _5083 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5083 = _4432;
                    }
                }
            }
            int _5103 = S3_ALPHA_ARG2 & 15;
            vec4 _5100;
            if (_5103 == 0)
            {
                _5100 = _3138;
            }
            else
            {
                if (_5103 == 2)
                {
                    _5100 = _3671;
                }
                else
                {
                    if (_5103 == 3)
                    {
                        _5100 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5100 = _4432;
                    }
                }
            }
            vec4 _5117;
            if (S3_ALPHA_OP == 2)
            {
                _5117 = _5083;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5117 = _5100;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5117 = _5083 * _5100;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5117 = (_5083 * _5100) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5117 = _5083 + _5100;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5117 = mix(_5100, _5083, vec4(_3671.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5117 = mix(_5100, _5083, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5117 = mix(_5100, _5083, vec4(_4432.w));
                                        }
                                        else
                                        {
                                            _5117 = _4432;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4432 = vec4(_5034.xyz, _5117.w);
        }
        _8467 = _4432;
        vec4 _5167;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5167 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2910);
                break;
            }
            _5167 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2910);
            break;
        } while(false);
        vec4 _5211;
        if (STAGES > 0)
        {
            int _5251 = S0_COLOR_ARG1 & 15;
            vec4 _5248;
            if (_5251 == 0)
            {
                _5248 = _5167;
            }
            else
            {
                if (_5251 == 2)
                {
                    _5248 = _3437;
                }
                else
                {
                    if (_5251 == 3)
                    {
                        _5248 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5248 = _5167;
                    }
                }
            }
            int _5268 = S0_COLOR_ARG2 & 15;
            vec4 _5265;
            if (_5268 == 0)
            {
                _5265 = _5167;
            }
            else
            {
                if (_5268 == 2)
                {
                    _5265 = _3437;
                }
                else
                {
                    if (_5268 == 3)
                    {
                        _5265 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5265 = _5167;
                    }
                }
            }
            vec4 _5282;
            if (S0_COLOR_OP == 2)
            {
                _5282 = _5248;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5282 = _5265;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5282 = _5248 * _5265;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5282 = (_5248 * _5265) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5282 = _5248 + _5265;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5282 = mix(_5265, _5248, vec4(_3437.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5282 = mix(_5265, _5248, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5282 = mix(_5265, _5248, vec4(_5167.w));
                                        }
                                        else
                                        {
                                            _5282 = _5167;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5334 = S0_ALPHA_ARG1 & 15;
            vec4 _5331;
            if (_5334 == 0)
            {
                _5331 = _5167;
            }
            else
            {
                if (_5334 == 2)
                {
                    _5331 = _3437;
                }
                else
                {
                    if (_5334 == 3)
                    {
                        _5331 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5331 = _5167;
                    }
                }
            }
            int _5351 = S0_ALPHA_ARG2 & 15;
            vec4 _5348;
            if (_5351 == 0)
            {
                _5348 = _5167;
            }
            else
            {
                if (_5351 == 2)
                {
                    _5348 = _3437;
                }
                else
                {
                    if (_5351 == 3)
                    {
                        _5348 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5348 = _5167;
                    }
                }
            }
            vec4 _5365;
            if (S0_ALPHA_OP == 2)
            {
                _5365 = _5331;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5365 = _5348;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5365 = _5331 * _5348;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5365 = (_5331 * _5348) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5365 = _5331 + _5348;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5365 = mix(_5348, _5331, vec4(_3437.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5365 = mix(_5348, _5331, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5365 = mix(_5348, _5331, vec4(_5167.w));
                                        }
                                        else
                                        {
                                            _5365 = _5167;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5211 = vec4(_5282.xyz, _5365.w);
        }
        else
        {
            _5211 = _5167;
        }
        if (STAGES > 1)
        {
            int _5428 = S1_COLOR_ARG1 & 15;
            vec4 _5425;
            if (_5428 == 0)
            {
                _5425 = _5167;
            }
            else
            {
                if (_5428 == 2)
                {
                    _5425 = _3515;
                }
                else
                {
                    if (_5428 == 3)
                    {
                        _5425 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5425 = _5211;
                    }
                }
            }
            int _5445 = S1_COLOR_ARG2 & 15;
            vec4 _5442;
            if (_5445 == 0)
            {
                _5442 = _5167;
            }
            else
            {
                if (_5445 == 2)
                {
                    _5442 = _3515;
                }
                else
                {
                    if (_5445 == 3)
                    {
                        _5442 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5442 = _5211;
                    }
                }
            }
            vec4 _5459;
            if (S1_COLOR_OP == 2)
            {
                _5459 = _5425;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5459 = _5442;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5459 = _5425 * _5442;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5459 = (_5425 * _5442) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5459 = _5425 + _5442;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5459 = mix(_5442, _5425, vec4(_3515.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5459 = mix(_5442, _5425, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5459 = mix(_5442, _5425, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5459 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5511 = S1_ALPHA_ARG1 & 15;
            vec4 _5508;
            if (_5511 == 0)
            {
                _5508 = _5167;
            }
            else
            {
                if (_5511 == 2)
                {
                    _5508 = _3515;
                }
                else
                {
                    if (_5511 == 3)
                    {
                        _5508 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5508 = _5211;
                    }
                }
            }
            int _5528 = S1_ALPHA_ARG2 & 15;
            vec4 _5525;
            if (_5528 == 0)
            {
                _5525 = _5167;
            }
            else
            {
                if (_5528 == 2)
                {
                    _5525 = _3515;
                }
                else
                {
                    if (_5528 == 3)
                    {
                        _5525 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5525 = _5211;
                    }
                }
            }
            vec4 _5542;
            if (S1_ALPHA_OP == 2)
            {
                _5542 = _5508;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5542 = _5525;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5542 = _5508 * _5525;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5542 = (_5508 * _5525) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5542 = _5508 + _5525;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5542 = mix(_5525, _5508, vec4(_3515.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5542 = mix(_5525, _5508, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5542 = mix(_5525, _5508, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5542 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5211 = vec4(_5459.xyz, _5542.w);
        }
        if (STAGES > 2)
        {
            int _5605 = S2_COLOR_ARG1 & 15;
            vec4 _5602;
            if (_5605 == 0)
            {
                _5602 = _5167;
            }
            else
            {
                if (_5605 == 2)
                {
                    _5602 = _3593;
                }
                else
                {
                    if (_5605 == 3)
                    {
                        _5602 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5602 = _5211;
                    }
                }
            }
            int _5622 = S2_COLOR_ARG2 & 15;
            vec4 _5619;
            if (_5622 == 0)
            {
                _5619 = _5167;
            }
            else
            {
                if (_5622 == 2)
                {
                    _5619 = _3593;
                }
                else
                {
                    if (_5622 == 3)
                    {
                        _5619 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5619 = _5211;
                    }
                }
            }
            vec4 _5636;
            if (S2_COLOR_OP == 2)
            {
                _5636 = _5602;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5636 = _5619;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5636 = _5602 * _5619;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5636 = (_5602 * _5619) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5636 = _5602 + _5619;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5636 = mix(_5619, _5602, vec4(_3593.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5636 = mix(_5619, _5602, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5636 = mix(_5619, _5602, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5636 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5688 = S2_ALPHA_ARG1 & 15;
            vec4 _5685;
            if (_5688 == 0)
            {
                _5685 = _5167;
            }
            else
            {
                if (_5688 == 2)
                {
                    _5685 = _3593;
                }
                else
                {
                    if (_5688 == 3)
                    {
                        _5685 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5685 = _5211;
                    }
                }
            }
            int _5705 = S2_ALPHA_ARG2 & 15;
            vec4 _5702;
            if (_5705 == 0)
            {
                _5702 = _5167;
            }
            else
            {
                if (_5705 == 2)
                {
                    _5702 = _3593;
                }
                else
                {
                    if (_5705 == 3)
                    {
                        _5702 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5702 = _5211;
                    }
                }
            }
            vec4 _5719;
            if (S2_ALPHA_OP == 2)
            {
                _5719 = _5685;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5719 = _5702;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5719 = _5685 * _5702;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5719 = (_5685 * _5702) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5719 = _5685 + _5702;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5719 = mix(_5702, _5685, vec4(_3593.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5719 = mix(_5702, _5685, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5719 = mix(_5702, _5685, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5719 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5211 = vec4(_5636.xyz, _5719.w);
        }
        if (STAGES > 3)
        {
            int _5782 = S3_COLOR_ARG1 & 15;
            vec4 _5779;
            if (_5782 == 0)
            {
                _5779 = _5167;
            }
            else
            {
                if (_5782 == 2)
                {
                    _5779 = _3671;
                }
                else
                {
                    if (_5782 == 3)
                    {
                        _5779 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5779 = _5211;
                    }
                }
            }
            int _5799 = S3_COLOR_ARG2 & 15;
            vec4 _5796;
            if (_5799 == 0)
            {
                _5796 = _5167;
            }
            else
            {
                if (_5799 == 2)
                {
                    _5796 = _3671;
                }
                else
                {
                    if (_5799 == 3)
                    {
                        _5796 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5796 = _5211;
                    }
                }
            }
            vec4 _5813;
            if (S3_COLOR_OP == 2)
            {
                _5813 = _5779;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5813 = _5796;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5813 = _5779 * _5796;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5813 = (_5779 * _5796) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5813 = _5779 + _5796;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5813 = mix(_5796, _5779, vec4(_3671.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5813 = mix(_5796, _5779, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5813 = mix(_5796, _5779, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5813 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5865 = S3_ALPHA_ARG1 & 15;
            vec4 _5862;
            if (_5865 == 0)
            {
                _5862 = _5167;
            }
            else
            {
                if (_5865 == 2)
                {
                    _5862 = _3671;
                }
                else
                {
                    if (_5865 == 3)
                    {
                        _5862 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5862 = _5211;
                    }
                }
            }
            int _5882 = S3_ALPHA_ARG2 & 15;
            vec4 _5879;
            if (_5882 == 0)
            {
                _5879 = _5167;
            }
            else
            {
                if (_5882 == 2)
                {
                    _5879 = _3671;
                }
                else
                {
                    if (_5882 == 3)
                    {
                        _5879 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5879 = _5211;
                    }
                }
            }
            vec4 _5896;
            if (S3_ALPHA_OP == 2)
            {
                _5896 = _5862;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5896 = _5879;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5896 = _5862 * _5879;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5896 = (_5862 * _5879) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5896 = _5862 + _5879;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5896 = mix(_5879, _5862, vec4(_3671.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5896 = mix(_5879, _5862, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5896 = mix(_5879, _5862, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5896 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5211 = vec4(_5813.xyz, _5896.w);
        }
        _8468 = _5211;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8466.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8473 = _8466;
    vec4 _8474 = _8467;
    vec4 _8475 = _8468;
    vec4 _5946;
    do
    {
        float _6095;
        if (vView.w != 0.0)
        {
            _6095 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6095 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6120 = clamp(_8473.xyz, vec3(0.0), vec3(1.0));
            vec3 _5968 = _6120 * clamp(_8473.w, 0.0, 1.0);
            vec3 _6126 = abs(_5968);
            vec3 _6128 = _6126 * vec3(0.077399380505084991455078125);
            vec3 _6133 = pow((_6126 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6121;
            if (_6126.x <= 0.040449999272823333740234375)
            {
                _6121 = _6128.x;
            }
            else
            {
                _6121 = _6133.x;
            }
            float _6122;
            if (_6126.y <= 0.040449999272823333740234375)
            {
                _6122 = _6128.y;
            }
            else
            {
                _6122 = _6133.y;
            }
            float _6123;
            if (_6126.z <= 0.040449999272823333740234375)
            {
                _6123 = _6128.z;
            }
            else
            {
                _6123 = _6133.z;
            }
            vec3 _6168 = abs(_6120);
            vec3 _6170 = _6168 * vec3(0.077399380505084991455078125);
            vec3 _6175 = pow((_6168 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6163;
            if (_6168.x <= 0.040449999272823333740234375)
            {
                _6163 = _6170.x;
            }
            else
            {
                _6163 = _6175.x;
            }
            float _6164;
            if (_6168.y <= 0.040449999272823333740234375)
            {
                _6164 = _6170.y;
            }
            else
            {
                _6164 = _6175.y;
            }
            float _6165;
            if (_6168.z <= 0.040449999272823333740234375)
            {
                _6165 = _6170.z;
            }
            else
            {
                _6165 = _6175.z;
            }
            _5946 = vec4(min((vec3(ivec3(sign(_5968))) * vec3(_6121, _6122, _6123)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6120))) * vec3(_6163, _6164, _6165)) * _6095, 1.0);
            break;
        }
        vec3 _6207 = clamp(_8473.xyz, vec3(0.0), vec3(1.0));
        vec3 _6213 = abs(_6207);
        vec3 _6215 = _6213 * vec3(0.077399380505084991455078125);
        vec3 _6220 = pow((_6213 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6208;
        if (_6213.x <= 0.040449999272823333740234375)
        {
            _6208 = _6215.x;
        }
        else
        {
            _6208 = _6220.x;
        }
        float _6209;
        if (_6213.y <= 0.040449999272823333740234375)
        {
            _6209 = _6215.y;
        }
        else
        {
            _6209 = _6220.y;
        }
        float _6210;
        if (_6213.z <= 0.040449999272823333740234375)
        {
            _6210 = _6215.z;
        }
        else
        {
            _6210 = _6220.z;
        }
        vec3 _6249 = vec3(ivec3(sign(_6207))) * vec3(_6208, _6209, _6210);
        vec3 _5947;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6252 = clamp(_8474.xyz, vec3(0.0), vec3(1.0));
            vec3 _6258 = abs(_6252);
            vec3 _6260 = _6258 * vec3(0.077399380505084991455078125);
            vec3 _6265 = pow((_6258 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6253;
            if (_6258.x <= 0.040449999272823333740234375)
            {
                _6253 = _6260.x;
            }
            else
            {
                _6253 = _6265.x;
            }
            float _6254;
            if (_6258.y <= 0.040449999272823333740234375)
            {
                _6254 = _6260.y;
            }
            else
            {
                _6254 = _6265.y;
            }
            float _6255;
            if (_6258.z <= 0.040449999272823333740234375)
            {
                _6255 = _6260.z;
            }
            else
            {
                _6255 = _6265.z;
            }
            vec3 _6294 = vec3(ivec3(sign(_6252))) * vec3(_6253, _6254, _6255);
            vec3 _5996 = normalize(-vView.xyz);
            float _6000 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5948 = vec3(0.0);
            vec3 _5949 = vec3(0.0);
            float _5950 = 1.0;
            int _5951 = 0;
            vec3 _6297 = clamp(_8475.xyz, vec3(0.0), vec3(1.0));
            vec3 _6303 = abs(_6297);
            vec3 _6305 = _6303 * vec3(0.077399380505084991455078125);
            vec3 _6310 = pow((_6303 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6298;
            if (_6303.x <= 0.040449999272823333740234375)
            {
                _6298 = _6305.x;
            }
            else
            {
                _6298 = _6310.x;
            }
            float _6299;
            if (_6303.y <= 0.040449999272823333740234375)
            {
                _6299 = _6305.y;
            }
            else
            {
                _6299 = _6310.y;
            }
            float _6300;
            if (_6303.z <= 0.040449999272823333740234375)
            {
                _6300 = _6305.z;
            }
            else
            {
                _6300 = _6310.z;
            }
            vec3 _6339 = vec3(ivec3(sign(_6297))) * vec3(_6298, _6299, _6300);
            float _5952;
            float _6354;
            bool _6358;
            float _6359;
            float _6509;
            bool _6510;
            float _6539;
            bool _6552;
            bool _6554;
            float _6555;
            float _6647;
            bool _6666;
            int _6667;
            float _6668;
            float _6753;
            bool _6754;
            float _6798;
            bool _6799;
            float _6828;
            bool _6869;
            int _6870;
            float _6871;
            float _6956;
            bool _6957;
            float _7001;
            bool _7002;
            float _7031;
            float _7073;
            float _7090;
            bool _7091;
            float _7191;
            float _7213;
            float _7235;
            float _7257;
            float _7279;
            vec4 _7300;
            vec4 _7301;
            vec4 _7302;
            vec4 _7303;
            float _7502;
            float _7576;
            float _7598;
            float _7620;
            float _7637;
            bool _7638;
            float _7738;
            float _7760;
            float _7782;
            float _7804;
            float _7826;
            vec4 _7847;
            vec4 _7848;
            vec4 _7849;
            vec4 _7850;
            float _8049;
            float _8123;
            float _8145;
            float _8167;
            float _8168;
            vec3 _8169;
            vec2 _8387;
            float _8388;
            int _8389;
            float _8390;
            float _8391;
            vec2 _8414;
            float _8415;
            int _8416;
            float _8417;
            float _8418;
            vec4 _8483;
            float _8484;
            float _8485;
            vec4 _8504;
            float _8505;
            float _8506;
            for (;;)
            {
                if (!(_5951 < 10))
                {
                    break;
                }
                if (_5951 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5951].shadow.x > 0.5)
                {
                    do
                    {
                        int _6367 = int(SceneLights_1.gObjectLights.data[_5951].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5951].shadow.y <= 0.0)
                        {
                            _6354 = 1.0;
                            break;
                        }
                        float _6357 = 0.0;
                        if (_6367 == 16)
                        {
                            _6551 = false;
                            do
                            {
                                int _6563 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6357 = 0.0;
                                int _6553 = 0;
                                for (;;)
                                {
                                    bool _6571_ladder_break = false;
                                    do
                                    {
                                        if (!(_6553 < 4))
                                        {
                                            _6571_ladder_break = true;
                                            break;
                                        }
                                        if (_6553 >= _6563)
                                        {
                                            _6571_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6647 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6553].xyz);
                                        }
                                        else
                                        {
                                            _6647 = vView.z;
                                        }
                                        if (_6647 > DeferredShadows_1.gCascadeSplit[_6553])
                                        {
                                            _6554 = true;
                                        }
                                        else
                                        {
                                            int _6675 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6754 = true;
                                                }
                                                else
                                                {
                                                    _6754 = DeferredShadows_1.gCascadeTexel[_6553] <= 0.0;
                                                }
                                                if (_6754)
                                                {
                                                    _6753 = 1.0;
                                                    break;
                                                }
                                                _6753 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6553]);
                                                break;
                                            } while(false);
                                            if (_6675 >= 3)
                                            {
                                                _6666 = _6675 <= 5;
                                            }
                                            else
                                            {
                                                _6666 = false;
                                            }
                                            if (_6666)
                                            {
                                                _6667 = clamp(int(floor((((float(3 + (2 * (_6675 - 3))) * _6753) - 1.0) * 0.5) + 0.5)), 1, _6675 + (-2)) + 2;
                                                _6668 = 1.0;
                                            }
                                            else
                                            {
                                                _6667 = _6675;
                                                _6668 = _6753;
                                            }
                                            do
                                            {
                                                if (_6667 == 1)
                                                {
                                                    _6798 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6667 == 2)
                                                {
                                                    _6799 = true;
                                                }
                                                else
                                                {
                                                    _6799 = _6667 == 6;
                                                }
                                                if (_6799)
                                                {
                                                    _6798 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6667 >= 3)
                                                {
                                                    _6799 = _6667 <= 5;
                                                }
                                                else
                                                {
                                                    _6799 = false;
                                                }
                                                if (_6799)
                                                {
                                                    _6798 = float(_6667 - 3) + 1.5;
                                                    break;
                                                }
                                                _6798 = 0.0;
                                                break;
                                            } while(false);
                                            float _6691 = _6668;
                                            float _6692 = _6798 * _6691;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6828 = max(1.0, _6692);
                                            }
                                            else
                                            {
                                                _6828 = 1.0;
                                            }
                                            vec3 _6700 = vView.xyz + (_2874 * ((SceneLights_1.gObjectLights.data[_5951].shadow.z * _6828) * DeferredShadows_1.gCascadeTexel[_6553]));
                                            int _6842 = _6553 * 4;
                                            vec3 _6868 = (((DeferredShadows_1.gCascadeMatrix.data[_6842].xyz * _6700.x) + (DeferredShadows_1.gCascadeMatrix.data[_6842 + 1].xyz * _6700.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6842 + 2].xyz * _6700.z)) + DeferredShadows_1.gCascadeMatrix.data[_6842 + 3].xyz;
                                            float _6706 = (_6692 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6707 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6709 = 1.0 - _6707;
                                            float _6712 = _6868.z;
                                            _8483 = vec4(_6707, _6707, _6709, _6709);
                                            _8484 = float(_6553);
                                            _8485 = _6712;
                                            _8387 = _6868.xy;
                                            _8388 = DeferredShadows_1.gCascadeParams.z * _6668;
                                            _8389 = _6667;
                                            _8390 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6712 >= 1.0)
                                            {
                                                _6668 = 1.0;
                                            }
                                            else
                                            {
                                                _6668 = -1.0;
                                            }
                                            _8391 = _6668;
                                            float _6730 = _6868.x;
                                            if (_6730 < _6706)
                                            {
                                                _6666 = true;
                                            }
                                            else
                                            {
                                                _6666 = _6868.y < _6706;
                                            }
                                            if (_6666)
                                            {
                                                _6666 = true;
                                            }
                                            else
                                            {
                                                _6666 = _6730 > (1.0 - _6706);
                                            }
                                            if (_6666)
                                            {
                                                _6666 = true;
                                            }
                                            else
                                            {
                                                _6666 = _6868.y > (1.0 - _6706);
                                            }
                                            _6554 = !(!_6666);
                                        }
                                        if (_6554)
                                        {
                                            break;
                                        }
                                        _8504 = _8483;
                                        _8505 = _8484;
                                        _8506 = _8485;
                                        _8414 = _8387;
                                        _8415 = _8388;
                                        _8416 = _8389;
                                        _8417 = _8390;
                                        _8418 = _8391;
                                        if (_6553 > 0)
                                        {
                                            _6555 = DeferredShadows_1.gCascadeSplit[_6553 - 1];
                                        }
                                        else
                                        {
                                            _6555 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6612 = (DeferredShadows_1.gCascadeSplit[_6553] - _6555) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6612 > 0.0)
                                        {
                                            _6555 = clamp((_6647 - (DeferredShadows_1.gCascadeSplit[_6553] - _6612)) / _6612, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6555 = 0.0;
                                        }
                                        _6357 = _6555;
                                        if (_6555 > 0.0)
                                        {
                                            if ((_6553 + 1) >= _6563)
                                            {
                                                _8418 = 1.0;
                                            }
                                            else
                                            {
                                                int _6629 = _6553 + 1;
                                                int _6878 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6957 = true;
                                                    }
                                                    else
                                                    {
                                                        _6957 = DeferredShadows_1.gCascadeTexel[_6629] <= 0.0;
                                                    }
                                                    if (_6957)
                                                    {
                                                        _6956 = 1.0;
                                                        break;
                                                    }
                                                    _6956 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6629]);
                                                    break;
                                                } while(false);
                                                if (_6878 >= 3)
                                                {
                                                    _6869 = _6878 <= 5;
                                                }
                                                else
                                                {
                                                    _6869 = false;
                                                }
                                                if (_6869)
                                                {
                                                    _6870 = clamp(int(floor((((float(3 + (2 * (_6878 - 3))) * _6956) - 1.0) * 0.5) + 0.5)), 1, _6878 + (-2)) + 2;
                                                    _6871 = 1.0;
                                                }
                                                else
                                                {
                                                    _6870 = _6878;
                                                    _6871 = _6956;
                                                }
                                                do
                                                {
                                                    if (_6870 == 1)
                                                    {
                                                        _7001 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6870 == 2)
                                                    {
                                                        _7002 = true;
                                                    }
                                                    else
                                                    {
                                                        _7002 = _6870 == 6;
                                                    }
                                                    if (_7002)
                                                    {
                                                        _7001 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6870 >= 3)
                                                    {
                                                        _7002 = _6870 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7002 = false;
                                                    }
                                                    if (_7002)
                                                    {
                                                        _7001 = float(_6870 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7001 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6894 = _6871;
                                                float _6895 = _7001 * _6894;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7031 = max(1.0, _6895);
                                                }
                                                else
                                                {
                                                    _7031 = 1.0;
                                                }
                                                vec3 _6903 = vView.xyz + (_2874 * ((SceneLights_1.gObjectLights.data[_5951].shadow.z * _7031) * DeferredShadows_1.gCascadeTexel[_6629]));
                                                int _7045 = _6629 * 4;
                                                vec3 _7071 = (((DeferredShadows_1.gCascadeMatrix.data[_7045].xyz * _6903.x) + (DeferredShadows_1.gCascadeMatrix.data[_7045 + 1].xyz * _6903.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7045 + 2].xyz * _6903.z)) + DeferredShadows_1.gCascadeMatrix.data[_7045 + 3].xyz;
                                                float _6909 = (_6895 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6910 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6912 = 1.0 - _6910;
                                                float _6915 = _7071.z;
                                                _8504 = vec4(_6910, _6910, _6912, _6912);
                                                _8505 = float(_6629);
                                                _8506 = _6915;
                                                _8414 = _7071.xy;
                                                _8415 = DeferredShadows_1.gCascadeParams.z * _6871;
                                                _8416 = _6870;
                                                _8417 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6915 >= 1.0)
                                                {
                                                    _6871 = 1.0;
                                                }
                                                else
                                                {
                                                    _6871 = -1.0;
                                                }
                                                _8418 = _6871;
                                                float _6933 = _7071.x;
                                                if (_6933 < _6909)
                                                {
                                                    _6869 = true;
                                                }
                                                else
                                                {
                                                    _6869 = _7071.y < _6909;
                                                }
                                                if (_6869)
                                                {
                                                    _6869 = true;
                                                }
                                                else
                                                {
                                                    _6869 = _6933 > (1.0 - _6909);
                                                }
                                                if (_6869)
                                                {
                                                    _6869 = true;
                                                }
                                                else
                                                {
                                                    _6869 = _7071.y > (1.0 - _6909);
                                                }
                                                if (!(!_6869))
                                                {
                                                    _6357 = 0.0;
                                                }
                                            }
                                        }
                                        _6551 = true;
                                        _6552 = true;
                                        _6571_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6571_ladder_break)
                                    {
                                        break;
                                    }
                                    _6553++;
                                    continue;
                                }
                                if (_6551)
                                {
                                    break;
                                }
                                _6551 = true;
                                _6552 = false;
                                break;
                            } while(false);
                            if (!_6552)
                            {
                                _6354 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6367 < 0)
                            {
                                _6358 = true;
                            }
                            else
                            {
                                _6358 = _6367 >= 16;
                            }
                            if (_6358)
                            {
                                _6354 = 1.0;
                                break;
                            }
                            int _6386 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6386 == 1)
                                {
                                    _6509 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6386 == 2)
                                {
                                    _6510 = true;
                                }
                                else
                                {
                                    _6510 = _6386 == 6;
                                }
                                if (_6510)
                                {
                                    _6509 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6386 >= 3)
                                {
                                    _6510 = _6386 <= 5;
                                }
                                else
                                {
                                    _6510 = false;
                                }
                                if (_6510)
                                {
                                    _6509 = float(_6386 - 3) + 1.5;
                                    break;
                                }
                                _6509 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6539 = max(1.0, _6509);
                            }
                            else
                            {
                                _6539 = 1.0;
                            }
                            vec3 _6399 = vView.xyz + (_2874 * ((SceneLights_1.gObjectLights.data[_5951].shadow.z * _6539) * length(SceneLights_1.gObjectLights.data[_5951].position.xyz - vView.xyz)));
                            int _6400 = _6367 * 4;
                            vec4 _6422 = (((DeferredShadows_1.gShadowMatrix.data[_6400] * _6399.x) + (DeferredShadows_1.gShadowMatrix.data[_6400 + 1] * _6399.y)) + (DeferredShadows_1.gShadowMatrix.data[_6400 + 2] * _6399.z)) + DeferredShadows_1.gShadowMatrix.data[_6400 + 3];
                            float _6423 = _6422.w;
                            if (_6423 <= 0.0)
                            {
                                _6354 = 1.0;
                                break;
                            }
                            vec3 _6429 = _6422.xyz / vec3(_6423);
                            float _6434 = _6429.z;
                            if (_6434 >= 1.0)
                            {
                                _6358 = true;
                            }
                            else
                            {
                                _6358 = _6429.x < DeferredShadows_1.gShadowRect.data[_6367].x;
                            }
                            if (_6358)
                            {
                                _6358 = true;
                            }
                            else
                            {
                                _6358 = _6429.y < DeferredShadows_1.gShadowRect.data[_6367].y;
                            }
                            if (_6358)
                            {
                                _6358 = true;
                            }
                            else
                            {
                                _6358 = _6429.x > DeferredShadows_1.gShadowRect.data[_6367].z;
                            }
                            if (_6358)
                            {
                                _6358 = true;
                            }
                            else
                            {
                                _6358 = _6429.y > DeferredShadows_1.gShadowRect.data[_6367].w;
                            }
                            if (_6358)
                            {
                                _6354 = 1.0;
                                break;
                            }
                            float _6468 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6476 = vec4(DeferredShadows_1.gShadowRect.data[_6367].xy + vec2(_6468), DeferredShadows_1.gShadowRect.data[_6367].zw - vec2(_6468));
                            _8483 = _6476;
                            _8484 = -1.0;
                            _8485 = _6434;
                            vec2 _6479 = _6429.xy;
                            _8387 = _6479;
                            _8388 = DeferredShadows_1.gShadowParams.x;
                            _8389 = _6386;
                            _8390 = DeferredShadows_1.gShadowParams.z;
                            _8391 = -1.0;
                            _8504 = _6476;
                            _8505 = -1.0;
                            _8506 = _6434;
                            _8414 = _6479;
                            _8415 = DeferredShadows_1.gShadowParams.x;
                            _8416 = _6386;
                            _8417 = DeferredShadows_1.gShadowParams.z;
                            _8418 = -1.0;
                        }
                        do
                        {
                            if (_8391 >= 0.0)
                            {
                                _7073 = _8391;
                                break;
                            }
                            do
                            {
                                if (_8389 == 1)
                                {
                                    float _7100 = _8390 * _8388;
                                    float _7101 = _7100 * 0.5;
                                    float _7102 = _7100 * (-0.5);
                                    do
                                    {
                                        vec2 _7198 = clamp(_8387 + vec2(_7102), _8483.xy, _8483.zw);
                                        if (_8484 < 0.0)
                                        {
                                            _7191 = texture(tex8, vec3(_7198, _8485));
                                            break;
                                        }
                                        _7191 = texture(tex9, vec4(vec3(_7198, _8484), _8485));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7220 = clamp(_8387 + vec2(_7101, _7102), _8483.xy, _8483.zw);
                                        if (_8484 < 0.0)
                                        {
                                            _7213 = texture(tex8, vec3(_7220, _8485));
                                            break;
                                        }
                                        _7213 = texture(tex9, vec4(vec3(_7220, _8484), _8485));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7242 = clamp(_8387 + vec2(_7102, _7101), _8483.xy, _8483.zw);
                                        if (_8484 < 0.0)
                                        {
                                            _7235 = texture(tex8, vec3(_7242, _8485));
                                            break;
                                        }
                                        _7235 = texture(tex9, vec4(vec3(_7242, _8484), _8485));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7264 = clamp(_8387 + vec2(_7101), _8483.xy, _8483.zw);
                                        if (_8484 < 0.0)
                                        {
                                            _7257 = texture(tex8, vec3(_7264, _8485));
                                            break;
                                        }
                                        _7257 = texture(tex9, vec4(vec3(_7264, _8484), _8485));
                                        break;
                                    } while(false);
                                    _7090 = (((_7191 + _7213) + _7235) + _7257) * 0.25;
                                    break;
                                }
                                if (_8389 == 2)
                                {
                                    int _7092 = -1;
                                    float _7093 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7092 <= 1))
                                        {
                                            break;
                                        }
                                        int _7094 = -1;
                                        for (;;)
                                        {
                                            if (!(_7094 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7286 = clamp(_8387 + (vec2(float(_7094), float(_7092)) * (_8390 * _8388)), _8483.xy, _8483.zw);
                                                if (_8484 < 0.0)
                                                {
                                                    _7279 = texture(tex8, vec3(_7286, _8485));
                                                    break;
                                                }
                                                _7279 = texture(tex9, vec4(vec3(_7286, _8484), _8485));
                                                break;
                                            } while(false);
                                            _7094++;
                                            _7093 += _7279;
                                            continue;
                                        }
                                        _7092++;
                                        continue;
                                    }
                                    _7090 = _7093 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8389 >= 3)
                                {
                                    _7091 = _8389 <= 5;
                                }
                                else
                                {
                                    _7091 = false;
                                }
                                if (_7091)
                                {
                                    int _7173 = 3 + (2 * (_8389 - 3));
                                    vec2 _7312 = (_8387 / vec2(_8388)) + vec2(0.5);
                                    vec2 _7313 = floor(_7312);
                                    vec2 _7314 = _7312 - _7313;
                                    vec2 _7317 = (_7313 - vec2(0.5)) * _8388;
                                    float _7318 = _7314.x;
                                    if (_7173 == 3)
                                    {
                                        float _7433 = 2.0 * _7318;
                                        float _7434 = 3.0 - _7433;
                                        float _7435 = 1.0 + _7433;
                                        _7300 = vec4(_7434, _7435, 0.0, 0.0);
                                        _7301 = vec4(((2.0 - _7318) / _7434) - 1.0, (_7318 / _7435) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7173 == 5)
                                        {
                                            float _7418 = 3.0 * _7318;
                                            float _7419 = 4.0 - _7418;
                                            float _7420 = 1.0 + _7418;
                                            _7300 = vec4(_7419, 7.0, _7420, 0.0);
                                            _7301 = vec4(((3.0 - (2.0 * _7318)) / _7419) - 2.0, (3.0 + _7318) * 0.14285714924335479736328125, (_7318 / _7420) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7392 = 5.0 * _7318;
                                            float _7393 = _7392 - 6.0;
                                            float _7394 = 11.0 * _7318;
                                            float _7395 = _7394 - 28.0;
                                            float _7397 = (-17.0) - _7394;
                                            float _7399 = (-1.0) - _7392;
                                            _7300 = vec4(_7393, _7395, _7397, _7399);
                                            float _7401 = 4.0 * _7318;
                                            _7301 = vec4(((_7401 - 5.0) / _7393) - 3.0, ((_7401 - 16.0) / _7395) - 1.0, (((-5.0) - (7.0 * _7318)) / _7397) + 1.0, ((-_7318) / _7399) + 3.0);
                                        }
                                    }
                                    float _7320 = _7314.y;
                                    if (_7173 == 3)
                                    {
                                        float _7490 = 2.0 * _7320;
                                        float _7491 = 3.0 - _7490;
                                        float _7492 = 1.0 + _7490;
                                        _7302 = vec4(_7491, _7492, 0.0, 0.0);
                                        _7303 = vec4(((2.0 - _7320) / _7491) - 1.0, (_7320 / _7492) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7173 == 5)
                                        {
                                            float _7475 = 3.0 * _7320;
                                            float _7476 = 4.0 - _7475;
                                            float _7477 = 1.0 + _7475;
                                            _7302 = vec4(_7476, 7.0, _7477, 0.0);
                                            _7303 = vec4(((3.0 - (2.0 * _7320)) / _7476) - 2.0, (3.0 + _7320) * 0.14285714924335479736328125, (_7320 / _7477) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7449 = 5.0 * _7320;
                                            float _7450 = _7449 - 6.0;
                                            float _7451 = 11.0 * _7320;
                                            float _7452 = _7451 - 28.0;
                                            float _7454 = (-17.0) - _7451;
                                            float _7456 = (-1.0) - _7449;
                                            _7302 = vec4(_7450, _7452, _7454, _7456);
                                            float _7458 = 4.0 * _7320;
                                            _7303 = vec4(((_7458 - 5.0) / _7450) - 3.0, ((_7458 - 16.0) / _7452) - 1.0, (((-5.0) - (7.0 * _7320)) / _7454) + 1.0, ((-_7320) / _7456) + 3.0);
                                        }
                                    }
                                    int _7323 = (_7173 / 2) + 1;
                                    int _7304 = 0;
                                    float _7305 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7304 < 4))
                                        {
                                            break;
                                        }
                                        if (_7304 >= _7323)
                                        {
                                            break;
                                        }
                                        int _7306 = 0;
                                        for (;;)
                                        {
                                            if (!(_7306 < 4))
                                            {
                                                break;
                                            }
                                            if (_7306 >= _7323)
                                            {
                                                break;
                                            }
                                            int _7348 = _7306;
                                            do
                                            {
                                                vec2 _7509 = clamp(_7317 + (vec2(_7301[_7348], _7303[_7304]) * _8388), _8483.xy, _8483.zw);
                                                if (_8484 < 0.0)
                                                {
                                                    _7502 = texture(tex8, vec3(_7509, _8485));
                                                    break;
                                                }
                                                _7502 = texture(tex9, vec4(vec3(_7509, _8484), _8485));
                                                break;
                                            } while(false);
                                            _7306++;
                                            _7305 += ((_7300[_7348] * _7302[_7304]) * _7502);
                                            continue;
                                        }
                                        _7304++;
                                        continue;
                                    }
                                    _7090 = _7305 / (dot(_7300, vec4(1.0)) * dot(_7302, vec4(1.0)));
                                    break;
                                }
                                if (_8389 == 6)
                                {
                                    int _7183 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7184 = _8390 * _8388;
                                    float _7528 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7523 = 0;
                                    float _7524 = 0.0;
                                    float _7529 = float(_7183);
                                    for (;;)
                                    {
                                        if (!(_7523 < 32))
                                        {
                                            break;
                                        }
                                        if (_7523 >= _7183)
                                        {
                                            break;
                                        }
                                        float _7550 = (float(_7523) * 2.3999631404876708984375) + _7528;
                                        do
                                        {
                                            vec2 _7583 = clamp(_8387 + (vec2(cos(_7550), sin(_7550)) * (sqrt((float(_7523) + 0.5) / _7529) * _7184)), _8483.xy, _8483.zw);
                                            if (_8484 < 0.0)
                                            {
                                                _7576 = texture(tex8, vec3(_7583, _8485));
                                                break;
                                            }
                                            _7576 = texture(tex9, vec4(vec3(_7583, _8484), _8485));
                                            break;
                                        } while(false);
                                        _7523++;
                                        _7524 += _7576;
                                        continue;
                                    }
                                    _7090 = _7524 / _7529;
                                    break;
                                }
                                do
                                {
                                    vec2 _7605 = clamp(_8387, _8483.xy, _8483.zw);
                                    if (_8484 < 0.0)
                                    {
                                        _7598 = texture(tex8, vec3(_7605, _8485));
                                        break;
                                    }
                                    _7598 = texture(tex9, vec4(vec3(_7605, _8484), _8485));
                                    break;
                                } while(false);
                                _7090 = _7598;
                                break;
                            } while(false);
                            _7073 = _7090;
                            break;
                        } while(false);
                        if (_6357 > 0.0)
                        {
                            do
                            {
                                if (_8418 >= 0.0)
                                {
                                    _7620 = _8418;
                                    break;
                                }
                                do
                                {
                                    if (_8416 == 1)
                                    {
                                        float _7647 = _8417 * _8415;
                                        float _7648 = _7647 * 0.5;
                                        float _7649 = _7647 * (-0.5);
                                        do
                                        {
                                            vec2 _7745 = clamp(_8414 + vec2(_7649), _8504.xy, _8504.zw);
                                            if (_8505 < 0.0)
                                            {
                                                _7738 = texture(tex8, vec3(_7745, _8506));
                                                break;
                                            }
                                            _7738 = texture(tex9, vec4(vec3(_7745, _8505), _8506));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7767 = clamp(_8414 + vec2(_7648, _7649), _8504.xy, _8504.zw);
                                            if (_8505 < 0.0)
                                            {
                                                _7760 = texture(tex8, vec3(_7767, _8506));
                                                break;
                                            }
                                            _7760 = texture(tex9, vec4(vec3(_7767, _8505), _8506));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7789 = clamp(_8414 + vec2(_7649, _7648), _8504.xy, _8504.zw);
                                            if (_8505 < 0.0)
                                            {
                                                _7782 = texture(tex8, vec3(_7789, _8506));
                                                break;
                                            }
                                            _7782 = texture(tex9, vec4(vec3(_7789, _8505), _8506));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7811 = clamp(_8414 + vec2(_7648), _8504.xy, _8504.zw);
                                            if (_8505 < 0.0)
                                            {
                                                _7804 = texture(tex8, vec3(_7811, _8506));
                                                break;
                                            }
                                            _7804 = texture(tex9, vec4(vec3(_7811, _8505), _8506));
                                            break;
                                        } while(false);
                                        _7637 = (((_7738 + _7760) + _7782) + _7804) * 0.25;
                                        break;
                                    }
                                    if (_8416 == 2)
                                    {
                                        int _7639 = -1;
                                        float _7640 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7639 <= 1))
                                            {
                                                break;
                                            }
                                            int _7641 = -1;
                                            for (;;)
                                            {
                                                if (!(_7641 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7833 = clamp(_8414 + (vec2(float(_7641), float(_7639)) * (_8417 * _8415)), _8504.xy, _8504.zw);
                                                    if (_8505 < 0.0)
                                                    {
                                                        _7826 = texture(tex8, vec3(_7833, _8506));
                                                        break;
                                                    }
                                                    _7826 = texture(tex9, vec4(vec3(_7833, _8505), _8506));
                                                    break;
                                                } while(false);
                                                _7641++;
                                                _7640 += _7826;
                                                continue;
                                            }
                                            _7639++;
                                            continue;
                                        }
                                        _7637 = _7640 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8416 >= 3)
                                    {
                                        _7638 = _8416 <= 5;
                                    }
                                    else
                                    {
                                        _7638 = false;
                                    }
                                    if (_7638)
                                    {
                                        int _7720 = 3 + (2 * (_8416 - 3));
                                        vec2 _7859 = (_8414 / vec2(_8415)) + vec2(0.5);
                                        vec2 _7860 = floor(_7859);
                                        vec2 _7861 = _7859 - _7860;
                                        vec2 _7864 = (_7860 - vec2(0.5)) * _8415;
                                        float _7865 = _7861.x;
                                        if (_7720 == 3)
                                        {
                                            float _7980 = 2.0 * _7865;
                                            float _7981 = 3.0 - _7980;
                                            float _7982 = 1.0 + _7980;
                                            _7847 = vec4(_7981, _7982, 0.0, 0.0);
                                            _7848 = vec4(((2.0 - _7865) / _7981) - 1.0, (_7865 / _7982) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7720 == 5)
                                            {
                                                float _7965 = 3.0 * _7865;
                                                float _7966 = 4.0 - _7965;
                                                float _7967 = 1.0 + _7965;
                                                _7847 = vec4(_7966, 7.0, _7967, 0.0);
                                                _7848 = vec4(((3.0 - (2.0 * _7865)) / _7966) - 2.0, (3.0 + _7865) * 0.14285714924335479736328125, (_7865 / _7967) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7939 = 5.0 * _7865;
                                                float _7940 = _7939 - 6.0;
                                                float _7941 = 11.0 * _7865;
                                                float _7942 = _7941 - 28.0;
                                                float _7944 = (-17.0) - _7941;
                                                float _7946 = (-1.0) - _7939;
                                                _7847 = vec4(_7940, _7942, _7944, _7946);
                                                float _7948 = 4.0 * _7865;
                                                _7848 = vec4(((_7948 - 5.0) / _7940) - 3.0, ((_7948 - 16.0) / _7942) - 1.0, (((-5.0) - (7.0 * _7865)) / _7944) + 1.0, ((-_7865) / _7946) + 3.0);
                                            }
                                        }
                                        float _7867 = _7861.y;
                                        if (_7720 == 3)
                                        {
                                            float _8037 = 2.0 * _7867;
                                            float _8038 = 3.0 - _8037;
                                            float _8039 = 1.0 + _8037;
                                            _7849 = vec4(_8038, _8039, 0.0, 0.0);
                                            _7850 = vec4(((2.0 - _7867) / _8038) - 1.0, (_7867 / _8039) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7720 == 5)
                                            {
                                                float _8022 = 3.0 * _7867;
                                                float _8023 = 4.0 - _8022;
                                                float _8024 = 1.0 + _8022;
                                                _7849 = vec4(_8023, 7.0, _8024, 0.0);
                                                _7850 = vec4(((3.0 - (2.0 * _7867)) / _8023) - 2.0, (3.0 + _7867) * 0.14285714924335479736328125, (_7867 / _8024) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7996 = 5.0 * _7867;
                                                float _7997 = _7996 - 6.0;
                                                float _7998 = 11.0 * _7867;
                                                float _7999 = _7998 - 28.0;
                                                float _8001 = (-17.0) - _7998;
                                                float _8003 = (-1.0) - _7996;
                                                _7849 = vec4(_7997, _7999, _8001, _8003);
                                                float _8005 = 4.0 * _7867;
                                                _7850 = vec4(((_8005 - 5.0) / _7997) - 3.0, ((_8005 - 16.0) / _7999) - 1.0, (((-5.0) - (7.0 * _7867)) / _8001) + 1.0, ((-_7867) / _8003) + 3.0);
                                            }
                                        }
                                        int _7870 = (_7720 / 2) + 1;
                                        int _7851 = 0;
                                        float _7852 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7851 < 4))
                                            {
                                                break;
                                            }
                                            if (_7851 >= _7870)
                                            {
                                                break;
                                            }
                                            int _7853 = 0;
                                            for (;;)
                                            {
                                                if (!(_7853 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7853 >= _7870)
                                                {
                                                    break;
                                                }
                                                int _7895 = _7853;
                                                do
                                                {
                                                    vec2 _8056 = clamp(_7864 + (vec2(_7848[_7895], _7850[_7851]) * _8415), _8504.xy, _8504.zw);
                                                    if (_8505 < 0.0)
                                                    {
                                                        _8049 = texture(tex8, vec3(_8056, _8506));
                                                        break;
                                                    }
                                                    _8049 = texture(tex9, vec4(vec3(_8056, _8505), _8506));
                                                    break;
                                                } while(false);
                                                _7853++;
                                                _7852 += ((_7847[_7895] * _7849[_7851]) * _8049);
                                                continue;
                                            }
                                            _7851++;
                                            continue;
                                        }
                                        _7637 = _7852 / (dot(_7847, vec4(1.0)) * dot(_7849, vec4(1.0)));
                                        break;
                                    }
                                    if (_8416 == 6)
                                    {
                                        int _7730 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7731 = _8417 * _8415;
                                        float _8075 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8070 = 0;
                                        float _8071 = 0.0;
                                        float _8076 = float(_7730);
                                        for (;;)
                                        {
                                            if (!(_8070 < 32))
                                            {
                                                break;
                                            }
                                            if (_8070 >= _7730)
                                            {
                                                break;
                                            }
                                            float _8097 = (float(_8070) * 2.3999631404876708984375) + _8075;
                                            do
                                            {
                                                vec2 _8130 = clamp(_8414 + (vec2(cos(_8097), sin(_8097)) * (sqrt((float(_8070) + 0.5) / _8076) * _7731)), _8504.xy, _8504.zw);
                                                if (_8505 < 0.0)
                                                {
                                                    _8123 = texture(tex8, vec3(_8130, _8506));
                                                    break;
                                                }
                                                _8123 = texture(tex9, vec4(vec3(_8130, _8505), _8506));
                                                break;
                                            } while(false);
                                            _8070++;
                                            _8071 += _8123;
                                            continue;
                                        }
                                        _7637 = _8071 / _8076;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8152 = clamp(_8414, _8504.xy, _8504.zw);
                                        if (_8505 < 0.0)
                                        {
                                            _8145 = texture(tex8, vec3(_8152, _8506));
                                            break;
                                        }
                                        _8145 = texture(tex9, vec4(vec3(_8152, _8505), _8506));
                                        break;
                                    } while(false);
                                    _7637 = _8145;
                                    break;
                                } while(false);
                                _7620 = _7637;
                                break;
                            } while(false);
                            _6359 = mix(_7073, _7620, _6357);
                        }
                        else
                        {
                            _6359 = _7073;
                        }
                        _6354 = mix(1.0, _6359, SceneLights_1.gObjectLights.data[_5951].shadow.y);
                        break;
                    } while(false);
                    _5952 = _6354;
                }
                else
                {
                    _5952 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5951].shadow.x + 0.5) - 1) == 16)
                {
                    _5950 = _5952;
                }
                do
                {
                    int _8174 = int(SceneLights_1.gObjectLights.data[_5951].color.w);
                    if (_8174 == 3)
                    {
                        _8169 = -SceneLights_1.gObjectLights.data[_5951].direction.xyz;
                        _8167 = 0.0;
                        _8168 = 1.0;
                    }
                    else
                    {
                        vec3 _8179 = SceneLights_1.gObjectLights.data[_5951].position.xyz - vView.xyz;
                        float _8181 = max(length(_8179), 9.9999999747524270787835121154785e-07);
                        if (_8181 >= SceneLights_1.gObjectLights.data[_5951].position.w)
                        {
                            break;
                        }
                        vec3 _8187 = _8179 / vec3(_8181);
                        float _8188 = _8181 / SceneLights_1.gObjectLights.data[_5951].position.w;
                        float _8193 = clamp(1.0 - (((_8188 * _8188) * _8188) * _8188), 0.0, 1.0);
                        float _8205 = (_8193 * _8193) / max((SceneLights_1.gObjectLights.data[_5951].attenuation.x + (SceneLights_1.gObjectLights.data[_5951].attenuation.y * _8181)) + ((SceneLights_1.gObjectLights.data[_5951].attenuation.z * _8181) * _8181), 9.9999999747524270787835121154785e-07);
                        if (_8174 == 2)
                        {
                            float _8247 = dot(-_8187, SceneLights_1.gObjectLights.data[_5951].direction.xyz);
                            if (_8247 <= SceneLights_1.gObjectLights.data[_5951].spot.y)
                            {
                                break;
                            }
                            if (_8247 < SceneLights_1.gObjectLights.data[_5951].spot.x)
                            {
                                _8168 = _8205 * pow(max((_8247 - SceneLights_1.gObjectLights.data[_5951].spot.y) / max(SceneLights_1.gObjectLights.data[_5951].spot.x - SceneLights_1.gObjectLights.data[_5951].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5951].direction.w);
                            }
                            else
                            {
                                _8168 = _8205;
                            }
                            _8167 = 0.0;
                        }
                        else
                        {
                            if (_8174 == 4)
                            {
                                vec3 _8212 = -_8179;
                                float _8215 = dot(_8212, SceneLights_1.gObjectLights.data[_5951].direction.xyz);
                                if (_8215 <= SceneLights_1.gObjectLights.data[_5951].attenuation.w)
                                {
                                    break;
                                }
                                float _8227 = sqrt(SceneLights_1.gObjectLights.data[_5951].attenuation.w * 0.5);
                                if (_8227 > 0.0)
                                {
                                    _8167 = smoothstep(SceneLights_1.gObjectLights.data[_5951].attenuation.w, SceneLights_1.gObjectLights.data[_5951].attenuation.w + _8227, _8215);
                                }
                                else
                                {
                                    _8167 = 1.0;
                                }
                                float _8235 = dot(_8212, cross(SceneLights_1.gObjectLights.data[_5951].direction.xyz, SceneLights_1.gObjectLights.data[_5951].up.xyz) * SceneLights_1.gObjectLights.data[_5951].up.w) / _8215;
                                float _8237 = dot(_8212, SceneLights_1.gObjectLights.data[_5951].up.xyz) / _8215;
                                float _8318 = SceneLights_1.gObjectLights.data[_5951].beam.y + (SceneLights_1.gObjectLights.data[_5951].beam.w * clamp(_8235 / SceneLights_1.gObjectLights.data[_5951].shape.z, 0.0, 1.0));
                                float _8335 = SceneLights_1.gObjectLights.data[_5951].spot.y / max(abs(_8237 - SceneLights_1.gObjectLights.data[_5951].spot.x), SceneLights_1.gObjectLights.data[_5951].spot.y);
                                float _8239 = _8167;
                                _8167 = max(0.0, SceneLights_1.gObjectLights.data[_5951].direction.w);
                                _8168 = _8205 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5951].shape.x, SceneLights_1.gObjectLights.data[_5951].beam.x, abs(_8235))) * (1.0 - smoothstep(_8318 - SceneLights_1.gObjectLights.data[_5951].spot.w, _8318 + SceneLights_1.gObjectLights.data[_5951].spot.w, _8237))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5951].shape.y, SceneLights_1.gObjectLights.data[_5951].beam.z, -_8237))) * mix(SceneLights_1.gObjectLights.data[_5951].shape.w, 1.0, _8335 * _8335)) * _8239);
                            }
                            else
                            {
                                _8167 = 0.0;
                                _8168 = _8205;
                            }
                        }
                        _8169 = _8187;
                    }
                    float _8273 = _8168 * _5952;
                    float _8275 = dot(_2874, _8169);
                    float _8280 = (_8275 + _8167) / (1.0 + _8167);
                    if (_8280 <= 0.0)
                    {
                        break;
                    }
                    _5948 += ((SceneLights_1.gObjectLights.data[_5951].color.xyz * _8280) * _8273);
                    if (_8275 <= 0.0)
                    {
                        break;
                    }
                    _5949 += ((SceneLights_1.gObjectLights.data[_5951].color.xyz * pow(max(dot(_2874, normalize(_8169 + _5996)), 0.0), _6000)) * _8273);
                    break;
                } while(false);
                _5951++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5952 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5952 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5947 = max(_6339 - (_6294 * ((1.0 - _5950) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5947 = _6339;
            }
            _5947 = (_5947 + (max(_6249 - _6294, vec3(0.0)) * min(_5948, vec3(1.0)))) + min(_5949 * _5952, vec3(1.0));
        }
        else
        {
            _5947 = _6249;
        }
        vec3 _8347 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8349 = _8347 * vec3(0.077399380505084991455078125);
        vec3 _8354 = pow((_8347 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8342;
        if (_8347.x <= 0.040449999272823333740234375)
        {
            _8342 = _8349.x;
        }
        else
        {
            _8342 = _8354.x;
        }
        float _8343;
        if (_8347.y <= 0.040449999272823333740234375)
        {
            _8343 = _8349.y;
        }
        else
        {
            _8343 = _8354.y;
        }
        float _8344;
        if (_8347.z <= 0.040449999272823333740234375)
        {
            _8344 = _8349.z;
        }
        else
        {
            _8344 = _8354.z;
        }
        _5946 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8342, _8343, _8344), _5947, vec3(_6095)), _8473.w);
        break;
    } while(false);
    rhi_FragColor = _5946;
}

