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
    bool _6593 = false;
    vec3 _2947 = dFdx(vView.xyz);
    vec3 _2950 = dFdy(vView.xyz);
    vec3 _2922 = normalize(cross(_2947, _2950));
    vec3 _2916;
    if (dot(_2922, vView.xyz) > 0.0)
    {
        _2916 = -_2922;
    }
    else
    {
        _2916 = _2922;
    }
    float _2929 = length(vNormal.xyz);
    if (_2929 > 9.9999999747524270787835121154785e-07)
    {
        _2916 = vNormal.xyz / vec3(_2929);
    }
    else
    {
        _2916 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2916, _2916) < (-0.89999997615814208984375))
    {
        _2916 = -_2916;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2952;
    do
    {
        int _2953;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2953 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2953 = -1;
        }
        bool _2954;
        if (_2953 >= 0)
        {
            _2954 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2954 = false;
        }
        if (_2954)
        {
            float _2988 = (SceneMaterial_1.gMatParams.z * float(_2953)) * 0.0039215688593685626983642578125;
            float _2955;
            if (_2988 > 0.9900000095367431640625)
            {
                _2955 = 1.0;
            }
            else
            {
                _2955 = _2988;
            }
            _2952 = _2955;
            break;
        }
        _2952 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2952);
    bool _3013 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3014 = STAGES > 0;
    vec4 _3000;
    if (_3014)
    {
        if (S0_TEX != 0)
        {
            vec2 _3198;
            if (S0_UV == 1)
            {
                _3198 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3198 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3198 = vUv3;
                    }
                    else
                    {
                        _3198 = vUv0;
                    }
                }
            }
            _3000 = texture(tex0, _3198);
        }
        else
        {
            _3000 = vec4(1.0);
        }
    }
    else
    {
        _3000 = vec4(1.0);
    }
    bool _3026 = STAGES > 1;
    vec4 _3001;
    vec2 _3002;
    if (_3026)
    {
        if (S1_TEX != 0)
        {
            vec2 _3218;
            if (S1_UV == 1)
            {
                _3218 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3218 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3218 = vUv3;
                    }
                    else
                    {
                        _3218 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3238;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3257 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3260 = cos(_3257) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3262 = sin(_3257) * SceneMaterial_1.gStageBump.data[0].x;
                        _3238 = vec4(_3260, _3262, -_3262, _3260);
                    }
                    else
                    {
                        _3238 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3274 = ((_3000.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3276 = _3274.x;
                    float _3279 = _3274.y;
                    _3002 = _3218 + vec2((_3238.x * _3276) + (_3238.z * _3279), (_3238.y * _3276) + (_3238.w * _3279));
                }
                else
                {
                    _3002 = _3218;
                }
            }
            else
            {
                _3002 = _3218;
            }
            _3001 = texture(tex1, _3002);
        }
        else
        {
            _3001 = vec4(1.0);
        }
    }
    else
    {
        _3001 = vec4(1.0);
    }
    bool _3051 = STAGES > 2;
    vec4 _3003;
    if (_3051)
    {
        if (S2_TEX != 0)
        {
            vec2 _3288;
            if (S2_UV == 1)
            {
                _3288 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3288 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3288 = vUv3;
                    }
                    else
                    {
                        _3288 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3308;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3327 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3330 = cos(_3327) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3332 = sin(_3327) * SceneMaterial_1.gStageBump.data[1].x;
                        _3308 = vec4(_3330, _3332, -_3332, _3330);
                    }
                    else
                    {
                        _3308 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3344 = ((_3001.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3346 = _3344.x;
                    float _3349 = _3344.y;
                    _3002 = _3288 + vec2((_3308.x * _3346) + (_3308.z * _3349), (_3308.y * _3346) + (_3308.w * _3349));
                }
                else
                {
                    _3002 = _3288;
                }
            }
            else
            {
                _3002 = _3288;
            }
            _3003 = texture(tex2, _3002);
        }
        else
        {
            _3003 = vec4(1.0);
        }
    }
    else
    {
        _3003 = vec4(1.0);
    }
    bool _3076 = STAGES > 3;
    vec4 _3004;
    if (_3076)
    {
        if (S3_TEX != 0)
        {
            vec2 _3358;
            if (S3_UV == 1)
            {
                _3358 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3358 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3358 = vUv3;
                    }
                    else
                    {
                        _3358 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3378;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3397 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3400 = cos(_3397) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3402 = sin(_3397) * SceneMaterial_1.gStageBump.data[2].x;
                        _3378 = vec4(_3400, _3402, -_3402, _3400);
                    }
                    else
                    {
                        _3378 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3414 = ((_3003.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3416 = _3414.x;
                    float _3419 = _3414.y;
                    _3002 = _3358 + vec2((_3378.x * _3416) + (_3378.z * _3419), (_3378.y * _3416) + (_3378.w * _3419));
                }
                else
                {
                    _3002 = _3358;
                }
            }
            else
            {
                _3002 = _3358;
            }
            _3004 = texture(tex3, _3002);
        }
        else
        {
            _3004 = vec4(1.0);
        }
    }
    else
    {
        _3004 = vec4(1.0);
    }
    if (_3014)
    {
        if (S0_TEX == 2)
        {
            if (_3000.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3026)
    {
        if (S1_TEX == 2)
        {
            if (_3001.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3051)
    {
        if (S2_TEX == 2)
        {
            if (_3003.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3076)
    {
        if (S3_TEX == 2)
        {
            if (_3004.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3005;
    if (_3013)
    {
        _3005 = S0_COLOR_OP != 22;
    }
    else
    {
        _3005 = false;
    }
    vec4 _3428;
    if (_3005)
    {
        vec3 _3477 = clamp(_3000.xyz, vec3(0.0), vec3(1.0));
        vec3 _3445 = _3477 * 12.9200000762939453125;
        vec3 _3449 = (pow(_3477, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3439;
        if (_3477.x <= 0.003130800090730190277099609375)
        {
            _3439 = _3445.x;
        }
        else
        {
            _3439 = _3449.x;
        }
        float _3440;
        if (_3477.y <= 0.003130800090730190277099609375)
        {
            _3440 = _3445.y;
        }
        else
        {
            _3440 = _3449.y;
        }
        float _3441;
        if (_3477.z <= 0.003130800090730190277099609375)
        {
            _3441 = _3445.z;
        }
        else
        {
            _3441 = _3449.z;
        }
        _3428 = vec4(vec3(_3439, _3440, _3441), _3000.w);
    }
    else
    {
        _3428 = _3000;
    }
    bool _3478;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3478 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3478 = false;
    }
    vec4 _3479;
    if (_3478)
    {
        _3479 = vec4(0.0, 0.0, 0.0, _3428.w);
    }
    else
    {
        _3479 = _3428;
    }
    if (_3013)
    {
        _3005 = S1_COLOR_OP != 22;
    }
    else
    {
        _3005 = false;
    }
    vec4 _3506;
    if (_3005)
    {
        vec3 _3555 = clamp(_3001.xyz, vec3(0.0), vec3(1.0));
        vec3 _3523 = _3555 * 12.9200000762939453125;
        vec3 _3527 = (pow(_3555, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3517;
        if (_3555.x <= 0.003130800090730190277099609375)
        {
            _3517 = _3523.x;
        }
        else
        {
            _3517 = _3527.x;
        }
        float _3518;
        if (_3555.y <= 0.003130800090730190277099609375)
        {
            _3518 = _3523.y;
        }
        else
        {
            _3518 = _3527.y;
        }
        float _3519;
        if (_3555.z <= 0.003130800090730190277099609375)
        {
            _3519 = _3523.z;
        }
        else
        {
            _3519 = _3527.z;
        }
        _3506 = vec4(vec3(_3517, _3518, _3519), _3001.w);
    }
    else
    {
        _3506 = _3001;
    }
    bool _3556;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3556 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3556 = false;
    }
    vec4 _3557;
    if (_3556)
    {
        _3557 = vec4(0.0, 0.0, 0.0, _3506.w);
    }
    else
    {
        _3557 = _3506;
    }
    if (_3013)
    {
        _3005 = S2_COLOR_OP != 22;
    }
    else
    {
        _3005 = false;
    }
    vec4 _3584;
    if (_3005)
    {
        vec3 _3633 = clamp(_3003.xyz, vec3(0.0), vec3(1.0));
        vec3 _3601 = _3633 * 12.9200000762939453125;
        vec3 _3605 = (pow(_3633, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3595;
        if (_3633.x <= 0.003130800090730190277099609375)
        {
            _3595 = _3601.x;
        }
        else
        {
            _3595 = _3605.x;
        }
        float _3596;
        if (_3633.y <= 0.003130800090730190277099609375)
        {
            _3596 = _3601.y;
        }
        else
        {
            _3596 = _3605.y;
        }
        float _3597;
        if (_3633.z <= 0.003130800090730190277099609375)
        {
            _3597 = _3601.z;
        }
        else
        {
            _3597 = _3605.z;
        }
        _3584 = vec4(vec3(_3595, _3596, _3597), _3003.w);
    }
    else
    {
        _3584 = _3003;
    }
    bool _3634;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3634 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3634 = false;
    }
    vec4 _3635;
    if (_3634)
    {
        _3635 = vec4(0.0, 0.0, 0.0, _3584.w);
    }
    else
    {
        _3635 = _3584;
    }
    vec4 _3662;
    if (_3013)
    {
        vec3 _3711 = clamp(_3004.xyz, vec3(0.0), vec3(1.0));
        vec3 _3679 = _3711 * 12.9200000762939453125;
        vec3 _3683 = (pow(_3711, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3673;
        if (_3711.x <= 0.003130800090730190277099609375)
        {
            _3673 = _3679.x;
        }
        else
        {
            _3673 = _3683.x;
        }
        float _3674;
        if (_3711.y <= 0.003130800090730190277099609375)
        {
            _3674 = _3679.y;
        }
        else
        {
            _3674 = _3683.y;
        }
        float _3675;
        if (_3711.z <= 0.003130800090730190277099609375)
        {
            _3675 = _3679.z;
        }
        else
        {
            _3675 = _3683.z;
        }
        _3662 = vec4(vec3(_3673, _3674, _3675), _3004.w);
    }
    else
    {
        _3662 = _3004;
    }
    bool _3712;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3712 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3712 = false;
    }
    vec4 _3713;
    if (_3712)
    {
        _3713 = vec4(0.0, 0.0, 0.0, _3662.w);
    }
    else
    {
        _3713 = _3662;
    }
    if (lit)
    {
        _3000 = _203;
    }
    else
    {
        _3000 = vDiffuse;
    }
    vec4 _3740;
    if (STAGES > 0)
    {
        int _3780 = S0_COLOR_ARG1 & 15;
        vec4 _3777;
        if (_3780 == 0)
        {
            _3777 = _3000;
        }
        else
        {
            if (_3780 == 2)
            {
                _3777 = _3479;
            }
            else
            {
                if (_3780 == 3)
                {
                    _3777 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3777 = _3000;
                }
            }
        }
        int _3797 = S0_COLOR_ARG2 & 15;
        vec4 _3794;
        if (_3797 == 0)
        {
            _3794 = _3000;
        }
        else
        {
            if (_3797 == 2)
            {
                _3794 = _3479;
            }
            else
            {
                if (_3797 == 3)
                {
                    _3794 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3794 = _3000;
                }
            }
        }
        vec4 _3811;
        if (S0_COLOR_OP == 2)
        {
            _3811 = _3777;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3811 = _3794;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3811 = _3777 * _3794;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3811 = (_3777 * _3794) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3811 = _3777 + _3794;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3811 = mix(_3794, _3777, vec4(_3479.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3811 = mix(_3794, _3777, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3811 = mix(_3794, _3777, vec4(_3000.w));
                                    }
                                    else
                                    {
                                        _3811 = _3000;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3863 = S0_ALPHA_ARG1 & 15;
        vec4 _3860;
        if (_3863 == 0)
        {
            _3860 = _3000;
        }
        else
        {
            if (_3863 == 2)
            {
                _3860 = _3479;
            }
            else
            {
                if (_3863 == 3)
                {
                    _3860 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3860 = _3000;
                }
            }
        }
        int _3880 = S0_ALPHA_ARG2 & 15;
        vec4 _3877;
        if (_3880 == 0)
        {
            _3877 = _3000;
        }
        else
        {
            if (_3880 == 2)
            {
                _3877 = _3479;
            }
            else
            {
                if (_3880 == 3)
                {
                    _3877 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3877 = _3000;
                }
            }
        }
        vec4 _3894;
        if (S0_ALPHA_OP == 2)
        {
            _3894 = _3860;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3894 = _3877;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3894 = _3860 * _3877;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3894 = (_3860 * _3877) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3894 = _3860 + _3877;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3894 = mix(_3877, _3860, vec4(_3479.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3894 = mix(_3877, _3860, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3894 = mix(_3877, _3860, vec4(_3000.w));
                                    }
                                    else
                                    {
                                        _3894 = _3000;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3740 = vec4(_3811.xyz, _3894.w);
    }
    else
    {
        _3740 = _3000;
    }
    if (STAGES > 1)
    {
        int _3957 = S1_COLOR_ARG1 & 15;
        vec4 _3954;
        if (_3957 == 0)
        {
            _3954 = _3000;
        }
        else
        {
            if (_3957 == 2)
            {
                _3954 = _3557;
            }
            else
            {
                if (_3957 == 3)
                {
                    _3954 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3954 = _3740;
                }
            }
        }
        int _3974 = S1_COLOR_ARG2 & 15;
        vec4 _3971;
        if (_3974 == 0)
        {
            _3971 = _3000;
        }
        else
        {
            if (_3974 == 2)
            {
                _3971 = _3557;
            }
            else
            {
                if (_3974 == 3)
                {
                    _3971 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3971 = _3740;
                }
            }
        }
        vec4 _3988;
        if (S1_COLOR_OP == 2)
        {
            _3988 = _3954;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3988 = _3971;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3988 = _3954 * _3971;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3988 = (_3954 * _3971) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3988 = _3954 + _3971;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3988 = mix(_3971, _3954, vec4(_3557.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3988 = mix(_3971, _3954, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3988 = mix(_3971, _3954, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _3988 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4040 = S1_ALPHA_ARG1 & 15;
        vec4 _4037;
        if (_4040 == 0)
        {
            _4037 = _3000;
        }
        else
        {
            if (_4040 == 2)
            {
                _4037 = _3557;
            }
            else
            {
                if (_4040 == 3)
                {
                    _4037 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4037 = _3740;
                }
            }
        }
        int _4057 = S1_ALPHA_ARG2 & 15;
        vec4 _4054;
        if (_4057 == 0)
        {
            _4054 = _3000;
        }
        else
        {
            if (_4057 == 2)
            {
                _4054 = _3557;
            }
            else
            {
                if (_4057 == 3)
                {
                    _4054 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4054 = _3740;
                }
            }
        }
        vec4 _4071;
        if (S1_ALPHA_OP == 2)
        {
            _4071 = _4037;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4071 = _4054;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4071 = _4037 * _4054;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4071 = (_4037 * _4054) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4071 = _4037 + _4054;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4071 = mix(_4054, _4037, vec4(_3557.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4071 = mix(_4054, _4037, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4071 = mix(_4054, _4037, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _4071 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3740 = vec4(_3988.xyz, _4071.w);
    }
    if (STAGES > 2)
    {
        int _4134 = S2_COLOR_ARG1 & 15;
        vec4 _4131;
        if (_4134 == 0)
        {
            _4131 = _3000;
        }
        else
        {
            if (_4134 == 2)
            {
                _4131 = _3635;
            }
            else
            {
                if (_4134 == 3)
                {
                    _4131 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4131 = _3740;
                }
            }
        }
        int _4151 = S2_COLOR_ARG2 & 15;
        vec4 _4148;
        if (_4151 == 0)
        {
            _4148 = _3000;
        }
        else
        {
            if (_4151 == 2)
            {
                _4148 = _3635;
            }
            else
            {
                if (_4151 == 3)
                {
                    _4148 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4148 = _3740;
                }
            }
        }
        vec4 _4165;
        if (S2_COLOR_OP == 2)
        {
            _4165 = _4131;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4165 = _4148;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4165 = _4131 * _4148;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4165 = (_4131 * _4148) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4165 = _4131 + _4148;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4165 = mix(_4148, _4131, vec4(_3635.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4165 = mix(_4148, _4131, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4165 = mix(_4148, _4131, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _4165 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4217 = S2_ALPHA_ARG1 & 15;
        vec4 _4214;
        if (_4217 == 0)
        {
            _4214 = _3000;
        }
        else
        {
            if (_4217 == 2)
            {
                _4214 = _3635;
            }
            else
            {
                if (_4217 == 3)
                {
                    _4214 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4214 = _3740;
                }
            }
        }
        int _4234 = S2_ALPHA_ARG2 & 15;
        vec4 _4231;
        if (_4234 == 0)
        {
            _4231 = _3000;
        }
        else
        {
            if (_4234 == 2)
            {
                _4231 = _3635;
            }
            else
            {
                if (_4234 == 3)
                {
                    _4231 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4231 = _3740;
                }
            }
        }
        vec4 _4248;
        if (S2_ALPHA_OP == 2)
        {
            _4248 = _4214;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4248 = _4231;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4248 = _4214 * _4231;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4248 = (_4214 * _4231) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4248 = _4214 + _4231;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4248 = mix(_4231, _4214, vec4(_3635.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4248 = mix(_4231, _4214, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4248 = mix(_4231, _4214, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _4248 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3740 = vec4(_4165.xyz, _4248.w);
    }
    if (STAGES > 3)
    {
        int _4311 = S3_COLOR_ARG1 & 15;
        vec4 _4308;
        if (_4311 == 0)
        {
            _4308 = _3000;
        }
        else
        {
            if (_4311 == 2)
            {
                _4308 = _3713;
            }
            else
            {
                if (_4311 == 3)
                {
                    _4308 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4308 = _3740;
                }
            }
        }
        int _4328 = S3_COLOR_ARG2 & 15;
        vec4 _4325;
        if (_4328 == 0)
        {
            _4325 = _3000;
        }
        else
        {
            if (_4328 == 2)
            {
                _4325 = _3713;
            }
            else
            {
                if (_4328 == 3)
                {
                    _4325 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4325 = _3740;
                }
            }
        }
        vec4 _4342;
        if (S3_COLOR_OP == 2)
        {
            _4342 = _4308;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4342 = _4325;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4342 = _4308 * _4325;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4342 = (_4308 * _4325) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4342 = _4308 + _4325;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4342 = mix(_4325, _4308, vec4(_3713.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4342 = mix(_4325, _4308, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4342 = mix(_4325, _4308, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _4342 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4394 = S3_ALPHA_ARG1 & 15;
        vec4 _4391;
        if (_4394 == 0)
        {
            _4391 = _3000;
        }
        else
        {
            if (_4394 == 2)
            {
                _4391 = _3713;
            }
            else
            {
                if (_4394 == 3)
                {
                    _4391 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4391 = _3740;
                }
            }
        }
        int _4411 = S3_ALPHA_ARG2 & 15;
        vec4 _4408;
        if (_4411 == 0)
        {
            _4408 = _3000;
        }
        else
        {
            if (_4411 == 2)
            {
                _4408 = _3713;
            }
            else
            {
                if (_4411 == 3)
                {
                    _4408 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4408 = _3740;
                }
            }
        }
        vec4 _4425;
        if (S3_ALPHA_OP == 2)
        {
            _4425 = _4391;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4425 = _4408;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4425 = _4391 * _4408;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4425 = (_4391 * _4408) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4425 = _4391 + _4408;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4425 = mix(_4408, _4391, vec4(_3713.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4425 = mix(_4408, _4391, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4425 = mix(_4408, _4391, vec4(_3740.w));
                                    }
                                    else
                                    {
                                        _4425 = _3740;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3740 = vec4(_4342.xyz, _4425.w);
    }
    vec4 _8540 = _3740;
    vec4 _8541 = _3740;
    vec4 _8542 = _3740;
    if (lit)
    {
        vec4 _3180 = vec4(0.0, 0.0, 0.0, _2952);
        vec4 _4474;
        if (STAGES > 0)
        {
            int _4514 = S0_COLOR_ARG1 & 15;
            vec4 _4511;
            if (_4514 == 0)
            {
                _4511 = _3180;
            }
            else
            {
                if (_4514 == 2)
                {
                    _4511 = _3479;
                }
                else
                {
                    if (_4514 == 3)
                    {
                        _4511 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4511 = _3180;
                    }
                }
            }
            int _4531 = S0_COLOR_ARG2 & 15;
            vec4 _4528;
            if (_4531 == 0)
            {
                _4528 = _3180;
            }
            else
            {
                if (_4531 == 2)
                {
                    _4528 = _3479;
                }
                else
                {
                    if (_4531 == 3)
                    {
                        _4528 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4528 = _3180;
                    }
                }
            }
            vec4 _4545;
            if (S0_COLOR_OP == 2)
            {
                _4545 = _4511;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4545 = _4528;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4545 = _4511 * _4528;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4545 = (_4511 * _4528) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4545 = _4511 + _4528;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4545 = mix(_4528, _4511, vec4(_3479.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4545 = mix(_4528, _4511, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4545 = mix(_4528, _4511, vec4(_2952));
                                        }
                                        else
                                        {
                                            _4545 = _3180;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4597 = S0_ALPHA_ARG1 & 15;
            vec4 _4594;
            if (_4597 == 0)
            {
                _4594 = _3180;
            }
            else
            {
                if (_4597 == 2)
                {
                    _4594 = _3479;
                }
                else
                {
                    if (_4597 == 3)
                    {
                        _4594 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4594 = _3180;
                    }
                }
            }
            int _4614 = S0_ALPHA_ARG2 & 15;
            vec4 _4611;
            if (_4614 == 0)
            {
                _4611 = _3180;
            }
            else
            {
                if (_4614 == 2)
                {
                    _4611 = _3479;
                }
                else
                {
                    if (_4614 == 3)
                    {
                        _4611 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4611 = _3180;
                    }
                }
            }
            vec4 _4628;
            if (S0_ALPHA_OP == 2)
            {
                _4628 = _4594;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4628 = _4611;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4628 = _4594 * _4611;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4628 = (_4594 * _4611) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4628 = _4594 + _4611;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4628 = mix(_4611, _4594, vec4(_3479.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4628 = mix(_4611, _4594, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4628 = mix(_4611, _4594, vec4(_2952));
                                        }
                                        else
                                        {
                                            _4628 = _3180;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4474 = vec4(_4545.xyz, _4628.w);
        }
        else
        {
            _4474 = _3180;
        }
        if (STAGES > 1)
        {
            int _4691 = S1_COLOR_ARG1 & 15;
            vec4 _4688;
            if (_4691 == 0)
            {
                _4688 = _3180;
            }
            else
            {
                if (_4691 == 2)
                {
                    _4688 = _3557;
                }
                else
                {
                    if (_4691 == 3)
                    {
                        _4688 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4688 = _4474;
                    }
                }
            }
            int _4708 = S1_COLOR_ARG2 & 15;
            vec4 _4705;
            if (_4708 == 0)
            {
                _4705 = _3180;
            }
            else
            {
                if (_4708 == 2)
                {
                    _4705 = _3557;
                }
                else
                {
                    if (_4708 == 3)
                    {
                        _4705 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4705 = _4474;
                    }
                }
            }
            vec4 _4722;
            if (S1_COLOR_OP == 2)
            {
                _4722 = _4688;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4722 = _4705;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4722 = _4688 * _4705;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4722 = (_4688 * _4705) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4722 = _4688 + _4705;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4722 = mix(_4705, _4688, vec4(_3557.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4722 = mix(_4705, _4688, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4722 = mix(_4705, _4688, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _4722 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4774 = S1_ALPHA_ARG1 & 15;
            vec4 _4771;
            if (_4774 == 0)
            {
                _4771 = _3180;
            }
            else
            {
                if (_4774 == 2)
                {
                    _4771 = _3557;
                }
                else
                {
                    if (_4774 == 3)
                    {
                        _4771 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4771 = _4474;
                    }
                }
            }
            int _4791 = S1_ALPHA_ARG2 & 15;
            vec4 _4788;
            if (_4791 == 0)
            {
                _4788 = _3180;
            }
            else
            {
                if (_4791 == 2)
                {
                    _4788 = _3557;
                }
                else
                {
                    if (_4791 == 3)
                    {
                        _4788 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4788 = _4474;
                    }
                }
            }
            vec4 _4805;
            if (S1_ALPHA_OP == 2)
            {
                _4805 = _4771;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4805 = _4788;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4805 = _4771 * _4788;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4805 = (_4771 * _4788) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4805 = _4771 + _4788;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4805 = mix(_4788, _4771, vec4(_3557.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4805 = mix(_4788, _4771, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4805 = mix(_4788, _4771, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _4805 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4474 = vec4(_4722.xyz, _4805.w);
        }
        if (STAGES > 2)
        {
            int _4868 = S2_COLOR_ARG1 & 15;
            vec4 _4865;
            if (_4868 == 0)
            {
                _4865 = _3180;
            }
            else
            {
                if (_4868 == 2)
                {
                    _4865 = _3635;
                }
                else
                {
                    if (_4868 == 3)
                    {
                        _4865 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4865 = _4474;
                    }
                }
            }
            int _4885 = S2_COLOR_ARG2 & 15;
            vec4 _4882;
            if (_4885 == 0)
            {
                _4882 = _3180;
            }
            else
            {
                if (_4885 == 2)
                {
                    _4882 = _3635;
                }
                else
                {
                    if (_4885 == 3)
                    {
                        _4882 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4882 = _4474;
                    }
                }
            }
            vec4 _4899;
            if (S2_COLOR_OP == 2)
            {
                _4899 = _4865;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4899 = _4882;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4899 = _4865 * _4882;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4899 = (_4865 * _4882) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4899 = _4865 + _4882;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4899 = mix(_4882, _4865, vec4(_3635.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4899 = mix(_4882, _4865, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4899 = mix(_4882, _4865, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _4899 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4951 = S2_ALPHA_ARG1 & 15;
            vec4 _4948;
            if (_4951 == 0)
            {
                _4948 = _3180;
            }
            else
            {
                if (_4951 == 2)
                {
                    _4948 = _3635;
                }
                else
                {
                    if (_4951 == 3)
                    {
                        _4948 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4948 = _4474;
                    }
                }
            }
            int _4968 = S2_ALPHA_ARG2 & 15;
            vec4 _4965;
            if (_4968 == 0)
            {
                _4965 = _3180;
            }
            else
            {
                if (_4968 == 2)
                {
                    _4965 = _3635;
                }
                else
                {
                    if (_4968 == 3)
                    {
                        _4965 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4965 = _4474;
                    }
                }
            }
            vec4 _4982;
            if (S2_ALPHA_OP == 2)
            {
                _4982 = _4948;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4982 = _4965;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4982 = _4948 * _4965;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4982 = (_4948 * _4965) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4982 = _4948 + _4965;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4982 = mix(_4965, _4948, vec4(_3635.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4982 = mix(_4965, _4948, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4982 = mix(_4965, _4948, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _4982 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4474 = vec4(_4899.xyz, _4982.w);
        }
        if (STAGES > 3)
        {
            int _5045 = S3_COLOR_ARG1 & 15;
            vec4 _5042;
            if (_5045 == 0)
            {
                _5042 = _3180;
            }
            else
            {
                if (_5045 == 2)
                {
                    _5042 = _3713;
                }
                else
                {
                    if (_5045 == 3)
                    {
                        _5042 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5042 = _4474;
                    }
                }
            }
            int _5062 = S3_COLOR_ARG2 & 15;
            vec4 _5059;
            if (_5062 == 0)
            {
                _5059 = _3180;
            }
            else
            {
                if (_5062 == 2)
                {
                    _5059 = _3713;
                }
                else
                {
                    if (_5062 == 3)
                    {
                        _5059 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5059 = _4474;
                    }
                }
            }
            vec4 _5076;
            if (S3_COLOR_OP == 2)
            {
                _5076 = _5042;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5076 = _5059;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5076 = _5042 * _5059;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5076 = (_5042 * _5059) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5076 = _5042 + _5059;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5076 = mix(_5059, _5042, vec4(_3713.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5076 = mix(_5059, _5042, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5076 = mix(_5059, _5042, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _5076 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5128 = S3_ALPHA_ARG1 & 15;
            vec4 _5125;
            if (_5128 == 0)
            {
                _5125 = _3180;
            }
            else
            {
                if (_5128 == 2)
                {
                    _5125 = _3713;
                }
                else
                {
                    if (_5128 == 3)
                    {
                        _5125 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5125 = _4474;
                    }
                }
            }
            int _5145 = S3_ALPHA_ARG2 & 15;
            vec4 _5142;
            if (_5145 == 0)
            {
                _5142 = _3180;
            }
            else
            {
                if (_5145 == 2)
                {
                    _5142 = _3713;
                }
                else
                {
                    if (_5145 == 3)
                    {
                        _5142 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5142 = _4474;
                    }
                }
            }
            vec4 _5159;
            if (S3_ALPHA_OP == 2)
            {
                _5159 = _5125;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5159 = _5142;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5159 = _5125 * _5142;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5159 = (_5125 * _5142) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5159 = _5125 + _5142;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5159 = mix(_5142, _5125, vec4(_3713.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5159 = mix(_5142, _5125, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5159 = mix(_5142, _5125, vec4(_4474.w));
                                        }
                                        else
                                        {
                                            _5159 = _4474;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4474 = vec4(_5076.xyz, _5159.w);
        }
        _8541 = _4474;
        vec4 _5209;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5209 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2952);
                break;
            }
            _5209 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2952);
            break;
        } while(false);
        vec4 _5253;
        if (STAGES > 0)
        {
            int _5293 = S0_COLOR_ARG1 & 15;
            vec4 _5290;
            if (_5293 == 0)
            {
                _5290 = _5209;
            }
            else
            {
                if (_5293 == 2)
                {
                    _5290 = _3479;
                }
                else
                {
                    if (_5293 == 3)
                    {
                        _5290 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5290 = _5209;
                    }
                }
            }
            int _5310 = S0_COLOR_ARG2 & 15;
            vec4 _5307;
            if (_5310 == 0)
            {
                _5307 = _5209;
            }
            else
            {
                if (_5310 == 2)
                {
                    _5307 = _3479;
                }
                else
                {
                    if (_5310 == 3)
                    {
                        _5307 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5307 = _5209;
                    }
                }
            }
            vec4 _5324;
            if (S0_COLOR_OP == 2)
            {
                _5324 = _5290;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5324 = _5307;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5324 = _5290 * _5307;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5324 = (_5290 * _5307) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5324 = _5290 + _5307;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5324 = mix(_5307, _5290, vec4(_3479.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5324 = mix(_5307, _5290, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5324 = mix(_5307, _5290, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5324 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5376 = S0_ALPHA_ARG1 & 15;
            vec4 _5373;
            if (_5376 == 0)
            {
                _5373 = _5209;
            }
            else
            {
                if (_5376 == 2)
                {
                    _5373 = _3479;
                }
                else
                {
                    if (_5376 == 3)
                    {
                        _5373 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5373 = _5209;
                    }
                }
            }
            int _5393 = S0_ALPHA_ARG2 & 15;
            vec4 _5390;
            if (_5393 == 0)
            {
                _5390 = _5209;
            }
            else
            {
                if (_5393 == 2)
                {
                    _5390 = _3479;
                }
                else
                {
                    if (_5393 == 3)
                    {
                        _5390 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5390 = _5209;
                    }
                }
            }
            vec4 _5407;
            if (S0_ALPHA_OP == 2)
            {
                _5407 = _5373;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5407 = _5390;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5407 = _5373 * _5390;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5407 = (_5373 * _5390) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5407 = _5373 + _5390;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5407 = mix(_5390, _5373, vec4(_3479.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5407 = mix(_5390, _5373, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5407 = mix(_5390, _5373, vec4(_5209.w));
                                        }
                                        else
                                        {
                                            _5407 = _5209;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5253 = vec4(_5324.xyz, _5407.w);
        }
        else
        {
            _5253 = _5209;
        }
        if (STAGES > 1)
        {
            int _5470 = S1_COLOR_ARG1 & 15;
            vec4 _5467;
            if (_5470 == 0)
            {
                _5467 = _5209;
            }
            else
            {
                if (_5470 == 2)
                {
                    _5467 = _3557;
                }
                else
                {
                    if (_5470 == 3)
                    {
                        _5467 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5467 = _5253;
                    }
                }
            }
            int _5487 = S1_COLOR_ARG2 & 15;
            vec4 _5484;
            if (_5487 == 0)
            {
                _5484 = _5209;
            }
            else
            {
                if (_5487 == 2)
                {
                    _5484 = _3557;
                }
                else
                {
                    if (_5487 == 3)
                    {
                        _5484 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5484 = _5253;
                    }
                }
            }
            vec4 _5501;
            if (S1_COLOR_OP == 2)
            {
                _5501 = _5467;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5501 = _5484;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5501 = _5467 * _5484;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5501 = (_5467 * _5484) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5501 = _5467 + _5484;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5501 = mix(_5484, _5467, vec4(_3557.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5501 = mix(_5484, _5467, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5501 = mix(_5484, _5467, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5501 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5553 = S1_ALPHA_ARG1 & 15;
            vec4 _5550;
            if (_5553 == 0)
            {
                _5550 = _5209;
            }
            else
            {
                if (_5553 == 2)
                {
                    _5550 = _3557;
                }
                else
                {
                    if (_5553 == 3)
                    {
                        _5550 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5550 = _5253;
                    }
                }
            }
            int _5570 = S1_ALPHA_ARG2 & 15;
            vec4 _5567;
            if (_5570 == 0)
            {
                _5567 = _5209;
            }
            else
            {
                if (_5570 == 2)
                {
                    _5567 = _3557;
                }
                else
                {
                    if (_5570 == 3)
                    {
                        _5567 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5567 = _5253;
                    }
                }
            }
            vec4 _5584;
            if (S1_ALPHA_OP == 2)
            {
                _5584 = _5550;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5584 = _5567;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5584 = _5550 * _5567;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5584 = (_5550 * _5567) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5584 = _5550 + _5567;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5584 = mix(_5567, _5550, vec4(_3557.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5584 = mix(_5567, _5550, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5584 = mix(_5567, _5550, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5584 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5253 = vec4(_5501.xyz, _5584.w);
        }
        if (STAGES > 2)
        {
            int _5647 = S2_COLOR_ARG1 & 15;
            vec4 _5644;
            if (_5647 == 0)
            {
                _5644 = _5209;
            }
            else
            {
                if (_5647 == 2)
                {
                    _5644 = _3635;
                }
                else
                {
                    if (_5647 == 3)
                    {
                        _5644 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5644 = _5253;
                    }
                }
            }
            int _5664 = S2_COLOR_ARG2 & 15;
            vec4 _5661;
            if (_5664 == 0)
            {
                _5661 = _5209;
            }
            else
            {
                if (_5664 == 2)
                {
                    _5661 = _3635;
                }
                else
                {
                    if (_5664 == 3)
                    {
                        _5661 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5661 = _5253;
                    }
                }
            }
            vec4 _5678;
            if (S2_COLOR_OP == 2)
            {
                _5678 = _5644;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5678 = _5661;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5678 = _5644 * _5661;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5678 = (_5644 * _5661) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5678 = _5644 + _5661;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5678 = mix(_5661, _5644, vec4(_3635.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5678 = mix(_5661, _5644, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5678 = mix(_5661, _5644, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5678 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5730 = S2_ALPHA_ARG1 & 15;
            vec4 _5727;
            if (_5730 == 0)
            {
                _5727 = _5209;
            }
            else
            {
                if (_5730 == 2)
                {
                    _5727 = _3635;
                }
                else
                {
                    if (_5730 == 3)
                    {
                        _5727 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5727 = _5253;
                    }
                }
            }
            int _5747 = S2_ALPHA_ARG2 & 15;
            vec4 _5744;
            if (_5747 == 0)
            {
                _5744 = _5209;
            }
            else
            {
                if (_5747 == 2)
                {
                    _5744 = _3635;
                }
                else
                {
                    if (_5747 == 3)
                    {
                        _5744 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5744 = _5253;
                    }
                }
            }
            vec4 _5761;
            if (S2_ALPHA_OP == 2)
            {
                _5761 = _5727;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5761 = _5744;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5761 = _5727 * _5744;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5761 = (_5727 * _5744) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5761 = _5727 + _5744;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5761 = mix(_5744, _5727, vec4(_3635.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5761 = mix(_5744, _5727, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5761 = mix(_5744, _5727, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5761 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5253 = vec4(_5678.xyz, _5761.w);
        }
        if (STAGES > 3)
        {
            int _5824 = S3_COLOR_ARG1 & 15;
            vec4 _5821;
            if (_5824 == 0)
            {
                _5821 = _5209;
            }
            else
            {
                if (_5824 == 2)
                {
                    _5821 = _3713;
                }
                else
                {
                    if (_5824 == 3)
                    {
                        _5821 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5821 = _5253;
                    }
                }
            }
            int _5841 = S3_COLOR_ARG2 & 15;
            vec4 _5838;
            if (_5841 == 0)
            {
                _5838 = _5209;
            }
            else
            {
                if (_5841 == 2)
                {
                    _5838 = _3713;
                }
                else
                {
                    if (_5841 == 3)
                    {
                        _5838 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5838 = _5253;
                    }
                }
            }
            vec4 _5855;
            if (S3_COLOR_OP == 2)
            {
                _5855 = _5821;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5855 = _5838;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5855 = _5821 * _5838;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5855 = (_5821 * _5838) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5855 = _5821 + _5838;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5855 = mix(_5838, _5821, vec4(_3713.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5855 = mix(_5838, _5821, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5855 = mix(_5838, _5821, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5855 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5907 = S3_ALPHA_ARG1 & 15;
            vec4 _5904;
            if (_5907 == 0)
            {
                _5904 = _5209;
            }
            else
            {
                if (_5907 == 2)
                {
                    _5904 = _3713;
                }
                else
                {
                    if (_5907 == 3)
                    {
                        _5904 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5904 = _5253;
                    }
                }
            }
            int _5924 = S3_ALPHA_ARG2 & 15;
            vec4 _5921;
            if (_5924 == 0)
            {
                _5921 = _5209;
            }
            else
            {
                if (_5924 == 2)
                {
                    _5921 = _3713;
                }
                else
                {
                    if (_5924 == 3)
                    {
                        _5921 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5921 = _5253;
                    }
                }
            }
            vec4 _5938;
            if (S3_ALPHA_OP == 2)
            {
                _5938 = _5904;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5938 = _5921;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5938 = _5904 * _5921;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5938 = (_5904 * _5921) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5938 = _5904 + _5921;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5938 = mix(_5921, _5904, vec4(_3713.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5938 = mix(_5921, _5904, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5938 = mix(_5921, _5904, vec4(_5253.w));
                                        }
                                        else
                                        {
                                            _5938 = _5253;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5253 = vec4(_5855.xyz, _5938.w);
        }
        _8542 = _5253;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8540.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8547 = _8540;
    vec4 _8548 = _8541;
    vec4 _8549 = _8542;
    vec4 _5988;
    do
    {
        float _6137;
        if (vView.w != 0.0)
        {
            _6137 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6137 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6162 = clamp(_8547.xyz, vec3(0.0), vec3(1.0));
            vec3 _6010 = _6162 * clamp(_8547.w, 0.0, 1.0);
            vec3 _6168 = abs(_6010);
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
            vec3 _6210 = abs(_6162);
            vec3 _6212 = _6210 * vec3(0.077399380505084991455078125);
            vec3 _6217 = pow((_6210 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6205;
            if (_6210.x <= 0.040449999272823333740234375)
            {
                _6205 = _6212.x;
            }
            else
            {
                _6205 = _6217.x;
            }
            float _6206;
            if (_6210.y <= 0.040449999272823333740234375)
            {
                _6206 = _6212.y;
            }
            else
            {
                _6206 = _6217.y;
            }
            float _6207;
            if (_6210.z <= 0.040449999272823333740234375)
            {
                _6207 = _6212.z;
            }
            else
            {
                _6207 = _6217.z;
            }
            _5988 = vec4(min((vec3(ivec3(sign(_6010))) * vec3(_6163, _6164, _6165)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6162))) * vec3(_6205, _6206, _6207)) * _6137, 1.0);
            break;
        }
        vec3 _6249 = clamp(_8547.xyz, vec3(0.0), vec3(1.0));
        vec3 _6255 = abs(_6249);
        vec3 _6257 = _6255 * vec3(0.077399380505084991455078125);
        vec3 _6262 = pow((_6255 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6250;
        if (_6255.x <= 0.040449999272823333740234375)
        {
            _6250 = _6257.x;
        }
        else
        {
            _6250 = _6262.x;
        }
        float _6251;
        if (_6255.y <= 0.040449999272823333740234375)
        {
            _6251 = _6257.y;
        }
        else
        {
            _6251 = _6262.y;
        }
        float _6252;
        if (_6255.z <= 0.040449999272823333740234375)
        {
            _6252 = _6257.z;
        }
        else
        {
            _6252 = _6262.z;
        }
        vec3 _6291 = vec3(ivec3(sign(_6249))) * vec3(_6250, _6251, _6252);
        vec3 _5989;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6294 = clamp(_8548.xyz, vec3(0.0), vec3(1.0));
            vec3 _6300 = abs(_6294);
            vec3 _6302 = _6300 * vec3(0.077399380505084991455078125);
            vec3 _6307 = pow((_6300 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6295;
            if (_6300.x <= 0.040449999272823333740234375)
            {
                _6295 = _6302.x;
            }
            else
            {
                _6295 = _6307.x;
            }
            float _6296;
            if (_6300.y <= 0.040449999272823333740234375)
            {
                _6296 = _6302.y;
            }
            else
            {
                _6296 = _6307.y;
            }
            float _6297;
            if (_6300.z <= 0.040449999272823333740234375)
            {
                _6297 = _6302.z;
            }
            else
            {
                _6297 = _6307.z;
            }
            vec3 _6336 = vec3(ivec3(sign(_6294))) * vec3(_6295, _6296, _6297);
            vec3 _6038 = normalize(-vView.xyz);
            float _6042 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5990 = vec3(0.0);
            vec3 _5991 = vec3(0.0);
            float _5992 = 1.0;
            int _5993 = 0;
            vec3 _6339 = clamp(_8549.xyz, vec3(0.0), vec3(1.0));
            vec3 _6345 = abs(_6339);
            vec3 _6347 = _6345 * vec3(0.077399380505084991455078125);
            vec3 _6352 = pow((_6345 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6340;
            if (_6345.x <= 0.040449999272823333740234375)
            {
                _6340 = _6347.x;
            }
            else
            {
                _6340 = _6352.x;
            }
            float _6341;
            if (_6345.y <= 0.040449999272823333740234375)
            {
                _6341 = _6347.y;
            }
            else
            {
                _6341 = _6352.y;
            }
            float _6342;
            if (_6345.z <= 0.040449999272823333740234375)
            {
                _6342 = _6347.z;
            }
            else
            {
                _6342 = _6352.z;
            }
            vec3 _6381 = vec3(ivec3(sign(_6339))) * vec3(_6340, _6341, _6342);
            float _5994;
            float _6396;
            bool _6400;
            float _6401;
            float _6551;
            bool _6552;
            float _6581;
            bool _6594;
            bool _6596;
            float _6597;
            float _6689;
            bool _6708;
            int _6709;
            float _6710;
            float _6795;
            bool _6796;
            float _6840;
            bool _6841;
            float _6870;
            bool _6911;
            int _6912;
            float _6913;
            float _6998;
            bool _6999;
            float _7043;
            bool _7044;
            float _7073;
            float _7115;
            float _7132;
            bool _7133;
            float _7233;
            float _7255;
            float _7277;
            float _7299;
            float _7321;
            vec4 _7342;
            vec4 _7343;
            vec4 _7344;
            vec4 _7345;
            float _7544;
            float _7618;
            float _7640;
            float _7662;
            float _7679;
            bool _7680;
            float _7780;
            float _7802;
            float _7824;
            float _7846;
            float _7868;
            vec4 _7889;
            vec4 _7890;
            vec4 _7891;
            vec4 _7892;
            float _8091;
            float _8165;
            float _8187;
            float _8209;
            float _8210;
            float _8211;
            vec3 _8212;
            vec2 _8461;
            float _8462;
            int _8463;
            float _8464;
            float _8465;
            vec2 _8488;
            float _8489;
            int _8490;
            float _8491;
            float _8492;
            vec4 _8557;
            float _8558;
            float _8559;
            vec4 _8578;
            float _8579;
            float _8580;
            for (;;)
            {
                if (!(_5993 < 10))
                {
                    break;
                }
                if (_5993 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5993].shadow.x > 0.5)
                {
                    do
                    {
                        int _6409 = int(SceneLights_1.gObjectLights.data[_5993].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5993].shadow.y <= 0.0)
                        {
                            _6396 = 1.0;
                            break;
                        }
                        float _6399 = 0.0;
                        if (_6409 == 16)
                        {
                            _6593 = false;
                            do
                            {
                                int _6605 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6399 = 0.0;
                                int _6595 = 0;
                                for (;;)
                                {
                                    bool _6613_ladder_break = false;
                                    do
                                    {
                                        if (!(_6595 < 4))
                                        {
                                            _6613_ladder_break = true;
                                            break;
                                        }
                                        if (_6595 >= _6605)
                                        {
                                            _6613_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6689 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6595].xyz);
                                        }
                                        else
                                        {
                                            _6689 = vView.z;
                                        }
                                        if (_6689 > DeferredShadows_1.gCascadeSplit[_6595])
                                        {
                                            _6596 = true;
                                        }
                                        else
                                        {
                                            int _6717 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6796 = true;
                                                }
                                                else
                                                {
                                                    _6796 = DeferredShadows_1.gCascadeTexel[_6595] <= 0.0;
                                                }
                                                if (_6796)
                                                {
                                                    _6795 = 1.0;
                                                    break;
                                                }
                                                _6795 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6595]);
                                                break;
                                            } while(false);
                                            if (_6717 >= 3)
                                            {
                                                _6708 = _6717 <= 5;
                                            }
                                            else
                                            {
                                                _6708 = false;
                                            }
                                            if (_6708)
                                            {
                                                _6709 = clamp(int(floor((((float(3 + (2 * (_6717 - 3))) * _6795) - 1.0) * 0.5) + 0.5)), 1, _6717 + (-2)) + 2;
                                                _6710 = 1.0;
                                            }
                                            else
                                            {
                                                _6709 = _6717;
                                                _6710 = _6795;
                                            }
                                            do
                                            {
                                                if (_6709 == 1)
                                                {
                                                    _6840 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6709 == 2)
                                                {
                                                    _6841 = true;
                                                }
                                                else
                                                {
                                                    _6841 = _6709 == 6;
                                                }
                                                if (_6841)
                                                {
                                                    _6840 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6709 >= 3)
                                                {
                                                    _6841 = _6709 <= 5;
                                                }
                                                else
                                                {
                                                    _6841 = false;
                                                }
                                                if (_6841)
                                                {
                                                    _6840 = float(_6709 - 3) + 1.5;
                                                    break;
                                                }
                                                _6840 = 0.0;
                                                break;
                                            } while(false);
                                            float _6733 = _6710;
                                            float _6734 = _6840 * _6733;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6870 = max(1.0, _6734);
                                            }
                                            else
                                            {
                                                _6870 = 1.0;
                                            }
                                            vec3 _6742 = vView.xyz + (_2916 * ((SceneLights_1.gObjectLights.data[_5993].shadow.z * _6870) * DeferredShadows_1.gCascadeTexel[_6595]));
                                            int _6884 = _6595 * 4;
                                            vec3 _6910 = (((DeferredShadows_1.gCascadeMatrix.data[_6884].xyz * _6742.x) + (DeferredShadows_1.gCascadeMatrix.data[_6884 + 1].xyz * _6742.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6884 + 2].xyz * _6742.z)) + DeferredShadows_1.gCascadeMatrix.data[_6884 + 3].xyz;
                                            float _6748 = (_6734 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6749 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6751 = 1.0 - _6749;
                                            float _6754 = _6910.z;
                                            _8557 = vec4(_6749, _6749, _6751, _6751);
                                            _8558 = float(_6595);
                                            _8559 = _6754;
                                            _8461 = _6910.xy;
                                            _8462 = DeferredShadows_1.gCascadeParams.z * _6710;
                                            _8463 = _6709;
                                            _8464 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6754 >= 1.0)
                                            {
                                                _6710 = 1.0;
                                            }
                                            else
                                            {
                                                _6710 = -1.0;
                                            }
                                            _8465 = _6710;
                                            float _6772 = _6910.x;
                                            if (_6772 < _6748)
                                            {
                                                _6708 = true;
                                            }
                                            else
                                            {
                                                _6708 = _6910.y < _6748;
                                            }
                                            if (_6708)
                                            {
                                                _6708 = true;
                                            }
                                            else
                                            {
                                                _6708 = _6772 > (1.0 - _6748);
                                            }
                                            if (_6708)
                                            {
                                                _6708 = true;
                                            }
                                            else
                                            {
                                                _6708 = _6910.y > (1.0 - _6748);
                                            }
                                            _6596 = !(!_6708);
                                        }
                                        if (_6596)
                                        {
                                            break;
                                        }
                                        _8578 = _8557;
                                        _8579 = _8558;
                                        _8580 = _8559;
                                        _8488 = _8461;
                                        _8489 = _8462;
                                        _8490 = _8463;
                                        _8491 = _8464;
                                        _8492 = _8465;
                                        if (_6595 > 0)
                                        {
                                            _6597 = DeferredShadows_1.gCascadeSplit[_6595 - 1];
                                        }
                                        else
                                        {
                                            _6597 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6654 = (DeferredShadows_1.gCascadeSplit[_6595] - _6597) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6654 > 0.0)
                                        {
                                            _6597 = clamp((_6689 - (DeferredShadows_1.gCascadeSplit[_6595] - _6654)) / _6654, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6597 = 0.0;
                                        }
                                        _6399 = _6597;
                                        if (_6597 > 0.0)
                                        {
                                            if ((_6595 + 1) >= _6605)
                                            {
                                                _8492 = 1.0;
                                            }
                                            else
                                            {
                                                int _6671 = _6595 + 1;
                                                int _6920 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6999 = true;
                                                    }
                                                    else
                                                    {
                                                        _6999 = DeferredShadows_1.gCascadeTexel[_6671] <= 0.0;
                                                    }
                                                    if (_6999)
                                                    {
                                                        _6998 = 1.0;
                                                        break;
                                                    }
                                                    _6998 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6671]);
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
                                                vec3 _6945 = vView.xyz + (_2916 * ((SceneLights_1.gObjectLights.data[_5993].shadow.z * _7073) * DeferredShadows_1.gCascadeTexel[_6671]));
                                                int _7087 = _6671 * 4;
                                                vec3 _7113 = (((DeferredShadows_1.gCascadeMatrix.data[_7087].xyz * _6945.x) + (DeferredShadows_1.gCascadeMatrix.data[_7087 + 1].xyz * _6945.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7087 + 2].xyz * _6945.z)) + DeferredShadows_1.gCascadeMatrix.data[_7087 + 3].xyz;
                                                float _6951 = (_6937 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6952 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6954 = 1.0 - _6952;
                                                float _6957 = _7113.z;
                                                _8578 = vec4(_6952, _6952, _6954, _6954);
                                                _8579 = float(_6671);
                                                _8580 = _6957;
                                                _8488 = _7113.xy;
                                                _8489 = DeferredShadows_1.gCascadeParams.z * _6913;
                                                _8490 = _6912;
                                                _8491 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6957 >= 1.0)
                                                {
                                                    _6913 = 1.0;
                                                }
                                                else
                                                {
                                                    _6913 = -1.0;
                                                }
                                                _8492 = _6913;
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
                                                if (!(!_6911))
                                                {
                                                    _6399 = 0.0;
                                                }
                                            }
                                        }
                                        _6593 = true;
                                        _6594 = true;
                                        _6613_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6613_ladder_break)
                                    {
                                        break;
                                    }
                                    _6595++;
                                    continue;
                                }
                                if (_6593)
                                {
                                    break;
                                }
                                _6593 = true;
                                _6594 = false;
                                break;
                            } while(false);
                            if (!_6594)
                            {
                                _6396 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6409 < 0)
                            {
                                _6400 = true;
                            }
                            else
                            {
                                _6400 = _6409 >= 16;
                            }
                            if (_6400)
                            {
                                _6396 = 1.0;
                                break;
                            }
                            int _6428 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6428 == 1)
                                {
                                    _6551 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6428 == 2)
                                {
                                    _6552 = true;
                                }
                                else
                                {
                                    _6552 = _6428 == 6;
                                }
                                if (_6552)
                                {
                                    _6551 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6428 >= 3)
                                {
                                    _6552 = _6428 <= 5;
                                }
                                else
                                {
                                    _6552 = false;
                                }
                                if (_6552)
                                {
                                    _6551 = float(_6428 - 3) + 1.5;
                                    break;
                                }
                                _6551 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6581 = max(1.0, _6551);
                            }
                            else
                            {
                                _6581 = 1.0;
                            }
                            vec3 _6441 = vView.xyz + (_2916 * ((SceneLights_1.gObjectLights.data[_5993].shadow.z * _6581) * length(SceneLights_1.gObjectLights.data[_5993].position.xyz - vView.xyz)));
                            int _6442 = _6409 * 4;
                            vec4 _6464 = (((DeferredShadows_1.gShadowMatrix.data[_6442] * _6441.x) + (DeferredShadows_1.gShadowMatrix.data[_6442 + 1] * _6441.y)) + (DeferredShadows_1.gShadowMatrix.data[_6442 + 2] * _6441.z)) + DeferredShadows_1.gShadowMatrix.data[_6442 + 3];
                            float _6465 = _6464.w;
                            if (_6465 <= 0.0)
                            {
                                _6396 = 1.0;
                                break;
                            }
                            vec3 _6471 = _6464.xyz / vec3(_6465);
                            float _6476 = _6471.z;
                            if (_6476 >= 1.0)
                            {
                                _6400 = true;
                            }
                            else
                            {
                                _6400 = _6471.x < DeferredShadows_1.gShadowRect.data[_6409].x;
                            }
                            if (_6400)
                            {
                                _6400 = true;
                            }
                            else
                            {
                                _6400 = _6471.y < DeferredShadows_1.gShadowRect.data[_6409].y;
                            }
                            if (_6400)
                            {
                                _6400 = true;
                            }
                            else
                            {
                                _6400 = _6471.x > DeferredShadows_1.gShadowRect.data[_6409].z;
                            }
                            if (_6400)
                            {
                                _6400 = true;
                            }
                            else
                            {
                                _6400 = _6471.y > DeferredShadows_1.gShadowRect.data[_6409].w;
                            }
                            if (_6400)
                            {
                                _6396 = 1.0;
                                break;
                            }
                            float _6510 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6518 = vec4(DeferredShadows_1.gShadowRect.data[_6409].xy + vec2(_6510), DeferredShadows_1.gShadowRect.data[_6409].zw - vec2(_6510));
                            _8557 = _6518;
                            _8558 = -1.0;
                            _8559 = _6476;
                            vec2 _6521 = _6471.xy;
                            _8461 = _6521;
                            _8462 = DeferredShadows_1.gShadowParams.x;
                            _8463 = _6428;
                            _8464 = DeferredShadows_1.gShadowParams.z;
                            _8465 = -1.0;
                            _8578 = _6518;
                            _8579 = -1.0;
                            _8580 = _6476;
                            _8488 = _6521;
                            _8489 = DeferredShadows_1.gShadowParams.x;
                            _8490 = _6428;
                            _8491 = DeferredShadows_1.gShadowParams.z;
                            _8492 = -1.0;
                        }
                        do
                        {
                            if (_8465 >= 0.0)
                            {
                                _7115 = _8465;
                                break;
                            }
                            do
                            {
                                if (_8463 == 1)
                                {
                                    float _7142 = _8464 * _8462;
                                    float _7143 = _7142 * 0.5;
                                    float _7144 = _7142 * (-0.5);
                                    do
                                    {
                                        vec2 _7240 = clamp(_8461 + vec2(_7144), _8557.xy, _8557.zw);
                                        if (_8558 < 0.0)
                                        {
                                            _7233 = texture(tex8, vec3(_7240, _8559));
                                            break;
                                        }
                                        _7233 = texture(tex9, vec4(vec3(_7240, _8558), _8559));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7262 = clamp(_8461 + vec2(_7143, _7144), _8557.xy, _8557.zw);
                                        if (_8558 < 0.0)
                                        {
                                            _7255 = texture(tex8, vec3(_7262, _8559));
                                            break;
                                        }
                                        _7255 = texture(tex9, vec4(vec3(_7262, _8558), _8559));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7284 = clamp(_8461 + vec2(_7144, _7143), _8557.xy, _8557.zw);
                                        if (_8558 < 0.0)
                                        {
                                            _7277 = texture(tex8, vec3(_7284, _8559));
                                            break;
                                        }
                                        _7277 = texture(tex9, vec4(vec3(_7284, _8558), _8559));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7306 = clamp(_8461 + vec2(_7143), _8557.xy, _8557.zw);
                                        if (_8558 < 0.0)
                                        {
                                            _7299 = texture(tex8, vec3(_7306, _8559));
                                            break;
                                        }
                                        _7299 = texture(tex9, vec4(vec3(_7306, _8558), _8559));
                                        break;
                                    } while(false);
                                    _7132 = (((_7233 + _7255) + _7277) + _7299) * 0.25;
                                    break;
                                }
                                if (_8463 == 2)
                                {
                                    int _7134 = -1;
                                    float _7135 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7134 <= 1))
                                        {
                                            break;
                                        }
                                        int _7136 = -1;
                                        for (;;)
                                        {
                                            if (!(_7136 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7328 = clamp(_8461 + (vec2(float(_7136), float(_7134)) * (_8464 * _8462)), _8557.xy, _8557.zw);
                                                if (_8558 < 0.0)
                                                {
                                                    _7321 = texture(tex8, vec3(_7328, _8559));
                                                    break;
                                                }
                                                _7321 = texture(tex9, vec4(vec3(_7328, _8558), _8559));
                                                break;
                                            } while(false);
                                            _7136++;
                                            _7135 += _7321;
                                            continue;
                                        }
                                        _7134++;
                                        continue;
                                    }
                                    _7132 = _7135 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8463 >= 3)
                                {
                                    _7133 = _8463 <= 5;
                                }
                                else
                                {
                                    _7133 = false;
                                }
                                if (_7133)
                                {
                                    int _7215 = 3 + (2 * (_8463 - 3));
                                    vec2 _7354 = (_8461 / vec2(_8462)) + vec2(0.5);
                                    vec2 _7355 = floor(_7354);
                                    vec2 _7356 = _7354 - _7355;
                                    vec2 _7359 = (_7355 - vec2(0.5)) * _8462;
                                    float _7360 = _7356.x;
                                    if (_7215 == 3)
                                    {
                                        float _7475 = 2.0 * _7360;
                                        float _7476 = 3.0 - _7475;
                                        float _7477 = 1.0 + _7475;
                                        _7342 = vec4(_7476, _7477, 0.0, 0.0);
                                        _7343 = vec4(((2.0 - _7360) / _7476) - 1.0, (_7360 / _7477) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7215 == 5)
                                        {
                                            float _7460 = 3.0 * _7360;
                                            float _7461 = 4.0 - _7460;
                                            float _7462 = 1.0 + _7460;
                                            _7342 = vec4(_7461, 7.0, _7462, 0.0);
                                            _7343 = vec4(((3.0 - (2.0 * _7360)) / _7461) - 2.0, (3.0 + _7360) * 0.14285714924335479736328125, (_7360 / _7462) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7434 = 5.0 * _7360;
                                            float _7435 = _7434 - 6.0;
                                            float _7436 = 11.0 * _7360;
                                            float _7437 = _7436 - 28.0;
                                            float _7439 = (-17.0) - _7436;
                                            float _7441 = (-1.0) - _7434;
                                            _7342 = vec4(_7435, _7437, _7439, _7441);
                                            float _7443 = 4.0 * _7360;
                                            _7343 = vec4(((_7443 - 5.0) / _7435) - 3.0, ((_7443 - 16.0) / _7437) - 1.0, (((-5.0) - (7.0 * _7360)) / _7439) + 1.0, ((-_7360) / _7441) + 3.0);
                                        }
                                    }
                                    float _7362 = _7356.y;
                                    if (_7215 == 3)
                                    {
                                        float _7532 = 2.0 * _7362;
                                        float _7533 = 3.0 - _7532;
                                        float _7534 = 1.0 + _7532;
                                        _7344 = vec4(_7533, _7534, 0.0, 0.0);
                                        _7345 = vec4(((2.0 - _7362) / _7533) - 1.0, (_7362 / _7534) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7215 == 5)
                                        {
                                            float _7517 = 3.0 * _7362;
                                            float _7518 = 4.0 - _7517;
                                            float _7519 = 1.0 + _7517;
                                            _7344 = vec4(_7518, 7.0, _7519, 0.0);
                                            _7345 = vec4(((3.0 - (2.0 * _7362)) / _7518) - 2.0, (3.0 + _7362) * 0.14285714924335479736328125, (_7362 / _7519) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7491 = 5.0 * _7362;
                                            float _7492 = _7491 - 6.0;
                                            float _7493 = 11.0 * _7362;
                                            float _7494 = _7493 - 28.0;
                                            float _7496 = (-17.0) - _7493;
                                            float _7498 = (-1.0) - _7491;
                                            _7344 = vec4(_7492, _7494, _7496, _7498);
                                            float _7500 = 4.0 * _7362;
                                            _7345 = vec4(((_7500 - 5.0) / _7492) - 3.0, ((_7500 - 16.0) / _7494) - 1.0, (((-5.0) - (7.0 * _7362)) / _7496) + 1.0, ((-_7362) / _7498) + 3.0);
                                        }
                                    }
                                    int _7365 = (_7215 / 2) + 1;
                                    int _7346 = 0;
                                    float _7347 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7346 < 4))
                                        {
                                            break;
                                        }
                                        if (_7346 >= _7365)
                                        {
                                            break;
                                        }
                                        int _7348 = 0;
                                        for (;;)
                                        {
                                            if (!(_7348 < 4))
                                            {
                                                break;
                                            }
                                            if (_7348 >= _7365)
                                            {
                                                break;
                                            }
                                            int _7390 = _7348;
                                            do
                                            {
                                                vec2 _7551 = clamp(_7359 + (vec2(_7343[_7390], _7345[_7346]) * _8462), _8557.xy, _8557.zw);
                                                if (_8558 < 0.0)
                                                {
                                                    _7544 = texture(tex8, vec3(_7551, _8559));
                                                    break;
                                                }
                                                _7544 = texture(tex9, vec4(vec3(_7551, _8558), _8559));
                                                break;
                                            } while(false);
                                            _7348++;
                                            _7347 += ((_7342[_7390] * _7344[_7346]) * _7544);
                                            continue;
                                        }
                                        _7346++;
                                        continue;
                                    }
                                    _7132 = _7347 / (dot(_7342, vec4(1.0)) * dot(_7344, vec4(1.0)));
                                    break;
                                }
                                if (_8463 == 6)
                                {
                                    int _7225 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7226 = _8464 * _8462;
                                    float _7570 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7565 = 0;
                                    float _7566 = 0.0;
                                    float _7571 = float(_7225);
                                    for (;;)
                                    {
                                        if (!(_7565 < 32))
                                        {
                                            break;
                                        }
                                        if (_7565 >= _7225)
                                        {
                                            break;
                                        }
                                        float _7592 = (float(_7565) * 2.3999631404876708984375) + _7570;
                                        do
                                        {
                                            vec2 _7625 = clamp(_8461 + (vec2(cos(_7592), sin(_7592)) * (sqrt((float(_7565) + 0.5) / _7571) * _7226)), _8557.xy, _8557.zw);
                                            if (_8558 < 0.0)
                                            {
                                                _7618 = texture(tex8, vec3(_7625, _8559));
                                                break;
                                            }
                                            _7618 = texture(tex9, vec4(vec3(_7625, _8558), _8559));
                                            break;
                                        } while(false);
                                        _7565++;
                                        _7566 += _7618;
                                        continue;
                                    }
                                    _7132 = _7566 / _7571;
                                    break;
                                }
                                do
                                {
                                    vec2 _7647 = clamp(_8461, _8557.xy, _8557.zw);
                                    if (_8558 < 0.0)
                                    {
                                        _7640 = texture(tex8, vec3(_7647, _8559));
                                        break;
                                    }
                                    _7640 = texture(tex9, vec4(vec3(_7647, _8558), _8559));
                                    break;
                                } while(false);
                                _7132 = _7640;
                                break;
                            } while(false);
                            _7115 = _7132;
                            break;
                        } while(false);
                        if (_6399 > 0.0)
                        {
                            do
                            {
                                if (_8492 >= 0.0)
                                {
                                    _7662 = _8492;
                                    break;
                                }
                                do
                                {
                                    if (_8490 == 1)
                                    {
                                        float _7689 = _8491 * _8489;
                                        float _7690 = _7689 * 0.5;
                                        float _7691 = _7689 * (-0.5);
                                        do
                                        {
                                            vec2 _7787 = clamp(_8488 + vec2(_7691), _8578.xy, _8578.zw);
                                            if (_8579 < 0.0)
                                            {
                                                _7780 = texture(tex8, vec3(_7787, _8580));
                                                break;
                                            }
                                            _7780 = texture(tex9, vec4(vec3(_7787, _8579), _8580));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7809 = clamp(_8488 + vec2(_7690, _7691), _8578.xy, _8578.zw);
                                            if (_8579 < 0.0)
                                            {
                                                _7802 = texture(tex8, vec3(_7809, _8580));
                                                break;
                                            }
                                            _7802 = texture(tex9, vec4(vec3(_7809, _8579), _8580));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7831 = clamp(_8488 + vec2(_7691, _7690), _8578.xy, _8578.zw);
                                            if (_8579 < 0.0)
                                            {
                                                _7824 = texture(tex8, vec3(_7831, _8580));
                                                break;
                                            }
                                            _7824 = texture(tex9, vec4(vec3(_7831, _8579), _8580));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7853 = clamp(_8488 + vec2(_7690), _8578.xy, _8578.zw);
                                            if (_8579 < 0.0)
                                            {
                                                _7846 = texture(tex8, vec3(_7853, _8580));
                                                break;
                                            }
                                            _7846 = texture(tex9, vec4(vec3(_7853, _8579), _8580));
                                            break;
                                        } while(false);
                                        _7679 = (((_7780 + _7802) + _7824) + _7846) * 0.25;
                                        break;
                                    }
                                    if (_8490 == 2)
                                    {
                                        int _7681 = -1;
                                        float _7682 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7681 <= 1))
                                            {
                                                break;
                                            }
                                            int _7683 = -1;
                                            for (;;)
                                            {
                                                if (!(_7683 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7875 = clamp(_8488 + (vec2(float(_7683), float(_7681)) * (_8491 * _8489)), _8578.xy, _8578.zw);
                                                    if (_8579 < 0.0)
                                                    {
                                                        _7868 = texture(tex8, vec3(_7875, _8580));
                                                        break;
                                                    }
                                                    _7868 = texture(tex9, vec4(vec3(_7875, _8579), _8580));
                                                    break;
                                                } while(false);
                                                _7683++;
                                                _7682 += _7868;
                                                continue;
                                            }
                                            _7681++;
                                            continue;
                                        }
                                        _7679 = _7682 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8490 >= 3)
                                    {
                                        _7680 = _8490 <= 5;
                                    }
                                    else
                                    {
                                        _7680 = false;
                                    }
                                    if (_7680)
                                    {
                                        int _7762 = 3 + (2 * (_8490 - 3));
                                        vec2 _7901 = (_8488 / vec2(_8489)) + vec2(0.5);
                                        vec2 _7902 = floor(_7901);
                                        vec2 _7903 = _7901 - _7902;
                                        vec2 _7906 = (_7902 - vec2(0.5)) * _8489;
                                        float _7907 = _7903.x;
                                        if (_7762 == 3)
                                        {
                                            float _8022 = 2.0 * _7907;
                                            float _8023 = 3.0 - _8022;
                                            float _8024 = 1.0 + _8022;
                                            _7889 = vec4(_8023, _8024, 0.0, 0.0);
                                            _7890 = vec4(((2.0 - _7907) / _8023) - 1.0, (_7907 / _8024) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7762 == 5)
                                            {
                                                float _8007 = 3.0 * _7907;
                                                float _8008 = 4.0 - _8007;
                                                float _8009 = 1.0 + _8007;
                                                _7889 = vec4(_8008, 7.0, _8009, 0.0);
                                                _7890 = vec4(((3.0 - (2.0 * _7907)) / _8008) - 2.0, (3.0 + _7907) * 0.14285714924335479736328125, (_7907 / _8009) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7981 = 5.0 * _7907;
                                                float _7982 = _7981 - 6.0;
                                                float _7983 = 11.0 * _7907;
                                                float _7984 = _7983 - 28.0;
                                                float _7986 = (-17.0) - _7983;
                                                float _7988 = (-1.0) - _7981;
                                                _7889 = vec4(_7982, _7984, _7986, _7988);
                                                float _7990 = 4.0 * _7907;
                                                _7890 = vec4(((_7990 - 5.0) / _7982) - 3.0, ((_7990 - 16.0) / _7984) - 1.0, (((-5.0) - (7.0 * _7907)) / _7986) + 1.0, ((-_7907) / _7988) + 3.0);
                                            }
                                        }
                                        float _7909 = _7903.y;
                                        if (_7762 == 3)
                                        {
                                            float _8079 = 2.0 * _7909;
                                            float _8080 = 3.0 - _8079;
                                            float _8081 = 1.0 + _8079;
                                            _7891 = vec4(_8080, _8081, 0.0, 0.0);
                                            _7892 = vec4(((2.0 - _7909) / _8080) - 1.0, (_7909 / _8081) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7762 == 5)
                                            {
                                                float _8064 = 3.0 * _7909;
                                                float _8065 = 4.0 - _8064;
                                                float _8066 = 1.0 + _8064;
                                                _7891 = vec4(_8065, 7.0, _8066, 0.0);
                                                _7892 = vec4(((3.0 - (2.0 * _7909)) / _8065) - 2.0, (3.0 + _7909) * 0.14285714924335479736328125, (_7909 / _8066) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8038 = 5.0 * _7909;
                                                float _8039 = _8038 - 6.0;
                                                float _8040 = 11.0 * _7909;
                                                float _8041 = _8040 - 28.0;
                                                float _8043 = (-17.0) - _8040;
                                                float _8045 = (-1.0) - _8038;
                                                _7891 = vec4(_8039, _8041, _8043, _8045);
                                                float _8047 = 4.0 * _7909;
                                                _7892 = vec4(((_8047 - 5.0) / _8039) - 3.0, ((_8047 - 16.0) / _8041) - 1.0, (((-5.0) - (7.0 * _7909)) / _8043) + 1.0, ((-_7909) / _8045) + 3.0);
                                            }
                                        }
                                        int _7912 = (_7762 / 2) + 1;
                                        int _7893 = 0;
                                        float _7894 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7893 < 4))
                                            {
                                                break;
                                            }
                                            if (_7893 >= _7912)
                                            {
                                                break;
                                            }
                                            int _7895 = 0;
                                            for (;;)
                                            {
                                                if (!(_7895 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7895 >= _7912)
                                                {
                                                    break;
                                                }
                                                int _7937 = _7895;
                                                do
                                                {
                                                    vec2 _8098 = clamp(_7906 + (vec2(_7890[_7937], _7892[_7893]) * _8489), _8578.xy, _8578.zw);
                                                    if (_8579 < 0.0)
                                                    {
                                                        _8091 = texture(tex8, vec3(_8098, _8580));
                                                        break;
                                                    }
                                                    _8091 = texture(tex9, vec4(vec3(_8098, _8579), _8580));
                                                    break;
                                                } while(false);
                                                _7895++;
                                                _7894 += ((_7889[_7937] * _7891[_7893]) * _8091);
                                                continue;
                                            }
                                            _7893++;
                                            continue;
                                        }
                                        _7679 = _7894 / (dot(_7889, vec4(1.0)) * dot(_7891, vec4(1.0)));
                                        break;
                                    }
                                    if (_8490 == 6)
                                    {
                                        int _7772 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7773 = _8491 * _8489;
                                        float _8117 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8112 = 0;
                                        float _8113 = 0.0;
                                        float _8118 = float(_7772);
                                        for (;;)
                                        {
                                            if (!(_8112 < 32))
                                            {
                                                break;
                                            }
                                            if (_8112 >= _7772)
                                            {
                                                break;
                                            }
                                            float _8139 = (float(_8112) * 2.3999631404876708984375) + _8117;
                                            do
                                            {
                                                vec2 _8172 = clamp(_8488 + (vec2(cos(_8139), sin(_8139)) * (sqrt((float(_8112) + 0.5) / _8118) * _7773)), _8578.xy, _8578.zw);
                                                if (_8579 < 0.0)
                                                {
                                                    _8165 = texture(tex8, vec3(_8172, _8580));
                                                    break;
                                                }
                                                _8165 = texture(tex9, vec4(vec3(_8172, _8579), _8580));
                                                break;
                                            } while(false);
                                            _8112++;
                                            _8113 += _8165;
                                            continue;
                                        }
                                        _7679 = _8113 / _8118;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8194 = clamp(_8488, _8578.xy, _8578.zw);
                                        if (_8579 < 0.0)
                                        {
                                            _8187 = texture(tex8, vec3(_8194, _8580));
                                            break;
                                        }
                                        _8187 = texture(tex9, vec4(vec3(_8194, _8579), _8580));
                                        break;
                                    } while(false);
                                    _7679 = _8187;
                                    break;
                                } while(false);
                                _7662 = _7679;
                                break;
                            } while(false);
                            _6401 = mix(_7115, _7662, _6399);
                        }
                        else
                        {
                            _6401 = _7115;
                        }
                        _6396 = mix(1.0, _6401, SceneLights_1.gObjectLights.data[_5993].shadow.y);
                        break;
                    } while(false);
                    _5994 = _6396;
                }
                else
                {
                    _5994 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5993].shadow.x + 0.5) - 1) == 16)
                {
                    _5992 = _5994;
                }
                do
                {
                    int _8217 = int(SceneLights_1.gObjectLights.data[_5993].color.w);
                    if (_8217 == 3)
                    {
                        _8212 = -SceneLights_1.gObjectLights.data[_5993].direction.xyz;
                        _8209 = 0.0;
                        _8210 = 1.0;
                        _8211 = 1.0;
                    }
                    else
                    {
                        vec3 _8222 = SceneLights_1.gObjectLights.data[_5993].position.xyz - vView.xyz;
                        float _8224 = max(length(_8222), 9.9999999747524270787835121154785e-07);
                        if (_8224 >= SceneLights_1.gObjectLights.data[_5993].position.w)
                        {
                            break;
                        }
                        vec3 _8230 = _8222 / vec3(_8224);
                        float _8231 = _8224 / SceneLights_1.gObjectLights.data[_5993].position.w;
                        float _8236 = clamp(1.0 - (((_8231 * _8231) * _8231) * _8231), 0.0, 1.0);
                        float _8248 = (_8236 * _8236) / max((SceneLights_1.gObjectLights.data[_5993].attenuation.x + (SceneLights_1.gObjectLights.data[_5993].attenuation.y * _8224)) + ((SceneLights_1.gObjectLights.data[_5993].attenuation.z * _8224) * _8224), 9.9999999747524270787835121154785e-07);
                        if (_8217 == 2)
                        {
                            float _8321 = dot(-_8230, SceneLights_1.gObjectLights.data[_5993].direction.xyz);
                            if (_8321 <= SceneLights_1.gObjectLights.data[_5993].spot.y)
                            {
                                break;
                            }
                            if (_8321 < SceneLights_1.gObjectLights.data[_5993].spot.x)
                            {
                                _8211 = _8248 * pow(max((_8321 - SceneLights_1.gObjectLights.data[_5993].spot.y) / max(SceneLights_1.gObjectLights.data[_5993].spot.x - SceneLights_1.gObjectLights.data[_5993].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5993].direction.w);
                            }
                            else
                            {
                                _8211 = _8248;
                            }
                            _8209 = 0.0;
                            _8210 = 1.0;
                        }
                        else
                        {
                            if (_8217 == 4)
                            {
                                vec3 _8286 = -_8222;
                                float _8289 = dot(_8286, SceneLights_1.gObjectLights.data[_5993].direction.xyz);
                                if (_8289 <= SceneLights_1.gObjectLights.data[_5993].attenuation.w)
                                {
                                    break;
                                }
                                float _8301 = sqrt(SceneLights_1.gObjectLights.data[_5993].attenuation.w * 0.5);
                                if (_8301 > 0.0)
                                {
                                    _8209 = smoothstep(SceneLights_1.gObjectLights.data[_5993].attenuation.w, SceneLights_1.gObjectLights.data[_5993].attenuation.w + _8301, _8289);
                                }
                                else
                                {
                                    _8209 = 1.0;
                                }
                                float _8309 = dot(_8286, cross(SceneLights_1.gObjectLights.data[_5993].direction.xyz, SceneLights_1.gObjectLights.data[_5993].up.xyz) * SceneLights_1.gObjectLights.data[_5993].up.w) / _8289;
                                float _8311 = dot(_8286, SceneLights_1.gObjectLights.data[_5993].up.xyz) / _8289;
                                float _8394 = SceneLights_1.gObjectLights.data[_5993].beam.y + (SceneLights_1.gObjectLights.data[_5993].beam.w * clamp(_8309 / SceneLights_1.gObjectLights.data[_5993].shape.z, 0.0, 1.0));
                                float _8411 = SceneLights_1.gObjectLights.data[_5993].spot.y / max(abs(_8311 - SceneLights_1.gObjectLights.data[_5993].spot.x), SceneLights_1.gObjectLights.data[_5993].spot.y);
                                float _8313 = _8209;
                                _8209 = max(0.0, SceneLights_1.gObjectLights.data[_5993].direction.w);
                                _8210 = 1.0;
                                _8211 = _8248 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5993].shape.x, SceneLights_1.gObjectLights.data[_5993].beam.x, abs(_8309))) * (1.0 - smoothstep(_8394 - SceneLights_1.gObjectLights.data[_5993].spot.w, _8394 + SceneLights_1.gObjectLights.data[_5993].spot.w, _8311))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5993].shape.y, SceneLights_1.gObjectLights.data[_5993].beam.z, -_8311))) * mix(SceneLights_1.gObjectLights.data[_5993].shape.w, 1.0, _8411 * _8411)) * _8313);
                            }
                            else
                            {
                                if (_8217 == 5)
                                {
                                    float _8260 = dot(-_8222, SceneLights_1.gObjectLights.data[_5993].direction.xyz);
                                    if (_8260 <= SceneLights_1.gObjectLights.data[_5993].attenuation.w)
                                    {
                                        break;
                                    }
                                    float _8269 = sqrt(SceneLights_1.gObjectLights.data[_5993].attenuation.w * 0.5);
                                    if (_8269 > 0.0)
                                    {
                                        _8209 = smoothstep(SceneLights_1.gObjectLights.data[_5993].attenuation.w, SceneLights_1.gObjectLights.data[_5993].attenuation.w + _8269, _8260);
                                    }
                                    else
                                    {
                                        _8209 = 1.0;
                                    }
                                    float _8280 = _8209;
                                    _8209 = max(0.0, SceneLights_1.gObjectLights.data[_5993].direction.w);
                                    _8210 = SceneLights_1.gObjectLights.data[_5993].spot.w;
                                    _8211 = _8248 * (smoothstep(SceneLights_1.gObjectLights.data[_5993].spot.y, SceneLights_1.gObjectLights.data[_5993].spot.x, _8260 / _8224) * _8280);
                                }
                                else
                                {
                                    _8209 = 0.0;
                                    _8210 = 1.0;
                                    _8211 = _8248;
                                }
                            }
                        }
                        _8212 = _8230;
                    }
                    float _8347 = _8211 * _5994;
                    float _8349 = dot(_2916, _8212);
                    float _8354 = (_8349 + _8209) / (1.0 + _8209);
                    if (_8354 <= 0.0)
                    {
                        break;
                    }
                    _5990 += ((SceneLights_1.gObjectLights.data[_5993].color.xyz * _8354) * _8347);
                    if (_8349 <= 0.0)
                    {
                        break;
                    }
                    _5991 += (((SceneLights_1.gObjectLights.data[_5993].color.xyz * pow(max(dot(_2916, normalize(_8212 + _6038)), 0.0), _6042)) * _8347) * _8210);
                    break;
                } while(false);
                _5993++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5994 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5994 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5989 = max(_6381 - (_6336 * ((1.0 - _5992) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5989 = _6381;
            }
            _5989 = (_5989 + (max(_6291 - _6336, vec3(0.0)) * min(_5990, vec3(1.0)))) + min(_5991 * _5994, vec3(1.0));
        }
        else
        {
            _5989 = _6291;
        }
        vec3 _8423 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8425 = _8423 * vec3(0.077399380505084991455078125);
        vec3 _8430 = pow((_8423 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8418;
        if (_8423.x <= 0.040449999272823333740234375)
        {
            _8418 = _8425.x;
        }
        else
        {
            _8418 = _8430.x;
        }
        float _8419;
        if (_8423.y <= 0.040449999272823333740234375)
        {
            _8419 = _8425.y;
        }
        else
        {
            _8419 = _8430.y;
        }
        float _8420;
        if (_8423.z <= 0.040449999272823333740234375)
        {
            _8420 = _8425.z;
        }
        else
        {
            _8420 = _8430.z;
        }
        _5988 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8418, _8419, _8420), _5989, vec3(_6137)), _8547.w);
        break;
    } while(false);
    rhi_FragColor = _5988;
}

