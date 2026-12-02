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
    bool _6796 = false;
    vec3 _3048 = dFdx(vView.xyz);
    vec3 _3051 = dFdy(vView.xyz);
    vec3 _3023 = normalize(cross(_3048, _3051));
    vec3 _3017;
    if (dot(_3023, vView.xyz) > 0.0)
    {
        _3017 = -_3023;
    }
    else
    {
        _3017 = _3023;
    }
    float _3030 = length(vNormal.xyz);
    if (_3030 > 9.9999999747524270787835121154785e-07)
    {
        _3017 = vNormal.xyz / vec3(_3030);
    }
    else
    {
        _3017 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_3017, _3017) < (-0.89999997615814208984375))
    {
        _3017 = -_3017;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _3053;
    do
    {
        int _3054;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _3054 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _3054 = -1;
        }
        bool _3055;
        if (_3054 >= 0)
        {
            _3055 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _3055 = false;
        }
        if (_3055)
        {
            float _3089 = (SceneMaterial_1.gMatParams.z * float(_3054)) * 0.0039215688593685626983642578125;
            float _3056;
            if (_3089 > 0.9900000095367431640625)
            {
                _3056 = 1.0;
            }
            else
            {
                _3056 = _3089;
            }
            _3053 = _3056;
            break;
        }
        _3053 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _3053);
    bool _3115 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3116 = STAGES > 0;
    vec4 _3101;
    if (_3116)
    {
        if (S0_TEX != 0)
        {
            vec2 _3327;
            if (S0_UV == 1)
            {
                _3327 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3327 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3327 = vUv3;
                    }
                    else
                    {
                        _3327 = vUv0;
                    }
                }
            }
            _3101 = texture(tex0, _3327);
        }
        else
        {
            _3101 = vec4(1.0);
        }
    }
    else
    {
        _3101 = vec4(1.0);
    }
    bool _3128 = STAGES > 1;
    vec4 _3102;
    vec2 _3103;
    if (_3128)
    {
        if (S1_TEX != 0)
        {
            vec2 _3347;
            if (S1_UV == 1)
            {
                _3347 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3347 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3347 = vUv3;
                    }
                    else
                    {
                        _3347 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3367;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3386 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3389 = cos(_3386) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3391 = sin(_3386) * SceneMaterial_1.gStageBump.data[0].x;
                        _3367 = vec4(_3389, _3391, -_3391, _3389);
                    }
                    else
                    {
                        _3367 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3403 = ((_3101.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3405 = _3403.x;
                    float _3408 = _3403.y;
                    _3103 = _3347 + vec2((_3367.x * _3405) + (_3367.z * _3408), (_3367.y * _3405) + (_3367.w * _3408));
                }
                else
                {
                    _3103 = _3347;
                }
            }
            else
            {
                _3103 = _3347;
            }
            _3102 = texture(tex1, _3103);
        }
        else
        {
            _3102 = vec4(1.0);
        }
    }
    else
    {
        _3102 = vec4(1.0);
    }
    bool _3153 = STAGES > 2;
    vec4 _3104;
    if (_3153)
    {
        if (S2_TEX != 0)
        {
            vec2 _3417;
            if (S2_UV == 1)
            {
                _3417 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3417 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3417 = vUv3;
                    }
                    else
                    {
                        _3417 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3437;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3456 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3459 = cos(_3456) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3461 = sin(_3456) * SceneMaterial_1.gStageBump.data[1].x;
                        _3437 = vec4(_3459, _3461, -_3461, _3459);
                    }
                    else
                    {
                        _3437 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3473 = ((_3102.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3475 = _3473.x;
                    float _3478 = _3473.y;
                    _3103 = _3417 + vec2((_3437.x * _3475) + (_3437.z * _3478), (_3437.y * _3475) + (_3437.w * _3478));
                }
                else
                {
                    _3103 = _3417;
                }
            }
            else
            {
                _3103 = _3417;
            }
            _3104 = texture(tex2, _3103);
        }
        else
        {
            _3104 = vec4(1.0);
        }
    }
    else
    {
        _3104 = vec4(1.0);
    }
    bool _3178 = STAGES > 3;
    vec4 _3105;
    if (_3178)
    {
        if (S3_TEX != 0)
        {
            vec2 _3487;
            if (S3_UV == 1)
            {
                _3487 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3487 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3487 = vUv3;
                    }
                    else
                    {
                        _3487 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3507;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3526 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3529 = cos(_3526) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3531 = sin(_3526) * SceneMaterial_1.gStageBump.data[2].x;
                        _3507 = vec4(_3529, _3531, -_3531, _3529);
                    }
                    else
                    {
                        _3507 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3543 = ((_3104.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3545 = _3543.x;
                    float _3548 = _3543.y;
                    _3103 = _3487 + vec2((_3507.x * _3545) + (_3507.z * _3548), (_3507.y * _3545) + (_3507.w * _3548));
                }
                else
                {
                    _3103 = _3487;
                }
            }
            else
            {
                _3103 = _3487;
            }
            _3105 = texture(tex3, _3103);
        }
        else
        {
            _3105 = vec4(1.0);
        }
    }
    else
    {
        _3105 = vec4(1.0);
    }
    if (_3116)
    {
        if (S0_TEX == 2)
        {
            if (_3101.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3128)
    {
        if (S1_TEX == 2)
        {
            if (_3102.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3153)
    {
        if (S2_TEX == 2)
        {
            if (_3104.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3178)
    {
        if (S3_TEX == 2)
        {
            if (_3105.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3106;
    if (_3115)
    {
        _3106 = S0_COLOR_OP != 22;
    }
    else
    {
        _3106 = false;
    }
    vec4 _3557;
    if (_3106)
    {
        vec3 _3606 = clamp(_3101.xyz, vec3(0.0), vec3(1.0));
        vec3 _3574 = _3606 * 12.9200000762939453125;
        vec3 _3578 = (pow(_3606, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3568;
        if (_3606.x <= 0.003130800090730190277099609375)
        {
            _3568 = _3574.x;
        }
        else
        {
            _3568 = _3578.x;
        }
        float _3569;
        if (_3606.y <= 0.003130800090730190277099609375)
        {
            _3569 = _3574.y;
        }
        else
        {
            _3569 = _3578.y;
        }
        float _3570;
        if (_3606.z <= 0.003130800090730190277099609375)
        {
            _3570 = _3574.z;
        }
        else
        {
            _3570 = _3578.z;
        }
        _3557 = vec4(vec3(_3568, _3569, _3570), _3101.w);
    }
    else
    {
        _3557 = _3101;
    }
    bool _3607;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3607 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3607 = false;
    }
    vec4 _3608;
    if (_3607)
    {
        _3608 = vec4(0.0, 0.0, 0.0, _3557.w);
    }
    else
    {
        _3608 = _3557;
    }
    if (_3115)
    {
        _3106 = S1_COLOR_OP != 22;
    }
    else
    {
        _3106 = false;
    }
    vec4 _3635;
    if (_3106)
    {
        vec3 _3684 = clamp(_3102.xyz, vec3(0.0), vec3(1.0));
        vec3 _3652 = _3684 * 12.9200000762939453125;
        vec3 _3656 = (pow(_3684, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3646;
        if (_3684.x <= 0.003130800090730190277099609375)
        {
            _3646 = _3652.x;
        }
        else
        {
            _3646 = _3656.x;
        }
        float _3647;
        if (_3684.y <= 0.003130800090730190277099609375)
        {
            _3647 = _3652.y;
        }
        else
        {
            _3647 = _3656.y;
        }
        float _3648;
        if (_3684.z <= 0.003130800090730190277099609375)
        {
            _3648 = _3652.z;
        }
        else
        {
            _3648 = _3656.z;
        }
        _3635 = vec4(vec3(_3646, _3647, _3648), _3102.w);
    }
    else
    {
        _3635 = _3102;
    }
    bool _3685;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3685 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3685 = false;
    }
    vec4 _3686;
    if (_3685)
    {
        _3686 = vec4(0.0, 0.0, 0.0, _3635.w);
    }
    else
    {
        _3686 = _3635;
    }
    if (_3115)
    {
        _3106 = S2_COLOR_OP != 22;
    }
    else
    {
        _3106 = false;
    }
    vec4 _3713;
    if (_3106)
    {
        vec3 _3762 = clamp(_3104.xyz, vec3(0.0), vec3(1.0));
        vec3 _3730 = _3762 * 12.9200000762939453125;
        vec3 _3734 = (pow(_3762, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3724;
        if (_3762.x <= 0.003130800090730190277099609375)
        {
            _3724 = _3730.x;
        }
        else
        {
            _3724 = _3734.x;
        }
        float _3725;
        if (_3762.y <= 0.003130800090730190277099609375)
        {
            _3725 = _3730.y;
        }
        else
        {
            _3725 = _3734.y;
        }
        float _3726;
        if (_3762.z <= 0.003130800090730190277099609375)
        {
            _3726 = _3730.z;
        }
        else
        {
            _3726 = _3734.z;
        }
        _3713 = vec4(vec3(_3724, _3725, _3726), _3104.w);
    }
    else
    {
        _3713 = _3104;
    }
    bool _3763;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3763 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3763 = false;
    }
    vec4 _3764;
    if (_3763)
    {
        _3764 = vec4(0.0, 0.0, 0.0, _3713.w);
    }
    else
    {
        _3764 = _3713;
    }
    vec4 _3791;
    if (_3115)
    {
        vec3 _3840 = clamp(_3105.xyz, vec3(0.0), vec3(1.0));
        vec3 _3808 = _3840 * 12.9200000762939453125;
        vec3 _3812 = (pow(_3840, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3802;
        if (_3840.x <= 0.003130800090730190277099609375)
        {
            _3802 = _3808.x;
        }
        else
        {
            _3802 = _3812.x;
        }
        float _3803;
        if (_3840.y <= 0.003130800090730190277099609375)
        {
            _3803 = _3808.y;
        }
        else
        {
            _3803 = _3812.y;
        }
        float _3804;
        if (_3840.z <= 0.003130800090730190277099609375)
        {
            _3804 = _3808.z;
        }
        else
        {
            _3804 = _3812.z;
        }
        _3791 = vec4(vec3(_3802, _3803, _3804), _3105.w);
    }
    else
    {
        _3791 = _3105;
    }
    bool _3841;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3841 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3841 = false;
    }
    vec4 _3842;
    if (_3841)
    {
        _3842 = vec4(0.0, 0.0, 0.0, _3791.w);
    }
    else
    {
        _3842 = _3791;
    }
    if (_3128)
    {
        _3106 = S1_TEX != 0;
    }
    else
    {
        _3106 = false;
    }
    if (_3106)
    {
        _3106 = S1_COLOR_OP != 22;
    }
    else
    {
        _3106 = false;
    }
    if (_3106)
    {
        _3106 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _3106 = false;
    }
    vec4 _3107;
    if (_3106)
    {
        vec4 _3870;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _3870 = _3102;
                break;
            }
            bool _3883 = _3102.w > 0.5;
            vec3 _3871;
            if (_3883)
            {
                _3871 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _3871 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _3903 = _3871;
            vec3 _3904 = _3102.xyz * _3903;
            float _3910 = max(max(_3904.x, _3904.y), max(_3904.z, 0.001000000047497451305389404296875));
            vec3 _3917 = _3904 * ((0.800000011920928955078125 * (1.0 - exp(_3910 * (-1.25)))) / _3910);
            if (!_3883)
            {
                _3871 = _3917 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _3102.w) * (1.0 - dot(_3608.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _3871 = _3917;
            }
            _3870 = vec4(_3871 * SceneEnvironment_1.gDialTint.w, _3102.w);
            break;
        } while(false);
        _3107 = _3870;
    }
    else
    {
        _3107 = _3686;
    }
    if (lit)
    {
        _3101 = _203;
    }
    else
    {
        _3101 = vDiffuse;
    }
    vec4 _3943;
    if (STAGES > 0)
    {
        int _3983 = S0_COLOR_ARG1 & 15;
        vec4 _3980;
        if (_3983 == 0)
        {
            _3980 = _3101;
        }
        else
        {
            if (_3983 == 2)
            {
                _3980 = _3608;
            }
            else
            {
                if (_3983 == 3)
                {
                    _3980 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3980 = _3101;
                }
            }
        }
        int _4000 = S0_COLOR_ARG2 & 15;
        vec4 _3997;
        if (_4000 == 0)
        {
            _3997 = _3101;
        }
        else
        {
            if (_4000 == 2)
            {
                _3997 = _3608;
            }
            else
            {
                if (_4000 == 3)
                {
                    _3997 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3997 = _3101;
                }
            }
        }
        vec4 _4014;
        if (S0_COLOR_OP == 2)
        {
            _4014 = _3980;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _4014 = _3997;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _4014 = _3980 * _3997;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _4014 = (_3980 * _3997) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _4014 = _3980 + _3997;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _4014 = mix(_3997, _3980, vec4(_3608.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _4014 = mix(_3997, _3980, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _4014 = mix(_3997, _3980, vec4(_3101.w));
                                    }
                                    else
                                    {
                                        _4014 = _3101;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4066 = S0_ALPHA_ARG1 & 15;
        vec4 _4063;
        if (_4066 == 0)
        {
            _4063 = _3101;
        }
        else
        {
            if (_4066 == 2)
            {
                _4063 = _3608;
            }
            else
            {
                if (_4066 == 3)
                {
                    _4063 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4063 = _3101;
                }
            }
        }
        int _4083 = S0_ALPHA_ARG2 & 15;
        vec4 _4080;
        if (_4083 == 0)
        {
            _4080 = _3101;
        }
        else
        {
            if (_4083 == 2)
            {
                _4080 = _3608;
            }
            else
            {
                if (_4083 == 3)
                {
                    _4080 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4080 = _3101;
                }
            }
        }
        vec4 _4097;
        if (S0_ALPHA_OP == 2)
        {
            _4097 = _4063;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _4097 = _4080;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _4097 = _4063 * _4080;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _4097 = (_4063 * _4080) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _4097 = _4063 + _4080;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _4097 = mix(_4080, _4063, vec4(_3608.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _4097 = mix(_4080, _4063, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _4097 = mix(_4080, _4063, vec4(_3101.w));
                                    }
                                    else
                                    {
                                        _4097 = _3101;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3943 = vec4(_4014.xyz, _4097.w);
    }
    else
    {
        _3943 = _3101;
    }
    if (STAGES > 1)
    {
        int _4160 = S1_COLOR_ARG1 & 15;
        vec4 _4157;
        if (_4160 == 0)
        {
            _4157 = _3101;
        }
        else
        {
            if (_4160 == 2)
            {
                _4157 = _3107;
            }
            else
            {
                if (_4160 == 3)
                {
                    _4157 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4157 = _3943;
                }
            }
        }
        int _4177 = S1_COLOR_ARG2 & 15;
        vec4 _4174;
        if (_4177 == 0)
        {
            _4174 = _3101;
        }
        else
        {
            if (_4177 == 2)
            {
                _4174 = _3107;
            }
            else
            {
                if (_4177 == 3)
                {
                    _4174 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4174 = _3943;
                }
            }
        }
        vec4 _4191;
        if (S1_COLOR_OP == 2)
        {
            _4191 = _4157;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4191 = _4174;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4191 = _4157 * _4174;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4191 = (_4157 * _4174) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4191 = _4157 + _4174;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4191 = mix(_4174, _4157, vec4(_3107.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4191 = mix(_4174, _4157, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4191 = mix(_4174, _4157, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4191 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4243 = S1_ALPHA_ARG1 & 15;
        vec4 _4240;
        if (_4243 == 0)
        {
            _4240 = _3101;
        }
        else
        {
            if (_4243 == 2)
            {
                _4240 = _3107;
            }
            else
            {
                if (_4243 == 3)
                {
                    _4240 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4240 = _3943;
                }
            }
        }
        int _4260 = S1_ALPHA_ARG2 & 15;
        vec4 _4257;
        if (_4260 == 0)
        {
            _4257 = _3101;
        }
        else
        {
            if (_4260 == 2)
            {
                _4257 = _3107;
            }
            else
            {
                if (_4260 == 3)
                {
                    _4257 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4257 = _3943;
                }
            }
        }
        vec4 _4274;
        if (S1_ALPHA_OP == 2)
        {
            _4274 = _4240;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4274 = _4257;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4274 = _4240 * _4257;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4274 = (_4240 * _4257) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4274 = _4240 + _4257;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4274 = mix(_4257, _4240, vec4(_3107.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4274 = mix(_4257, _4240, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4274 = mix(_4257, _4240, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4274 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3943 = vec4(_4191.xyz, _4274.w);
    }
    if (STAGES > 2)
    {
        int _4337 = S2_COLOR_ARG1 & 15;
        vec4 _4334;
        if (_4337 == 0)
        {
            _4334 = _3101;
        }
        else
        {
            if (_4337 == 2)
            {
                _4334 = _3764;
            }
            else
            {
                if (_4337 == 3)
                {
                    _4334 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4334 = _3943;
                }
            }
        }
        int _4354 = S2_COLOR_ARG2 & 15;
        vec4 _4351;
        if (_4354 == 0)
        {
            _4351 = _3101;
        }
        else
        {
            if (_4354 == 2)
            {
                _4351 = _3764;
            }
            else
            {
                if (_4354 == 3)
                {
                    _4351 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4351 = _3943;
                }
            }
        }
        vec4 _4368;
        if (S2_COLOR_OP == 2)
        {
            _4368 = _4334;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4368 = _4351;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4368 = _4334 * _4351;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4368 = (_4334 * _4351) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4368 = _4334 + _4351;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4368 = mix(_4351, _4334, vec4(_3764.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4368 = mix(_4351, _4334, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4368 = mix(_4351, _4334, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4368 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4420 = S2_ALPHA_ARG1 & 15;
        vec4 _4417;
        if (_4420 == 0)
        {
            _4417 = _3101;
        }
        else
        {
            if (_4420 == 2)
            {
                _4417 = _3764;
            }
            else
            {
                if (_4420 == 3)
                {
                    _4417 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4417 = _3943;
                }
            }
        }
        int _4437 = S2_ALPHA_ARG2 & 15;
        vec4 _4434;
        if (_4437 == 0)
        {
            _4434 = _3101;
        }
        else
        {
            if (_4437 == 2)
            {
                _4434 = _3764;
            }
            else
            {
                if (_4437 == 3)
                {
                    _4434 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4434 = _3943;
                }
            }
        }
        vec4 _4451;
        if (S2_ALPHA_OP == 2)
        {
            _4451 = _4417;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4451 = _4434;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4451 = _4417 * _4434;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4451 = (_4417 * _4434) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4451 = _4417 + _4434;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4451 = mix(_4434, _4417, vec4(_3764.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4451 = mix(_4434, _4417, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4451 = mix(_4434, _4417, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4451 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3943 = vec4(_4368.xyz, _4451.w);
    }
    if (STAGES > 3)
    {
        int _4514 = S3_COLOR_ARG1 & 15;
        vec4 _4511;
        if (_4514 == 0)
        {
            _4511 = _3101;
        }
        else
        {
            if (_4514 == 2)
            {
                _4511 = _3842;
            }
            else
            {
                if (_4514 == 3)
                {
                    _4511 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4511 = _3943;
                }
            }
        }
        int _4531 = S3_COLOR_ARG2 & 15;
        vec4 _4528;
        if (_4531 == 0)
        {
            _4528 = _3101;
        }
        else
        {
            if (_4531 == 2)
            {
                _4528 = _3842;
            }
            else
            {
                if (_4531 == 3)
                {
                    _4528 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4528 = _3943;
                }
            }
        }
        vec4 _4545;
        if (S3_COLOR_OP == 2)
        {
            _4545 = _4511;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4545 = _4528;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4545 = _4511 * _4528;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4545 = (_4511 * _4528) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4545 = _4511 + _4528;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4545 = mix(_4528, _4511, vec4(_3842.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4545 = mix(_4528, _4511, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4545 = mix(_4528, _4511, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4545 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4597 = S3_ALPHA_ARG1 & 15;
        vec4 _4594;
        if (_4597 == 0)
        {
            _4594 = _3101;
        }
        else
        {
            if (_4597 == 2)
            {
                _4594 = _3842;
            }
            else
            {
                if (_4597 == 3)
                {
                    _4594 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4594 = _3943;
                }
            }
        }
        int _4614 = S3_ALPHA_ARG2 & 15;
        vec4 _4611;
        if (_4614 == 0)
        {
            _4611 = _3101;
        }
        else
        {
            if (_4614 == 2)
            {
                _4611 = _3842;
            }
            else
            {
                if (_4614 == 3)
                {
                    _4611 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4611 = _3943;
                }
            }
        }
        vec4 _4628;
        if (S3_ALPHA_OP == 2)
        {
            _4628 = _4594;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4628 = _4611;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4628 = _4594 * _4611;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4628 = (_4594 * _4611) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4628 = _4594 + _4611;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4628 = mix(_4611, _4594, vec4(_3842.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4628 = mix(_4611, _4594, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4628 = mix(_4611, _4594, vec4(_3943.w));
                                    }
                                    else
                                    {
                                        _4628 = _3943;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3943 = vec4(_4545.xyz, _4628.w);
    }
    vec4 _8711 = _3943;
    vec4 _8712 = _3943;
    vec4 _8713 = _3943;
    if (lit)
    {
        vec4 _3307 = vec4(0.0, 0.0, 0.0, _3053);
        vec4 _4677;
        if (STAGES > 0)
        {
            int _4717 = S0_COLOR_ARG1 & 15;
            vec4 _4714;
            if (_4717 == 0)
            {
                _4714 = _3307;
            }
            else
            {
                if (_4717 == 2)
                {
                    _4714 = _3608;
                }
                else
                {
                    if (_4717 == 3)
                    {
                        _4714 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4714 = _3307;
                    }
                }
            }
            int _4734 = S0_COLOR_ARG2 & 15;
            vec4 _4731;
            if (_4734 == 0)
            {
                _4731 = _3307;
            }
            else
            {
                if (_4734 == 2)
                {
                    _4731 = _3608;
                }
                else
                {
                    if (_4734 == 3)
                    {
                        _4731 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4731 = _3307;
                    }
                }
            }
            vec4 _4748;
            if (S0_COLOR_OP == 2)
            {
                _4748 = _4714;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4748 = _4731;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4748 = _4714 * _4731;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4748 = (_4714 * _4731) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4748 = _4714 + _4731;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4748 = mix(_4731, _4714, vec4(_3608.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4748 = mix(_4731, _4714, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4748 = mix(_4731, _4714, vec4(_3053));
                                        }
                                        else
                                        {
                                            _4748 = _3307;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4800 = S0_ALPHA_ARG1 & 15;
            vec4 _4797;
            if (_4800 == 0)
            {
                _4797 = _3307;
            }
            else
            {
                if (_4800 == 2)
                {
                    _4797 = _3608;
                }
                else
                {
                    if (_4800 == 3)
                    {
                        _4797 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4797 = _3307;
                    }
                }
            }
            int _4817 = S0_ALPHA_ARG2 & 15;
            vec4 _4814;
            if (_4817 == 0)
            {
                _4814 = _3307;
            }
            else
            {
                if (_4817 == 2)
                {
                    _4814 = _3608;
                }
                else
                {
                    if (_4817 == 3)
                    {
                        _4814 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4814 = _3307;
                    }
                }
            }
            vec4 _4831;
            if (S0_ALPHA_OP == 2)
            {
                _4831 = _4797;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4831 = _4814;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4831 = _4797 * _4814;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4831 = (_4797 * _4814) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4831 = _4797 + _4814;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4831 = mix(_4814, _4797, vec4(_3608.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4831 = mix(_4814, _4797, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4831 = mix(_4814, _4797, vec4(_3053));
                                        }
                                        else
                                        {
                                            _4831 = _3307;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4677 = vec4(_4748.xyz, _4831.w);
        }
        else
        {
            _4677 = _3307;
        }
        if (STAGES > 1)
        {
            int _4894 = S1_COLOR_ARG1 & 15;
            vec4 _4891;
            if (_4894 == 0)
            {
                _4891 = _3307;
            }
            else
            {
                if (_4894 == 2)
                {
                    _4891 = _3107;
                }
                else
                {
                    if (_4894 == 3)
                    {
                        _4891 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4891 = _4677;
                    }
                }
            }
            int _4911 = S1_COLOR_ARG2 & 15;
            vec4 _4908;
            if (_4911 == 0)
            {
                _4908 = _3307;
            }
            else
            {
                if (_4911 == 2)
                {
                    _4908 = _3107;
                }
                else
                {
                    if (_4911 == 3)
                    {
                        _4908 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4908 = _4677;
                    }
                }
            }
            vec4 _4925;
            if (S1_COLOR_OP == 2)
            {
                _4925 = _4891;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4925 = _4908;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4925 = _4891 * _4908;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4925 = (_4891 * _4908) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4925 = _4891 + _4908;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4925 = mix(_4908, _4891, vec4(_3107.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4925 = mix(_4908, _4891, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4925 = mix(_4908, _4891, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _4925 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4977 = S1_ALPHA_ARG1 & 15;
            vec4 _4974;
            if (_4977 == 0)
            {
                _4974 = _3307;
            }
            else
            {
                if (_4977 == 2)
                {
                    _4974 = _3107;
                }
                else
                {
                    if (_4977 == 3)
                    {
                        _4974 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4974 = _4677;
                    }
                }
            }
            int _4994 = S1_ALPHA_ARG2 & 15;
            vec4 _4991;
            if (_4994 == 0)
            {
                _4991 = _3307;
            }
            else
            {
                if (_4994 == 2)
                {
                    _4991 = _3107;
                }
                else
                {
                    if (_4994 == 3)
                    {
                        _4991 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4991 = _4677;
                    }
                }
            }
            vec4 _5008;
            if (S1_ALPHA_OP == 2)
            {
                _5008 = _4974;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5008 = _4991;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5008 = _4974 * _4991;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5008 = (_4974 * _4991) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5008 = _4974 + _4991;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5008 = mix(_4991, _4974, vec4(_3107.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5008 = mix(_4991, _4974, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5008 = mix(_4991, _4974, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _5008 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4677 = vec4(_4925.xyz, _5008.w);
        }
        if (STAGES > 2)
        {
            int _5071 = S2_COLOR_ARG1 & 15;
            vec4 _5068;
            if (_5071 == 0)
            {
                _5068 = _3307;
            }
            else
            {
                if (_5071 == 2)
                {
                    _5068 = _3764;
                }
                else
                {
                    if (_5071 == 3)
                    {
                        _5068 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5068 = _4677;
                    }
                }
            }
            int _5088 = S2_COLOR_ARG2 & 15;
            vec4 _5085;
            if (_5088 == 0)
            {
                _5085 = _3307;
            }
            else
            {
                if (_5088 == 2)
                {
                    _5085 = _3764;
                }
                else
                {
                    if (_5088 == 3)
                    {
                        _5085 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5085 = _4677;
                    }
                }
            }
            vec4 _5102;
            if (S2_COLOR_OP == 2)
            {
                _5102 = _5068;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5102 = _5085;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5102 = _5068 * _5085;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5102 = (_5068 * _5085) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5102 = _5068 + _5085;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5102 = mix(_5085, _5068, vec4(_3764.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5102 = mix(_5085, _5068, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5102 = mix(_5085, _5068, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _5102 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5154 = S2_ALPHA_ARG1 & 15;
            vec4 _5151;
            if (_5154 == 0)
            {
                _5151 = _3307;
            }
            else
            {
                if (_5154 == 2)
                {
                    _5151 = _3764;
                }
                else
                {
                    if (_5154 == 3)
                    {
                        _5151 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5151 = _4677;
                    }
                }
            }
            int _5171 = S2_ALPHA_ARG2 & 15;
            vec4 _5168;
            if (_5171 == 0)
            {
                _5168 = _3307;
            }
            else
            {
                if (_5171 == 2)
                {
                    _5168 = _3764;
                }
                else
                {
                    if (_5171 == 3)
                    {
                        _5168 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5168 = _4677;
                    }
                }
            }
            vec4 _5185;
            if (S2_ALPHA_OP == 2)
            {
                _5185 = _5151;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5185 = _5168;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5185 = _5151 * _5168;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5185 = (_5151 * _5168) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5185 = _5151 + _5168;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5185 = mix(_5168, _5151, vec4(_3764.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5185 = mix(_5168, _5151, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5185 = mix(_5168, _5151, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _5185 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4677 = vec4(_5102.xyz, _5185.w);
        }
        if (STAGES > 3)
        {
            int _5248 = S3_COLOR_ARG1 & 15;
            vec4 _5245;
            if (_5248 == 0)
            {
                _5245 = _3307;
            }
            else
            {
                if (_5248 == 2)
                {
                    _5245 = _3842;
                }
                else
                {
                    if (_5248 == 3)
                    {
                        _5245 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5245 = _4677;
                    }
                }
            }
            int _5265 = S3_COLOR_ARG2 & 15;
            vec4 _5262;
            if (_5265 == 0)
            {
                _5262 = _3307;
            }
            else
            {
                if (_5265 == 2)
                {
                    _5262 = _3842;
                }
                else
                {
                    if (_5265 == 3)
                    {
                        _5262 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5262 = _4677;
                    }
                }
            }
            vec4 _5279;
            if (S3_COLOR_OP == 2)
            {
                _5279 = _5245;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5279 = _5262;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5279 = _5245 * _5262;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5279 = (_5245 * _5262) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5279 = _5245 + _5262;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5279 = mix(_5262, _5245, vec4(_3842.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5279 = mix(_5262, _5245, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5279 = mix(_5262, _5245, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _5279 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5331 = S3_ALPHA_ARG1 & 15;
            vec4 _5328;
            if (_5331 == 0)
            {
                _5328 = _3307;
            }
            else
            {
                if (_5331 == 2)
                {
                    _5328 = _3842;
                }
                else
                {
                    if (_5331 == 3)
                    {
                        _5328 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5328 = _4677;
                    }
                }
            }
            int _5348 = S3_ALPHA_ARG2 & 15;
            vec4 _5345;
            if (_5348 == 0)
            {
                _5345 = _3307;
            }
            else
            {
                if (_5348 == 2)
                {
                    _5345 = _3842;
                }
                else
                {
                    if (_5348 == 3)
                    {
                        _5345 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5345 = _4677;
                    }
                }
            }
            vec4 _5362;
            if (S3_ALPHA_OP == 2)
            {
                _5362 = _5328;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5362 = _5345;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5362 = _5328 * _5345;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5362 = (_5328 * _5345) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5362 = _5328 + _5345;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5362 = mix(_5345, _5328, vec4(_3842.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5362 = mix(_5345, _5328, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5362 = mix(_5345, _5328, vec4(_4677.w));
                                        }
                                        else
                                        {
                                            _5362 = _4677;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4677 = vec4(_5279.xyz, _5362.w);
        }
        _8712 = _4677;
        vec4 _5412;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5412 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _3053);
                break;
            }
            _5412 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _3053);
            break;
        } while(false);
        vec4 _5456;
        if (STAGES > 0)
        {
            int _5496 = S0_COLOR_ARG1 & 15;
            vec4 _5493;
            if (_5496 == 0)
            {
                _5493 = _5412;
            }
            else
            {
                if (_5496 == 2)
                {
                    _5493 = _3608;
                }
                else
                {
                    if (_5496 == 3)
                    {
                        _5493 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5493 = _5412;
                    }
                }
            }
            int _5513 = S0_COLOR_ARG2 & 15;
            vec4 _5510;
            if (_5513 == 0)
            {
                _5510 = _5412;
            }
            else
            {
                if (_5513 == 2)
                {
                    _5510 = _3608;
                }
                else
                {
                    if (_5513 == 3)
                    {
                        _5510 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5510 = _5412;
                    }
                }
            }
            vec4 _5527;
            if (S0_COLOR_OP == 2)
            {
                _5527 = _5493;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5527 = _5510;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5527 = _5493 * _5510;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5527 = (_5493 * _5510) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5527 = _5493 + _5510;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5527 = mix(_5510, _5493, vec4(_3608.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5527 = mix(_5510, _5493, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5527 = mix(_5510, _5493, vec4(_5412.w));
                                        }
                                        else
                                        {
                                            _5527 = _5412;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5579 = S0_ALPHA_ARG1 & 15;
            vec4 _5576;
            if (_5579 == 0)
            {
                _5576 = _5412;
            }
            else
            {
                if (_5579 == 2)
                {
                    _5576 = _3608;
                }
                else
                {
                    if (_5579 == 3)
                    {
                        _5576 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5576 = _5412;
                    }
                }
            }
            int _5596 = S0_ALPHA_ARG2 & 15;
            vec4 _5593;
            if (_5596 == 0)
            {
                _5593 = _5412;
            }
            else
            {
                if (_5596 == 2)
                {
                    _5593 = _3608;
                }
                else
                {
                    if (_5596 == 3)
                    {
                        _5593 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5593 = _5412;
                    }
                }
            }
            vec4 _5610;
            if (S0_ALPHA_OP == 2)
            {
                _5610 = _5576;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5610 = _5593;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5610 = _5576 * _5593;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5610 = (_5576 * _5593) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5610 = _5576 + _5593;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5610 = mix(_5593, _5576, vec4(_3608.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5610 = mix(_5593, _5576, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5610 = mix(_5593, _5576, vec4(_5412.w));
                                        }
                                        else
                                        {
                                            _5610 = _5412;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5456 = vec4(_5527.xyz, _5610.w);
        }
        else
        {
            _5456 = _5412;
        }
        if (STAGES > 1)
        {
            int _5673 = S1_COLOR_ARG1 & 15;
            vec4 _5670;
            if (_5673 == 0)
            {
                _5670 = _5412;
            }
            else
            {
                if (_5673 == 2)
                {
                    _5670 = _3107;
                }
                else
                {
                    if (_5673 == 3)
                    {
                        _5670 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5670 = _5456;
                    }
                }
            }
            int _5690 = S1_COLOR_ARG2 & 15;
            vec4 _5687;
            if (_5690 == 0)
            {
                _5687 = _5412;
            }
            else
            {
                if (_5690 == 2)
                {
                    _5687 = _3107;
                }
                else
                {
                    if (_5690 == 3)
                    {
                        _5687 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5687 = _5456;
                    }
                }
            }
            vec4 _5704;
            if (S1_COLOR_OP == 2)
            {
                _5704 = _5670;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5704 = _5687;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5704 = _5670 * _5687;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5704 = (_5670 * _5687) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5704 = _5670 + _5687;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5704 = mix(_5687, _5670, vec4(_3107.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5704 = mix(_5687, _5670, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5704 = mix(_5687, _5670, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _5704 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5756 = S1_ALPHA_ARG1 & 15;
            vec4 _5753;
            if (_5756 == 0)
            {
                _5753 = _5412;
            }
            else
            {
                if (_5756 == 2)
                {
                    _5753 = _3107;
                }
                else
                {
                    if (_5756 == 3)
                    {
                        _5753 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5753 = _5456;
                    }
                }
            }
            int _5773 = S1_ALPHA_ARG2 & 15;
            vec4 _5770;
            if (_5773 == 0)
            {
                _5770 = _5412;
            }
            else
            {
                if (_5773 == 2)
                {
                    _5770 = _3107;
                }
                else
                {
                    if (_5773 == 3)
                    {
                        _5770 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5770 = _5456;
                    }
                }
            }
            vec4 _5787;
            if (S1_ALPHA_OP == 2)
            {
                _5787 = _5753;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5787 = _5770;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5787 = _5753 * _5770;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5787 = (_5753 * _5770) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5787 = _5753 + _5770;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5787 = mix(_5770, _5753, vec4(_3107.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5787 = mix(_5770, _5753, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5787 = mix(_5770, _5753, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _5787 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5456 = vec4(_5704.xyz, _5787.w);
        }
        if (STAGES > 2)
        {
            int _5850 = S2_COLOR_ARG1 & 15;
            vec4 _5847;
            if (_5850 == 0)
            {
                _5847 = _5412;
            }
            else
            {
                if (_5850 == 2)
                {
                    _5847 = _3764;
                }
                else
                {
                    if (_5850 == 3)
                    {
                        _5847 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5847 = _5456;
                    }
                }
            }
            int _5867 = S2_COLOR_ARG2 & 15;
            vec4 _5864;
            if (_5867 == 0)
            {
                _5864 = _5412;
            }
            else
            {
                if (_5867 == 2)
                {
                    _5864 = _3764;
                }
                else
                {
                    if (_5867 == 3)
                    {
                        _5864 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5864 = _5456;
                    }
                }
            }
            vec4 _5881;
            if (S2_COLOR_OP == 2)
            {
                _5881 = _5847;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5881 = _5864;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5881 = _5847 * _5864;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5881 = (_5847 * _5864) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5881 = _5847 + _5864;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5881 = mix(_5864, _5847, vec4(_3764.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5881 = mix(_5864, _5847, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5881 = mix(_5864, _5847, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _5881 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5933 = S2_ALPHA_ARG1 & 15;
            vec4 _5930;
            if (_5933 == 0)
            {
                _5930 = _5412;
            }
            else
            {
                if (_5933 == 2)
                {
                    _5930 = _3764;
                }
                else
                {
                    if (_5933 == 3)
                    {
                        _5930 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5930 = _5456;
                    }
                }
            }
            int _5950 = S2_ALPHA_ARG2 & 15;
            vec4 _5947;
            if (_5950 == 0)
            {
                _5947 = _5412;
            }
            else
            {
                if (_5950 == 2)
                {
                    _5947 = _3764;
                }
                else
                {
                    if (_5950 == 3)
                    {
                        _5947 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5947 = _5456;
                    }
                }
            }
            vec4 _5964;
            if (S2_ALPHA_OP == 2)
            {
                _5964 = _5930;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5964 = _5947;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5964 = _5930 * _5947;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5964 = (_5930 * _5947) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5964 = _5930 + _5947;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5964 = mix(_5947, _5930, vec4(_3764.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5964 = mix(_5947, _5930, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5964 = mix(_5947, _5930, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _5964 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5456 = vec4(_5881.xyz, _5964.w);
        }
        if (STAGES > 3)
        {
            int _6027 = S3_COLOR_ARG1 & 15;
            vec4 _6024;
            if (_6027 == 0)
            {
                _6024 = _5412;
            }
            else
            {
                if (_6027 == 2)
                {
                    _6024 = _3842;
                }
                else
                {
                    if (_6027 == 3)
                    {
                        _6024 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6024 = _5456;
                    }
                }
            }
            int _6044 = S3_COLOR_ARG2 & 15;
            vec4 _6041;
            if (_6044 == 0)
            {
                _6041 = _5412;
            }
            else
            {
                if (_6044 == 2)
                {
                    _6041 = _3842;
                }
                else
                {
                    if (_6044 == 3)
                    {
                        _6041 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6041 = _5456;
                    }
                }
            }
            vec4 _6058;
            if (S3_COLOR_OP == 2)
            {
                _6058 = _6024;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _6058 = _6041;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _6058 = _6024 * _6041;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _6058 = (_6024 * _6041) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _6058 = _6024 + _6041;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _6058 = mix(_6041, _6024, vec4(_3842.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _6058 = mix(_6041, _6024, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _6058 = mix(_6041, _6024, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _6058 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _6110 = S3_ALPHA_ARG1 & 15;
            vec4 _6107;
            if (_6110 == 0)
            {
                _6107 = _5412;
            }
            else
            {
                if (_6110 == 2)
                {
                    _6107 = _3842;
                }
                else
                {
                    if (_6110 == 3)
                    {
                        _6107 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6107 = _5456;
                    }
                }
            }
            int _6127 = S3_ALPHA_ARG2 & 15;
            vec4 _6124;
            if (_6127 == 0)
            {
                _6124 = _5412;
            }
            else
            {
                if (_6127 == 2)
                {
                    _6124 = _3842;
                }
                else
                {
                    if (_6127 == 3)
                    {
                        _6124 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _6124 = _5456;
                    }
                }
            }
            vec4 _6141;
            if (S3_ALPHA_OP == 2)
            {
                _6141 = _6107;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _6141 = _6124;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _6141 = _6107 * _6124;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _6141 = (_6107 * _6124) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _6141 = _6107 + _6124;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _6141 = mix(_6124, _6107, vec4(_3842.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _6141 = mix(_6124, _6107, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _6141 = mix(_6124, _6107, vec4(_5456.w));
                                        }
                                        else
                                        {
                                            _6141 = _5456;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5456 = vec4(_6058.xyz, _6141.w);
        }
        _8713 = _5456;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8711.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8718 = _8711;
    vec4 _8719 = _8712;
    vec4 _8720 = _8713;
    vec4 _6191;
    do
    {
        float _6340;
        if (vView.w != 0.0)
        {
            _6340 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6340 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6365 = clamp(_8718.xyz, vec3(0.0), vec3(1.0));
            vec3 _6213 = _6365 * clamp(_8718.w, 0.0, 1.0);
            vec3 _6371 = abs(_6213);
            vec3 _6373 = _6371 * vec3(0.077399380505084991455078125);
            vec3 _6378 = pow((_6371 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6366;
            if (_6371.x <= 0.040449999272823333740234375)
            {
                _6366 = _6373.x;
            }
            else
            {
                _6366 = _6378.x;
            }
            float _6367;
            if (_6371.y <= 0.040449999272823333740234375)
            {
                _6367 = _6373.y;
            }
            else
            {
                _6367 = _6378.y;
            }
            float _6368;
            if (_6371.z <= 0.040449999272823333740234375)
            {
                _6368 = _6373.z;
            }
            else
            {
                _6368 = _6378.z;
            }
            vec3 _6413 = abs(_6365);
            vec3 _6415 = _6413 * vec3(0.077399380505084991455078125);
            vec3 _6420 = pow((_6413 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6408;
            if (_6413.x <= 0.040449999272823333740234375)
            {
                _6408 = _6415.x;
            }
            else
            {
                _6408 = _6420.x;
            }
            float _6409;
            if (_6413.y <= 0.040449999272823333740234375)
            {
                _6409 = _6415.y;
            }
            else
            {
                _6409 = _6420.y;
            }
            float _6410;
            if (_6413.z <= 0.040449999272823333740234375)
            {
                _6410 = _6415.z;
            }
            else
            {
                _6410 = _6420.z;
            }
            _6191 = vec4(min((vec3(ivec3(sign(_6213))) * vec3(_6366, _6367, _6368)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6365))) * vec3(_6408, _6409, _6410)) * _6340, 1.0);
            break;
        }
        vec3 _6452 = clamp(_8718.xyz, vec3(0.0), vec3(1.0));
        vec3 _6458 = abs(_6452);
        vec3 _6460 = _6458 * vec3(0.077399380505084991455078125);
        vec3 _6465 = pow((_6458 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6453;
        if (_6458.x <= 0.040449999272823333740234375)
        {
            _6453 = _6460.x;
        }
        else
        {
            _6453 = _6465.x;
        }
        float _6454;
        if (_6458.y <= 0.040449999272823333740234375)
        {
            _6454 = _6460.y;
        }
        else
        {
            _6454 = _6465.y;
        }
        float _6455;
        if (_6458.z <= 0.040449999272823333740234375)
        {
            _6455 = _6460.z;
        }
        else
        {
            _6455 = _6465.z;
        }
        vec3 _6494 = vec3(ivec3(sign(_6452))) * vec3(_6453, _6454, _6455);
        vec3 _6192;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6497 = clamp(_8719.xyz, vec3(0.0), vec3(1.0));
            vec3 _6503 = abs(_6497);
            vec3 _6505 = _6503 * vec3(0.077399380505084991455078125);
            vec3 _6510 = pow((_6503 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6498;
            if (_6503.x <= 0.040449999272823333740234375)
            {
                _6498 = _6505.x;
            }
            else
            {
                _6498 = _6510.x;
            }
            float _6499;
            if (_6503.y <= 0.040449999272823333740234375)
            {
                _6499 = _6505.y;
            }
            else
            {
                _6499 = _6510.y;
            }
            float _6500;
            if (_6503.z <= 0.040449999272823333740234375)
            {
                _6500 = _6505.z;
            }
            else
            {
                _6500 = _6510.z;
            }
            vec3 _6539 = vec3(ivec3(sign(_6497))) * vec3(_6498, _6499, _6500);
            vec3 _6241 = normalize(-vView.xyz);
            float _6245 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _6193 = vec3(0.0);
            vec3 _6194 = vec3(0.0);
            float _6195 = 1.0;
            int _6196 = 0;
            vec3 _6542 = clamp(_8720.xyz, vec3(0.0), vec3(1.0));
            vec3 _6548 = abs(_6542);
            vec3 _6550 = _6548 * vec3(0.077399380505084991455078125);
            vec3 _6555 = pow((_6548 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6543;
            if (_6548.x <= 0.040449999272823333740234375)
            {
                _6543 = _6550.x;
            }
            else
            {
                _6543 = _6555.x;
            }
            float _6544;
            if (_6548.y <= 0.040449999272823333740234375)
            {
                _6544 = _6550.y;
            }
            else
            {
                _6544 = _6555.y;
            }
            float _6545;
            if (_6548.z <= 0.040449999272823333740234375)
            {
                _6545 = _6550.z;
            }
            else
            {
                _6545 = _6555.z;
            }
            vec3 _6584 = vec3(ivec3(sign(_6542))) * vec3(_6543, _6544, _6545);
            float _6197;
            float _6599;
            bool _6603;
            float _6604;
            float _6754;
            bool _6755;
            float _6784;
            bool _6797;
            bool _6799;
            float _6800;
            float _6892;
            bool _6911;
            int _6912;
            float _6913;
            float _6998;
            bool _6999;
            float _7043;
            bool _7044;
            float _7073;
            bool _7114;
            int _7115;
            float _7116;
            float _7201;
            bool _7202;
            float _7246;
            bool _7247;
            float _7276;
            float _7318;
            float _7335;
            bool _7336;
            float _7436;
            float _7458;
            float _7480;
            float _7502;
            float _7524;
            vec4 _7545;
            vec4 _7546;
            vec4 _7547;
            vec4 _7548;
            float _7747;
            float _7821;
            float _7843;
            float _7865;
            float _7882;
            bool _7883;
            float _7983;
            float _8005;
            float _8027;
            float _8049;
            float _8071;
            vec4 _8092;
            vec4 _8093;
            vec4 _8094;
            vec4 _8095;
            float _8294;
            float _8368;
            float _8390;
            float _8412;
            float _8413;
            vec3 _8414;
            vec2 _8632;
            float _8633;
            int _8634;
            float _8635;
            float _8636;
            vec2 _8659;
            float _8660;
            int _8661;
            float _8662;
            float _8663;
            vec4 _8728;
            float _8729;
            float _8730;
            vec4 _8749;
            float _8750;
            float _8751;
            for (;;)
            {
                if (!(_6196 < 10))
                {
                    break;
                }
                if (_6196 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_6196].shadow.x > 0.5)
                {
                    do
                    {
                        int _6612 = int(SceneLights_1.gObjectLights.data[_6196].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_6196].shadow.y <= 0.0)
                        {
                            _6599 = 1.0;
                            break;
                        }
                        float _6602 = 0.0;
                        if (_6612 == 16)
                        {
                            _6796 = false;
                            do
                            {
                                int _6808 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6602 = 0.0;
                                int _6798 = 0;
                                for (;;)
                                {
                                    bool _6816_ladder_break = false;
                                    do
                                    {
                                        if (!(_6798 < 4))
                                        {
                                            _6816_ladder_break = true;
                                            break;
                                        }
                                        if (_6798 >= _6808)
                                        {
                                            _6816_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6892 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6798].xyz);
                                        }
                                        else
                                        {
                                            _6892 = vView.z;
                                        }
                                        if (_6892 > DeferredShadows_1.gCascadeSplit[_6798])
                                        {
                                            _6799 = true;
                                        }
                                        else
                                        {
                                            int _6920 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6999 = true;
                                                }
                                                else
                                                {
                                                    _6999 = DeferredShadows_1.gCascadeTexel[_6798] <= 0.0;
                                                }
                                                if (_6999)
                                                {
                                                    _6998 = 1.0;
                                                    break;
                                                }
                                                _6998 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6798]);
                                                break;
                                            } while(false);
                                            if (_6920 >= 3)
                                            {
                                                _6911 = _6920 <= 5;
                                            }
                                            else
                                            {
                                                _6911 = false;
                                            }
                                            if (_6911)
                                            {
                                                _6912 = clamp(int(floor((((float(3 + (2 * (_6920 - 3))) * _6998) - 1.0) * 0.5) + 0.5)), 1, _6920 + (-2)) + 2;
                                                _6913 = 1.0;
                                            }
                                            else
                                            {
                                                _6912 = _6920;
                                                _6913 = _6998;
                                            }
                                            do
                                            {
                                                if (_6912 == 1)
                                                {
                                                    _7043 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6912 == 2)
                                                {
                                                    _7044 = true;
                                                }
                                                else
                                                {
                                                    _7044 = _6912 == 6;
                                                }
                                                if (_7044)
                                                {
                                                    _7043 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6912 >= 3)
                                                {
                                                    _7044 = _6912 <= 5;
                                                }
                                                else
                                                {
                                                    _7044 = false;
                                                }
                                                if (_7044)
                                                {
                                                    _7043 = float(_6912 - 3) + 1.5;
                                                    break;
                                                }
                                                _7043 = 0.0;
                                                break;
                                            } while(false);
                                            float _6936 = _6913;
                                            float _6937 = _7043 * _6936;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _7073 = max(1.0, _6937);
                                            }
                                            else
                                            {
                                                _7073 = 1.0;
                                            }
                                            vec3 _6945 = vView.xyz + (_3017 * ((SceneLights_1.gObjectLights.data[_6196].shadow.z * _7073) * DeferredShadows_1.gCascadeTexel[_6798]));
                                            int _7087 = _6798 * 4;
                                            vec3 _7113 = (((DeferredShadows_1.gCascadeMatrix.data[_7087].xyz * _6945.x) + (DeferredShadows_1.gCascadeMatrix.data[_7087 + 1].xyz * _6945.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7087 + 2].xyz * _6945.z)) + DeferredShadows_1.gCascadeMatrix.data[_7087 + 3].xyz;
                                            float _6951 = (_6937 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6952 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6954 = 1.0 - _6952;
                                            float _6957 = _7113.z;
                                            _8728 = vec4(_6952, _6952, _6954, _6954);
                                            _8729 = float(_6798);
                                            _8730 = _6957;
                                            _8632 = _7113.xy;
                                            _8633 = DeferredShadows_1.gCascadeParams.z * _6913;
                                            _8634 = _6912;
                                            _8635 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6957 >= 1.0)
                                            {
                                                _6913 = 1.0;
                                            }
                                            else
                                            {
                                                _6913 = -1.0;
                                            }
                                            _8636 = _6913;
                                            float _6975 = _7113.x;
                                            if (_6975 < _6951)
                                            {
                                                _6911 = true;
                                            }
                                            else
                                            {
                                                _6911 = _7113.y < _6951;
                                            }
                                            if (_6911)
                                            {
                                                _6911 = true;
                                            }
                                            else
                                            {
                                                _6911 = _6975 > (1.0 - _6951);
                                            }
                                            if (_6911)
                                            {
                                                _6911 = true;
                                            }
                                            else
                                            {
                                                _6911 = _7113.y > (1.0 - _6951);
                                            }
                                            _6799 = !(!_6911);
                                        }
                                        if (_6799)
                                        {
                                            break;
                                        }
                                        _8749 = _8728;
                                        _8750 = _8729;
                                        _8751 = _8730;
                                        _8659 = _8632;
                                        _8660 = _8633;
                                        _8661 = _8634;
                                        _8662 = _8635;
                                        _8663 = _8636;
                                        if (_6798 > 0)
                                        {
                                            _6800 = DeferredShadows_1.gCascadeSplit[_6798 - 1];
                                        }
                                        else
                                        {
                                            _6800 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6857 = (DeferredShadows_1.gCascadeSplit[_6798] - _6800) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6857 > 0.0)
                                        {
                                            _6800 = clamp((_6892 - (DeferredShadows_1.gCascadeSplit[_6798] - _6857)) / _6857, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6800 = 0.0;
                                        }
                                        _6602 = _6800;
                                        if (_6800 > 0.0)
                                        {
                                            if ((_6798 + 1) >= _6808)
                                            {
                                                _8663 = 1.0;
                                            }
                                            else
                                            {
                                                int _6874 = _6798 + 1;
                                                int _7123 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7202 = true;
                                                    }
                                                    else
                                                    {
                                                        _7202 = DeferredShadows_1.gCascadeTexel[_6874] <= 0.0;
                                                    }
                                                    if (_7202)
                                                    {
                                                        _7201 = 1.0;
                                                        break;
                                                    }
                                                    _7201 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6874]);
                                                    break;
                                                } while(false);
                                                if (_7123 >= 3)
                                                {
                                                    _7114 = _7123 <= 5;
                                                }
                                                else
                                                {
                                                    _7114 = false;
                                                }
                                                if (_7114)
                                                {
                                                    _7115 = clamp(int(floor((((float(3 + (2 * (_7123 - 3))) * _7201) - 1.0) * 0.5) + 0.5)), 1, _7123 + (-2)) + 2;
                                                    _7116 = 1.0;
                                                }
                                                else
                                                {
                                                    _7115 = _7123;
                                                    _7116 = _7201;
                                                }
                                                do
                                                {
                                                    if (_7115 == 1)
                                                    {
                                                        _7246 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_7115 == 2)
                                                    {
                                                        _7247 = true;
                                                    }
                                                    else
                                                    {
                                                        _7247 = _7115 == 6;
                                                    }
                                                    if (_7247)
                                                    {
                                                        _7246 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_7115 >= 3)
                                                    {
                                                        _7247 = _7115 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7247 = false;
                                                    }
                                                    if (_7247)
                                                    {
                                                        _7246 = float(_7115 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7246 = 0.0;
                                                    break;
                                                } while(false);
                                                float _7139 = _7116;
                                                float _7140 = _7246 * _7139;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7276 = max(1.0, _7140);
                                                }
                                                else
                                                {
                                                    _7276 = 1.0;
                                                }
                                                vec3 _7148 = vView.xyz + (_3017 * ((SceneLights_1.gObjectLights.data[_6196].shadow.z * _7276) * DeferredShadows_1.gCascadeTexel[_6874]));
                                                int _7290 = _6874 * 4;
                                                vec3 _7316 = (((DeferredShadows_1.gCascadeMatrix.data[_7290].xyz * _7148.x) + (DeferredShadows_1.gCascadeMatrix.data[_7290 + 1].xyz * _7148.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7290 + 2].xyz * _7148.z)) + DeferredShadows_1.gCascadeMatrix.data[_7290 + 3].xyz;
                                                float _7154 = (_7140 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _7155 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _7157 = 1.0 - _7155;
                                                float _7160 = _7316.z;
                                                _8749 = vec4(_7155, _7155, _7157, _7157);
                                                _8750 = float(_6874);
                                                _8751 = _7160;
                                                _8659 = _7316.xy;
                                                _8660 = DeferredShadows_1.gCascadeParams.z * _7116;
                                                _8661 = _7115;
                                                _8662 = DeferredShadows_1.gCascadePcf.y;
                                                if (_7160 >= 1.0)
                                                {
                                                    _7116 = 1.0;
                                                }
                                                else
                                                {
                                                    _7116 = -1.0;
                                                }
                                                _8663 = _7116;
                                                float _7178 = _7316.x;
                                                if (_7178 < _7154)
                                                {
                                                    _7114 = true;
                                                }
                                                else
                                                {
                                                    _7114 = _7316.y < _7154;
                                                }
                                                if (_7114)
                                                {
                                                    _7114 = true;
                                                }
                                                else
                                                {
                                                    _7114 = _7178 > (1.0 - _7154);
                                                }
                                                if (_7114)
                                                {
                                                    _7114 = true;
                                                }
                                                else
                                                {
                                                    _7114 = _7316.y > (1.0 - _7154);
                                                }
                                                if (!(!_7114))
                                                {
                                                    _6602 = 0.0;
                                                }
                                            }
                                        }
                                        _6796 = true;
                                        _6797 = true;
                                        _6816_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6816_ladder_break)
                                    {
                                        break;
                                    }
                                    _6798++;
                                    continue;
                                }
                                if (_6796)
                                {
                                    break;
                                }
                                _6796 = true;
                                _6797 = false;
                                break;
                            } while(false);
                            if (!_6797)
                            {
                                _6599 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6612 < 0)
                            {
                                _6603 = true;
                            }
                            else
                            {
                                _6603 = _6612 >= 16;
                            }
                            if (_6603)
                            {
                                _6599 = 1.0;
                                break;
                            }
                            int _6631 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6631 == 1)
                                {
                                    _6754 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6631 == 2)
                                {
                                    _6755 = true;
                                }
                                else
                                {
                                    _6755 = _6631 == 6;
                                }
                                if (_6755)
                                {
                                    _6754 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6631 >= 3)
                                {
                                    _6755 = _6631 <= 5;
                                }
                                else
                                {
                                    _6755 = false;
                                }
                                if (_6755)
                                {
                                    _6754 = float(_6631 - 3) + 1.5;
                                    break;
                                }
                                _6754 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6784 = max(1.0, _6754);
                            }
                            else
                            {
                                _6784 = 1.0;
                            }
                            vec3 _6644 = vView.xyz + (_3017 * ((SceneLights_1.gObjectLights.data[_6196].shadow.z * _6784) * length(SceneLights_1.gObjectLights.data[_6196].position.xyz - vView.xyz)));
                            int _6645 = _6612 * 4;
                            vec4 _6667 = (((DeferredShadows_1.gShadowMatrix.data[_6645] * _6644.x) + (DeferredShadows_1.gShadowMatrix.data[_6645 + 1] * _6644.y)) + (DeferredShadows_1.gShadowMatrix.data[_6645 + 2] * _6644.z)) + DeferredShadows_1.gShadowMatrix.data[_6645 + 3];
                            float _6668 = _6667.w;
                            if (_6668 <= 0.0)
                            {
                                _6599 = 1.0;
                                break;
                            }
                            vec3 _6674 = _6667.xyz / vec3(_6668);
                            float _6679 = _6674.z;
                            if (_6679 >= 1.0)
                            {
                                _6603 = true;
                            }
                            else
                            {
                                _6603 = _6674.x < DeferredShadows_1.gShadowRect.data[_6612].x;
                            }
                            if (_6603)
                            {
                                _6603 = true;
                            }
                            else
                            {
                                _6603 = _6674.y < DeferredShadows_1.gShadowRect.data[_6612].y;
                            }
                            if (_6603)
                            {
                                _6603 = true;
                            }
                            else
                            {
                                _6603 = _6674.x > DeferredShadows_1.gShadowRect.data[_6612].z;
                            }
                            if (_6603)
                            {
                                _6603 = true;
                            }
                            else
                            {
                                _6603 = _6674.y > DeferredShadows_1.gShadowRect.data[_6612].w;
                            }
                            if (_6603)
                            {
                                _6599 = 1.0;
                                break;
                            }
                            float _6713 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6721 = vec4(DeferredShadows_1.gShadowRect.data[_6612].xy + vec2(_6713), DeferredShadows_1.gShadowRect.data[_6612].zw - vec2(_6713));
                            _8728 = _6721;
                            _8729 = -1.0;
                            _8730 = _6679;
                            vec2 _6724 = _6674.xy;
                            _8632 = _6724;
                            _8633 = DeferredShadows_1.gShadowParams.x;
                            _8634 = _6631;
                            _8635 = DeferredShadows_1.gShadowParams.z;
                            _8636 = -1.0;
                            _8749 = _6721;
                            _8750 = -1.0;
                            _8751 = _6679;
                            _8659 = _6724;
                            _8660 = DeferredShadows_1.gShadowParams.x;
                            _8661 = _6631;
                            _8662 = DeferredShadows_1.gShadowParams.z;
                            _8663 = -1.0;
                        }
                        do
                        {
                            if (_8636 >= 0.0)
                            {
                                _7318 = _8636;
                                break;
                            }
                            do
                            {
                                if (_8634 == 1)
                                {
                                    float _7345 = _8635 * _8633;
                                    float _7346 = _7345 * 0.5;
                                    float _7347 = _7345 * (-0.5);
                                    do
                                    {
                                        vec2 _7443 = clamp(_8632 + vec2(_7347), _8728.xy, _8728.zw);
                                        if (_8729 < 0.0)
                                        {
                                            _7436 = texture(tex8, vec3(_7443, _8730));
                                            break;
                                        }
                                        _7436 = texture(tex9, vec4(vec3(_7443, _8729), _8730));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7465 = clamp(_8632 + vec2(_7346, _7347), _8728.xy, _8728.zw);
                                        if (_8729 < 0.0)
                                        {
                                            _7458 = texture(tex8, vec3(_7465, _8730));
                                            break;
                                        }
                                        _7458 = texture(tex9, vec4(vec3(_7465, _8729), _8730));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7487 = clamp(_8632 + vec2(_7347, _7346), _8728.xy, _8728.zw);
                                        if (_8729 < 0.0)
                                        {
                                            _7480 = texture(tex8, vec3(_7487, _8730));
                                            break;
                                        }
                                        _7480 = texture(tex9, vec4(vec3(_7487, _8729), _8730));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7509 = clamp(_8632 + vec2(_7346), _8728.xy, _8728.zw);
                                        if (_8729 < 0.0)
                                        {
                                            _7502 = texture(tex8, vec3(_7509, _8730));
                                            break;
                                        }
                                        _7502 = texture(tex9, vec4(vec3(_7509, _8729), _8730));
                                        break;
                                    } while(false);
                                    _7335 = (((_7436 + _7458) + _7480) + _7502) * 0.25;
                                    break;
                                }
                                if (_8634 == 2)
                                {
                                    int _7337 = -1;
                                    float _7338 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7337 <= 1))
                                        {
                                            break;
                                        }
                                        int _7339 = -1;
                                        for (;;)
                                        {
                                            if (!(_7339 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7531 = clamp(_8632 + (vec2(float(_7339), float(_7337)) * (_8635 * _8633)), _8728.xy, _8728.zw);
                                                if (_8729 < 0.0)
                                                {
                                                    _7524 = texture(tex8, vec3(_7531, _8730));
                                                    break;
                                                }
                                                _7524 = texture(tex9, vec4(vec3(_7531, _8729), _8730));
                                                break;
                                            } while(false);
                                            _7339++;
                                            _7338 += _7524;
                                            continue;
                                        }
                                        _7337++;
                                        continue;
                                    }
                                    _7335 = _7338 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8634 >= 3)
                                {
                                    _7336 = _8634 <= 5;
                                }
                                else
                                {
                                    _7336 = false;
                                }
                                if (_7336)
                                {
                                    int _7418 = 3 + (2 * (_8634 - 3));
                                    vec2 _7557 = (_8632 / vec2(_8633)) + vec2(0.5);
                                    vec2 _7558 = floor(_7557);
                                    vec2 _7559 = _7557 - _7558;
                                    vec2 _7562 = (_7558 - vec2(0.5)) * _8633;
                                    float _7563 = _7559.x;
                                    if (_7418 == 3)
                                    {
                                        float _7678 = 2.0 * _7563;
                                        float _7679 = 3.0 - _7678;
                                        float _7680 = 1.0 + _7678;
                                        _7545 = vec4(_7679, _7680, 0.0, 0.0);
                                        _7546 = vec4(((2.0 - _7563) / _7679) - 1.0, (_7563 / _7680) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7418 == 5)
                                        {
                                            float _7663 = 3.0 * _7563;
                                            float _7664 = 4.0 - _7663;
                                            float _7665 = 1.0 + _7663;
                                            _7545 = vec4(_7664, 7.0, _7665, 0.0);
                                            _7546 = vec4(((3.0 - (2.0 * _7563)) / _7664) - 2.0, (3.0 + _7563) * 0.14285714924335479736328125, (_7563 / _7665) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7637 = 5.0 * _7563;
                                            float _7638 = _7637 - 6.0;
                                            float _7639 = 11.0 * _7563;
                                            float _7640 = _7639 - 28.0;
                                            float _7642 = (-17.0) - _7639;
                                            float _7644 = (-1.0) - _7637;
                                            _7545 = vec4(_7638, _7640, _7642, _7644);
                                            float _7646 = 4.0 * _7563;
                                            _7546 = vec4(((_7646 - 5.0) / _7638) - 3.0, ((_7646 - 16.0) / _7640) - 1.0, (((-5.0) - (7.0 * _7563)) / _7642) + 1.0, ((-_7563) / _7644) + 3.0);
                                        }
                                    }
                                    float _7565 = _7559.y;
                                    if (_7418 == 3)
                                    {
                                        float _7735 = 2.0 * _7565;
                                        float _7736 = 3.0 - _7735;
                                        float _7737 = 1.0 + _7735;
                                        _7547 = vec4(_7736, _7737, 0.0, 0.0);
                                        _7548 = vec4(((2.0 - _7565) / _7736) - 1.0, (_7565 / _7737) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7418 == 5)
                                        {
                                            float _7720 = 3.0 * _7565;
                                            float _7721 = 4.0 - _7720;
                                            float _7722 = 1.0 + _7720;
                                            _7547 = vec4(_7721, 7.0, _7722, 0.0);
                                            _7548 = vec4(((3.0 - (2.0 * _7565)) / _7721) - 2.0, (3.0 + _7565) * 0.14285714924335479736328125, (_7565 / _7722) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7694 = 5.0 * _7565;
                                            float _7695 = _7694 - 6.0;
                                            float _7696 = 11.0 * _7565;
                                            float _7697 = _7696 - 28.0;
                                            float _7699 = (-17.0) - _7696;
                                            float _7701 = (-1.0) - _7694;
                                            _7547 = vec4(_7695, _7697, _7699, _7701);
                                            float _7703 = 4.0 * _7565;
                                            _7548 = vec4(((_7703 - 5.0) / _7695) - 3.0, ((_7703 - 16.0) / _7697) - 1.0, (((-5.0) - (7.0 * _7565)) / _7699) + 1.0, ((-_7565) / _7701) + 3.0);
                                        }
                                    }
                                    int _7568 = (_7418 / 2) + 1;
                                    int _7549 = 0;
                                    float _7550 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7549 < 4))
                                        {
                                            break;
                                        }
                                        if (_7549 >= _7568)
                                        {
                                            break;
                                        }
                                        int _7551 = 0;
                                        for (;;)
                                        {
                                            if (!(_7551 < 4))
                                            {
                                                break;
                                            }
                                            if (_7551 >= _7568)
                                            {
                                                break;
                                            }
                                            int _7593 = _7551;
                                            do
                                            {
                                                vec2 _7754 = clamp(_7562 + (vec2(_7546[_7593], _7548[_7549]) * _8633), _8728.xy, _8728.zw);
                                                if (_8729 < 0.0)
                                                {
                                                    _7747 = texture(tex8, vec3(_7754, _8730));
                                                    break;
                                                }
                                                _7747 = texture(tex9, vec4(vec3(_7754, _8729), _8730));
                                                break;
                                            } while(false);
                                            _7551++;
                                            _7550 += ((_7545[_7593] * _7547[_7549]) * _7747);
                                            continue;
                                        }
                                        _7549++;
                                        continue;
                                    }
                                    _7335 = _7550 / (dot(_7545, vec4(1.0)) * dot(_7547, vec4(1.0)));
                                    break;
                                }
                                if (_8634 == 6)
                                {
                                    int _7428 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7429 = _8635 * _8633;
                                    float _7773 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7768 = 0;
                                    float _7769 = 0.0;
                                    float _7774 = float(_7428);
                                    for (;;)
                                    {
                                        if (!(_7768 < 32))
                                        {
                                            break;
                                        }
                                        if (_7768 >= _7428)
                                        {
                                            break;
                                        }
                                        float _7795 = (float(_7768) * 2.3999631404876708984375) + _7773;
                                        do
                                        {
                                            vec2 _7828 = clamp(_8632 + (vec2(cos(_7795), sin(_7795)) * (sqrt((float(_7768) + 0.5) / _7774) * _7429)), _8728.xy, _8728.zw);
                                            if (_8729 < 0.0)
                                            {
                                                _7821 = texture(tex8, vec3(_7828, _8730));
                                                break;
                                            }
                                            _7821 = texture(tex9, vec4(vec3(_7828, _8729), _8730));
                                            break;
                                        } while(false);
                                        _7768++;
                                        _7769 += _7821;
                                        continue;
                                    }
                                    _7335 = _7769 / _7774;
                                    break;
                                }
                                do
                                {
                                    vec2 _7850 = clamp(_8632, _8728.xy, _8728.zw);
                                    if (_8729 < 0.0)
                                    {
                                        _7843 = texture(tex8, vec3(_7850, _8730));
                                        break;
                                    }
                                    _7843 = texture(tex9, vec4(vec3(_7850, _8729), _8730));
                                    break;
                                } while(false);
                                _7335 = _7843;
                                break;
                            } while(false);
                            _7318 = _7335;
                            break;
                        } while(false);
                        if (_6602 > 0.0)
                        {
                            do
                            {
                                if (_8663 >= 0.0)
                                {
                                    _7865 = _8663;
                                    break;
                                }
                                do
                                {
                                    if (_8661 == 1)
                                    {
                                        float _7892 = _8662 * _8660;
                                        float _7893 = _7892 * 0.5;
                                        float _7894 = _7892 * (-0.5);
                                        do
                                        {
                                            vec2 _7990 = clamp(_8659 + vec2(_7894), _8749.xy, _8749.zw);
                                            if (_8750 < 0.0)
                                            {
                                                _7983 = texture(tex8, vec3(_7990, _8751));
                                                break;
                                            }
                                            _7983 = texture(tex9, vec4(vec3(_7990, _8750), _8751));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8012 = clamp(_8659 + vec2(_7893, _7894), _8749.xy, _8749.zw);
                                            if (_8750 < 0.0)
                                            {
                                                _8005 = texture(tex8, vec3(_8012, _8751));
                                                break;
                                            }
                                            _8005 = texture(tex9, vec4(vec3(_8012, _8750), _8751));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8034 = clamp(_8659 + vec2(_7894, _7893), _8749.xy, _8749.zw);
                                            if (_8750 < 0.0)
                                            {
                                                _8027 = texture(tex8, vec3(_8034, _8751));
                                                break;
                                            }
                                            _8027 = texture(tex9, vec4(vec3(_8034, _8750), _8751));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _8056 = clamp(_8659 + vec2(_7893), _8749.xy, _8749.zw);
                                            if (_8750 < 0.0)
                                            {
                                                _8049 = texture(tex8, vec3(_8056, _8751));
                                                break;
                                            }
                                            _8049 = texture(tex9, vec4(vec3(_8056, _8750), _8751));
                                            break;
                                        } while(false);
                                        _7882 = (((_7983 + _8005) + _8027) + _8049) * 0.25;
                                        break;
                                    }
                                    if (_8661 == 2)
                                    {
                                        int _7884 = -1;
                                        float _7885 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7884 <= 1))
                                            {
                                                break;
                                            }
                                            int _7886 = -1;
                                            for (;;)
                                            {
                                                if (!(_7886 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _8078 = clamp(_8659 + (vec2(float(_7886), float(_7884)) * (_8662 * _8660)), _8749.xy, _8749.zw);
                                                    if (_8750 < 0.0)
                                                    {
                                                        _8071 = texture(tex8, vec3(_8078, _8751));
                                                        break;
                                                    }
                                                    _8071 = texture(tex9, vec4(vec3(_8078, _8750), _8751));
                                                    break;
                                                } while(false);
                                                _7886++;
                                                _7885 += _8071;
                                                continue;
                                            }
                                            _7884++;
                                            continue;
                                        }
                                        _7882 = _7885 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8661 >= 3)
                                    {
                                        _7883 = _8661 <= 5;
                                    }
                                    else
                                    {
                                        _7883 = false;
                                    }
                                    if (_7883)
                                    {
                                        int _7965 = 3 + (2 * (_8661 - 3));
                                        vec2 _8104 = (_8659 / vec2(_8660)) + vec2(0.5);
                                        vec2 _8105 = floor(_8104);
                                        vec2 _8106 = _8104 - _8105;
                                        vec2 _8109 = (_8105 - vec2(0.5)) * _8660;
                                        float _8110 = _8106.x;
                                        if (_7965 == 3)
                                        {
                                            float _8225 = 2.0 * _8110;
                                            float _8226 = 3.0 - _8225;
                                            float _8227 = 1.0 + _8225;
                                            _8092 = vec4(_8226, _8227, 0.0, 0.0);
                                            _8093 = vec4(((2.0 - _8110) / _8226) - 1.0, (_8110 / _8227) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7965 == 5)
                                            {
                                                float _8210 = 3.0 * _8110;
                                                float _8211 = 4.0 - _8210;
                                                float _8212 = 1.0 + _8210;
                                                _8092 = vec4(_8211, 7.0, _8212, 0.0);
                                                _8093 = vec4(((3.0 - (2.0 * _8110)) / _8211) - 2.0, (3.0 + _8110) * 0.14285714924335479736328125, (_8110 / _8212) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8184 = 5.0 * _8110;
                                                float _8185 = _8184 - 6.0;
                                                float _8186 = 11.0 * _8110;
                                                float _8187 = _8186 - 28.0;
                                                float _8189 = (-17.0) - _8186;
                                                float _8191 = (-1.0) - _8184;
                                                _8092 = vec4(_8185, _8187, _8189, _8191);
                                                float _8193 = 4.0 * _8110;
                                                _8093 = vec4(((_8193 - 5.0) / _8185) - 3.0, ((_8193 - 16.0) / _8187) - 1.0, (((-5.0) - (7.0 * _8110)) / _8189) + 1.0, ((-_8110) / _8191) + 3.0);
                                            }
                                        }
                                        float _8112 = _8106.y;
                                        if (_7965 == 3)
                                        {
                                            float _8282 = 2.0 * _8112;
                                            float _8283 = 3.0 - _8282;
                                            float _8284 = 1.0 + _8282;
                                            _8094 = vec4(_8283, _8284, 0.0, 0.0);
                                            _8095 = vec4(((2.0 - _8112) / _8283) - 1.0, (_8112 / _8284) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7965 == 5)
                                            {
                                                float _8267 = 3.0 * _8112;
                                                float _8268 = 4.0 - _8267;
                                                float _8269 = 1.0 + _8267;
                                                _8094 = vec4(_8268, 7.0, _8269, 0.0);
                                                _8095 = vec4(((3.0 - (2.0 * _8112)) / _8268) - 2.0, (3.0 + _8112) * 0.14285714924335479736328125, (_8112 / _8269) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8241 = 5.0 * _8112;
                                                float _8242 = _8241 - 6.0;
                                                float _8243 = 11.0 * _8112;
                                                float _8244 = _8243 - 28.0;
                                                float _8246 = (-17.0) - _8243;
                                                float _8248 = (-1.0) - _8241;
                                                _8094 = vec4(_8242, _8244, _8246, _8248);
                                                float _8250 = 4.0 * _8112;
                                                _8095 = vec4(((_8250 - 5.0) / _8242) - 3.0, ((_8250 - 16.0) / _8244) - 1.0, (((-5.0) - (7.0 * _8112)) / _8246) + 1.0, ((-_8112) / _8248) + 3.0);
                                            }
                                        }
                                        int _8115 = (_7965 / 2) + 1;
                                        int _8096 = 0;
                                        float _8097 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8096 < 4))
                                            {
                                                break;
                                            }
                                            if (_8096 >= _8115)
                                            {
                                                break;
                                            }
                                            int _8098 = 0;
                                            for (;;)
                                            {
                                                if (!(_8098 < 4))
                                                {
                                                    break;
                                                }
                                                if (_8098 >= _8115)
                                                {
                                                    break;
                                                }
                                                int _8140 = _8098;
                                                do
                                                {
                                                    vec2 _8301 = clamp(_8109 + (vec2(_8093[_8140], _8095[_8096]) * _8660), _8749.xy, _8749.zw);
                                                    if (_8750 < 0.0)
                                                    {
                                                        _8294 = texture(tex8, vec3(_8301, _8751));
                                                        break;
                                                    }
                                                    _8294 = texture(tex9, vec4(vec3(_8301, _8750), _8751));
                                                    break;
                                                } while(false);
                                                _8098++;
                                                _8097 += ((_8092[_8140] * _8094[_8096]) * _8294);
                                                continue;
                                            }
                                            _8096++;
                                            continue;
                                        }
                                        _7882 = _8097 / (dot(_8092, vec4(1.0)) * dot(_8094, vec4(1.0)));
                                        break;
                                    }
                                    if (_8661 == 6)
                                    {
                                        int _7975 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7976 = _8662 * _8660;
                                        float _8320 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8315 = 0;
                                        float _8316 = 0.0;
                                        float _8321 = float(_7975);
                                        for (;;)
                                        {
                                            if (!(_8315 < 32))
                                            {
                                                break;
                                            }
                                            if (_8315 >= _7975)
                                            {
                                                break;
                                            }
                                            float _8342 = (float(_8315) * 2.3999631404876708984375) + _8320;
                                            do
                                            {
                                                vec2 _8375 = clamp(_8659 + (vec2(cos(_8342), sin(_8342)) * (sqrt((float(_8315) + 0.5) / _8321) * _7976)), _8749.xy, _8749.zw);
                                                if (_8750 < 0.0)
                                                {
                                                    _8368 = texture(tex8, vec3(_8375, _8751));
                                                    break;
                                                }
                                                _8368 = texture(tex9, vec4(vec3(_8375, _8750), _8751));
                                                break;
                                            } while(false);
                                            _8315++;
                                            _8316 += _8368;
                                            continue;
                                        }
                                        _7882 = _8316 / _8321;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8397 = clamp(_8659, _8749.xy, _8749.zw);
                                        if (_8750 < 0.0)
                                        {
                                            _8390 = texture(tex8, vec3(_8397, _8751));
                                            break;
                                        }
                                        _8390 = texture(tex9, vec4(vec3(_8397, _8750), _8751));
                                        break;
                                    } while(false);
                                    _7882 = _8390;
                                    break;
                                } while(false);
                                _7865 = _7882;
                                break;
                            } while(false);
                            _6604 = mix(_7318, _7865, _6602);
                        }
                        else
                        {
                            _6604 = _7318;
                        }
                        _6599 = mix(1.0, _6604, SceneLights_1.gObjectLights.data[_6196].shadow.y);
                        break;
                    } while(false);
                    _6197 = _6599;
                }
                else
                {
                    _6197 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_6196].shadow.x + 0.5) - 1) == 16)
                {
                    _6195 = _6197;
                }
                do
                {
                    int _8419 = int(SceneLights_1.gObjectLights.data[_6196].color.w);
                    if (_8419 == 3)
                    {
                        _8414 = -SceneLights_1.gObjectLights.data[_6196].direction.xyz;
                        _8412 = 0.0;
                        _8413 = 1.0;
                    }
                    else
                    {
                        vec3 _8424 = SceneLights_1.gObjectLights.data[_6196].position.xyz - vView.xyz;
                        float _8426 = max(length(_8424), 9.9999999747524270787835121154785e-07);
                        if (_8426 >= SceneLights_1.gObjectLights.data[_6196].position.w)
                        {
                            break;
                        }
                        vec3 _8432 = _8424 / vec3(_8426);
                        float _8433 = _8426 / SceneLights_1.gObjectLights.data[_6196].position.w;
                        float _8438 = clamp(1.0 - (((_8433 * _8433) * _8433) * _8433), 0.0, 1.0);
                        float _8450 = (_8438 * _8438) / max((SceneLights_1.gObjectLights.data[_6196].attenuation.x + (SceneLights_1.gObjectLights.data[_6196].attenuation.y * _8426)) + ((SceneLights_1.gObjectLights.data[_6196].attenuation.z * _8426) * _8426), 9.9999999747524270787835121154785e-07);
                        if (_8419 == 2)
                        {
                            float _8492 = dot(-_8432, SceneLights_1.gObjectLights.data[_6196].direction.xyz);
                            if (_8492 <= SceneLights_1.gObjectLights.data[_6196].spot.y)
                            {
                                break;
                            }
                            if (_8492 < SceneLights_1.gObjectLights.data[_6196].spot.x)
                            {
                                _8413 = _8450 * pow(max((_8492 - SceneLights_1.gObjectLights.data[_6196].spot.y) / max(SceneLights_1.gObjectLights.data[_6196].spot.x - SceneLights_1.gObjectLights.data[_6196].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_6196].direction.w);
                            }
                            else
                            {
                                _8413 = _8450;
                            }
                            _8412 = 0.0;
                        }
                        else
                        {
                            if (_8419 == 4)
                            {
                                vec3 _8457 = -_8424;
                                float _8460 = dot(_8457, SceneLights_1.gObjectLights.data[_6196].direction.xyz);
                                if (_8460 <= SceneLights_1.gObjectLights.data[_6196].attenuation.w)
                                {
                                    break;
                                }
                                float _8472 = sqrt(SceneLights_1.gObjectLights.data[_6196].attenuation.w * 0.5);
                                if (_8472 > 0.0)
                                {
                                    _8412 = smoothstep(SceneLights_1.gObjectLights.data[_6196].attenuation.w, SceneLights_1.gObjectLights.data[_6196].attenuation.w + _8472, _8460);
                                }
                                else
                                {
                                    _8412 = 1.0;
                                }
                                float _8480 = dot(_8457, cross(SceneLights_1.gObjectLights.data[_6196].direction.xyz, SceneLights_1.gObjectLights.data[_6196].up.xyz) * SceneLights_1.gObjectLights.data[_6196].up.w) / _8460;
                                float _8482 = dot(_8457, SceneLights_1.gObjectLights.data[_6196].up.xyz) / _8460;
                                float _8563 = SceneLights_1.gObjectLights.data[_6196].beam.y + (SceneLights_1.gObjectLights.data[_6196].beam.w * clamp(_8480 / SceneLights_1.gObjectLights.data[_6196].shape.z, 0.0, 1.0));
                                float _8580 = SceneLights_1.gObjectLights.data[_6196].spot.y / max(abs(_8482 - SceneLights_1.gObjectLights.data[_6196].spot.x), SceneLights_1.gObjectLights.data[_6196].spot.y);
                                float _8484 = _8412;
                                _8412 = max(0.0, SceneLights_1.gObjectLights.data[_6196].direction.w);
                                _8413 = _8450 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6196].shape.x, SceneLights_1.gObjectLights.data[_6196].beam.x, abs(_8480))) * (1.0 - smoothstep(_8563 - SceneLights_1.gObjectLights.data[_6196].spot.w, _8563 + SceneLights_1.gObjectLights.data[_6196].spot.w, _8482))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_6196].shape.y, SceneLights_1.gObjectLights.data[_6196].beam.z, -_8482))) * mix(SceneLights_1.gObjectLights.data[_6196].shape.w, 1.0, _8580 * _8580)) * _8484);
                            }
                            else
                            {
                                _8412 = 0.0;
                                _8413 = _8450;
                            }
                        }
                        _8414 = _8432;
                    }
                    float _8518 = _8413 * _6197;
                    float _8520 = dot(_3017, _8414);
                    float _8525 = (_8520 + _8412) / (1.0 + _8412);
                    if (_8525 <= 0.0)
                    {
                        break;
                    }
                    _6193 += ((SceneLights_1.gObjectLights.data[_6196].color.xyz * _8525) * _8518);
                    if (_8520 <= 0.0)
                    {
                        break;
                    }
                    _6194 += ((SceneLights_1.gObjectLights.data[_6196].color.xyz * pow(max(dot(_3017, normalize(_8414 + _6241)), 0.0), _6245)) * _8518);
                    break;
                } while(false);
                _6196++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _6197 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _6197 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _6192 = max(_6584 - (_6539 * ((1.0 - _6195) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _6192 = _6584;
            }
            _6192 = (_6192 + (max(_6494 - _6539, vec3(0.0)) * min(_6193, vec3(1.0)))) + min(_6194 * _6197, vec3(1.0));
        }
        else
        {
            _6192 = _6494;
        }
        vec3 _8592 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8594 = _8592 * vec3(0.077399380505084991455078125);
        vec3 _8599 = pow((_8592 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8587;
        if (_8592.x <= 0.040449999272823333740234375)
        {
            _8587 = _8594.x;
        }
        else
        {
            _8587 = _8599.x;
        }
        float _8588;
        if (_8592.y <= 0.040449999272823333740234375)
        {
            _8588 = _8594.y;
        }
        else
        {
            _8588 = _8599.y;
        }
        float _8589;
        if (_8592.z <= 0.040449999272823333740234375)
        {
            _8589 = _8594.z;
        }
        else
        {
            _8589 = _8599.z;
        }
        _6191 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8587, _8588, _8589), _6192, vec3(_6340)), _8718.w);
        break;
    } while(false);
    rhi_FragColor = _6191;
}

