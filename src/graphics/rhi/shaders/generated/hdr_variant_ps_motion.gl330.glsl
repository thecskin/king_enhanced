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
    bool _6605 = false;
    vec3 _2959 = dFdx(vView.xyz);
    vec3 _2962 = dFdy(vView.xyz);
    vec3 _2934 = normalize(cross(_2959, _2962));
    vec3 _2928;
    if (dot(_2934, vView.xyz) > 0.0)
    {
        _2928 = -_2934;
    }
    else
    {
        _2928 = _2934;
    }
    float _2941 = length(vNormal.xyz);
    if (_2941 > 9.9999999747524270787835121154785e-07)
    {
        _2928 = vNormal.xyz / vec3(_2941);
    }
    else
    {
        _2928 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2928, _2928) < (-0.89999997615814208984375))
    {
        _2928 = -_2928;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2964;
    do
    {
        int _2965;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2965 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2965 = -1;
        }
        bool _2966;
        if (_2965 >= 0)
        {
            _2966 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2966 = false;
        }
        if (_2966)
        {
            float _3000 = (SceneMaterial_1.gMatParams.z * float(_2965)) * 0.0039215688593685626983642578125;
            float _2967;
            if (_3000 > 0.9900000095367431640625)
            {
                _2967 = 1.0;
            }
            else
            {
                _2967 = _3000;
            }
            _2964 = _2967;
            break;
        }
        _2964 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2964);
    bool _3025 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3026 = STAGES > 0;
    vec4 _3012;
    if (_3026)
    {
        if (S0_TEX != 0)
        {
            vec2 _3210;
            if (S0_UV == 1)
            {
                _3210 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3210 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3210 = vUv3;
                    }
                    else
                    {
                        _3210 = vUv0;
                    }
                }
            }
            _3012 = texture(tex0, _3210);
        }
        else
        {
            _3012 = vec4(1.0);
        }
    }
    else
    {
        _3012 = vec4(1.0);
    }
    bool _3038 = STAGES > 1;
    vec4 _3013;
    vec2 _3014;
    if (_3038)
    {
        if (S1_TEX != 0)
        {
            vec2 _3230;
            if (S1_UV == 1)
            {
                _3230 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3230 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3230 = vUv3;
                    }
                    else
                    {
                        _3230 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3250;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3269 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3272 = cos(_3269) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3274 = sin(_3269) * SceneMaterial_1.gStageBump.data[0].x;
                        _3250 = vec4(_3272, _3274, -_3274, _3272);
                    }
                    else
                    {
                        _3250 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3286 = ((_3012.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3288 = _3286.x;
                    float _3291 = _3286.y;
                    _3014 = _3230 + vec2((_3250.x * _3288) + (_3250.z * _3291), (_3250.y * _3288) + (_3250.w * _3291));
                }
                else
                {
                    _3014 = _3230;
                }
            }
            else
            {
                _3014 = _3230;
            }
            _3013 = texture(tex1, _3014);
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
    bool _3063 = STAGES > 2;
    vec4 _3015;
    if (_3063)
    {
        if (S2_TEX != 0)
        {
            vec2 _3300;
            if (S2_UV == 1)
            {
                _3300 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3300 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3300 = vUv3;
                    }
                    else
                    {
                        _3300 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3320;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3339 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3342 = cos(_3339) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3344 = sin(_3339) * SceneMaterial_1.gStageBump.data[1].x;
                        _3320 = vec4(_3342, _3344, -_3344, _3342);
                    }
                    else
                    {
                        _3320 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3356 = ((_3013.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3358 = _3356.x;
                    float _3361 = _3356.y;
                    _3014 = _3300 + vec2((_3320.x * _3358) + (_3320.z * _3361), (_3320.y * _3358) + (_3320.w * _3361));
                }
                else
                {
                    _3014 = _3300;
                }
            }
            else
            {
                _3014 = _3300;
            }
            _3015 = texture(tex2, _3014);
        }
        else
        {
            _3015 = vec4(1.0);
        }
    }
    else
    {
        _3015 = vec4(1.0);
    }
    bool _3088 = STAGES > 3;
    vec4 _3016;
    if (_3088)
    {
        if (S3_TEX != 0)
        {
            vec2 _3370;
            if (S3_UV == 1)
            {
                _3370 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3370 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3370 = vUv3;
                    }
                    else
                    {
                        _3370 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3390;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3409 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3412 = cos(_3409) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3414 = sin(_3409) * SceneMaterial_1.gStageBump.data[2].x;
                        _3390 = vec4(_3412, _3414, -_3414, _3412);
                    }
                    else
                    {
                        _3390 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3426 = ((_3015.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3428 = _3426.x;
                    float _3431 = _3426.y;
                    _3014 = _3370 + vec2((_3390.x * _3428) + (_3390.z * _3431), (_3390.y * _3428) + (_3390.w * _3431));
                }
                else
                {
                    _3014 = _3370;
                }
            }
            else
            {
                _3014 = _3370;
            }
            _3016 = texture(tex3, _3014);
        }
        else
        {
            _3016 = vec4(1.0);
        }
    }
    else
    {
        _3016 = vec4(1.0);
    }
    if (_3026)
    {
        if (S0_TEX == 2)
        {
            if (_3012.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3038)
    {
        if (S1_TEX == 2)
        {
            if (_3013.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3063)
    {
        if (S2_TEX == 2)
        {
            if (_3015.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3088)
    {
        if (S3_TEX == 2)
        {
            if (_3016.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3017;
    if (_3025)
    {
        _3017 = S0_COLOR_OP != 22;
    }
    else
    {
        _3017 = false;
    }
    vec4 _3440;
    if (_3017)
    {
        vec3 _3489 = clamp(_3012.xyz, vec3(0.0), vec3(1.0));
        vec3 _3457 = _3489 * 12.9200000762939453125;
        vec3 _3461 = (pow(_3489, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3451;
        if (_3489.x <= 0.003130800090730190277099609375)
        {
            _3451 = _3457.x;
        }
        else
        {
            _3451 = _3461.x;
        }
        float _3452;
        if (_3489.y <= 0.003130800090730190277099609375)
        {
            _3452 = _3457.y;
        }
        else
        {
            _3452 = _3461.y;
        }
        float _3453;
        if (_3489.z <= 0.003130800090730190277099609375)
        {
            _3453 = _3457.z;
        }
        else
        {
            _3453 = _3461.z;
        }
        _3440 = vec4(vec3(_3451, _3452, _3453), _3012.w);
    }
    else
    {
        _3440 = _3012;
    }
    bool _3490;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3490 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3490 = false;
    }
    vec4 _3491;
    if (_3490)
    {
        _3491 = vec4(0.0, 0.0, 0.0, _3440.w);
    }
    else
    {
        _3491 = _3440;
    }
    if (_3025)
    {
        _3017 = S1_COLOR_OP != 22;
    }
    else
    {
        _3017 = false;
    }
    vec4 _3518;
    if (_3017)
    {
        vec3 _3567 = clamp(_3013.xyz, vec3(0.0), vec3(1.0));
        vec3 _3535 = _3567 * 12.9200000762939453125;
        vec3 _3539 = (pow(_3567, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3529;
        if (_3567.x <= 0.003130800090730190277099609375)
        {
            _3529 = _3535.x;
        }
        else
        {
            _3529 = _3539.x;
        }
        float _3530;
        if (_3567.y <= 0.003130800090730190277099609375)
        {
            _3530 = _3535.y;
        }
        else
        {
            _3530 = _3539.y;
        }
        float _3531;
        if (_3567.z <= 0.003130800090730190277099609375)
        {
            _3531 = _3535.z;
        }
        else
        {
            _3531 = _3539.z;
        }
        _3518 = vec4(vec3(_3529, _3530, _3531), _3013.w);
    }
    else
    {
        _3518 = _3013;
    }
    bool _3568;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3568 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3568 = false;
    }
    vec4 _3569;
    if (_3568)
    {
        _3569 = vec4(0.0, 0.0, 0.0, _3518.w);
    }
    else
    {
        _3569 = _3518;
    }
    if (_3025)
    {
        _3017 = S2_COLOR_OP != 22;
    }
    else
    {
        _3017 = false;
    }
    vec4 _3596;
    if (_3017)
    {
        vec3 _3645 = clamp(_3015.xyz, vec3(0.0), vec3(1.0));
        vec3 _3613 = _3645 * 12.9200000762939453125;
        vec3 _3617 = (pow(_3645, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3607;
        if (_3645.x <= 0.003130800090730190277099609375)
        {
            _3607 = _3613.x;
        }
        else
        {
            _3607 = _3617.x;
        }
        float _3608;
        if (_3645.y <= 0.003130800090730190277099609375)
        {
            _3608 = _3613.y;
        }
        else
        {
            _3608 = _3617.y;
        }
        float _3609;
        if (_3645.z <= 0.003130800090730190277099609375)
        {
            _3609 = _3613.z;
        }
        else
        {
            _3609 = _3617.z;
        }
        _3596 = vec4(vec3(_3607, _3608, _3609), _3015.w);
    }
    else
    {
        _3596 = _3015;
    }
    bool _3646;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3646 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3646 = false;
    }
    vec4 _3647;
    if (_3646)
    {
        _3647 = vec4(0.0, 0.0, 0.0, _3596.w);
    }
    else
    {
        _3647 = _3596;
    }
    vec4 _3674;
    if (_3025)
    {
        vec3 _3723 = clamp(_3016.xyz, vec3(0.0), vec3(1.0));
        vec3 _3691 = _3723 * 12.9200000762939453125;
        vec3 _3695 = (pow(_3723, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3685;
        if (_3723.x <= 0.003130800090730190277099609375)
        {
            _3685 = _3691.x;
        }
        else
        {
            _3685 = _3695.x;
        }
        float _3686;
        if (_3723.y <= 0.003130800090730190277099609375)
        {
            _3686 = _3691.y;
        }
        else
        {
            _3686 = _3695.y;
        }
        float _3687;
        if (_3723.z <= 0.003130800090730190277099609375)
        {
            _3687 = _3691.z;
        }
        else
        {
            _3687 = _3695.z;
        }
        _3674 = vec4(vec3(_3685, _3686, _3687), _3016.w);
    }
    else
    {
        _3674 = _3016;
    }
    bool _3724;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3724 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3724 = false;
    }
    vec4 _3725;
    if (_3724)
    {
        _3725 = vec4(0.0, 0.0, 0.0, _3674.w);
    }
    else
    {
        _3725 = _3674;
    }
    if (lit)
    {
        _3012 = _207;
    }
    else
    {
        _3012 = vDiffuse;
    }
    vec4 _3752;
    if (STAGES > 0)
    {
        int _3792 = S0_COLOR_ARG1 & 15;
        vec4 _3789;
        if (_3792 == 0)
        {
            _3789 = _3012;
        }
        else
        {
            if (_3792 == 2)
            {
                _3789 = _3491;
            }
            else
            {
                if (_3792 == 3)
                {
                    _3789 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3789 = _3012;
                }
            }
        }
        int _3809 = S0_COLOR_ARG2 & 15;
        vec4 _3806;
        if (_3809 == 0)
        {
            _3806 = _3012;
        }
        else
        {
            if (_3809 == 2)
            {
                _3806 = _3491;
            }
            else
            {
                if (_3809 == 3)
                {
                    _3806 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3806 = _3012;
                }
            }
        }
        vec4 _3823;
        if (S0_COLOR_OP == 2)
        {
            _3823 = _3789;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3823 = _3806;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3823 = _3789 * _3806;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3823 = (_3789 * _3806) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3823 = _3789 + _3806;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3823 = mix(_3806, _3789, vec4(_3491.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3823 = mix(_3806, _3789, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3823 = mix(_3806, _3789, vec4(_3012.w));
                                    }
                                    else
                                    {
                                        _3823 = _3012;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3875 = S0_ALPHA_ARG1 & 15;
        vec4 _3872;
        if (_3875 == 0)
        {
            _3872 = _3012;
        }
        else
        {
            if (_3875 == 2)
            {
                _3872 = _3491;
            }
            else
            {
                if (_3875 == 3)
                {
                    _3872 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3872 = _3012;
                }
            }
        }
        int _3892 = S0_ALPHA_ARG2 & 15;
        vec4 _3889;
        if (_3892 == 0)
        {
            _3889 = _3012;
        }
        else
        {
            if (_3892 == 2)
            {
                _3889 = _3491;
            }
            else
            {
                if (_3892 == 3)
                {
                    _3889 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3889 = _3012;
                }
            }
        }
        vec4 _3906;
        if (S0_ALPHA_OP == 2)
        {
            _3906 = _3872;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3906 = _3889;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3906 = _3872 * _3889;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3906 = (_3872 * _3889) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3906 = _3872 + _3889;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3906 = mix(_3889, _3872, vec4(_3491.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3906 = mix(_3889, _3872, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3906 = mix(_3889, _3872, vec4(_3012.w));
                                    }
                                    else
                                    {
                                        _3906 = _3012;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3752 = vec4(_3823.xyz, _3906.w);
    }
    else
    {
        _3752 = _3012;
    }
    if (STAGES > 1)
    {
        int _3969 = S1_COLOR_ARG1 & 15;
        vec4 _3966;
        if (_3969 == 0)
        {
            _3966 = _3012;
        }
        else
        {
            if (_3969 == 2)
            {
                _3966 = _3569;
            }
            else
            {
                if (_3969 == 3)
                {
                    _3966 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3966 = _3752;
                }
            }
        }
        int _3986 = S1_COLOR_ARG2 & 15;
        vec4 _3983;
        if (_3986 == 0)
        {
            _3983 = _3012;
        }
        else
        {
            if (_3986 == 2)
            {
                _3983 = _3569;
            }
            else
            {
                if (_3986 == 3)
                {
                    _3983 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3983 = _3752;
                }
            }
        }
        vec4 _4000;
        if (S1_COLOR_OP == 2)
        {
            _4000 = _3966;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4000 = _3983;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4000 = _3966 * _3983;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4000 = (_3966 * _3983) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4000 = _3966 + _3983;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4000 = mix(_3983, _3966, vec4(_3569.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4000 = mix(_3983, _3966, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4000 = mix(_3983, _3966, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4000 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4052 = S1_ALPHA_ARG1 & 15;
        vec4 _4049;
        if (_4052 == 0)
        {
            _4049 = _3012;
        }
        else
        {
            if (_4052 == 2)
            {
                _4049 = _3569;
            }
            else
            {
                if (_4052 == 3)
                {
                    _4049 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4049 = _3752;
                }
            }
        }
        int _4069 = S1_ALPHA_ARG2 & 15;
        vec4 _4066;
        if (_4069 == 0)
        {
            _4066 = _3012;
        }
        else
        {
            if (_4069 == 2)
            {
                _4066 = _3569;
            }
            else
            {
                if (_4069 == 3)
                {
                    _4066 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4066 = _3752;
                }
            }
        }
        vec4 _4083;
        if (S1_ALPHA_OP == 2)
        {
            _4083 = _4049;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4083 = _4066;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4083 = _4049 * _4066;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4083 = (_4049 * _4066) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4083 = _4049 + _4066;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4083 = mix(_4066, _4049, vec4(_3569.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4083 = mix(_4066, _4049, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4083 = mix(_4066, _4049, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4083 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3752 = vec4(_4000.xyz, _4083.w);
    }
    if (STAGES > 2)
    {
        int _4146 = S2_COLOR_ARG1 & 15;
        vec4 _4143;
        if (_4146 == 0)
        {
            _4143 = _3012;
        }
        else
        {
            if (_4146 == 2)
            {
                _4143 = _3647;
            }
            else
            {
                if (_4146 == 3)
                {
                    _4143 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4143 = _3752;
                }
            }
        }
        int _4163 = S2_COLOR_ARG2 & 15;
        vec4 _4160;
        if (_4163 == 0)
        {
            _4160 = _3012;
        }
        else
        {
            if (_4163 == 2)
            {
                _4160 = _3647;
            }
            else
            {
                if (_4163 == 3)
                {
                    _4160 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4160 = _3752;
                }
            }
        }
        vec4 _4177;
        if (S2_COLOR_OP == 2)
        {
            _4177 = _4143;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4177 = _4160;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4177 = _4143 * _4160;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4177 = (_4143 * _4160) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4177 = _4143 + _4160;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4177 = mix(_4160, _4143, vec4(_3647.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4177 = mix(_4160, _4143, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4177 = mix(_4160, _4143, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4177 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4229 = S2_ALPHA_ARG1 & 15;
        vec4 _4226;
        if (_4229 == 0)
        {
            _4226 = _3012;
        }
        else
        {
            if (_4229 == 2)
            {
                _4226 = _3647;
            }
            else
            {
                if (_4229 == 3)
                {
                    _4226 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4226 = _3752;
                }
            }
        }
        int _4246 = S2_ALPHA_ARG2 & 15;
        vec4 _4243;
        if (_4246 == 0)
        {
            _4243 = _3012;
        }
        else
        {
            if (_4246 == 2)
            {
                _4243 = _3647;
            }
            else
            {
                if (_4246 == 3)
                {
                    _4243 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4243 = _3752;
                }
            }
        }
        vec4 _4260;
        if (S2_ALPHA_OP == 2)
        {
            _4260 = _4226;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4260 = _4243;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4260 = _4226 * _4243;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4260 = (_4226 * _4243) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4260 = _4226 + _4243;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4260 = mix(_4243, _4226, vec4(_3647.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4260 = mix(_4243, _4226, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4260 = mix(_4243, _4226, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4260 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3752 = vec4(_4177.xyz, _4260.w);
    }
    if (STAGES > 3)
    {
        int _4323 = S3_COLOR_ARG1 & 15;
        vec4 _4320;
        if (_4323 == 0)
        {
            _4320 = _3012;
        }
        else
        {
            if (_4323 == 2)
            {
                _4320 = _3725;
            }
            else
            {
                if (_4323 == 3)
                {
                    _4320 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4320 = _3752;
                }
            }
        }
        int _4340 = S3_COLOR_ARG2 & 15;
        vec4 _4337;
        if (_4340 == 0)
        {
            _4337 = _3012;
        }
        else
        {
            if (_4340 == 2)
            {
                _4337 = _3725;
            }
            else
            {
                if (_4340 == 3)
                {
                    _4337 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4337 = _3752;
                }
            }
        }
        vec4 _4354;
        if (S3_COLOR_OP == 2)
        {
            _4354 = _4320;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4354 = _4337;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4354 = _4320 * _4337;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4354 = (_4320 * _4337) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4354 = _4320 + _4337;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4354 = mix(_4337, _4320, vec4(_3725.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4354 = mix(_4337, _4320, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4354 = mix(_4337, _4320, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4354 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4406 = S3_ALPHA_ARG1 & 15;
        vec4 _4403;
        if (_4406 == 0)
        {
            _4403 = _3012;
        }
        else
        {
            if (_4406 == 2)
            {
                _4403 = _3725;
            }
            else
            {
                if (_4406 == 3)
                {
                    _4403 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4403 = _3752;
                }
            }
        }
        int _4423 = S3_ALPHA_ARG2 & 15;
        vec4 _4420;
        if (_4423 == 0)
        {
            _4420 = _3012;
        }
        else
        {
            if (_4423 == 2)
            {
                _4420 = _3725;
            }
            else
            {
                if (_4423 == 3)
                {
                    _4420 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4420 = _3752;
                }
            }
        }
        vec4 _4437;
        if (S3_ALPHA_OP == 2)
        {
            _4437 = _4403;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4437 = _4420;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4437 = _4403 * _4420;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4437 = (_4403 * _4420) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4437 = _4403 + _4420;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4437 = mix(_4420, _4403, vec4(_3725.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4437 = mix(_4420, _4403, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4437 = mix(_4420, _4403, vec4(_3752.w));
                                    }
                                    else
                                    {
                                        _4437 = _3752;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3752 = vec4(_4354.xyz, _4437.w);
    }
    vec4 _8563 = _3752;
    vec4 _8564 = _3752;
    vec4 _8565 = _3752;
    if (lit)
    {
        vec4 _3192 = vec4(0.0, 0.0, 0.0, _2964);
        vec4 _4486;
        if (STAGES > 0)
        {
            int _4526 = S0_COLOR_ARG1 & 15;
            vec4 _4523;
            if (_4526 == 0)
            {
                _4523 = _3192;
            }
            else
            {
                if (_4526 == 2)
                {
                    _4523 = _3491;
                }
                else
                {
                    if (_4526 == 3)
                    {
                        _4523 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4523 = _3192;
                    }
                }
            }
            int _4543 = S0_COLOR_ARG2 & 15;
            vec4 _4540;
            if (_4543 == 0)
            {
                _4540 = _3192;
            }
            else
            {
                if (_4543 == 2)
                {
                    _4540 = _3491;
                }
                else
                {
                    if (_4543 == 3)
                    {
                        _4540 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4540 = _3192;
                    }
                }
            }
            vec4 _4557;
            if (S0_COLOR_OP == 2)
            {
                _4557 = _4523;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4557 = _4540;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4557 = _4523 * _4540;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4557 = (_4523 * _4540) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4557 = _4523 + _4540;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4557 = mix(_4540, _4523, vec4(_3491.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4557 = mix(_4540, _4523, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4557 = mix(_4540, _4523, vec4(_2964));
                                        }
                                        else
                                        {
                                            _4557 = _3192;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4609 = S0_ALPHA_ARG1 & 15;
            vec4 _4606;
            if (_4609 == 0)
            {
                _4606 = _3192;
            }
            else
            {
                if (_4609 == 2)
                {
                    _4606 = _3491;
                }
                else
                {
                    if (_4609 == 3)
                    {
                        _4606 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4606 = _3192;
                    }
                }
            }
            int _4626 = S0_ALPHA_ARG2 & 15;
            vec4 _4623;
            if (_4626 == 0)
            {
                _4623 = _3192;
            }
            else
            {
                if (_4626 == 2)
                {
                    _4623 = _3491;
                }
                else
                {
                    if (_4626 == 3)
                    {
                        _4623 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4623 = _3192;
                    }
                }
            }
            vec4 _4640;
            if (S0_ALPHA_OP == 2)
            {
                _4640 = _4606;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4640 = _4623;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4640 = _4606 * _4623;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4640 = (_4606 * _4623) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4640 = _4606 + _4623;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4640 = mix(_4623, _4606, vec4(_3491.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4640 = mix(_4623, _4606, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4640 = mix(_4623, _4606, vec4(_2964));
                                        }
                                        else
                                        {
                                            _4640 = _3192;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4486 = vec4(_4557.xyz, _4640.w);
        }
        else
        {
            _4486 = _3192;
        }
        if (STAGES > 1)
        {
            int _4703 = S1_COLOR_ARG1 & 15;
            vec4 _4700;
            if (_4703 == 0)
            {
                _4700 = _3192;
            }
            else
            {
                if (_4703 == 2)
                {
                    _4700 = _3569;
                }
                else
                {
                    if (_4703 == 3)
                    {
                        _4700 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4700 = _4486;
                    }
                }
            }
            int _4720 = S1_COLOR_ARG2 & 15;
            vec4 _4717;
            if (_4720 == 0)
            {
                _4717 = _3192;
            }
            else
            {
                if (_4720 == 2)
                {
                    _4717 = _3569;
                }
                else
                {
                    if (_4720 == 3)
                    {
                        _4717 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4717 = _4486;
                    }
                }
            }
            vec4 _4734;
            if (S1_COLOR_OP == 2)
            {
                _4734 = _4700;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4734 = _4717;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4734 = _4700 * _4717;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4734 = (_4700 * _4717) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4734 = _4700 + _4717;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4734 = mix(_4717, _4700, vec4(_3569.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4734 = mix(_4717, _4700, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4734 = mix(_4717, _4700, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _4734 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4786 = S1_ALPHA_ARG1 & 15;
            vec4 _4783;
            if (_4786 == 0)
            {
                _4783 = _3192;
            }
            else
            {
                if (_4786 == 2)
                {
                    _4783 = _3569;
                }
                else
                {
                    if (_4786 == 3)
                    {
                        _4783 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4783 = _4486;
                    }
                }
            }
            int _4803 = S1_ALPHA_ARG2 & 15;
            vec4 _4800;
            if (_4803 == 0)
            {
                _4800 = _3192;
            }
            else
            {
                if (_4803 == 2)
                {
                    _4800 = _3569;
                }
                else
                {
                    if (_4803 == 3)
                    {
                        _4800 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4800 = _4486;
                    }
                }
            }
            vec4 _4817;
            if (S1_ALPHA_OP == 2)
            {
                _4817 = _4783;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4817 = _4800;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4817 = _4783 * _4800;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4817 = (_4783 * _4800) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4817 = _4783 + _4800;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4817 = mix(_4800, _4783, vec4(_3569.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4817 = mix(_4800, _4783, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4817 = mix(_4800, _4783, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _4817 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4486 = vec4(_4734.xyz, _4817.w);
        }
        if (STAGES > 2)
        {
            int _4880 = S2_COLOR_ARG1 & 15;
            vec4 _4877;
            if (_4880 == 0)
            {
                _4877 = _3192;
            }
            else
            {
                if (_4880 == 2)
                {
                    _4877 = _3647;
                }
                else
                {
                    if (_4880 == 3)
                    {
                        _4877 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4877 = _4486;
                    }
                }
            }
            int _4897 = S2_COLOR_ARG2 & 15;
            vec4 _4894;
            if (_4897 == 0)
            {
                _4894 = _3192;
            }
            else
            {
                if (_4897 == 2)
                {
                    _4894 = _3647;
                }
                else
                {
                    if (_4897 == 3)
                    {
                        _4894 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4894 = _4486;
                    }
                }
            }
            vec4 _4911;
            if (S2_COLOR_OP == 2)
            {
                _4911 = _4877;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4911 = _4894;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4911 = _4877 * _4894;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4911 = (_4877 * _4894) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4911 = _4877 + _4894;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4911 = mix(_4894, _4877, vec4(_3647.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4911 = mix(_4894, _4877, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4911 = mix(_4894, _4877, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _4911 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4963 = S2_ALPHA_ARG1 & 15;
            vec4 _4960;
            if (_4963 == 0)
            {
                _4960 = _3192;
            }
            else
            {
                if (_4963 == 2)
                {
                    _4960 = _3647;
                }
                else
                {
                    if (_4963 == 3)
                    {
                        _4960 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4960 = _4486;
                    }
                }
            }
            int _4980 = S2_ALPHA_ARG2 & 15;
            vec4 _4977;
            if (_4980 == 0)
            {
                _4977 = _3192;
            }
            else
            {
                if (_4980 == 2)
                {
                    _4977 = _3647;
                }
                else
                {
                    if (_4980 == 3)
                    {
                        _4977 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4977 = _4486;
                    }
                }
            }
            vec4 _4994;
            if (S2_ALPHA_OP == 2)
            {
                _4994 = _4960;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4994 = _4977;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4994 = _4960 * _4977;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4994 = (_4960 * _4977) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4994 = _4960 + _4977;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4994 = mix(_4977, _4960, vec4(_3647.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4994 = mix(_4977, _4960, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4994 = mix(_4977, _4960, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _4994 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4486 = vec4(_4911.xyz, _4994.w);
        }
        if (STAGES > 3)
        {
            int _5057 = S3_COLOR_ARG1 & 15;
            vec4 _5054;
            if (_5057 == 0)
            {
                _5054 = _3192;
            }
            else
            {
                if (_5057 == 2)
                {
                    _5054 = _3725;
                }
                else
                {
                    if (_5057 == 3)
                    {
                        _5054 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5054 = _4486;
                    }
                }
            }
            int _5074 = S3_COLOR_ARG2 & 15;
            vec4 _5071;
            if (_5074 == 0)
            {
                _5071 = _3192;
            }
            else
            {
                if (_5074 == 2)
                {
                    _5071 = _3725;
                }
                else
                {
                    if (_5074 == 3)
                    {
                        _5071 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5071 = _4486;
                    }
                }
            }
            vec4 _5088;
            if (S3_COLOR_OP == 2)
            {
                _5088 = _5054;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5088 = _5071;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5088 = _5054 * _5071;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5088 = (_5054 * _5071) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5088 = _5054 + _5071;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5088 = mix(_5071, _5054, vec4(_3725.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5088 = mix(_5071, _5054, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5088 = mix(_5071, _5054, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _5088 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5140 = S3_ALPHA_ARG1 & 15;
            vec4 _5137;
            if (_5140 == 0)
            {
                _5137 = _3192;
            }
            else
            {
                if (_5140 == 2)
                {
                    _5137 = _3725;
                }
                else
                {
                    if (_5140 == 3)
                    {
                        _5137 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5137 = _4486;
                    }
                }
            }
            int _5157 = S3_ALPHA_ARG2 & 15;
            vec4 _5154;
            if (_5157 == 0)
            {
                _5154 = _3192;
            }
            else
            {
                if (_5157 == 2)
                {
                    _5154 = _3725;
                }
                else
                {
                    if (_5157 == 3)
                    {
                        _5154 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5154 = _4486;
                    }
                }
            }
            vec4 _5171;
            if (S3_ALPHA_OP == 2)
            {
                _5171 = _5137;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5171 = _5154;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5171 = _5137 * _5154;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5171 = (_5137 * _5154) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5171 = _5137 + _5154;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5171 = mix(_5154, _5137, vec4(_3725.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5171 = mix(_5154, _5137, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5171 = mix(_5154, _5137, vec4(_4486.w));
                                        }
                                        else
                                        {
                                            _5171 = _4486;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4486 = vec4(_5088.xyz, _5171.w);
        }
        _8564 = _4486;
        vec4 _5221;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5221 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2964);
                break;
            }
            _5221 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2964);
            break;
        } while(false);
        vec4 _5265;
        if (STAGES > 0)
        {
            int _5305 = S0_COLOR_ARG1 & 15;
            vec4 _5302;
            if (_5305 == 0)
            {
                _5302 = _5221;
            }
            else
            {
                if (_5305 == 2)
                {
                    _5302 = _3491;
                }
                else
                {
                    if (_5305 == 3)
                    {
                        _5302 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5302 = _5221;
                    }
                }
            }
            int _5322 = S0_COLOR_ARG2 & 15;
            vec4 _5319;
            if (_5322 == 0)
            {
                _5319 = _5221;
            }
            else
            {
                if (_5322 == 2)
                {
                    _5319 = _3491;
                }
                else
                {
                    if (_5322 == 3)
                    {
                        _5319 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5319 = _5221;
                    }
                }
            }
            vec4 _5336;
            if (S0_COLOR_OP == 2)
            {
                _5336 = _5302;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5336 = _5319;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5336 = _5302 * _5319;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5336 = (_5302 * _5319) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5336 = _5302 + _5319;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5336 = mix(_5319, _5302, vec4(_3491.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5336 = mix(_5319, _5302, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5336 = mix(_5319, _5302, vec4(_5221.w));
                                        }
                                        else
                                        {
                                            _5336 = _5221;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5388 = S0_ALPHA_ARG1 & 15;
            vec4 _5385;
            if (_5388 == 0)
            {
                _5385 = _5221;
            }
            else
            {
                if (_5388 == 2)
                {
                    _5385 = _3491;
                }
                else
                {
                    if (_5388 == 3)
                    {
                        _5385 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5385 = _5221;
                    }
                }
            }
            int _5405 = S0_ALPHA_ARG2 & 15;
            vec4 _5402;
            if (_5405 == 0)
            {
                _5402 = _5221;
            }
            else
            {
                if (_5405 == 2)
                {
                    _5402 = _3491;
                }
                else
                {
                    if (_5405 == 3)
                    {
                        _5402 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5402 = _5221;
                    }
                }
            }
            vec4 _5419;
            if (S0_ALPHA_OP == 2)
            {
                _5419 = _5385;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5419 = _5402;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5419 = _5385 * _5402;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5419 = (_5385 * _5402) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5419 = _5385 + _5402;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5419 = mix(_5402, _5385, vec4(_3491.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5419 = mix(_5402, _5385, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5419 = mix(_5402, _5385, vec4(_5221.w));
                                        }
                                        else
                                        {
                                            _5419 = _5221;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5265 = vec4(_5336.xyz, _5419.w);
        }
        else
        {
            _5265 = _5221;
        }
        if (STAGES > 1)
        {
            int _5482 = S1_COLOR_ARG1 & 15;
            vec4 _5479;
            if (_5482 == 0)
            {
                _5479 = _5221;
            }
            else
            {
                if (_5482 == 2)
                {
                    _5479 = _3569;
                }
                else
                {
                    if (_5482 == 3)
                    {
                        _5479 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5479 = _5265;
                    }
                }
            }
            int _5499 = S1_COLOR_ARG2 & 15;
            vec4 _5496;
            if (_5499 == 0)
            {
                _5496 = _5221;
            }
            else
            {
                if (_5499 == 2)
                {
                    _5496 = _3569;
                }
                else
                {
                    if (_5499 == 3)
                    {
                        _5496 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5496 = _5265;
                    }
                }
            }
            vec4 _5513;
            if (S1_COLOR_OP == 2)
            {
                _5513 = _5479;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5513 = _5496;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5513 = _5479 * _5496;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5513 = (_5479 * _5496) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5513 = _5479 + _5496;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5513 = mix(_5496, _5479, vec4(_3569.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5513 = mix(_5496, _5479, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5513 = mix(_5496, _5479, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5513 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5565 = S1_ALPHA_ARG1 & 15;
            vec4 _5562;
            if (_5565 == 0)
            {
                _5562 = _5221;
            }
            else
            {
                if (_5565 == 2)
                {
                    _5562 = _3569;
                }
                else
                {
                    if (_5565 == 3)
                    {
                        _5562 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5562 = _5265;
                    }
                }
            }
            int _5582 = S1_ALPHA_ARG2 & 15;
            vec4 _5579;
            if (_5582 == 0)
            {
                _5579 = _5221;
            }
            else
            {
                if (_5582 == 2)
                {
                    _5579 = _3569;
                }
                else
                {
                    if (_5582 == 3)
                    {
                        _5579 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5579 = _5265;
                    }
                }
            }
            vec4 _5596;
            if (S1_ALPHA_OP == 2)
            {
                _5596 = _5562;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5596 = _5579;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5596 = _5562 * _5579;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5596 = (_5562 * _5579) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5596 = _5562 + _5579;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5596 = mix(_5579, _5562, vec4(_3569.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5596 = mix(_5579, _5562, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5596 = mix(_5579, _5562, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5596 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5265 = vec4(_5513.xyz, _5596.w);
        }
        if (STAGES > 2)
        {
            int _5659 = S2_COLOR_ARG1 & 15;
            vec4 _5656;
            if (_5659 == 0)
            {
                _5656 = _5221;
            }
            else
            {
                if (_5659 == 2)
                {
                    _5656 = _3647;
                }
                else
                {
                    if (_5659 == 3)
                    {
                        _5656 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5656 = _5265;
                    }
                }
            }
            int _5676 = S2_COLOR_ARG2 & 15;
            vec4 _5673;
            if (_5676 == 0)
            {
                _5673 = _5221;
            }
            else
            {
                if (_5676 == 2)
                {
                    _5673 = _3647;
                }
                else
                {
                    if (_5676 == 3)
                    {
                        _5673 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5673 = _5265;
                    }
                }
            }
            vec4 _5690;
            if (S2_COLOR_OP == 2)
            {
                _5690 = _5656;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5690 = _5673;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5690 = _5656 * _5673;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5690 = (_5656 * _5673) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5690 = _5656 + _5673;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5690 = mix(_5673, _5656, vec4(_3647.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5690 = mix(_5673, _5656, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5690 = mix(_5673, _5656, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5690 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5742 = S2_ALPHA_ARG1 & 15;
            vec4 _5739;
            if (_5742 == 0)
            {
                _5739 = _5221;
            }
            else
            {
                if (_5742 == 2)
                {
                    _5739 = _3647;
                }
                else
                {
                    if (_5742 == 3)
                    {
                        _5739 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5739 = _5265;
                    }
                }
            }
            int _5759 = S2_ALPHA_ARG2 & 15;
            vec4 _5756;
            if (_5759 == 0)
            {
                _5756 = _5221;
            }
            else
            {
                if (_5759 == 2)
                {
                    _5756 = _3647;
                }
                else
                {
                    if (_5759 == 3)
                    {
                        _5756 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5756 = _5265;
                    }
                }
            }
            vec4 _5773;
            if (S2_ALPHA_OP == 2)
            {
                _5773 = _5739;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5773 = _5756;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5773 = _5739 * _5756;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5773 = (_5739 * _5756) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5773 = _5739 + _5756;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5773 = mix(_5756, _5739, vec4(_3647.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5773 = mix(_5756, _5739, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5773 = mix(_5756, _5739, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5773 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5265 = vec4(_5690.xyz, _5773.w);
        }
        if (STAGES > 3)
        {
            int _5836 = S3_COLOR_ARG1 & 15;
            vec4 _5833;
            if (_5836 == 0)
            {
                _5833 = _5221;
            }
            else
            {
                if (_5836 == 2)
                {
                    _5833 = _3725;
                }
                else
                {
                    if (_5836 == 3)
                    {
                        _5833 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5833 = _5265;
                    }
                }
            }
            int _5853 = S3_COLOR_ARG2 & 15;
            vec4 _5850;
            if (_5853 == 0)
            {
                _5850 = _5221;
            }
            else
            {
                if (_5853 == 2)
                {
                    _5850 = _3725;
                }
                else
                {
                    if (_5853 == 3)
                    {
                        _5850 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5850 = _5265;
                    }
                }
            }
            vec4 _5867;
            if (S3_COLOR_OP == 2)
            {
                _5867 = _5833;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5867 = _5850;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5867 = _5833 * _5850;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5867 = (_5833 * _5850) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5867 = _5833 + _5850;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5867 = mix(_5850, _5833, vec4(_3725.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5867 = mix(_5850, _5833, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5867 = mix(_5850, _5833, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5867 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5919 = S3_ALPHA_ARG1 & 15;
            vec4 _5916;
            if (_5919 == 0)
            {
                _5916 = _5221;
            }
            else
            {
                if (_5919 == 2)
                {
                    _5916 = _3725;
                }
                else
                {
                    if (_5919 == 3)
                    {
                        _5916 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5916 = _5265;
                    }
                }
            }
            int _5936 = S3_ALPHA_ARG2 & 15;
            vec4 _5933;
            if (_5936 == 0)
            {
                _5933 = _5221;
            }
            else
            {
                if (_5936 == 2)
                {
                    _5933 = _3725;
                }
                else
                {
                    if (_5936 == 3)
                    {
                        _5933 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5933 = _5265;
                    }
                }
            }
            vec4 _5950;
            if (S3_ALPHA_OP == 2)
            {
                _5950 = _5916;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5950 = _5933;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5950 = _5916 * _5933;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5950 = (_5916 * _5933) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5950 = _5916 + _5933;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5950 = mix(_5933, _5916, vec4(_3725.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5950 = mix(_5933, _5916, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5950 = mix(_5933, _5916, vec4(_5265.w));
                                        }
                                        else
                                        {
                                            _5950 = _5265;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5265 = vec4(_5867.xyz, _5950.w);
        }
        _8565 = _5265;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8563.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8570 = _8563;
    vec4 _8571 = _8564;
    vec4 _8572 = _8565;
    vec4 _6000;
    do
    {
        float _6149;
        if (vView.w != 0.0)
        {
            _6149 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6149 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6174 = clamp(_8570.xyz, vec3(0.0), vec3(1.0));
            vec3 _6022 = _6174 * clamp(_8570.w, 0.0, 1.0);
            vec3 _6180 = abs(_6022);
            vec3 _6182 = _6180 * vec3(0.077399380505084991455078125);
            vec3 _6187 = pow((_6180 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6175;
            if (_6180.x <= 0.040449999272823333740234375)
            {
                _6175 = _6182.x;
            }
            else
            {
                _6175 = _6187.x;
            }
            float _6176;
            if (_6180.y <= 0.040449999272823333740234375)
            {
                _6176 = _6182.y;
            }
            else
            {
                _6176 = _6187.y;
            }
            float _6177;
            if (_6180.z <= 0.040449999272823333740234375)
            {
                _6177 = _6182.z;
            }
            else
            {
                _6177 = _6187.z;
            }
            vec3 _6222 = abs(_6174);
            vec3 _6224 = _6222 * vec3(0.077399380505084991455078125);
            vec3 _6229 = pow((_6222 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6217;
            if (_6222.x <= 0.040449999272823333740234375)
            {
                _6217 = _6224.x;
            }
            else
            {
                _6217 = _6229.x;
            }
            float _6218;
            if (_6222.y <= 0.040449999272823333740234375)
            {
                _6218 = _6224.y;
            }
            else
            {
                _6218 = _6229.y;
            }
            float _6219;
            if (_6222.z <= 0.040449999272823333740234375)
            {
                _6219 = _6224.z;
            }
            else
            {
                _6219 = _6229.z;
            }
            _6000 = vec4(min((vec3(ivec3(sign(_6022))) * vec3(_6175, _6176, _6177)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6174))) * vec3(_6217, _6218, _6219)) * _6149, 1.0);
            break;
        }
        vec3 _6261 = clamp(_8570.xyz, vec3(0.0), vec3(1.0));
        vec3 _6267 = abs(_6261);
        vec3 _6269 = _6267 * vec3(0.077399380505084991455078125);
        vec3 _6274 = pow((_6267 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6262;
        if (_6267.x <= 0.040449999272823333740234375)
        {
            _6262 = _6269.x;
        }
        else
        {
            _6262 = _6274.x;
        }
        float _6263;
        if (_6267.y <= 0.040449999272823333740234375)
        {
            _6263 = _6269.y;
        }
        else
        {
            _6263 = _6274.y;
        }
        float _6264;
        if (_6267.z <= 0.040449999272823333740234375)
        {
            _6264 = _6269.z;
        }
        else
        {
            _6264 = _6274.z;
        }
        vec3 _6303 = vec3(ivec3(sign(_6261))) * vec3(_6262, _6263, _6264);
        vec3 _6001;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6306 = clamp(_8571.xyz, vec3(0.0), vec3(1.0));
            vec3 _6312 = abs(_6306);
            vec3 _6314 = _6312 * vec3(0.077399380505084991455078125);
            vec3 _6319 = pow((_6312 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6307;
            if (_6312.x <= 0.040449999272823333740234375)
            {
                _6307 = _6314.x;
            }
            else
            {
                _6307 = _6319.x;
            }
            float _6308;
            if (_6312.y <= 0.040449999272823333740234375)
            {
                _6308 = _6314.y;
            }
            else
            {
                _6308 = _6319.y;
            }
            float _6309;
            if (_6312.z <= 0.040449999272823333740234375)
            {
                _6309 = _6314.z;
            }
            else
            {
                _6309 = _6319.z;
            }
            vec3 _6348 = vec3(ivec3(sign(_6306))) * vec3(_6307, _6308, _6309);
            vec3 _6050 = normalize(-vView.xyz);
            float _6054 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6002 = vec3(0.0);
            vec3 _6003 = vec3(0.0);
            float _6004 = 1.0;
            int _6005 = 0;
            vec3 _6351 = clamp(_8572.xyz, vec3(0.0), vec3(1.0));
            vec3 _6357 = abs(_6351);
            vec3 _6359 = _6357 * vec3(0.077399380505084991455078125);
            vec3 _6364 = pow((_6357 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6352;
            if (_6357.x <= 0.040449999272823333740234375)
            {
                _6352 = _6359.x;
            }
            else
            {
                _6352 = _6364.x;
            }
            float _6353;
            if (_6357.y <= 0.040449999272823333740234375)
            {
                _6353 = _6359.y;
            }
            else
            {
                _6353 = _6364.y;
            }
            float _6354;
            if (_6357.z <= 0.040449999272823333740234375)
            {
                _6354 = _6359.z;
            }
            else
            {
                _6354 = _6364.z;
            }
            vec3 _6393 = vec3(ivec3(sign(_6351))) * vec3(_6352, _6353, _6354);
            float _6006;
            float _6408;
            bool _6412;
            float _6413;
            float _6563;
            bool _6564;
            float _6593;
            bool _6606;
            bool _6608;
            float _6609;
            float _6701;
            bool _6720;
            int _6721;
            float _6722;
            float _6807;
            bool _6808;
            float _6852;
            bool _6853;
            float _6882;
            bool _6923;
            int _6924;
            float _6925;
            float _7010;
            bool _7011;
            float _7055;
            bool _7056;
            float _7085;
            float _7127;
            float _7144;
            bool _7145;
            float _7245;
            float _7267;
            float _7289;
            float _7311;
            float _7333;
            vec4 _7354;
            vec4 _7355;
            vec4 _7356;
            vec4 _7357;
            float _7556;
            float _7630;
            float _7652;
            float _7674;
            float _7691;
            bool _7692;
            float _7792;
            float _7814;
            float _7836;
            float _7858;
            float _7880;
            vec4 _7901;
            vec4 _7902;
            vec4 _7903;
            vec4 _7904;
            float _8103;
            float _8177;
            float _8199;
            float _8221;
            float _8222;
            vec3 _8223;
            vec2 _8484;
            float _8485;
            int _8486;
            float _8487;
            float _8488;
            vec2 _8511;
            float _8512;
            int _8513;
            float _8514;
            float _8515;
            vec4 _8580;
            float _8581;
            float _8582;
            vec4 _8601;
            float _8602;
            float _8603;
            for (;;)
            {
                if (!(_6005 < 10))
                {
                    break;
                }
                if (_6005 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6005].shadow.x > 0.5)
                {
                    do
                    {
                        int _6421 = int(SceneLights_1.gObjectLights.data[_6005].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6005].shadow.y <= 0.0)
                        {
                            _6408 = 1.0;
                            break;
                        }
                        float _6411 = 0.0;
                        if (_6421 == 16)
                        {
                            _6605 = false;
                            do
                            {
                                int _6617 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6411 = 0.0;
                                int _6607 = 0;
                                for (;;)
                                {
                                    bool _6625_ladder_break = false;
                                    do
                                    {
                                        if (!(_6607 < 4))
                                        {
                                            _6625_ladder_break = true;
                                            break;
                                        }
                                        if (_6607 >= _6617)
                                        {
                                            _6625_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6701 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6607].xyz);
                                        }
                                        else
                                        {
                                            _6701 = vView.z;
                                        }
                                        if (_6701 > DeferredShadows_1.gCascadeSplit[_6607])
                                        {
                                            _6608 = true;
                                        }
                                        else
                                        {
                                            int _6729 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6808 = true;
                                                }
                                                else
                                                {
                                                    _6808 = DeferredShadows_1.gCascadeTexel[_6607] <= 0.0;
                                                }
                                                if (_6808)
                                                {
                                                    _6807 = 1.0;
                                                    break;
                                                }
                                                _6807 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6607]);
                                                break;
                                            } while(false);
                                            if (_6729 >= 3)
                                            {
                                                _6720 = _6729 <= 5;
                                            }
                                            else
                                            {
                                                _6720 = false;
                                            }
                                            if (_6720)
                                            {
                                                _6721 = clamp(int(floor((((float(3 + (2 * (_6729 - 3))) * _6807) - 1.0) * 0.5) + 0.5)), 1, _6729 + (-2)) + 2;
                                                _6722 = 1.0;
                                            }
                                            else
                                            {
                                                _6721 = _6729;
                                                _6722 = _6807;
                                            }
                                            do
                                            {
                                                if (_6721 == 1)
                                                {
                                                    _6852 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6721 == 2)
                                                {
                                                    _6853 = true;
                                                }
                                                else
                                                {
                                                    _6853 = _6721 == 6;
                                                }
                                                if (_6853)
                                                {
                                                    _6852 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6721 >= 3)
                                                {
                                                    _6853 = _6721 <= 5;
                                                }
                                                else
                                                {
                                                    _6853 = false;
                                                }
                                                if (_6853)
                                                {
                                                    _6852 = float(_6721 - 3) + 1.5;
                                                    break;
                                                }
                                                _6852 = 0.0;
                                                break;
                                            } while(false);
                                            float _6745 = _6722;
                                            float _6746 = _6852 * _6745;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6882 = max(1.0, _6746);
                                            }
                                            else
                                            {
                                                _6882 = 1.0;
                                            }
                                            vec3 _6754 = vView.xyz + (_2928 * ((SceneLights_1.gObjectLights.data[_6005].shadow.z * _6882) * DeferredShadows_1.gCascadeTexel[_6607]));
                                            int _6896 = _6607 * 4;
                                            vec3 _6922 = (((DeferredShadows_1.gCascadeMatrix.data[_6896].xyz * _6754.x) + (DeferredShadows_1.gCascadeMatrix.data[_6896 + 1].xyz * _6754.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6896 + 2].xyz * _6754.z)) + DeferredShadows_1.gCascadeMatrix.data[_6896 + 3].xyz;
                                            float _6760 = (_6746 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6761 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6763 = 1.0 - _6761;
                                            float _6766 = _6922.z;
                                            _8580 = vec4(_6761, _6761, _6763, _6763);
                                            _8581 = float(_6607);
                                            _8582 = _6766;
                                            _8484 = _6922.xy;
                                            _8485 = DeferredShadows_1.gCascadeParams.z * _6722;
                                            _8486 = _6721;
                                            _8487 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6766 >= 1.0)
                                            {
                                                _6722 = 1.0;
                                            }
                                            else
                                            {
                                                _6722 = -1.0;
                                            }
                                            _8488 = _6722;
                                            float _6784 = _6922.x;
                                            if (_6784 < _6760)
                                            {
                                                _6720 = true;
                                            }
                                            else
                                            {
                                                _6720 = _6922.y < _6760;
                                            }
                                            if (_6720)
                                            {
                                                _6720 = true;
                                            }
                                            else
                                            {
                                                _6720 = _6784 > (1.0 - _6760);
                                            }
                                            if (_6720)
                                            {
                                                _6720 = true;
                                            }
                                            else
                                            {
                                                _6720 = _6922.y > (1.0 - _6760);
                                            }
                                            _6608 = !(!_6720);
                                        }
                                        if (_6608)
                                        {
                                            break;
                                        }
                                        _8601 = _8580;
                                        _8602 = _8581;
                                        _8603 = _8582;
                                        _8511 = _8484;
                                        _8512 = _8485;
                                        _8513 = _8486;
                                        _8514 = _8487;
                                        _8515 = _8488;
                                        if (_6607 > 0)
                                        {
                                            _6609 = DeferredShadows_1.gCascadeSplit[_6607 - 1];
                                        }
                                        else
                                        {
                                            _6609 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6666 = (DeferredShadows_1.gCascadeSplit[_6607] - _6609) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6666 > 0.0)
                                        {
                                            _6609 = clamp((_6701 - (DeferredShadows_1.gCascadeSplit[_6607] - _6666)) / _6666, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6609 = 0.0;
                                        }
                                        _6411 = _6609;
                                        if (_6609 > 0.0)
                                        {
                                            if ((_6607 + 1) >= _6617)
                                            {
                                                _8515 = 1.0;
                                            }
                                            else
                                            {
                                                int _6683 = _6607 + 1;
                                                int _6932 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7011 = true;
                                                    }
                                                    else
                                                    {
                                                        _7011 = DeferredShadows_1.gCascadeTexel[_6683] <= 0.0;
                                                    }
                                                    if (_7011)
                                                    {
                                                        _7010 = 1.0;
                                                        break;
                                                    }
                                                    _7010 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6683]);
                                                    break;
                                                } while(false);
                                                if (_6932 >= 3)
                                                {
                                                    _6923 = _6932 <= 5;
                                                }
                                                else
                                                {
                                                    _6923 = false;
                                                }
                                                if (_6923)
                                                {
                                                    _6924 = clamp(int(floor((((float(3 + (2 * (_6932 - 3))) * _7010) - 1.0) * 0.5) + 0.5)), 1, _6932 + (-2)) + 2;
                                                    _6925 = 1.0;
                                                }
                                                else
                                                {
                                                    _6924 = _6932;
                                                    _6925 = _7010;
                                                }
                                                do
                                                {
                                                    if (_6924 == 1)
                                                    {
                                                        _7055 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6924 == 2)
                                                    {
                                                        _7056 = true;
                                                    }
                                                    else
                                                    {
                                                        _7056 = _6924 == 6;
                                                    }
                                                    if (_7056)
                                                    {
                                                        _7055 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6924 >= 3)
                                                    {
                                                        _7056 = _6924 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7056 = false;
                                                    }
                                                    if (_7056)
                                                    {
                                                        _7055 = float(_6924 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7055 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6948 = _6925;
                                                float _6949 = _7055 * _6948;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7085 = max(1.0, _6949);
                                                }
                                                else
                                                {
                                                    _7085 = 1.0;
                                                }
                                                vec3 _6957 = vView.xyz + (_2928 * ((SceneLights_1.gObjectLights.data[_6005].shadow.z * _7085) * DeferredShadows_1.gCascadeTexel[_6683]));
                                                int _7099 = _6683 * 4;
                                                vec3 _7125 = (((DeferredShadows_1.gCascadeMatrix.data[_7099].xyz * _6957.x) + (DeferredShadows_1.gCascadeMatrix.data[_7099 + 1].xyz * _6957.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7099 + 2].xyz * _6957.z)) + DeferredShadows_1.gCascadeMatrix.data[_7099 + 3].xyz;
                                                float _6963 = (_6949 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6964 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6966 = 1.0 - _6964;
                                                float _6969 = _7125.z;
                                                _8601 = vec4(_6964, _6964, _6966, _6966);
                                                _8602 = float(_6683);
                                                _8603 = _6969;
                                                _8511 = _7125.xy;
                                                _8512 = DeferredShadows_1.gCascadeParams.z * _6925;
                                                _8513 = _6924;
                                                _8514 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6969 >= 1.0)
                                                {
                                                    _6925 = 1.0;
                                                }
                                                else
                                                {
                                                    _6925 = -1.0;
                                                }
                                                _8515 = _6925;
                                                float _6987 = _7125.x;
                                                if (_6987 < _6963)
                                                {
                                                    _6923 = true;
                                                }
                                                else
                                                {
                                                    _6923 = _7125.y < _6963;
                                                }
                                                if (_6923)
                                                {
                                                    _6923 = true;
                                                }
                                                else
                                                {
                                                    _6923 = _6987 > (1.0 - _6963);
                                                }
                                                if (_6923)
                                                {
                                                    _6923 = true;
                                                }
                                                else
                                                {
                                                    _6923 = _7125.y > (1.0 - _6963);
                                                }
                                                if (!(!_6923))
                                                {
                                                    _6411 = 0.0;
                                                }
                                            }
                                        }
                                        _6605 = true;
                                        _6606 = true;
                                        _6625_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6625_ladder_break)
                                    {
                                        break;
                                    }
                                    _6607++;
                                    continue;
                                }
                                if (_6605)
                                {
                                    break;
                                }
                                _6605 = true;
                                _6606 = false;
                                break;
                            } while(false);
                            if (!_6606)
                            {
                                _6408 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6421 < 0)
                            {
                                _6412 = true;
                            }
                            else
                            {
                                _6412 = _6421 >= 16;
                            }
                            if (_6412)
                            {
                                _6408 = 1.0;
                                break;
                            }
                            int _6440 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6440 == 1)
                                {
                                    _6563 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6440 == 2)
                                {
                                    _6564 = true;
                                }
                                else
                                {
                                    _6564 = _6440 == 6;
                                }
                                if (_6564)
                                {
                                    _6563 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6440 >= 3)
                                {
                                    _6564 = _6440 <= 5;
                                }
                                else
                                {
                                    _6564 = false;
                                }
                                if (_6564)
                                {
                                    _6563 = float(_6440 - 3) + 1.5;
                                    break;
                                }
                                _6563 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6593 = max(1.0, _6563);
                            }
                            else
                            {
                                _6593 = 1.0;
                            }
                            vec3 _6453 = vView.xyz + (_2928 * ((SceneLights_1.gObjectLights.data[_6005].shadow.z * _6593) * length(SceneLights_1.gObjectLights.data[_6005].position.xyz - vView.xyz)));
                            int _6454 = _6421 * 4;
                            vec4 _6476 = (((DeferredShadows_1.gShadowMatrix.data[_6454] * _6453.x) + (DeferredShadows_1.gShadowMatrix.data[_6454 + 1] * _6453.y)) + (DeferredShadows_1.gShadowMatrix.data[_6454 + 2] * _6453.z)) + DeferredShadows_1.gShadowMatrix.data[_6454 + 3];
                            float _6477 = _6476.w;
                            if (_6477 <= 0.0)
                            {
                                _6408 = 1.0;
                                break;
                            }
                            vec3 _6483 = _6476.xyz / vec3(_6477);
                            float _6488 = _6483.z;
                            if (_6488 >= 1.0)
                            {
                                _6412 = true;
                            }
                            else
                            {
                                _6412 = _6483.x < DeferredShadows_1.gShadowRect.data[_6421].x;
                            }
                            if (_6412)
                            {
                                _6412 = true;
                            }
                            else
                            {
                                _6412 = _6483.y < DeferredShadows_1.gShadowRect.data[_6421].y;
                            }
                            if (_6412)
                            {
                                _6412 = true;
                            }
                            else
                            {
                                _6412 = _6483.x > DeferredShadows_1.gShadowRect.data[_6421].z;
                            }
                            if (_6412)
                            {
                                _6412 = true;
                            }
                            else
                            {
                                _6412 = _6483.y > DeferredShadows_1.gShadowRect.data[_6421].w;
                            }
                            if (_6412)
                            {
                                _6408 = 1.0;
                                break;
                            }
                            float _6522 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6530 = vec4(DeferredShadows_1.gShadowRect.data[_6421].xy + vec2(_6522), DeferredShadows_1.gShadowRect.data[_6421].zw - vec2(_6522));
                            _8580 = _6530;
                            _8581 = -1.0;
                            _8582 = _6488;
                            vec2 _6533 = _6483.xy;
                            _8484 = _6533;
                            _8485 = DeferredShadows_1.gShadowParams.x;
                            _8486 = _6440;
                            _8487 = DeferredShadows_1.gShadowParams.z;
                            _8488 = -1.0;
                            _8601 = _6530;
                            _8602 = -1.0;
                            _8603 = _6488;
                            _8511 = _6533;
                            _8512 = DeferredShadows_1.gShadowParams.x;
                            _8513 = _6440;
                            _8514 = DeferredShadows_1.gShadowParams.z;
                            _8515 = -1.0;
                        }
                        do
                        {
                            if (_8488 >= 0.0)
                            {
                                _7127 = _8488;
                                break;
                            }
                            do
                            {
                                if (_8486 == 1)
                                {
                                    float _7154 = _8487 * _8485;
                                    float _7155 = _7154 * 0.5;
                                    float _7156 = _7154 * (-0.5);
                                    do
                                    {
                                        vec2 _7252 = clamp(_8484 + vec2(_7156), _8580.xy, _8580.zw);
                                        if (_8581 < 0.0)
                                        {
                                            _7245 = texture(tex8, vec3(_7252, _8582));
                                            break;
                                        }
                                        _7245 = texture(tex9, vec4(vec3(_7252, _8581), _8582));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7274 = clamp(_8484 + vec2(_7155, _7156), _8580.xy, _8580.zw);
                                        if (_8581 < 0.0)
                                        {
                                            _7267 = texture(tex8, vec3(_7274, _8582));
                                            break;
                                        }
                                        _7267 = texture(tex9, vec4(vec3(_7274, _8581), _8582));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7296 = clamp(_8484 + vec2(_7156, _7155), _8580.xy, _8580.zw);
                                        if (_8581 < 0.0)
                                        {
                                            _7289 = texture(tex8, vec3(_7296, _8582));
                                            break;
                                        }
                                        _7289 = texture(tex9, vec4(vec3(_7296, _8581), _8582));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7318 = clamp(_8484 + vec2(_7155), _8580.xy, _8580.zw);
                                        if (_8581 < 0.0)
                                        {
                                            _7311 = texture(tex8, vec3(_7318, _8582));
                                            break;
                                        }
                                        _7311 = texture(tex9, vec4(vec3(_7318, _8581), _8582));
                                        break;
                                    } while(false);
                                    _7144 = (((_7245 + _7267) + _7289) + _7311) * 0.25;
                                    break;
                                }
                                if (_8486 == 2)
                                {
                                    int _7146 = -1;
                                    float _7147 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7146 <= 1))
                                        {
                                            break;
                                        }
                                        int _7148 = -1;
                                        for (;;)
                                        {
                                            if (!(_7148 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7340 = clamp(_8484 + (vec2(float(_7148), float(_7146)) * (_8487 * _8485)), _8580.xy, _8580.zw);
                                                if (_8581 < 0.0)
                                                {
                                                    _7333 = texture(tex8, vec3(_7340, _8582));
                                                    break;
                                                }
                                                _7333 = texture(tex9, vec4(vec3(_7340, _8581), _8582));
                                                break;
                                            } while(false);
                                            _7148++;
                                            _7147 += _7333;
                                            continue;
                                        }
                                        _7146++;
                                        continue;
                                    }
                                    _7144 = _7147 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8486 >= 3)
                                {
                                    _7145 = _8486 <= 5;
                                }
                                else
                                {
                                    _7145 = false;
                                }
                                if (_7145)
                                {
                                    int _7227 = 3 + (2 * (_8486 - 3));
                                    vec2 _7366 = (_8484 / vec2(_8485)) + vec2(0.5);
                                    vec2 _7367 = floor(_7366);
                                    vec2 _7368 = _7366 - _7367;
                                    vec2 _7371 = (_7367 - vec2(0.5)) * _8485;
                                    float _7372 = _7368.x;
                                    if (_7227 == 3)
                                    {
                                        float _7487 = 2.0 * _7372;
                                        float _7488 = 3.0 - _7487;
                                        float _7489 = 1.0 + _7487;
                                        _7354 = vec4(_7488, _7489, 0.0, 0.0);
                                        _7355 = vec4(((2.0 - _7372) / _7488) - 1.0, (_7372 / _7489) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7227 == 5)
                                        {
                                            float _7472 = 3.0 * _7372;
                                            float _7473 = 4.0 - _7472;
                                            float _7474 = 1.0 + _7472;
                                            _7354 = vec4(_7473, 7.0, _7474, 0.0);
                                            _7355 = vec4(((3.0 - (2.0 * _7372)) / _7473) - 2.0, (3.0 + _7372) * 0.14285714924335479736328125, (_7372 / _7474) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7446 = 5.0 * _7372;
                                            float _7447 = _7446 - 6.0;
                                            float _7448 = 11.0 * _7372;
                                            float _7449 = _7448 - 28.0;
                                            float _7451 = (-17.0) - _7448;
                                            float _7453 = (-1.0) - _7446;
                                            _7354 = vec4(_7447, _7449, _7451, _7453);
                                            float _7455 = 4.0 * _7372;
                                            _7355 = vec4(((_7455 - 5.0) / _7447) - 3.0, ((_7455 - 16.0) / _7449) - 1.0, (((-5.0) - (7.0 * _7372)) / _7451) + 1.0, ((-_7372) / _7453) + 3.0);
                                        }
                                    }
                                    float _7374 = _7368.y;
                                    if (_7227 == 3)
                                    {
                                        float _7544 = 2.0 * _7374;
                                        float _7545 = 3.0 - _7544;
                                        float _7546 = 1.0 + _7544;
                                        _7356 = vec4(_7545, _7546, 0.0, 0.0);
                                        _7357 = vec4(((2.0 - _7374) / _7545) - 1.0, (_7374 / _7546) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7227 == 5)
                                        {
                                            float _7529 = 3.0 * _7374;
                                            float _7530 = 4.0 - _7529;
                                            float _7531 = 1.0 + _7529;
                                            _7356 = vec4(_7530, 7.0, _7531, 0.0);
                                            _7357 = vec4(((3.0 - (2.0 * _7374)) / _7530) - 2.0, (3.0 + _7374) * 0.14285714924335479736328125, (_7374 / _7531) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7503 = 5.0 * _7374;
                                            float _7504 = _7503 - 6.0;
                                            float _7505 = 11.0 * _7374;
                                            float _7506 = _7505 - 28.0;
                                            float _7508 = (-17.0) - _7505;
                                            float _7510 = (-1.0) - _7503;
                                            _7356 = vec4(_7504, _7506, _7508, _7510);
                                            float _7512 = 4.0 * _7374;
                                            _7357 = vec4(((_7512 - 5.0) / _7504) - 3.0, ((_7512 - 16.0) / _7506) - 1.0, (((-5.0) - (7.0 * _7374)) / _7508) + 1.0, ((-_7374) / _7510) + 3.0);
                                        }
                                    }
                                    int _7377 = (_7227 / 2) + 1;
                                    int _7358 = 0;
                                    float _7359 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7358 < 4))
                                        {
                                            break;
                                        }
                                        if (_7358 >= _7377)
                                        {
                                            break;
                                        }
                                        int _7360 = 0;
                                        for (;;)
                                        {
                                            if (!(_7360 < 4))
                                            {
                                                break;
                                            }
                                            if (_7360 >= _7377)
                                            {
                                                break;
                                            }
                                            int _7402 = _7360;
                                            do
                                            {
                                                vec2 _7563 = clamp(_7371 + (vec2(_7355[_7402], _7357[_7358]) * _8485), _8580.xy, _8580.zw);
                                                if (_8581 < 0.0)
                                                {
                                                    _7556 = texture(tex8, vec3(_7563, _8582));
                                                    break;
                                                }
                                                _7556 = texture(tex9, vec4(vec3(_7563, _8581), _8582));
                                                break;
                                            } while(false);
                                            _7360++;
                                            _7359 += ((_7354[_7402] * _7356[_7358]) * _7556);
                                            continue;
                                        }
                                        _7358++;
                                        continue;
                                    }
                                    _7144 = _7359 / (dot(_7354, vec4(1.0)) * dot(_7356, vec4(1.0)));
                                    break;
                                }
                                if (_8486 == 6)
                                {
                                    int _7237 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7238 = _8487 * _8485;
                                    float _7582 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7577 = 0;
                                    float _7578 = 0.0;
                                    float _7583 = float(_7237);
                                    for (;;)
                                    {
                                        if (!(_7577 < 32))
                                        {
                                            break;
                                        }
                                        if (_7577 >= _7237)
                                        {
                                            break;
                                        }
                                        float _7604 = (float(_7577) * 2.3999631404876708984375) + _7582;
                                        do
                                        {
                                            vec2 _7637 = clamp(_8484 + (vec2(cos(_7604), sin(_7604)) * (sqrt((float(_7577) + 0.5) / _7583) * _7238)), _8580.xy, _8580.zw);
                                            if (_8581 < 0.0)
                                            {
                                                _7630 = texture(tex8, vec3(_7637, _8582));
                                                break;
                                            }
                                            _7630 = texture(tex9, vec4(vec3(_7637, _8581), _8582));
                                            break;
                                        } while(false);
                                        _7577++;
                                        _7578 += _7630;
                                        continue;
                                    }
                                    _7144 = _7578 / _7583;
                                    break;
                                }
                                do
                                {
                                    vec2 _7659 = clamp(_8484, _8580.xy, _8580.zw);
                                    if (_8581 < 0.0)
                                    {
                                        _7652 = texture(tex8, vec3(_7659, _8582));
                                        break;
                                    }
                                    _7652 = texture(tex9, vec4(vec3(_7659, _8581), _8582));
                                    break;
                                } while(false);
                                _7144 = _7652;
                                break;
                            } while(false);
                            _7127 = _7144;
                            break;
                        } while(false);
                        if (_6411 > 0.0)
                        {
                            do
                            {
                                if (_8515 >= 0.0)
                                {
                                    _7674 = _8515;
                                    break;
                                }
                                do
                                {
                                    if (_8513 == 1)
                                    {
                                        float _7701 = _8514 * _8512;
                                        float _7702 = _7701 * 0.5;
                                        float _7703 = _7701 * (-0.5);
                                        do
                                        {
                                            vec2 _7799 = clamp(_8511 + vec2(_7703), _8601.xy, _8601.zw);
                                            if (_8602 < 0.0)
                                            {
                                                _7792 = texture(tex8, vec3(_7799, _8603));
                                                break;
                                            }
                                            _7792 = texture(tex9, vec4(vec3(_7799, _8602), _8603));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7821 = clamp(_8511 + vec2(_7702, _7703), _8601.xy, _8601.zw);
                                            if (_8602 < 0.0)
                                            {
                                                _7814 = texture(tex8, vec3(_7821, _8603));
                                                break;
                                            }
                                            _7814 = texture(tex9, vec4(vec3(_7821, _8602), _8603));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7843 = clamp(_8511 + vec2(_7703, _7702), _8601.xy, _8601.zw);
                                            if (_8602 < 0.0)
                                            {
                                                _7836 = texture(tex8, vec3(_7843, _8603));
                                                break;
                                            }
                                            _7836 = texture(tex9, vec4(vec3(_7843, _8602), _8603));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7865 = clamp(_8511 + vec2(_7702), _8601.xy, _8601.zw);
                                            if (_8602 < 0.0)
                                            {
                                                _7858 = texture(tex8, vec3(_7865, _8603));
                                                break;
                                            }
                                            _7858 = texture(tex9, vec4(vec3(_7865, _8602), _8603));
                                            break;
                                        } while(false);
                                        _7691 = (((_7792 + _7814) + _7836) + _7858) * 0.25;
                                        break;
                                    }
                                    if (_8513 == 2)
                                    {
                                        int _7693 = -1;
                                        float _7694 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7693 <= 1))
                                            {
                                                break;
                                            }
                                            int _7695 = -1;
                                            for (;;)
                                            {
                                                if (!(_7695 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7887 = clamp(_8511 + (vec2(float(_7695), float(_7693)) * (_8514 * _8512)), _8601.xy, _8601.zw);
                                                    if (_8602 < 0.0)
                                                    {
                                                        _7880 = texture(tex8, vec3(_7887, _8603));
                                                        break;
                                                    }
                                                    _7880 = texture(tex9, vec4(vec3(_7887, _8602), _8603));
                                                    break;
                                                } while(false);
                                                _7695++;
                                                _7694 += _7880;
                                                continue;
                                            }
                                            _7693++;
                                            continue;
                                        }
                                        _7691 = _7694 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8513 >= 3)
                                    {
                                        _7692 = _8513 <= 5;
                                    }
                                    else
                                    {
                                        _7692 = false;
                                    }
                                    if (_7692)
                                    {
                                        int _7774 = 3 + (2 * (_8513 - 3));
                                        vec2 _7913 = (_8511 / vec2(_8512)) + vec2(0.5);
                                        vec2 _7914 = floor(_7913);
                                        vec2 _7915 = _7913 - _7914;
                                        vec2 _7918 = (_7914 - vec2(0.5)) * _8512;
                                        float _7919 = _7915.x;
                                        if (_7774 == 3)
                                        {
                                            float _8034 = 2.0 * _7919;
                                            float _8035 = 3.0 - _8034;
                                            float _8036 = 1.0 + _8034;
                                            _7901 = vec4(_8035, _8036, 0.0, 0.0);
                                            _7902 = vec4(((2.0 - _7919) / _8035) - 1.0, (_7919 / _8036) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7774 == 5)
                                            {
                                                float _8019 = 3.0 * _7919;
                                                float _8020 = 4.0 - _8019;
                                                float _8021 = 1.0 + _8019;
                                                _7901 = vec4(_8020, 7.0, _8021, 0.0);
                                                _7902 = vec4(((3.0 - (2.0 * _7919)) / _8020) - 2.0, (3.0 + _7919) * 0.14285714924335479736328125, (_7919 / _8021) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7993 = 5.0 * _7919;
                                                float _7994 = _7993 - 6.0;
                                                float _7995 = 11.0 * _7919;
                                                float _7996 = _7995 - 28.0;
                                                float _7998 = (-17.0) - _7995;
                                                float _8000 = (-1.0) - _7993;
                                                _7901 = vec4(_7994, _7996, _7998, _8000);
                                                float _8002 = 4.0 * _7919;
                                                _7902 = vec4(((_8002 - 5.0) / _7994) - 3.0, ((_8002 - 16.0) / _7996) - 1.0, (((-5.0) - (7.0 * _7919)) / _7998) + 1.0, ((-_7919) / _8000) + 3.0);
                                            }
                                        }
                                        float _7921 = _7915.y;
                                        if (_7774 == 3)
                                        {
                                            float _8091 = 2.0 * _7921;
                                            float _8092 = 3.0 - _8091;
                                            float _8093 = 1.0 + _8091;
                                            _7903 = vec4(_8092, _8093, 0.0, 0.0);
                                            _7904 = vec4(((2.0 - _7921) / _8092) - 1.0, (_7921 / _8093) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7774 == 5)
                                            {
                                                float _8076 = 3.0 * _7921;
                                                float _8077 = 4.0 - _8076;
                                                float _8078 = 1.0 + _8076;
                                                _7903 = vec4(_8077, 7.0, _8078, 0.0);
                                                _7904 = vec4(((3.0 - (2.0 * _7921)) / _8077) - 2.0, (3.0 + _7921) * 0.14285714924335479736328125, (_7921 / _8078) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8050 = 5.0 * _7921;
                                                float _8051 = _8050 - 6.0;
                                                float _8052 = 11.0 * _7921;
                                                float _8053 = _8052 - 28.0;
                                                float _8055 = (-17.0) - _8052;
                                                float _8057 = (-1.0) - _8050;
                                                _7903 = vec4(_8051, _8053, _8055, _8057);
                                                float _8059 = 4.0 * _7921;
                                                _7904 = vec4(((_8059 - 5.0) / _8051) - 3.0, ((_8059 - 16.0) / _8053) - 1.0, (((-5.0) - (7.0 * _7921)) / _8055) + 1.0, ((-_7921) / _8057) + 3.0);
                                            }
                                        }
                                        int _7924 = (_7774 / 2) + 1;
                                        int _7905 = 0;
                                        float _7906 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7905 < 4))
                                            {
                                                break;
                                            }
                                            if (_7905 >= _7924)
                                            {
                                                break;
                                            }
                                            int _7907 = 0;
                                            for (;;)
                                            {
                                                if (!(_7907 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7907 >= _7924)
                                                {
                                                    break;
                                                }
                                                int _7949 = _7907;
                                                do
                                                {
                                                    vec2 _8110 = clamp(_7918 + (vec2(_7902[_7949], _7904[_7905]) * _8512), _8601.xy, _8601.zw);
                                                    if (_8602 < 0.0)
                                                    {
                                                        _8103 = texture(tex8, vec3(_8110, _8603));
                                                        break;
                                                    }
                                                    _8103 = texture(tex9, vec4(vec3(_8110, _8602), _8603));
                                                    break;
                                                } while(false);
                                                _7907++;
                                                _7906 += ((_7901[_7949] * _7903[_7905]) * _8103);
                                                continue;
                                            }
                                            _7905++;
                                            continue;
                                        }
                                        _7691 = _7906 / (dot(_7901, vec4(1.0)) * dot(_7903, vec4(1.0)));
                                        break;
                                    }
                                    if (_8513 == 6)
                                    {
                                        int _7784 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7785 = _8514 * _8512;
                                        float _8129 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8124 = 0;
                                        float _8125 = 0.0;
                                        float _8130 = float(_7784);
                                        for (;;)
                                        {
                                            if (!(_8124 < 32))
                                            {
                                                break;
                                            }
                                            if (_8124 >= _7784)
                                            {
                                                break;
                                            }
                                            float _8151 = (float(_8124) * 2.3999631404876708984375) + _8129;
                                            do
                                            {
                                                vec2 _8184 = clamp(_8511 + (vec2(cos(_8151), sin(_8151)) * (sqrt((float(_8124) + 0.5) / _8130) * _7785)), _8601.xy, _8601.zw);
                                                if (_8602 < 0.0)
                                                {
                                                    _8177 = texture(tex8, vec3(_8184, _8603));
                                                    break;
                                                }
                                                _8177 = texture(tex9, vec4(vec3(_8184, _8602), _8603));
                                                break;
                                            } while(false);
                                            _8124++;
                                            _8125 += _8177;
                                            continue;
                                        }
                                        _7691 = _8125 / _8130;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8206 = clamp(_8511, _8601.xy, _8601.zw);
                                        if (_8602 < 0.0)
                                        {
                                            _8199 = texture(tex8, vec3(_8206, _8603));
                                            break;
                                        }
                                        _8199 = texture(tex9, vec4(vec3(_8206, _8602), _8603));
                                        break;
                                    } while(false);
                                    _7691 = _8199;
                                    break;
                                } while(false);
                                _7674 = _7691;
                                break;
                            } while(false);
                            _6413 = mix(_7127, _7674, _6411);
                        }
                        else
                        {
                            _6413 = _7127;
                        }
                        _6408 = mix(1.0, _6413, SceneLights_1.gObjectLights.data[_6005].shadow.y);
                        break;
                    } while(false);
                    _6006 = _6408;
                }
                else
                {
                    _6006 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6005].shadow.x + 0.5) - 1) == 16)
                {
                    _6004 = _6006;
                }
                do
                {
                    int _8228 = int(SceneLights_1.gObjectLights.data[_6005].color.w);
                    if (_8228 == 3)
                    {
                        _8223 = -SceneLights_1.gObjectLights.data[_6005].direction.xyz;
                        _8221 = 0.0;
                        _8222 = 1.0;
                    }
                    else
                    {
                        vec3 _8233 = SceneLights_1.gObjectLights.data[_6005].position.xyz - vView.xyz;
                        float _8235 = max(length(_8233), 9.9999999747524270787835121154785e-07);
                        if (_8235 >= SceneLights_1.gObjectLights.data[_6005].position.w)
                        {
                            break;
                        }
                        vec3 _8241 = _8233 / vec3(_8235);
                        float _8242 = _8235 / SceneLights_1.gObjectLights.data[_6005].position.w;
                        float _8247 = clamp(1.0 - (((_8242 * _8242) * _8242) * _8242), 0.0, 1.0);
                        float _8259 = (_8247 * _8247) / max((SceneLights_1.gObjectLights.data[_6005].attenuation.x + (SceneLights_1.gObjectLights.data[_6005].attenuation.y * _8235)) + ((SceneLights_1.gObjectLights.data[_6005].attenuation.z * _8235) * _8235), 9.9999999747524270787835121154785e-07);
                        if (_8228 == 2)
                        {
                            float _8301 = dot(-_8241, SceneLights_1.gObjectLights.data[_6005].direction.xyz);
                            if (_8301 <= SceneLights_1.gObjectLights.data[_6005].spot.y)
                            {
                                break;
                            }
                            if (_8301 < SceneLights_1.gObjectLights.data[_6005].spot.x)
                            {
                                _8222 = _8259 * pow(max((_8301 - SceneLights_1.gObjectLights.data[_6005].spot.y) / max(SceneLights_1.gObjectLights.data[_6005].spot.x - SceneLights_1.gObjectLights.data[_6005].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6005].direction.w);
                            }
                            else
                            {
                                _8222 = _8259;
                            }
                            _8221 = 0.0;
                        }
                        else
                        {
                            if (_8228 == 4)
                            {
                                vec3 _8266 = -_8233;
                                float _8269 = dot(_8266, SceneLights_1.gObjectLights.data[_6005].direction.xyz);
                                if (_8269 <= SceneLights_1.gObjectLights.data[_6005].attenuation.w)
                                {
                                    break;
                                }
                                float _8281 = sqrt(SceneLights_1.gObjectLights.data[_6005].attenuation.w * 0.5);
                                if (_8281 > 0.0)
                                {
                                    _8221 = smoothstep(SceneLights_1.gObjectLights.data[_6005].attenuation.w, SceneLights_1.gObjectLights.data[_6005].attenuation.w + _8281, _8269);
                                }
                                else
                                {
                                    _8221 = 1.0;
                                }
                                float _8289 = dot(_8266, cross(SceneLights_1.gObjectLights.data[_6005].direction.xyz, SceneLights_1.gObjectLights.data[_6005].up.xyz) * SceneLights_1.gObjectLights.data[_6005].up.w) / _8269;
                                float _8291 = dot(_8266, SceneLights_1.gObjectLights.data[_6005].up.xyz) / _8269;
                                float _8372 = SceneLights_1.gObjectLights.data[_6005].beam.y + (SceneLights_1.gObjectLights.data[_6005].beam.w * clamp(_8289 / SceneLights_1.gObjectLights.data[_6005].shape.z, 0.0, 1.0));
                                float _8389 = SceneLights_1.gObjectLights.data[_6005].spot.y / max(abs(_8291 - SceneLights_1.gObjectLights.data[_6005].spot.x), SceneLights_1.gObjectLights.data[_6005].spot.y);
                                float _8293 = _8221;
                                _8221 = max(0.0, SceneLights_1.gObjectLights.data[_6005].direction.w);
                                _8222 = _8259 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6005].shape.x, SceneLights_1.gObjectLights.data[_6005].beam.x, abs(_8289))) * (1.0 - smoothstep(_8372 - SceneLights_1.gObjectLights.data[_6005].spot.w, _8372 + SceneLights_1.gObjectLights.data[_6005].spot.w, _8291))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6005].shape.y, SceneLights_1.gObjectLights.data[_6005].beam.z, -_8291))) * mix(SceneLights_1.gObjectLights.data[_6005].shape.w, 1.0, _8389 * _8389)) * _8293);
                            }
                            else
                            {
                                _8221 = 0.0;
                                _8222 = _8259;
                            }
                        }
                        _8223 = _8241;
                    }
                    float _8327 = _8222 * _6006;
                    float _8329 = dot(_2928, _8223);
                    float _8334 = (_8329 + _8221) / (1.0 + _8221);
                    if (_8334 <= 0.0)
                    {
                        break;
                    }
                    _6002 += ((SceneLights_1.gObjectLights.data[_6005].color.xyz * _8334) * _8327);
                    if (_8329 <= 0.0)
                    {
                        break;
                    }
                    _6003 += ((SceneLights_1.gObjectLights.data[_6005].color.xyz * pow(max(dot(_2928, normalize(_8223 + _6050)), 0.0), _6054)) * _8327);
                    break;
                } while(false);
                _6005++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6006 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6006 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _6001 = max(_6393 - (_6348 * ((1.0 - _6004) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _6001 = _6393;
            }
            _6001 = (_6001 + (max(_6303 - _6348, vec3(0.0)) * min(_6002, vec3(1.0)))) + min(_6003 * _6006, vec3(1.0));
        }
        else
        {
            _6001 = _6303;
        }
        vec3 _8401 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8403 = _8401 * vec3(0.077399380505084991455078125);
        vec3 _8408 = pow((_8401 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8396;
        if (_8401.x <= 0.040449999272823333740234375)
        {
            _8396 = _8403.x;
        }
        else
        {
            _8396 = _8408.x;
        }
        float _8397;
        if (_8401.y <= 0.040449999272823333740234375)
        {
            _8397 = _8403.y;
        }
        else
        {
            _8397 = _8408.y;
        }
        float _8398;
        if (_8401.z <= 0.040449999272823333740234375)
        {
            _8398 = _8403.z;
        }
        else
        {
            _8398 = _8408.z;
        }
        _6000 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8396, _8397, _8398), _6001, vec3(_6149)), _8570.w);
        break;
    } while(false);
    rhi_FragColor = _6000;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _6000.w);
}

