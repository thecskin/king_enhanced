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
    bool _6558 = false;
    vec3 _2911 = dFdx(vView.xyz);
    vec3 _2914 = dFdy(vView.xyz);
    vec3 _2886 = normalize(cross(_2911, _2914));
    vec3 _2880;
    if (dot(_2886, vView.xyz) > 0.0)
    {
        _2880 = -_2886;
    }
    else
    {
        _2880 = _2886;
    }
    float _2893 = length(vNormal.xyz);
    if (_2893 > 9.9999999747524270787835121154785e-07)
    {
        _2880 = vNormal.xyz / vec3(_2893);
    }
    else
    {
        _2880 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2880, _2880) < (-0.89999997615814208984375))
    {
        _2880 = -_2880;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2916;
    do
    {
        int _2917;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2917 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2917 = -1;
        }
        bool _2918;
        if (_2917 >= 0)
        {
            _2918 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2918 = false;
        }
        if (_2918)
        {
            float _2952 = (SceneMaterial_1.gMatParams.z * float(_2917)) * 0.0039215688593685626983642578125;
            float _2919;
            if (_2952 > 0.9900000095367431640625)
            {
                _2919 = 1.0;
            }
            else
            {
                _2919 = _2952;
            }
            _2916 = _2919;
            break;
        }
        _2916 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2916);
    bool _2977 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2978 = STAGES > 0;
    vec4 _2964;
    if (_2978)
    {
        if (S0_TEX != 0)
        {
            vec2 _3162;
            if (S0_UV == 1)
            {
                _3162 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3162 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3162 = vUv3;
                    }
                    else
                    {
                        _3162 = vUv0;
                    }
                }
            }
            _2964 = texture(tex0, _3162);
        }
        else
        {
            _2964 = vec4(1.0);
        }
    }
    else
    {
        _2964 = vec4(1.0);
    }
    bool _2990 = STAGES > 1;
    vec4 _2965;
    vec2 _2966;
    if (_2990)
    {
        if (S1_TEX != 0)
        {
            vec2 _3182;
            if (S1_UV == 1)
            {
                _3182 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3182 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3182 = vUv3;
                    }
                    else
                    {
                        _3182 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3202;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3221 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3224 = cos(_3221) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3226 = sin(_3221) * SceneMaterial_1.gStageBump.data[0].x;
                        _3202 = vec4(_3224, _3226, -_3226, _3224);
                    }
                    else
                    {
                        _3202 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3238 = ((_2964.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3240 = _3238.x;
                    float _3243 = _3238.y;
                    _2966 = _3182 + vec2((_3202.x * _3240) + (_3202.z * _3243), (_3202.y * _3240) + (_3202.w * _3243));
                }
                else
                {
                    _2966 = _3182;
                }
            }
            else
            {
                _2966 = _3182;
            }
            _2965 = texture(tex1, _2966);
        }
        else
        {
            _2965 = vec4(1.0);
        }
    }
    else
    {
        _2965 = vec4(1.0);
    }
    bool _3015 = STAGES > 2;
    vec4 _2967;
    if (_3015)
    {
        if (S2_TEX != 0)
        {
            vec2 _3252;
            if (S2_UV == 1)
            {
                _3252 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3252 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3252 = vUv3;
                    }
                    else
                    {
                        _3252 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3272;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3291 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3294 = cos(_3291) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3296 = sin(_3291) * SceneMaterial_1.gStageBump.data[1].x;
                        _3272 = vec4(_3294, _3296, -_3296, _3294);
                    }
                    else
                    {
                        _3272 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3308 = ((_2965.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3310 = _3308.x;
                    float _3313 = _3308.y;
                    _2966 = _3252 + vec2((_3272.x * _3310) + (_3272.z * _3313), (_3272.y * _3310) + (_3272.w * _3313));
                }
                else
                {
                    _2966 = _3252;
                }
            }
            else
            {
                _2966 = _3252;
            }
            _2967 = texture(tex2, _2966);
        }
        else
        {
            _2967 = vec4(1.0);
        }
    }
    else
    {
        _2967 = vec4(1.0);
    }
    bool _3040 = STAGES > 3;
    vec4 _2968;
    if (_3040)
    {
        if (S3_TEX != 0)
        {
            vec2 _3322;
            if (S3_UV == 1)
            {
                _3322 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3322 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3322 = vUv3;
                    }
                    else
                    {
                        _3322 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3342;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3361 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3364 = cos(_3361) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3366 = sin(_3361) * SceneMaterial_1.gStageBump.data[2].x;
                        _3342 = vec4(_3364, _3366, -_3366, _3364);
                    }
                    else
                    {
                        _3342 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3378 = ((_2967.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3380 = _3378.x;
                    float _3383 = _3378.y;
                    _2966 = _3322 + vec2((_3342.x * _3380) + (_3342.z * _3383), (_3342.y * _3380) + (_3342.w * _3383));
                }
                else
                {
                    _2966 = _3322;
                }
            }
            else
            {
                _2966 = _3322;
            }
            _2968 = texture(tex3, _2966);
        }
        else
        {
            _2968 = vec4(1.0);
        }
    }
    else
    {
        _2968 = vec4(1.0);
    }
    if (_2978)
    {
        if (S0_TEX == 2)
        {
            if (_2964.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2990)
    {
        if (S1_TEX == 2)
        {
            if (_2965.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3015)
    {
        if (S2_TEX == 2)
        {
            if (_2967.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3040)
    {
        if (S3_TEX == 2)
        {
            if (_2968.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _2969;
    if (_2977)
    {
        _2969 = S0_COLOR_OP != 22;
    }
    else
    {
        _2969 = false;
    }
    vec4 _3392;
    if (_2969)
    {
        vec3 _3441 = clamp(_2964.xyz, vec3(0.0), vec3(1.0));
        vec3 _3409 = _3441 * 12.9200000762939453125;
        vec3 _3413 = (pow(_3441, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3403;
        if (_3441.x <= 0.003130800090730190277099609375)
        {
            _3403 = _3409.x;
        }
        else
        {
            _3403 = _3413.x;
        }
        float _3404;
        if (_3441.y <= 0.003130800090730190277099609375)
        {
            _3404 = _3409.y;
        }
        else
        {
            _3404 = _3413.y;
        }
        float _3405;
        if (_3441.z <= 0.003130800090730190277099609375)
        {
            _3405 = _3409.z;
        }
        else
        {
            _3405 = _3413.z;
        }
        _3392 = vec4(vec3(_3403, _3404, _3405), _2964.w);
    }
    else
    {
        _3392 = _2964;
    }
    bool _3442;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3442 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3442 = false;
    }
    vec4 _3443;
    if (_3442)
    {
        _3443 = vec4(0.0, 0.0, 0.0, _3392.w);
    }
    else
    {
        _3443 = _3392;
    }
    if (_2977)
    {
        _2969 = S1_COLOR_OP != 22;
    }
    else
    {
        _2969 = false;
    }
    vec4 _3470;
    if (_2969)
    {
        vec3 _3519 = clamp(_2965.xyz, vec3(0.0), vec3(1.0));
        vec3 _3487 = _3519 * 12.9200000762939453125;
        vec3 _3491 = (pow(_3519, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3481;
        if (_3519.x <= 0.003130800090730190277099609375)
        {
            _3481 = _3487.x;
        }
        else
        {
            _3481 = _3491.x;
        }
        float _3482;
        if (_3519.y <= 0.003130800090730190277099609375)
        {
            _3482 = _3487.y;
        }
        else
        {
            _3482 = _3491.y;
        }
        float _3483;
        if (_3519.z <= 0.003130800090730190277099609375)
        {
            _3483 = _3487.z;
        }
        else
        {
            _3483 = _3491.z;
        }
        _3470 = vec4(vec3(_3481, _3482, _3483), _2965.w);
    }
    else
    {
        _3470 = _2965;
    }
    bool _3520;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3520 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3520 = false;
    }
    vec4 _3521;
    if (_3520)
    {
        _3521 = vec4(0.0, 0.0, 0.0, _3470.w);
    }
    else
    {
        _3521 = _3470;
    }
    if (_2977)
    {
        _2969 = S2_COLOR_OP != 22;
    }
    else
    {
        _2969 = false;
    }
    vec4 _3548;
    if (_2969)
    {
        vec3 _3597 = clamp(_2967.xyz, vec3(0.0), vec3(1.0));
        vec3 _3565 = _3597 * 12.9200000762939453125;
        vec3 _3569 = (pow(_3597, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3559;
        if (_3597.x <= 0.003130800090730190277099609375)
        {
            _3559 = _3565.x;
        }
        else
        {
            _3559 = _3569.x;
        }
        float _3560;
        if (_3597.y <= 0.003130800090730190277099609375)
        {
            _3560 = _3565.y;
        }
        else
        {
            _3560 = _3569.y;
        }
        float _3561;
        if (_3597.z <= 0.003130800090730190277099609375)
        {
            _3561 = _3565.z;
        }
        else
        {
            _3561 = _3569.z;
        }
        _3548 = vec4(vec3(_3559, _3560, _3561), _2967.w);
    }
    else
    {
        _3548 = _2967;
    }
    bool _3598;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3598 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3598 = false;
    }
    vec4 _3599;
    if (_3598)
    {
        _3599 = vec4(0.0, 0.0, 0.0, _3548.w);
    }
    else
    {
        _3599 = _3548;
    }
    vec4 _3626;
    if (_2977)
    {
        vec3 _3675 = clamp(_2968.xyz, vec3(0.0), vec3(1.0));
        vec3 _3643 = _3675 * 12.9200000762939453125;
        vec3 _3647 = (pow(_3675, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3637;
        if (_3675.x <= 0.003130800090730190277099609375)
        {
            _3637 = _3643.x;
        }
        else
        {
            _3637 = _3647.x;
        }
        float _3638;
        if (_3675.y <= 0.003130800090730190277099609375)
        {
            _3638 = _3643.y;
        }
        else
        {
            _3638 = _3647.y;
        }
        float _3639;
        if (_3675.z <= 0.003130800090730190277099609375)
        {
            _3639 = _3643.z;
        }
        else
        {
            _3639 = _3647.z;
        }
        _3626 = vec4(vec3(_3637, _3638, _3639), _2968.w);
    }
    else
    {
        _3626 = _2968;
    }
    bool _3676;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3676 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3676 = false;
    }
    vec4 _3677;
    if (_3676)
    {
        _3677 = vec4(0.0, 0.0, 0.0, _3626.w);
    }
    else
    {
        _3677 = _3626;
    }
    if (lit)
    {
        _2964 = _203;
    }
    else
    {
        _2964 = vDiffuse;
    }
    vec4 _3704;
    if (STAGES > 0)
    {
        int _3744 = S0_COLOR_ARG1 & 15;
        vec4 _3741;
        if (_3744 == 0)
        {
            _3741 = _2964;
        }
        else
        {
            if (_3744 == 2)
            {
                _3741 = _3443;
            }
            else
            {
                if (_3744 == 3)
                {
                    _3741 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3741 = _2964;
                }
            }
        }
        int _3761 = S0_COLOR_ARG2 & 15;
        vec4 _3758;
        if (_3761 == 0)
        {
            _3758 = _2964;
        }
        else
        {
            if (_3761 == 2)
            {
                _3758 = _3443;
            }
            else
            {
                if (_3761 == 3)
                {
                    _3758 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3758 = _2964;
                }
            }
        }
        vec4 _3775;
        if (S0_COLOR_OP == 2)
        {
            _3775 = _3741;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3775 = _3758;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3775 = _3741 * _3758;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3775 = (_3741 * _3758) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3775 = _3741 + _3758;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3775 = mix(_3758, _3741, vec4(_3443.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3775 = mix(_3758, _3741, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3775 = mix(_3758, _3741, vec4(_2964.w));
                                    }
                                    else
                                    {
                                        _3775 = _2964;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3827 = S0_ALPHA_ARG1 & 15;
        vec4 _3824;
        if (_3827 == 0)
        {
            _3824 = _2964;
        }
        else
        {
            if (_3827 == 2)
            {
                _3824 = _3443;
            }
            else
            {
                if (_3827 == 3)
                {
                    _3824 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3824 = _2964;
                }
            }
        }
        int _3844 = S0_ALPHA_ARG2 & 15;
        vec4 _3841;
        if (_3844 == 0)
        {
            _3841 = _2964;
        }
        else
        {
            if (_3844 == 2)
            {
                _3841 = _3443;
            }
            else
            {
                if (_3844 == 3)
                {
                    _3841 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3841 = _2964;
                }
            }
        }
        vec4 _3858;
        if (S0_ALPHA_OP == 2)
        {
            _3858 = _3824;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3858 = _3841;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3858 = _3824 * _3841;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3858 = (_3824 * _3841) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3858 = _3824 + _3841;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3858 = mix(_3841, _3824, vec4(_3443.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3858 = mix(_3841, _3824, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3858 = mix(_3841, _3824, vec4(_2964.w));
                                    }
                                    else
                                    {
                                        _3858 = _2964;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3704 = vec4(_3775.xyz, _3858.w);
    }
    else
    {
        _3704 = _2964;
    }
    if (STAGES > 1)
    {
        int _3921 = S1_COLOR_ARG1 & 15;
        vec4 _3918;
        if (_3921 == 0)
        {
            _3918 = _2964;
        }
        else
        {
            if (_3921 == 2)
            {
                _3918 = _3521;
            }
            else
            {
                if (_3921 == 3)
                {
                    _3918 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3918 = _3704;
                }
            }
        }
        int _3938 = S1_COLOR_ARG2 & 15;
        vec4 _3935;
        if (_3938 == 0)
        {
            _3935 = _2964;
        }
        else
        {
            if (_3938 == 2)
            {
                _3935 = _3521;
            }
            else
            {
                if (_3938 == 3)
                {
                    _3935 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3935 = _3704;
                }
            }
        }
        vec4 _3952;
        if (S1_COLOR_OP == 2)
        {
            _3952 = _3918;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3952 = _3935;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3952 = _3918 * _3935;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3952 = (_3918 * _3935) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3952 = _3918 + _3935;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3952 = mix(_3935, _3918, vec4(_3521.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3952 = mix(_3935, _3918, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3952 = mix(_3935, _3918, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _3952 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4004 = S1_ALPHA_ARG1 & 15;
        vec4 _4001;
        if (_4004 == 0)
        {
            _4001 = _2964;
        }
        else
        {
            if (_4004 == 2)
            {
                _4001 = _3521;
            }
            else
            {
                if (_4004 == 3)
                {
                    _4001 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4001 = _3704;
                }
            }
        }
        int _4021 = S1_ALPHA_ARG2 & 15;
        vec4 _4018;
        if (_4021 == 0)
        {
            _4018 = _2964;
        }
        else
        {
            if (_4021 == 2)
            {
                _4018 = _3521;
            }
            else
            {
                if (_4021 == 3)
                {
                    _4018 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4018 = _3704;
                }
            }
        }
        vec4 _4035;
        if (S1_ALPHA_OP == 2)
        {
            _4035 = _4001;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4035 = _4018;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4035 = _4001 * _4018;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4035 = (_4001 * _4018) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4035 = _4001 + _4018;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4035 = mix(_4018, _4001, vec4(_3521.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4035 = mix(_4018, _4001, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4035 = mix(_4018, _4001, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _4035 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3704 = vec4(_3952.xyz, _4035.w);
    }
    if (STAGES > 2)
    {
        int _4098 = S2_COLOR_ARG1 & 15;
        vec4 _4095;
        if (_4098 == 0)
        {
            _4095 = _2964;
        }
        else
        {
            if (_4098 == 2)
            {
                _4095 = _3599;
            }
            else
            {
                if (_4098 == 3)
                {
                    _4095 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4095 = _3704;
                }
            }
        }
        int _4115 = S2_COLOR_ARG2 & 15;
        vec4 _4112;
        if (_4115 == 0)
        {
            _4112 = _2964;
        }
        else
        {
            if (_4115 == 2)
            {
                _4112 = _3599;
            }
            else
            {
                if (_4115 == 3)
                {
                    _4112 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4112 = _3704;
                }
            }
        }
        vec4 _4129;
        if (S2_COLOR_OP == 2)
        {
            _4129 = _4095;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4129 = _4112;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4129 = _4095 * _4112;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4129 = (_4095 * _4112) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4129 = _4095 + _4112;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4129 = mix(_4112, _4095, vec4(_3599.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4129 = mix(_4112, _4095, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4129 = mix(_4112, _4095, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _4129 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4181 = S2_ALPHA_ARG1 & 15;
        vec4 _4178;
        if (_4181 == 0)
        {
            _4178 = _2964;
        }
        else
        {
            if (_4181 == 2)
            {
                _4178 = _3599;
            }
            else
            {
                if (_4181 == 3)
                {
                    _4178 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4178 = _3704;
                }
            }
        }
        int _4198 = S2_ALPHA_ARG2 & 15;
        vec4 _4195;
        if (_4198 == 0)
        {
            _4195 = _2964;
        }
        else
        {
            if (_4198 == 2)
            {
                _4195 = _3599;
            }
            else
            {
                if (_4198 == 3)
                {
                    _4195 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4195 = _3704;
                }
            }
        }
        vec4 _4212;
        if (S2_ALPHA_OP == 2)
        {
            _4212 = _4178;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4212 = _4195;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4212 = _4178 * _4195;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4212 = (_4178 * _4195) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4212 = _4178 + _4195;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4212 = mix(_4195, _4178, vec4(_3599.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4212 = mix(_4195, _4178, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4212 = mix(_4195, _4178, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _4212 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3704 = vec4(_4129.xyz, _4212.w);
    }
    if (STAGES > 3)
    {
        int _4275 = S3_COLOR_ARG1 & 15;
        vec4 _4272;
        if (_4275 == 0)
        {
            _4272 = _2964;
        }
        else
        {
            if (_4275 == 2)
            {
                _4272 = _3677;
            }
            else
            {
                if (_4275 == 3)
                {
                    _4272 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4272 = _3704;
                }
            }
        }
        int _4292 = S3_COLOR_ARG2 & 15;
        vec4 _4289;
        if (_4292 == 0)
        {
            _4289 = _2964;
        }
        else
        {
            if (_4292 == 2)
            {
                _4289 = _3677;
            }
            else
            {
                if (_4292 == 3)
                {
                    _4289 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4289 = _3704;
                }
            }
        }
        vec4 _4306;
        if (S3_COLOR_OP == 2)
        {
            _4306 = _4272;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4306 = _4289;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4306 = _4272 * _4289;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4306 = (_4272 * _4289) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4306 = _4272 + _4289;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4306 = mix(_4289, _4272, vec4(_3677.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4306 = mix(_4289, _4272, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4306 = mix(_4289, _4272, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _4306 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4358 = S3_ALPHA_ARG1 & 15;
        vec4 _4355;
        if (_4358 == 0)
        {
            _4355 = _2964;
        }
        else
        {
            if (_4358 == 2)
            {
                _4355 = _3677;
            }
            else
            {
                if (_4358 == 3)
                {
                    _4355 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4355 = _3704;
                }
            }
        }
        int _4375 = S3_ALPHA_ARG2 & 15;
        vec4 _4372;
        if (_4375 == 0)
        {
            _4372 = _2964;
        }
        else
        {
            if (_4375 == 2)
            {
                _4372 = _3677;
            }
            else
            {
                if (_4375 == 3)
                {
                    _4372 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4372 = _3704;
                }
            }
        }
        vec4 _4389;
        if (S3_ALPHA_OP == 2)
        {
            _4389 = _4355;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4389 = _4372;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4389 = _4355 * _4372;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4389 = (_4355 * _4372) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4389 = _4355 + _4372;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4389 = mix(_4372, _4355, vec4(_3677.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4389 = mix(_4372, _4355, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4389 = mix(_4372, _4355, vec4(_3704.w));
                                    }
                                    else
                                    {
                                        _4389 = _3704;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3704 = vec4(_4306.xyz, _4389.w);
    }
    vec4 _8486 = _3704;
    vec4 _8487 = _3704;
    vec4 _8488 = _3704;
    if (lit)
    {
        vec4 _3144 = vec4(0.0, 0.0, 0.0, _2916);
        vec4 _4438;
        if (STAGES > 0)
        {
            int _4478 = S0_COLOR_ARG1 & 15;
            vec4 _4475;
            if (_4478 == 0)
            {
                _4475 = _3144;
            }
            else
            {
                if (_4478 == 2)
                {
                    _4475 = _3443;
                }
                else
                {
                    if (_4478 == 3)
                    {
                        _4475 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4475 = _3144;
                    }
                }
            }
            int _4495 = S0_COLOR_ARG2 & 15;
            vec4 _4492;
            if (_4495 == 0)
            {
                _4492 = _3144;
            }
            else
            {
                if (_4495 == 2)
                {
                    _4492 = _3443;
                }
                else
                {
                    if (_4495 == 3)
                    {
                        _4492 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4492 = _3144;
                    }
                }
            }
            vec4 _4509;
            if (S0_COLOR_OP == 2)
            {
                _4509 = _4475;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4509 = _4492;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4509 = _4475 * _4492;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4509 = (_4475 * _4492) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4509 = _4475 + _4492;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4509 = mix(_4492, _4475, vec4(_3443.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4509 = mix(_4492, _4475, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4509 = mix(_4492, _4475, vec4(_2916));
                                        }
                                        else
                                        {
                                            _4509 = _3144;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4561 = S0_ALPHA_ARG1 & 15;
            vec4 _4558;
            if (_4561 == 0)
            {
                _4558 = _3144;
            }
            else
            {
                if (_4561 == 2)
                {
                    _4558 = _3443;
                }
                else
                {
                    if (_4561 == 3)
                    {
                        _4558 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4558 = _3144;
                    }
                }
            }
            int _4578 = S0_ALPHA_ARG2 & 15;
            vec4 _4575;
            if (_4578 == 0)
            {
                _4575 = _3144;
            }
            else
            {
                if (_4578 == 2)
                {
                    _4575 = _3443;
                }
                else
                {
                    if (_4578 == 3)
                    {
                        _4575 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4575 = _3144;
                    }
                }
            }
            vec4 _4592;
            if (S0_ALPHA_OP == 2)
            {
                _4592 = _4558;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4592 = _4575;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4592 = _4558 * _4575;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4592 = (_4558 * _4575) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4592 = _4558 + _4575;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4592 = mix(_4575, _4558, vec4(_3443.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4592 = mix(_4575, _4558, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4592 = mix(_4575, _4558, vec4(_2916));
                                        }
                                        else
                                        {
                                            _4592 = _3144;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4438 = vec4(_4509.xyz, _4592.w);
        }
        else
        {
            _4438 = _3144;
        }
        if (STAGES > 1)
        {
            int _4655 = S1_COLOR_ARG1 & 15;
            vec4 _4652;
            if (_4655 == 0)
            {
                _4652 = _3144;
            }
            else
            {
                if (_4655 == 2)
                {
                    _4652 = _3521;
                }
                else
                {
                    if (_4655 == 3)
                    {
                        _4652 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4652 = _4438;
                    }
                }
            }
            int _4672 = S1_COLOR_ARG2 & 15;
            vec4 _4669;
            if (_4672 == 0)
            {
                _4669 = _3144;
            }
            else
            {
                if (_4672 == 2)
                {
                    _4669 = _3521;
                }
                else
                {
                    if (_4672 == 3)
                    {
                        _4669 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4669 = _4438;
                    }
                }
            }
            vec4 _4686;
            if (S1_COLOR_OP == 2)
            {
                _4686 = _4652;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4686 = _4669;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4686 = _4652 * _4669;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4686 = (_4652 * _4669) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4686 = _4652 + _4669;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4686 = mix(_4669, _4652, vec4(_3521.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4686 = mix(_4669, _4652, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4686 = mix(_4669, _4652, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _4686 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4738 = S1_ALPHA_ARG1 & 15;
            vec4 _4735;
            if (_4738 == 0)
            {
                _4735 = _3144;
            }
            else
            {
                if (_4738 == 2)
                {
                    _4735 = _3521;
                }
                else
                {
                    if (_4738 == 3)
                    {
                        _4735 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4735 = _4438;
                    }
                }
            }
            int _4755 = S1_ALPHA_ARG2 & 15;
            vec4 _4752;
            if (_4755 == 0)
            {
                _4752 = _3144;
            }
            else
            {
                if (_4755 == 2)
                {
                    _4752 = _3521;
                }
                else
                {
                    if (_4755 == 3)
                    {
                        _4752 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4752 = _4438;
                    }
                }
            }
            vec4 _4769;
            if (S1_ALPHA_OP == 2)
            {
                _4769 = _4735;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4769 = _4752;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4769 = _4735 * _4752;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4769 = (_4735 * _4752) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4769 = _4735 + _4752;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4769 = mix(_4752, _4735, vec4(_3521.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4769 = mix(_4752, _4735, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4769 = mix(_4752, _4735, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _4769 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4438 = vec4(_4686.xyz, _4769.w);
        }
        if (STAGES > 2)
        {
            int _4832 = S2_COLOR_ARG1 & 15;
            vec4 _4829;
            if (_4832 == 0)
            {
                _4829 = _3144;
            }
            else
            {
                if (_4832 == 2)
                {
                    _4829 = _3599;
                }
                else
                {
                    if (_4832 == 3)
                    {
                        _4829 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4829 = _4438;
                    }
                }
            }
            int _4849 = S2_COLOR_ARG2 & 15;
            vec4 _4846;
            if (_4849 == 0)
            {
                _4846 = _3144;
            }
            else
            {
                if (_4849 == 2)
                {
                    _4846 = _3599;
                }
                else
                {
                    if (_4849 == 3)
                    {
                        _4846 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4846 = _4438;
                    }
                }
            }
            vec4 _4863;
            if (S2_COLOR_OP == 2)
            {
                _4863 = _4829;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4863 = _4846;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4863 = _4829 * _4846;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4863 = (_4829 * _4846) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4863 = _4829 + _4846;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4863 = mix(_4846, _4829, vec4(_3599.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4863 = mix(_4846, _4829, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4863 = mix(_4846, _4829, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _4863 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4915 = S2_ALPHA_ARG1 & 15;
            vec4 _4912;
            if (_4915 == 0)
            {
                _4912 = _3144;
            }
            else
            {
                if (_4915 == 2)
                {
                    _4912 = _3599;
                }
                else
                {
                    if (_4915 == 3)
                    {
                        _4912 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4912 = _4438;
                    }
                }
            }
            int _4932 = S2_ALPHA_ARG2 & 15;
            vec4 _4929;
            if (_4932 == 0)
            {
                _4929 = _3144;
            }
            else
            {
                if (_4932 == 2)
                {
                    _4929 = _3599;
                }
                else
                {
                    if (_4932 == 3)
                    {
                        _4929 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4929 = _4438;
                    }
                }
            }
            vec4 _4946;
            if (S2_ALPHA_OP == 2)
            {
                _4946 = _4912;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4946 = _4929;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4946 = _4912 * _4929;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4946 = (_4912 * _4929) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4946 = _4912 + _4929;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4946 = mix(_4929, _4912, vec4(_3599.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4946 = mix(_4929, _4912, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4946 = mix(_4929, _4912, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _4946 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4438 = vec4(_4863.xyz, _4946.w);
        }
        if (STAGES > 3)
        {
            int _5009 = S3_COLOR_ARG1 & 15;
            vec4 _5006;
            if (_5009 == 0)
            {
                _5006 = _3144;
            }
            else
            {
                if (_5009 == 2)
                {
                    _5006 = _3677;
                }
                else
                {
                    if (_5009 == 3)
                    {
                        _5006 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5006 = _4438;
                    }
                }
            }
            int _5026 = S3_COLOR_ARG2 & 15;
            vec4 _5023;
            if (_5026 == 0)
            {
                _5023 = _3144;
            }
            else
            {
                if (_5026 == 2)
                {
                    _5023 = _3677;
                }
                else
                {
                    if (_5026 == 3)
                    {
                        _5023 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5023 = _4438;
                    }
                }
            }
            vec4 _5040;
            if (S3_COLOR_OP == 2)
            {
                _5040 = _5006;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5040 = _5023;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5040 = _5006 * _5023;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5040 = (_5006 * _5023) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5040 = _5006 + _5023;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5040 = mix(_5023, _5006, vec4(_3677.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5040 = mix(_5023, _5006, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5040 = mix(_5023, _5006, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _5040 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5092 = S3_ALPHA_ARG1 & 15;
            vec4 _5089;
            if (_5092 == 0)
            {
                _5089 = _3144;
            }
            else
            {
                if (_5092 == 2)
                {
                    _5089 = _3677;
                }
                else
                {
                    if (_5092 == 3)
                    {
                        _5089 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5089 = _4438;
                    }
                }
            }
            int _5109 = S3_ALPHA_ARG2 & 15;
            vec4 _5106;
            if (_5109 == 0)
            {
                _5106 = _3144;
            }
            else
            {
                if (_5109 == 2)
                {
                    _5106 = _3677;
                }
                else
                {
                    if (_5109 == 3)
                    {
                        _5106 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5106 = _4438;
                    }
                }
            }
            vec4 _5123;
            if (S3_ALPHA_OP == 2)
            {
                _5123 = _5089;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5123 = _5106;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5123 = _5089 * _5106;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5123 = (_5089 * _5106) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5123 = _5089 + _5106;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5123 = mix(_5106, _5089, vec4(_3677.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5123 = mix(_5106, _5089, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5123 = mix(_5106, _5089, vec4(_4438.w));
                                        }
                                        else
                                        {
                                            _5123 = _4438;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4438 = vec4(_5040.xyz, _5123.w);
        }
        _8487 = _4438;
        vec4 _5173;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5173 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2916);
                break;
            }
            _5173 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2916);
            break;
        } while(false);
        vec4 _5217;
        if (STAGES > 0)
        {
            int _5257 = S0_COLOR_ARG1 & 15;
            vec4 _5254;
            if (_5257 == 0)
            {
                _5254 = _5173;
            }
            else
            {
                if (_5257 == 2)
                {
                    _5254 = _3443;
                }
                else
                {
                    if (_5257 == 3)
                    {
                        _5254 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5254 = _5173;
                    }
                }
            }
            int _5274 = S0_COLOR_ARG2 & 15;
            vec4 _5271;
            if (_5274 == 0)
            {
                _5271 = _5173;
            }
            else
            {
                if (_5274 == 2)
                {
                    _5271 = _3443;
                }
                else
                {
                    if (_5274 == 3)
                    {
                        _5271 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5271 = _5173;
                    }
                }
            }
            vec4 _5288;
            if (S0_COLOR_OP == 2)
            {
                _5288 = _5254;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5288 = _5271;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5288 = _5254 * _5271;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5288 = (_5254 * _5271) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5288 = _5254 + _5271;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5288 = mix(_5271, _5254, vec4(_3443.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5288 = mix(_5271, _5254, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5288 = mix(_5271, _5254, vec4(_5173.w));
                                        }
                                        else
                                        {
                                            _5288 = _5173;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5340 = S0_ALPHA_ARG1 & 15;
            vec4 _5337;
            if (_5340 == 0)
            {
                _5337 = _5173;
            }
            else
            {
                if (_5340 == 2)
                {
                    _5337 = _3443;
                }
                else
                {
                    if (_5340 == 3)
                    {
                        _5337 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5337 = _5173;
                    }
                }
            }
            int _5357 = S0_ALPHA_ARG2 & 15;
            vec4 _5354;
            if (_5357 == 0)
            {
                _5354 = _5173;
            }
            else
            {
                if (_5357 == 2)
                {
                    _5354 = _3443;
                }
                else
                {
                    if (_5357 == 3)
                    {
                        _5354 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5354 = _5173;
                    }
                }
            }
            vec4 _5371;
            if (S0_ALPHA_OP == 2)
            {
                _5371 = _5337;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5371 = _5354;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5371 = _5337 * _5354;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5371 = (_5337 * _5354) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5371 = _5337 + _5354;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5371 = mix(_5354, _5337, vec4(_3443.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5371 = mix(_5354, _5337, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5371 = mix(_5354, _5337, vec4(_5173.w));
                                        }
                                        else
                                        {
                                            _5371 = _5173;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5217 = vec4(_5288.xyz, _5371.w);
        }
        else
        {
            _5217 = _5173;
        }
        if (STAGES > 1)
        {
            int _5434 = S1_COLOR_ARG1 & 15;
            vec4 _5431;
            if (_5434 == 0)
            {
                _5431 = _5173;
            }
            else
            {
                if (_5434 == 2)
                {
                    _5431 = _3521;
                }
                else
                {
                    if (_5434 == 3)
                    {
                        _5431 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5431 = _5217;
                    }
                }
            }
            int _5451 = S1_COLOR_ARG2 & 15;
            vec4 _5448;
            if (_5451 == 0)
            {
                _5448 = _5173;
            }
            else
            {
                if (_5451 == 2)
                {
                    _5448 = _3521;
                }
                else
                {
                    if (_5451 == 3)
                    {
                        _5448 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5448 = _5217;
                    }
                }
            }
            vec4 _5465;
            if (S1_COLOR_OP == 2)
            {
                _5465 = _5431;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5465 = _5448;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5465 = _5431 * _5448;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5465 = (_5431 * _5448) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5465 = _5431 + _5448;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5465 = mix(_5448, _5431, vec4(_3521.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5465 = mix(_5448, _5431, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5465 = mix(_5448, _5431, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5465 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5517 = S1_ALPHA_ARG1 & 15;
            vec4 _5514;
            if (_5517 == 0)
            {
                _5514 = _5173;
            }
            else
            {
                if (_5517 == 2)
                {
                    _5514 = _3521;
                }
                else
                {
                    if (_5517 == 3)
                    {
                        _5514 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5514 = _5217;
                    }
                }
            }
            int _5534 = S1_ALPHA_ARG2 & 15;
            vec4 _5531;
            if (_5534 == 0)
            {
                _5531 = _5173;
            }
            else
            {
                if (_5534 == 2)
                {
                    _5531 = _3521;
                }
                else
                {
                    if (_5534 == 3)
                    {
                        _5531 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5531 = _5217;
                    }
                }
            }
            vec4 _5548;
            if (S1_ALPHA_OP == 2)
            {
                _5548 = _5514;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5548 = _5531;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5548 = _5514 * _5531;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5548 = (_5514 * _5531) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5548 = _5514 + _5531;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5548 = mix(_5531, _5514, vec4(_3521.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5548 = mix(_5531, _5514, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5548 = mix(_5531, _5514, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5548 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5217 = vec4(_5465.xyz, _5548.w);
        }
        if (STAGES > 2)
        {
            int _5611 = S2_COLOR_ARG1 & 15;
            vec4 _5608;
            if (_5611 == 0)
            {
                _5608 = _5173;
            }
            else
            {
                if (_5611 == 2)
                {
                    _5608 = _3599;
                }
                else
                {
                    if (_5611 == 3)
                    {
                        _5608 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5608 = _5217;
                    }
                }
            }
            int _5628 = S2_COLOR_ARG2 & 15;
            vec4 _5625;
            if (_5628 == 0)
            {
                _5625 = _5173;
            }
            else
            {
                if (_5628 == 2)
                {
                    _5625 = _3599;
                }
                else
                {
                    if (_5628 == 3)
                    {
                        _5625 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5625 = _5217;
                    }
                }
            }
            vec4 _5642;
            if (S2_COLOR_OP == 2)
            {
                _5642 = _5608;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5642 = _5625;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5642 = _5608 * _5625;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5642 = (_5608 * _5625) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5642 = _5608 + _5625;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5642 = mix(_5625, _5608, vec4(_3599.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5642 = mix(_5625, _5608, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5642 = mix(_5625, _5608, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5642 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5694 = S2_ALPHA_ARG1 & 15;
            vec4 _5691;
            if (_5694 == 0)
            {
                _5691 = _5173;
            }
            else
            {
                if (_5694 == 2)
                {
                    _5691 = _3599;
                }
                else
                {
                    if (_5694 == 3)
                    {
                        _5691 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5691 = _5217;
                    }
                }
            }
            int _5711 = S2_ALPHA_ARG2 & 15;
            vec4 _5708;
            if (_5711 == 0)
            {
                _5708 = _5173;
            }
            else
            {
                if (_5711 == 2)
                {
                    _5708 = _3599;
                }
                else
                {
                    if (_5711 == 3)
                    {
                        _5708 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5708 = _5217;
                    }
                }
            }
            vec4 _5725;
            if (S2_ALPHA_OP == 2)
            {
                _5725 = _5691;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5725 = _5708;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5725 = _5691 * _5708;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5725 = (_5691 * _5708) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5725 = _5691 + _5708;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5725 = mix(_5708, _5691, vec4(_3599.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5725 = mix(_5708, _5691, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5725 = mix(_5708, _5691, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5725 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5217 = vec4(_5642.xyz, _5725.w);
        }
        if (STAGES > 3)
        {
            int _5788 = S3_COLOR_ARG1 & 15;
            vec4 _5785;
            if (_5788 == 0)
            {
                _5785 = _5173;
            }
            else
            {
                if (_5788 == 2)
                {
                    _5785 = _3677;
                }
                else
                {
                    if (_5788 == 3)
                    {
                        _5785 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5785 = _5217;
                    }
                }
            }
            int _5805 = S3_COLOR_ARG2 & 15;
            vec4 _5802;
            if (_5805 == 0)
            {
                _5802 = _5173;
            }
            else
            {
                if (_5805 == 2)
                {
                    _5802 = _3677;
                }
                else
                {
                    if (_5805 == 3)
                    {
                        _5802 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5802 = _5217;
                    }
                }
            }
            vec4 _5819;
            if (S3_COLOR_OP == 2)
            {
                _5819 = _5785;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5819 = _5802;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5819 = _5785 * _5802;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5819 = (_5785 * _5802) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5819 = _5785 + _5802;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5819 = mix(_5802, _5785, vec4(_3677.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5819 = mix(_5802, _5785, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5819 = mix(_5802, _5785, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5819 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5871 = S3_ALPHA_ARG1 & 15;
            vec4 _5868;
            if (_5871 == 0)
            {
                _5868 = _5173;
            }
            else
            {
                if (_5871 == 2)
                {
                    _5868 = _3677;
                }
                else
                {
                    if (_5871 == 3)
                    {
                        _5868 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5868 = _5217;
                    }
                }
            }
            int _5888 = S3_ALPHA_ARG2 & 15;
            vec4 _5885;
            if (_5888 == 0)
            {
                _5885 = _5173;
            }
            else
            {
                if (_5888 == 2)
                {
                    _5885 = _3677;
                }
                else
                {
                    if (_5888 == 3)
                    {
                        _5885 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5885 = _5217;
                    }
                }
            }
            vec4 _5902;
            if (S3_ALPHA_OP == 2)
            {
                _5902 = _5868;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5902 = _5885;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5902 = _5868 * _5885;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5902 = (_5868 * _5885) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5902 = _5868 + _5885;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5902 = mix(_5885, _5868, vec4(_3677.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5902 = mix(_5885, _5868, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5902 = mix(_5885, _5868, vec4(_5217.w));
                                        }
                                        else
                                        {
                                            _5902 = _5217;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5217 = vec4(_5819.xyz, _5902.w);
        }
        _8488 = _5217;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8486.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8493 = _8486;
    vec4 _8494 = _8487;
    vec4 _8495 = _8488;
    vec4 _5952;
    do
    {
        float _6101;
        if (vView.w != 0.0)
        {
            _6101 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6101 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6126 = clamp(_8493.xyz, vec3(0.0), vec3(1.0));
            vec3 _5974 = _6126 * clamp(_8493.w, 0.0, 1.0);
            vec3 _6132 = abs(_5974);
            vec3 _6134 = _6132 * vec3(0.077399380505084991455078125);
            vec3 _6139 = pow((_6132 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6127;
            if (_6132.x <= 0.040449999272823333740234375)
            {
                _6127 = _6134.x;
            }
            else
            {
                _6127 = _6139.x;
            }
            float _6128;
            if (_6132.y <= 0.040449999272823333740234375)
            {
                _6128 = _6134.y;
            }
            else
            {
                _6128 = _6139.y;
            }
            float _6129;
            if (_6132.z <= 0.040449999272823333740234375)
            {
                _6129 = _6134.z;
            }
            else
            {
                _6129 = _6139.z;
            }
            vec3 _6174 = abs(_6126);
            vec3 _6176 = _6174 * vec3(0.077399380505084991455078125);
            vec3 _6181 = pow((_6174 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6169;
            if (_6174.x <= 0.040449999272823333740234375)
            {
                _6169 = _6176.x;
            }
            else
            {
                _6169 = _6181.x;
            }
            float _6170;
            if (_6174.y <= 0.040449999272823333740234375)
            {
                _6170 = _6176.y;
            }
            else
            {
                _6170 = _6181.y;
            }
            float _6171;
            if (_6174.z <= 0.040449999272823333740234375)
            {
                _6171 = _6176.z;
            }
            else
            {
                _6171 = _6181.z;
            }
            _5952 = vec4(min((vec3(ivec3(sign(_5974))) * vec3(_6127, _6128, _6129)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6126))) * vec3(_6169, _6170, _6171)) * _6101, 1.0);
            break;
        }
        vec3 _6213 = clamp(_8493.xyz, vec3(0.0), vec3(1.0));
        vec3 _6219 = abs(_6213);
        vec3 _6221 = _6219 * vec3(0.077399380505084991455078125);
        vec3 _6226 = pow((_6219 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6214;
        if (_6219.x <= 0.040449999272823333740234375)
        {
            _6214 = _6221.x;
        }
        else
        {
            _6214 = _6226.x;
        }
        float _6215;
        if (_6219.y <= 0.040449999272823333740234375)
        {
            _6215 = _6221.y;
        }
        else
        {
            _6215 = _6226.y;
        }
        float _6216;
        if (_6219.z <= 0.040449999272823333740234375)
        {
            _6216 = _6221.z;
        }
        else
        {
            _6216 = _6226.z;
        }
        vec3 _6255 = vec3(ivec3(sign(_6213))) * vec3(_6214, _6215, _6216);
        vec3 _5953;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6258 = clamp(_8494.xyz, vec3(0.0), vec3(1.0));
            vec3 _6264 = abs(_6258);
            vec3 _6266 = _6264 * vec3(0.077399380505084991455078125);
            vec3 _6271 = pow((_6264 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6259;
            if (_6264.x <= 0.040449999272823333740234375)
            {
                _6259 = _6266.x;
            }
            else
            {
                _6259 = _6271.x;
            }
            float _6260;
            if (_6264.y <= 0.040449999272823333740234375)
            {
                _6260 = _6266.y;
            }
            else
            {
                _6260 = _6271.y;
            }
            float _6261;
            if (_6264.z <= 0.040449999272823333740234375)
            {
                _6261 = _6266.z;
            }
            else
            {
                _6261 = _6271.z;
            }
            vec3 _6300 = vec3(ivec3(sign(_6258))) * vec3(_6259, _6260, _6261);
            vec3 _6002 = normalize(-vView.xyz);
            float _6006 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5954 = vec3(0.0);
            vec3 _5955 = vec3(0.0);
            float _5956 = 1.0;
            int _5957 = 0;
            vec3 _6303 = clamp(_8495.xyz, vec3(0.0), vec3(1.0));
            vec3 _6309 = abs(_6303);
            vec3 _6311 = _6309 * vec3(0.077399380505084991455078125);
            vec3 _6316 = pow((_6309 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6304;
            if (_6309.x <= 0.040449999272823333740234375)
            {
                _6304 = _6311.x;
            }
            else
            {
                _6304 = _6316.x;
            }
            float _6305;
            if (_6309.y <= 0.040449999272823333740234375)
            {
                _6305 = _6311.y;
            }
            else
            {
                _6305 = _6316.y;
            }
            float _6306;
            if (_6309.z <= 0.040449999272823333740234375)
            {
                _6306 = _6311.z;
            }
            else
            {
                _6306 = _6316.z;
            }
            vec3 _6345 = vec3(ivec3(sign(_6303))) * vec3(_6304, _6305, _6306);
            float _5958;
            float _6361;
            bool _6365;
            float _6366;
            float _6516;
            bool _6517;
            float _6546;
            bool _6559;
            bool _6561;
            float _6562;
            float _6654;
            bool _6673;
            int _6674;
            float _6675;
            float _6760;
            bool _6761;
            float _6805;
            bool _6806;
            float _6835;
            bool _6876;
            int _6877;
            float _6878;
            float _6963;
            bool _6964;
            float _7008;
            bool _7009;
            float _7038;
            float _7080;
            float _7097;
            bool _7098;
            float _7198;
            float _7220;
            float _7242;
            float _7264;
            float _7286;
            vec4 _7307;
            vec4 _7308;
            vec4 _7309;
            vec4 _7310;
            float _7509;
            float _7583;
            float _7605;
            float _7627;
            float _7644;
            bool _7645;
            float _7745;
            float _7767;
            float _7789;
            float _7811;
            float _7833;
            vec4 _7854;
            vec4 _7855;
            vec4 _7856;
            vec4 _7857;
            float _8056;
            float _8130;
            float _8152;
            float _8174;
            float _8175;
            vec3 _8176;
            vec2 _8404;
            float _8405;
            int _8406;
            float _8407;
            float _8408;
            vec2 _8431;
            float _8432;
            int _8433;
            float _8434;
            float _8435;
            vec4 _8503;
            float _8504;
            float _8505;
            vec4 _8524;
            float _8525;
            float _8526;
            for (;;)
            {
                if (!(_5957 < 10))
                {
                    break;
                }
                if (_5957 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5957].shadow.x > 0.5)
                {
                    do
                    {
                        int _6374 = int(SceneLights_1.gObjectLights.data[_5957].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5957].shadow.y <= 0.0)
                        {
                            _6361 = 1.0;
                            break;
                        }
                        float _6364 = 0.0;
                        if (_6374 == 16)
                        {
                            _6558 = false;
                            do
                            {
                                int _6570 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6364 = 0.0;
                                int _6560 = 0;
                                for (;;)
                                {
                                    bool _6578_ladder_break = false;
                                    do
                                    {
                                        if (!(_6560 < 4))
                                        {
                                            _6578_ladder_break = true;
                                            break;
                                        }
                                        if (_6560 >= _6570)
                                        {
                                            _6578_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6654 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6560].xyz);
                                        }
                                        else
                                        {
                                            _6654 = vView.z;
                                        }
                                        if (_6654 > DeferredShadows_1.gCascadeSplit[_6560])
                                        {
                                            _6561 = true;
                                        }
                                        else
                                        {
                                            int _6682 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6761 = true;
                                                }
                                                else
                                                {
                                                    _6761 = DeferredShadows_1.gCascadeTexel[_6560] <= 0.0;
                                                }
                                                if (_6761)
                                                {
                                                    _6760 = 1.0;
                                                    break;
                                                }
                                                _6760 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6560]);
                                                break;
                                            } while(false);
                                            if (_6682 >= 3)
                                            {
                                                _6673 = _6682 <= 5;
                                            }
                                            else
                                            {
                                                _6673 = false;
                                            }
                                            if (_6673)
                                            {
                                                _6674 = clamp(int(floor((((float(3 + (2 * (_6682 - 3))) * _6760) - 1.0) * 0.5) + 0.5)), 1, _6682 + (-2)) + 2;
                                                _6675 = 1.0;
                                            }
                                            else
                                            {
                                                _6674 = _6682;
                                                _6675 = _6760;
                                            }
                                            do
                                            {
                                                if (_6674 == 1)
                                                {
                                                    _6805 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6674 == 2)
                                                {
                                                    _6806 = true;
                                                }
                                                else
                                                {
                                                    _6806 = _6674 == 6;
                                                }
                                                if (_6806)
                                                {
                                                    _6805 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6674 >= 3)
                                                {
                                                    _6806 = _6674 <= 5;
                                                }
                                                else
                                                {
                                                    _6806 = false;
                                                }
                                                if (_6806)
                                                {
                                                    _6805 = float(_6674 - 3) + 1.5;
                                                    break;
                                                }
                                                _6805 = 0.0;
                                                break;
                                            } while(false);
                                            float _6698 = _6675;
                                            float _6699 = _6805 * _6698;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6835 = max(1.0, _6699);
                                            }
                                            else
                                            {
                                                _6835 = 1.0;
                                            }
                                            vec3 _6707 = vView.xyz + (_2880 * ((SceneLights_1.gObjectLights.data[_5957].shadow.z * _6835) * DeferredShadows_1.gCascadeTexel[_6560]));
                                            int _6849 = _6560 * 4;
                                            vec3 _6875 = (((DeferredShadows_1.gCascadeMatrix.data[_6849].xyz * _6707.x) + (DeferredShadows_1.gCascadeMatrix.data[_6849 + 1].xyz * _6707.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6849 + 2].xyz * _6707.z)) + DeferredShadows_1.gCascadeMatrix.data[_6849 + 3].xyz;
                                            float _6713 = (_6699 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6714 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6716 = 1.0 - _6714;
                                            float _6719 = _6875.z;
                                            _8503 = vec4(_6714, _6714, _6716, _6716);
                                            _8504 = float(_6560);
                                            _8505 = _6719;
                                            _8404 = _6875.xy;
                                            _8405 = DeferredShadows_1.gCascadeParams.z * _6675;
                                            _8406 = _6674;
                                            _8407 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6719 >= 1.0)
                                            {
                                                _6675 = 1.0;
                                            }
                                            else
                                            {
                                                _6675 = -1.0;
                                            }
                                            _8408 = _6675;
                                            float _6737 = _6875.x;
                                            if (_6737 < _6713)
                                            {
                                                _6673 = true;
                                            }
                                            else
                                            {
                                                _6673 = _6875.y < _6713;
                                            }
                                            if (_6673)
                                            {
                                                _6673 = true;
                                            }
                                            else
                                            {
                                                _6673 = _6737 > (1.0 - _6713);
                                            }
                                            if (_6673)
                                            {
                                                _6673 = true;
                                            }
                                            else
                                            {
                                                _6673 = _6875.y > (1.0 - _6713);
                                            }
                                            _6561 = !(!_6673);
                                        }
                                        if (_6561)
                                        {
                                            break;
                                        }
                                        _8524 = _8503;
                                        _8525 = _8504;
                                        _8526 = _8505;
                                        _8431 = _8404;
                                        _8432 = _8405;
                                        _8433 = _8406;
                                        _8434 = _8407;
                                        _8435 = _8408;
                                        if (_6560 > 0)
                                        {
                                            _6562 = DeferredShadows_1.gCascadeSplit[_6560 - 1];
                                        }
                                        else
                                        {
                                            _6562 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6619 = (DeferredShadows_1.gCascadeSplit[_6560] - _6562) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6619 > 0.0)
                                        {
                                            _6562 = clamp((_6654 - (DeferredShadows_1.gCascadeSplit[_6560] - _6619)) / _6619, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6562 = 0.0;
                                        }
                                        _6364 = _6562;
                                        if (_6562 > 0.0)
                                        {
                                            if ((_6560 + 1) >= _6570)
                                            {
                                                _8435 = 1.0;
                                            }
                                            else
                                            {
                                                int _6636 = _6560 + 1;
                                                int _6885 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6964 = true;
                                                    }
                                                    else
                                                    {
                                                        _6964 = DeferredShadows_1.gCascadeTexel[_6636] <= 0.0;
                                                    }
                                                    if (_6964)
                                                    {
                                                        _6963 = 1.0;
                                                        break;
                                                    }
                                                    _6963 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6636]);
                                                    break;
                                                } while(false);
                                                if (_6885 >= 3)
                                                {
                                                    _6876 = _6885 <= 5;
                                                }
                                                else
                                                {
                                                    _6876 = false;
                                                }
                                                if (_6876)
                                                {
                                                    _6877 = clamp(int(floor((((float(3 + (2 * (_6885 - 3))) * _6963) - 1.0) * 0.5) + 0.5)), 1, _6885 + (-2)) + 2;
                                                    _6878 = 1.0;
                                                }
                                                else
                                                {
                                                    _6877 = _6885;
                                                    _6878 = _6963;
                                                }
                                                do
                                                {
                                                    if (_6877 == 1)
                                                    {
                                                        _7008 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6877 == 2)
                                                    {
                                                        _7009 = true;
                                                    }
                                                    else
                                                    {
                                                        _7009 = _6877 == 6;
                                                    }
                                                    if (_7009)
                                                    {
                                                        _7008 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6877 >= 3)
                                                    {
                                                        _7009 = _6877 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7009 = false;
                                                    }
                                                    if (_7009)
                                                    {
                                                        _7008 = float(_6877 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7008 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6901 = _6878;
                                                float _6902 = _7008 * _6901;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7038 = max(1.0, _6902);
                                                }
                                                else
                                                {
                                                    _7038 = 1.0;
                                                }
                                                vec3 _6910 = vView.xyz + (_2880 * ((SceneLights_1.gObjectLights.data[_5957].shadow.z * _7038) * DeferredShadows_1.gCascadeTexel[_6636]));
                                                int _7052 = _6636 * 4;
                                                vec3 _7078 = (((DeferredShadows_1.gCascadeMatrix.data[_7052].xyz * _6910.x) + (DeferredShadows_1.gCascadeMatrix.data[_7052 + 1].xyz * _6910.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7052 + 2].xyz * _6910.z)) + DeferredShadows_1.gCascadeMatrix.data[_7052 + 3].xyz;
                                                float _6916 = (_6902 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6917 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6919 = 1.0 - _6917;
                                                float _6922 = _7078.z;
                                                _8524 = vec4(_6917, _6917, _6919, _6919);
                                                _8525 = float(_6636);
                                                _8526 = _6922;
                                                _8431 = _7078.xy;
                                                _8432 = DeferredShadows_1.gCascadeParams.z * _6878;
                                                _8433 = _6877;
                                                _8434 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6922 >= 1.0)
                                                {
                                                    _6878 = 1.0;
                                                }
                                                else
                                                {
                                                    _6878 = -1.0;
                                                }
                                                _8435 = _6878;
                                                float _6940 = _7078.x;
                                                if (_6940 < _6916)
                                                {
                                                    _6876 = true;
                                                }
                                                else
                                                {
                                                    _6876 = _7078.y < _6916;
                                                }
                                                if (_6876)
                                                {
                                                    _6876 = true;
                                                }
                                                else
                                                {
                                                    _6876 = _6940 > (1.0 - _6916);
                                                }
                                                if (_6876)
                                                {
                                                    _6876 = true;
                                                }
                                                else
                                                {
                                                    _6876 = _7078.y > (1.0 - _6916);
                                                }
                                                if (!(!_6876))
                                                {
                                                    _6364 = 0.0;
                                                }
                                            }
                                        }
                                        _6558 = true;
                                        _6559 = true;
                                        _6578_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6578_ladder_break)
                                    {
                                        break;
                                    }
                                    _6560++;
                                    continue;
                                }
                                if (_6558)
                                {
                                    break;
                                }
                                _6558 = true;
                                _6559 = false;
                                break;
                            } while(false);
                            if (!_6559)
                            {
                                _6361 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6374 < 0)
                            {
                                _6365 = true;
                            }
                            else
                            {
                                _6365 = _6374 >= 16;
                            }
                            if (_6365)
                            {
                                _6361 = 1.0;
                                break;
                            }
                            int _6393 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6393 == 1)
                                {
                                    _6516 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6393 == 2)
                                {
                                    _6517 = true;
                                }
                                else
                                {
                                    _6517 = _6393 == 6;
                                }
                                if (_6517)
                                {
                                    _6516 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6393 >= 3)
                                {
                                    _6517 = _6393 <= 5;
                                }
                                else
                                {
                                    _6517 = false;
                                }
                                if (_6517)
                                {
                                    _6516 = float(_6393 - 3) + 1.5;
                                    break;
                                }
                                _6516 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6546 = max(1.0, _6516);
                            }
                            else
                            {
                                _6546 = 1.0;
                            }
                            vec3 _6406 = vView.xyz + (_2880 * ((SceneLights_1.gObjectLights.data[_5957].shadow.z * _6546) * length(SceneLights_1.gObjectLights.data[_5957].position.xyz - vView.xyz)));
                            int _6407 = _6374 * 4;
                            vec4 _6429 = (((DeferredShadows_1.gShadowMatrix.data[_6407] * _6406.x) + (DeferredShadows_1.gShadowMatrix.data[_6407 + 1] * _6406.y)) + (DeferredShadows_1.gShadowMatrix.data[_6407 + 2] * _6406.z)) + DeferredShadows_1.gShadowMatrix.data[_6407 + 3];
                            float _6430 = _6429.w;
                            if (_6430 <= 0.0)
                            {
                                _6361 = 1.0;
                                break;
                            }
                            vec3 _6436 = _6429.xyz / vec3(_6430);
                            float _6441 = _6436.z;
                            if (_6441 >= 1.0)
                            {
                                _6365 = true;
                            }
                            else
                            {
                                _6365 = _6436.x < DeferredShadows_1.gShadowRect.data[_6374].x;
                            }
                            if (_6365)
                            {
                                _6365 = true;
                            }
                            else
                            {
                                _6365 = _6436.y < DeferredShadows_1.gShadowRect.data[_6374].y;
                            }
                            if (_6365)
                            {
                                _6365 = true;
                            }
                            else
                            {
                                _6365 = _6436.x > DeferredShadows_1.gShadowRect.data[_6374].z;
                            }
                            if (_6365)
                            {
                                _6365 = true;
                            }
                            else
                            {
                                _6365 = _6436.y > DeferredShadows_1.gShadowRect.data[_6374].w;
                            }
                            if (_6365)
                            {
                                _6361 = 1.0;
                                break;
                            }
                            float _6475 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6483 = vec4(DeferredShadows_1.gShadowRect.data[_6374].xy + vec2(_6475), DeferredShadows_1.gShadowRect.data[_6374].zw - vec2(_6475));
                            _8503 = _6483;
                            _8504 = -1.0;
                            _8505 = _6441;
                            vec2 _6486 = _6436.xy;
                            _8404 = _6486;
                            _8405 = DeferredShadows_1.gShadowParams.x;
                            _8406 = _6393;
                            _8407 = DeferredShadows_1.gShadowParams.z;
                            _8408 = -1.0;
                            _8524 = _6483;
                            _8525 = -1.0;
                            _8526 = _6441;
                            _8431 = _6486;
                            _8432 = DeferredShadows_1.gShadowParams.x;
                            _8433 = _6393;
                            _8434 = DeferredShadows_1.gShadowParams.z;
                            _8435 = -1.0;
                        }
                        do
                        {
                            if (_8408 >= 0.0)
                            {
                                _7080 = _8408;
                                break;
                            }
                            do
                            {
                                if (_8406 == 1)
                                {
                                    float _7107 = _8407 * _8405;
                                    float _7108 = _7107 * 0.5;
                                    float _7109 = _7107 * (-0.5);
                                    do
                                    {
                                        vec2 _7205 = clamp(_8404 + vec2(_7109), _8503.xy, _8503.zw);
                                        if (_8504 < 0.0)
                                        {
                                            _7198 = texture(tex8, vec3(_7205, _8505));
                                            break;
                                        }
                                        _7198 = texture(tex9, vec4(vec3(_7205, _8504), _8505));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7227 = clamp(_8404 + vec2(_7108, _7109), _8503.xy, _8503.zw);
                                        if (_8504 < 0.0)
                                        {
                                            _7220 = texture(tex8, vec3(_7227, _8505));
                                            break;
                                        }
                                        _7220 = texture(tex9, vec4(vec3(_7227, _8504), _8505));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7249 = clamp(_8404 + vec2(_7109, _7108), _8503.xy, _8503.zw);
                                        if (_8504 < 0.0)
                                        {
                                            _7242 = texture(tex8, vec3(_7249, _8505));
                                            break;
                                        }
                                        _7242 = texture(tex9, vec4(vec3(_7249, _8504), _8505));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7271 = clamp(_8404 + vec2(_7108), _8503.xy, _8503.zw);
                                        if (_8504 < 0.0)
                                        {
                                            _7264 = texture(tex8, vec3(_7271, _8505));
                                            break;
                                        }
                                        _7264 = texture(tex9, vec4(vec3(_7271, _8504), _8505));
                                        break;
                                    } while(false);
                                    _7097 = (((_7198 + _7220) + _7242) + _7264) * 0.25;
                                    break;
                                }
                                if (_8406 == 2)
                                {
                                    int _7099 = -1;
                                    float _7100 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7099 <= 1))
                                        {
                                            break;
                                        }
                                        int _7101 = -1;
                                        for (;;)
                                        {
                                            if (!(_7101 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7293 = clamp(_8404 + (vec2(float(_7101), float(_7099)) * (_8407 * _8405)), _8503.xy, _8503.zw);
                                                if (_8504 < 0.0)
                                                {
                                                    _7286 = texture(tex8, vec3(_7293, _8505));
                                                    break;
                                                }
                                                _7286 = texture(tex9, vec4(vec3(_7293, _8504), _8505));
                                                break;
                                            } while(false);
                                            _7101++;
                                            _7100 += _7286;
                                            continue;
                                        }
                                        _7099++;
                                        continue;
                                    }
                                    _7097 = _7100 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8406 >= 3)
                                {
                                    _7098 = _8406 <= 5;
                                }
                                else
                                {
                                    _7098 = false;
                                }
                                if (_7098)
                                {
                                    int _7180 = 3 + (2 * (_8406 - 3));
                                    vec2 _7319 = (_8404 / vec2(_8405)) + vec2(0.5);
                                    vec2 _7320 = floor(_7319);
                                    vec2 _7321 = _7319 - _7320;
                                    vec2 _7324 = (_7320 - vec2(0.5)) * _8405;
                                    float _7325 = _7321.x;
                                    if (_7180 == 3)
                                    {
                                        float _7440 = 2.0 * _7325;
                                        float _7441 = 3.0 - _7440;
                                        float _7442 = 1.0 + _7440;
                                        _7307 = vec4(_7441, _7442, 0.0, 0.0);
                                        _7308 = vec4(((2.0 - _7325) / _7441) - 1.0, (_7325 / _7442) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7180 == 5)
                                        {
                                            float _7425 = 3.0 * _7325;
                                            float _7426 = 4.0 - _7425;
                                            float _7427 = 1.0 + _7425;
                                            _7307 = vec4(_7426, 7.0, _7427, 0.0);
                                            _7308 = vec4(((3.0 - (2.0 * _7325)) / _7426) - 2.0, (3.0 + _7325) * 0.14285714924335479736328125, (_7325 / _7427) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7399 = 5.0 * _7325;
                                            float _7400 = _7399 - 6.0;
                                            float _7401 = 11.0 * _7325;
                                            float _7402 = _7401 - 28.0;
                                            float _7404 = (-17.0) - _7401;
                                            float _7406 = (-1.0) - _7399;
                                            _7307 = vec4(_7400, _7402, _7404, _7406);
                                            float _7408 = 4.0 * _7325;
                                            _7308 = vec4(((_7408 - 5.0) / _7400) - 3.0, ((_7408 - 16.0) / _7402) - 1.0, (((-5.0) - (7.0 * _7325)) / _7404) + 1.0, ((-_7325) / _7406) + 3.0);
                                        }
                                    }
                                    float _7327 = _7321.y;
                                    if (_7180 == 3)
                                    {
                                        float _7497 = 2.0 * _7327;
                                        float _7498 = 3.0 - _7497;
                                        float _7499 = 1.0 + _7497;
                                        _7309 = vec4(_7498, _7499, 0.0, 0.0);
                                        _7310 = vec4(((2.0 - _7327) / _7498) - 1.0, (_7327 / _7499) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7180 == 5)
                                        {
                                            float _7482 = 3.0 * _7327;
                                            float _7483 = 4.0 - _7482;
                                            float _7484 = 1.0 + _7482;
                                            _7309 = vec4(_7483, 7.0, _7484, 0.0);
                                            _7310 = vec4(((3.0 - (2.0 * _7327)) / _7483) - 2.0, (3.0 + _7327) * 0.14285714924335479736328125, (_7327 / _7484) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7456 = 5.0 * _7327;
                                            float _7457 = _7456 - 6.0;
                                            float _7458 = 11.0 * _7327;
                                            float _7459 = _7458 - 28.0;
                                            float _7461 = (-17.0) - _7458;
                                            float _7463 = (-1.0) - _7456;
                                            _7309 = vec4(_7457, _7459, _7461, _7463);
                                            float _7465 = 4.0 * _7327;
                                            _7310 = vec4(((_7465 - 5.0) / _7457) - 3.0, ((_7465 - 16.0) / _7459) - 1.0, (((-5.0) - (7.0 * _7327)) / _7461) + 1.0, ((-_7327) / _7463) + 3.0);
                                        }
                                    }
                                    int _7330 = (_7180 / 2) + 1;
                                    int _7311 = 0;
                                    float _7312 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7311 < 4))
                                        {
                                            break;
                                        }
                                        if (_7311 >= _7330)
                                        {
                                            break;
                                        }
                                        int _7313 = 0;
                                        for (;;)
                                        {
                                            if (!(_7313 < 4))
                                            {
                                                break;
                                            }
                                            if (_7313 >= _7330)
                                            {
                                                break;
                                            }
                                            int _7355 = _7313;
                                            do
                                            {
                                                vec2 _7516 = clamp(_7324 + (vec2(_7308[_7355], _7310[_7311]) * _8405), _8503.xy, _8503.zw);
                                                if (_8504 < 0.0)
                                                {
                                                    _7509 = texture(tex8, vec3(_7516, _8505));
                                                    break;
                                                }
                                                _7509 = texture(tex9, vec4(vec3(_7516, _8504), _8505));
                                                break;
                                            } while(false);
                                            _7313++;
                                            _7312 += ((_7307[_7355] * _7309[_7311]) * _7509);
                                            continue;
                                        }
                                        _7311++;
                                        continue;
                                    }
                                    _7097 = _7312 / (dot(_7307, vec4(1.0)) * dot(_7309, vec4(1.0)));
                                    break;
                                }
                                if (_8406 == 6)
                                {
                                    int _7190 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7191 = _8407 * _8405;
                                    float _7535 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7530 = 0;
                                    float _7531 = 0.0;
                                    float _7536 = float(_7190);
                                    for (;;)
                                    {
                                        if (!(_7530 < 32))
                                        {
                                            break;
                                        }
                                        if (_7530 >= _7190)
                                        {
                                            break;
                                        }
                                        float _7557 = (float(_7530) * 2.3999631404876708984375) + _7535;
                                        do
                                        {
                                            vec2 _7590 = clamp(_8404 + (vec2(cos(_7557), sin(_7557)) * (sqrt((float(_7530) + 0.5) / _7536) * _7191)), _8503.xy, _8503.zw);
                                            if (_8504 < 0.0)
                                            {
                                                _7583 = texture(tex8, vec3(_7590, _8505));
                                                break;
                                            }
                                            _7583 = texture(tex9, vec4(vec3(_7590, _8504), _8505));
                                            break;
                                        } while(false);
                                        _7530++;
                                        _7531 += _7583;
                                        continue;
                                    }
                                    _7097 = _7531 / _7536;
                                    break;
                                }
                                do
                                {
                                    vec2 _7612 = clamp(_8404, _8503.xy, _8503.zw);
                                    if (_8504 < 0.0)
                                    {
                                        _7605 = texture(tex8, vec3(_7612, _8505));
                                        break;
                                    }
                                    _7605 = texture(tex9, vec4(vec3(_7612, _8504), _8505));
                                    break;
                                } while(false);
                                _7097 = _7605;
                                break;
                            } while(false);
                            _7080 = _7097;
                            break;
                        } while(false);
                        if (_6364 > 0.0)
                        {
                            do
                            {
                                if (_8435 >= 0.0)
                                {
                                    _7627 = _8435;
                                    break;
                                }
                                do
                                {
                                    if (_8433 == 1)
                                    {
                                        float _7654 = _8434 * _8432;
                                        float _7655 = _7654 * 0.5;
                                        float _7656 = _7654 * (-0.5);
                                        do
                                        {
                                            vec2 _7752 = clamp(_8431 + vec2(_7656), _8524.xy, _8524.zw);
                                            if (_8525 < 0.0)
                                            {
                                                _7745 = texture(tex8, vec3(_7752, _8526));
                                                break;
                                            }
                                            _7745 = texture(tex9, vec4(vec3(_7752, _8525), _8526));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7774 = clamp(_8431 + vec2(_7655, _7656), _8524.xy, _8524.zw);
                                            if (_8525 < 0.0)
                                            {
                                                _7767 = texture(tex8, vec3(_7774, _8526));
                                                break;
                                            }
                                            _7767 = texture(tex9, vec4(vec3(_7774, _8525), _8526));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7796 = clamp(_8431 + vec2(_7656, _7655), _8524.xy, _8524.zw);
                                            if (_8525 < 0.0)
                                            {
                                                _7789 = texture(tex8, vec3(_7796, _8526));
                                                break;
                                            }
                                            _7789 = texture(tex9, vec4(vec3(_7796, _8525), _8526));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7818 = clamp(_8431 + vec2(_7655), _8524.xy, _8524.zw);
                                            if (_8525 < 0.0)
                                            {
                                                _7811 = texture(tex8, vec3(_7818, _8526));
                                                break;
                                            }
                                            _7811 = texture(tex9, vec4(vec3(_7818, _8525), _8526));
                                            break;
                                        } while(false);
                                        _7644 = (((_7745 + _7767) + _7789) + _7811) * 0.25;
                                        break;
                                    }
                                    if (_8433 == 2)
                                    {
                                        int _7646 = -1;
                                        float _7647 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7646 <= 1))
                                            {
                                                break;
                                            }
                                            int _7648 = -1;
                                            for (;;)
                                            {
                                                if (!(_7648 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7840 = clamp(_8431 + (vec2(float(_7648), float(_7646)) * (_8434 * _8432)), _8524.xy, _8524.zw);
                                                    if (_8525 < 0.0)
                                                    {
                                                        _7833 = texture(tex8, vec3(_7840, _8526));
                                                        break;
                                                    }
                                                    _7833 = texture(tex9, vec4(vec3(_7840, _8525), _8526));
                                                    break;
                                                } while(false);
                                                _7648++;
                                                _7647 += _7833;
                                                continue;
                                            }
                                            _7646++;
                                            continue;
                                        }
                                        _7644 = _7647 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8433 >= 3)
                                    {
                                        _7645 = _8433 <= 5;
                                    }
                                    else
                                    {
                                        _7645 = false;
                                    }
                                    if (_7645)
                                    {
                                        int _7727 = 3 + (2 * (_8433 - 3));
                                        vec2 _7866 = (_8431 / vec2(_8432)) + vec2(0.5);
                                        vec2 _7867 = floor(_7866);
                                        vec2 _7868 = _7866 - _7867;
                                        vec2 _7871 = (_7867 - vec2(0.5)) * _8432;
                                        float _7872 = _7868.x;
                                        if (_7727 == 3)
                                        {
                                            float _7987 = 2.0 * _7872;
                                            float _7988 = 3.0 - _7987;
                                            float _7989 = 1.0 + _7987;
                                            _7854 = vec4(_7988, _7989, 0.0, 0.0);
                                            _7855 = vec4(((2.0 - _7872) / _7988) - 1.0, (_7872 / _7989) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7727 == 5)
                                            {
                                                float _7972 = 3.0 * _7872;
                                                float _7973 = 4.0 - _7972;
                                                float _7974 = 1.0 + _7972;
                                                _7854 = vec4(_7973, 7.0, _7974, 0.0);
                                                _7855 = vec4(((3.0 - (2.0 * _7872)) / _7973) - 2.0, (3.0 + _7872) * 0.14285714924335479736328125, (_7872 / _7974) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7946 = 5.0 * _7872;
                                                float _7947 = _7946 - 6.0;
                                                float _7948 = 11.0 * _7872;
                                                float _7949 = _7948 - 28.0;
                                                float _7951 = (-17.0) - _7948;
                                                float _7953 = (-1.0) - _7946;
                                                _7854 = vec4(_7947, _7949, _7951, _7953);
                                                float _7955 = 4.0 * _7872;
                                                _7855 = vec4(((_7955 - 5.0) / _7947) - 3.0, ((_7955 - 16.0) / _7949) - 1.0, (((-5.0) - (7.0 * _7872)) / _7951) + 1.0, ((-_7872) / _7953) + 3.0);
                                            }
                                        }
                                        float _7874 = _7868.y;
                                        if (_7727 == 3)
                                        {
                                            float _8044 = 2.0 * _7874;
                                            float _8045 = 3.0 - _8044;
                                            float _8046 = 1.0 + _8044;
                                            _7856 = vec4(_8045, _8046, 0.0, 0.0);
                                            _7857 = vec4(((2.0 - _7874) / _8045) - 1.0, (_7874 / _8046) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7727 == 5)
                                            {
                                                float _8029 = 3.0 * _7874;
                                                float _8030 = 4.0 - _8029;
                                                float _8031 = 1.0 + _8029;
                                                _7856 = vec4(_8030, 7.0, _8031, 0.0);
                                                _7857 = vec4(((3.0 - (2.0 * _7874)) / _8030) - 2.0, (3.0 + _7874) * 0.14285714924335479736328125, (_7874 / _8031) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8003 = 5.0 * _7874;
                                                float _8004 = _8003 - 6.0;
                                                float _8005 = 11.0 * _7874;
                                                float _8006 = _8005 - 28.0;
                                                float _8008 = (-17.0) - _8005;
                                                float _8010 = (-1.0) - _8003;
                                                _7856 = vec4(_8004, _8006, _8008, _8010);
                                                float _8012 = 4.0 * _7874;
                                                _7857 = vec4(((_8012 - 5.0) / _8004) - 3.0, ((_8012 - 16.0) / _8006) - 1.0, (((-5.0) - (7.0 * _7874)) / _8008) + 1.0, ((-_7874) / _8010) + 3.0);
                                            }
                                        }
                                        int _7877 = (_7727 / 2) + 1;
                                        int _7858 = 0;
                                        float _7859 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7858 < 4))
                                            {
                                                break;
                                            }
                                            if (_7858 >= _7877)
                                            {
                                                break;
                                            }
                                            int _7860 = 0;
                                            for (;;)
                                            {
                                                if (!(_7860 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7860 >= _7877)
                                                {
                                                    break;
                                                }
                                                int _7902 = _7860;
                                                do
                                                {
                                                    vec2 _8063 = clamp(_7871 + (vec2(_7855[_7902], _7857[_7858]) * _8432), _8524.xy, _8524.zw);
                                                    if (_8525 < 0.0)
                                                    {
                                                        _8056 = texture(tex8, vec3(_8063, _8526));
                                                        break;
                                                    }
                                                    _8056 = texture(tex9, vec4(vec3(_8063, _8525), _8526));
                                                    break;
                                                } while(false);
                                                _7860++;
                                                _7859 += ((_7854[_7902] * _7856[_7858]) * _8056);
                                                continue;
                                            }
                                            _7858++;
                                            continue;
                                        }
                                        _7644 = _7859 / (dot(_7854, vec4(1.0)) * dot(_7856, vec4(1.0)));
                                        break;
                                    }
                                    if (_8433 == 6)
                                    {
                                        int _7737 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7738 = _8434 * _8432;
                                        float _8082 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8077 = 0;
                                        float _8078 = 0.0;
                                        float _8083 = float(_7737);
                                        for (;;)
                                        {
                                            if (!(_8077 < 32))
                                            {
                                                break;
                                            }
                                            if (_8077 >= _7737)
                                            {
                                                break;
                                            }
                                            float _8104 = (float(_8077) * 2.3999631404876708984375) + _8082;
                                            do
                                            {
                                                vec2 _8137 = clamp(_8431 + (vec2(cos(_8104), sin(_8104)) * (sqrt((float(_8077) + 0.5) / _8083) * _7738)), _8524.xy, _8524.zw);
                                                if (_8525 < 0.0)
                                                {
                                                    _8130 = texture(tex8, vec3(_8137, _8526));
                                                    break;
                                                }
                                                _8130 = texture(tex9, vec4(vec3(_8137, _8525), _8526));
                                                break;
                                            } while(false);
                                            _8077++;
                                            _8078 += _8130;
                                            continue;
                                        }
                                        _7644 = _8078 / _8083;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8159 = clamp(_8431, _8524.xy, _8524.zw);
                                        if (_8525 < 0.0)
                                        {
                                            _8152 = texture(tex8, vec3(_8159, _8526));
                                            break;
                                        }
                                        _8152 = texture(tex9, vec4(vec3(_8159, _8525), _8526));
                                        break;
                                    } while(false);
                                    _7644 = _8152;
                                    break;
                                } while(false);
                                _7627 = _7644;
                                break;
                            } while(false);
                            _6366 = mix(_7080, _7627, _6364);
                        }
                        else
                        {
                            _6366 = _7080;
                        }
                        _6361 = mix(1.0, _6366, SceneLights_1.gObjectLights.data[_5957].shadow.y);
                        break;
                    } while(false);
                    _5958 = _6361;
                }
                else
                {
                    _5958 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5957].shadow.x + 0.5) - 1) == 16)
                {
                    _5956 = _5958;
                }
                do
                {
                    int _8181 = int(SceneLights_1.gObjectLights.data[_5957].color.w);
                    if (_8181 == 3)
                    {
                        _8176 = -SceneLights_1.gObjectLights.data[_5957].direction.xyz;
                        _8174 = 0.0;
                        _8175 = 1.0;
                    }
                    else
                    {
                        vec3 _8186 = SceneLights_1.gObjectLights.data[_5957].position.xyz - vView.xyz;
                        float _8188 = max(length(_8186), 9.9999999747524270787835121154785e-07);
                        if (_8188 >= SceneLights_1.gObjectLights.data[_5957].position.w)
                        {
                            break;
                        }
                        vec3 _8194 = _8186 / vec3(_8188);
                        float _8195 = _8188 / SceneLights_1.gObjectLights.data[_5957].position.w;
                        float _8200 = clamp(1.0 - (((_8195 * _8195) * _8195) * _8195), 0.0, 1.0);
                        float _8212 = (_8200 * _8200) / max((SceneLights_1.gObjectLights.data[_5957].attenuation.x + (SceneLights_1.gObjectLights.data[_5957].attenuation.y * _8188)) + ((SceneLights_1.gObjectLights.data[_5957].attenuation.z * _8188) * _8188), 9.9999999747524270787835121154785e-07);
                        if (_8181 == 2)
                        {
                            float _8254 = dot(-_8194, SceneLights_1.gObjectLights.data[_5957].direction.xyz);
                            if (_8254 <= SceneLights_1.gObjectLights.data[_5957].spot.y)
                            {
                                break;
                            }
                            if (_8254 < SceneLights_1.gObjectLights.data[_5957].spot.x)
                            {
                                _8175 = _8212 * pow(max((_8254 - SceneLights_1.gObjectLights.data[_5957].spot.y) / max(SceneLights_1.gObjectLights.data[_5957].spot.x - SceneLights_1.gObjectLights.data[_5957].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5957].direction.w);
                            }
                            else
                            {
                                _8175 = _8212;
                            }
                            _8174 = 0.0;
                        }
                        else
                        {
                            if (_8181 == 4)
                            {
                                vec3 _8219 = -_8186;
                                float _8222 = dot(_8219, SceneLights_1.gObjectLights.data[_5957].direction.xyz);
                                if (_8222 <= SceneLights_1.gObjectLights.data[_5957].attenuation.w)
                                {
                                    break;
                                }
                                float _8234 = sqrt(SceneLights_1.gObjectLights.data[_5957].attenuation.w * 0.5);
                                if (_8234 > 0.0)
                                {
                                    _8174 = smoothstep(SceneLights_1.gObjectLights.data[_5957].attenuation.w, SceneLights_1.gObjectLights.data[_5957].attenuation.w + _8234, _8222);
                                }
                                else
                                {
                                    _8174 = 1.0;
                                }
                                float _8242 = dot(_8219, cross(SceneLights_1.gObjectLights.data[_5957].direction.xyz, SceneLights_1.gObjectLights.data[_5957].up.xyz) * SceneLights_1.gObjectLights.data[_5957].up.w) / _8222;
                                float _8244 = dot(_8219, SceneLights_1.gObjectLights.data[_5957].up.xyz) / _8222;
                                float _8325 = SceneLights_1.gObjectLights.data[_5957].beam.y + (SceneLights_1.gObjectLights.data[_5957].beam.w * clamp(_8242 / SceneLights_1.gObjectLights.data[_5957].shape.z, 0.0, 1.0));
                                float _8331 = 1.0 - smoothstep(_8325 - SceneLights_1.gObjectLights.data[_5957].spot.w, _8325 + SceneLights_1.gObjectLights.data[_5957].spot.w, _8244);
                                float _8334 = -_8244;
                                float _8342 = SceneLights_1.gObjectLights.data[_5957].spot.y / max(abs(_8244 - SceneLights_1.gObjectLights.data[_5957].spot.x), SceneLights_1.gObjectLights.data[_5957].spot.y);
                                float _8246 = _8174;
                                _8174 = max(0.0, SceneLights_1.gObjectLights.data[_5957].direction.w);
                                _8175 = _8212 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5957].shape.x, SceneLights_1.gObjectLights.data[_5957].beam.x, abs(_8242))) * _8331) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5957].shape.y, SceneLights_1.gObjectLights.data[_5957].beam.z, _8334))) * mix(SceneLights_1.gObjectLights.data[_5957].shape.w, 1.0, _8342 * _8342), SceneLights_1.gObjectLights.data[_5957].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_5957].halo.y, abs(_8242))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_5957].halo.y, _8334))) * _8331)) * _8246);
                            }
                            else
                            {
                                _8174 = 0.0;
                                _8175 = _8212;
                            }
                        }
                        _8176 = _8194;
                    }
                    float _8280 = _8175 * _5958;
                    float _8282 = dot(_2880, _8176);
                    float _8287 = (_8282 + _8174) / (1.0 + _8174);
                    if (_8287 <= 0.0)
                    {
                        break;
                    }
                    _5954 += ((SceneLights_1.gObjectLights.data[_5957].color.xyz * _8287) * _8280);
                    if (_8282 <= 0.0)
                    {
                        break;
                    }
                    _5955 += ((SceneLights_1.gObjectLights.data[_5957].color.xyz * pow(max(dot(_2880, normalize(_8176 + _6002)), 0.0), _6006)) * _8280);
                    break;
                } while(false);
                _5957++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5958 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5958 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5953 = max(_6345 - (_6300 * ((1.0 - _5956) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5953 = _6345;
            }
            _5953 = (_5953 + (max(_6255 - _6300, vec3(0.0)) * min(_5954, vec3(1.0)))) + min(_5955 * _5958, vec3(1.0));
        }
        else
        {
            _5953 = _6255;
        }
        vec3 _8366 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8368 = _8366 * vec3(0.077399380505084991455078125);
        vec3 _8373 = pow((_8366 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8361;
        if (_8366.x <= 0.040449999272823333740234375)
        {
            _8361 = _8368.x;
        }
        else
        {
            _8361 = _8373.x;
        }
        float _8362;
        if (_8366.y <= 0.040449999272823333740234375)
        {
            _8362 = _8368.y;
        }
        else
        {
            _8362 = _8373.y;
        }
        float _8363;
        if (_8366.z <= 0.040449999272823333740234375)
        {
            _8363 = _8368.z;
        }
        else
        {
            _8363 = _8373.z;
        }
        _5952 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8361, _8362, _8363), _5953, vec3(_6101)), _8493.w);
        break;
    } while(false);
    rhi_FragColor = _5952;
}

