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
    bool _6595 = false;
    vec3 _2949 = dFdx(vView.xyz);
    vec3 _2952 = dFdy(vView.xyz);
    vec3 _2924 = normalize(cross(_2949, _2952));
    vec3 _2918;
    if (dot(_2924, vView.xyz) > 0.0)
    {
        _2918 = -_2924;
    }
    else
    {
        _2918 = _2924;
    }
    float _2931 = length(vNormal.xyz);
    if (_2931 > 9.9999999747524270787835121154785e-07)
    {
        _2918 = vNormal.xyz / vec3(_2931);
    }
    else
    {
        _2918 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2918, _2918) < (-0.89999997615814208984375))
    {
        _2918 = -_2918;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2954;
    do
    {
        int _2955;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2955 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2955 = -1;
        }
        bool _2956;
        if (_2955 >= 0)
        {
            _2956 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2956 = false;
        }
        if (_2956)
        {
            float _2990 = (SceneMaterial_1.gMatParams.z * float(_2955)) * 0.0039215688593685626983642578125;
            float _2957;
            if (_2990 > 0.9900000095367431640625)
            {
                _2957 = 1.0;
            }
            else
            {
                _2957 = _2990;
            }
            _2954 = _2957;
            break;
        }
        _2954 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2954);
    bool _3015 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _3016 = STAGES > 0;
    vec4 _3002;
    if (_3016)
    {
        if (S0_TEX != 0)
        {
            vec2 _3200;
            if (S0_UV == 1)
            {
                _3200 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3200 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3200 = vUv3;
                    }
                    else
                    {
                        _3200 = vUv0;
                    }
                }
            }
            _3002 = texture(tex0, _3200);
        }
        else
        {
            _3002 = vec4(1.0);
        }
    }
    else
    {
        _3002 = vec4(1.0);
    }
    bool _3028 = STAGES > 1;
    vec4 _3003;
    vec2 _3004;
    if (_3028)
    {
        if (S1_TEX != 0)
        {
            vec2 _3220;
            if (S1_UV == 1)
            {
                _3220 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3220 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3220 = vUv3;
                    }
                    else
                    {
                        _3220 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3240;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3259 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3262 = cos(_3259) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3264 = sin(_3259) * SceneMaterial_1.gStageBump.data[0].x;
                        _3240 = vec4(_3262, _3264, -_3264, _3262);
                    }
                    else
                    {
                        _3240 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3276 = ((_3002.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3278 = _3276.x;
                    float _3281 = _3276.y;
                    _3004 = _3220 + vec2((_3240.x * _3278) + (_3240.z * _3281), (_3240.y * _3278) + (_3240.w * _3281));
                }
                else
                {
                    _3004 = _3220;
                }
            }
            else
            {
                _3004 = _3220;
            }
            _3003 = texture(tex1, _3004);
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
    bool _3053 = STAGES > 2;
    vec4 _3005;
    if (_3053)
    {
        if (S2_TEX != 0)
        {
            vec2 _3290;
            if (S2_UV == 1)
            {
                _3290 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3290 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3290 = vUv3;
                    }
                    else
                    {
                        _3290 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3310;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3329 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3332 = cos(_3329) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3334 = sin(_3329) * SceneMaterial_1.gStageBump.data[1].x;
                        _3310 = vec4(_3332, _3334, -_3334, _3332);
                    }
                    else
                    {
                        _3310 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3346 = ((_3003.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3348 = _3346.x;
                    float _3351 = _3346.y;
                    _3004 = _3290 + vec2((_3310.x * _3348) + (_3310.z * _3351), (_3310.y * _3348) + (_3310.w * _3351));
                }
                else
                {
                    _3004 = _3290;
                }
            }
            else
            {
                _3004 = _3290;
            }
            _3005 = texture(tex2, _3004);
        }
        else
        {
            _3005 = vec4(1.0);
        }
    }
    else
    {
        _3005 = vec4(1.0);
    }
    bool _3078 = STAGES > 3;
    vec4 _3006;
    if (_3078)
    {
        if (S3_TEX != 0)
        {
            vec2 _3360;
            if (S3_UV == 1)
            {
                _3360 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3360 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3360 = vUv3;
                    }
                    else
                    {
                        _3360 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3380;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3399 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3402 = cos(_3399) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3404 = sin(_3399) * SceneMaterial_1.gStageBump.data[2].x;
                        _3380 = vec4(_3402, _3404, -_3404, _3402);
                    }
                    else
                    {
                        _3380 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3416 = ((_3005.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3418 = _3416.x;
                    float _3421 = _3416.y;
                    _3004 = _3360 + vec2((_3380.x * _3418) + (_3380.z * _3421), (_3380.y * _3418) + (_3380.w * _3421));
                }
                else
                {
                    _3004 = _3360;
                }
            }
            else
            {
                _3004 = _3360;
            }
            _3006 = texture(tex3, _3004);
        }
        else
        {
            _3006 = vec4(1.0);
        }
    }
    else
    {
        _3006 = vec4(1.0);
    }
    if (_3016)
    {
        if (S0_TEX == 2)
        {
            if (_3002.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3028)
    {
        if (S1_TEX == 2)
        {
            if (_3003.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3053)
    {
        if (S2_TEX == 2)
        {
            if (_3005.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3078)
    {
        if (S3_TEX == 2)
        {
            if (_3006.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _3007;
    if (_3015)
    {
        _3007 = S0_COLOR_OP != 22;
    }
    else
    {
        _3007 = false;
    }
    vec4 _3430;
    if (_3007)
    {
        vec3 _3479 = clamp(_3002.xyz, vec3(0.0), vec3(1.0));
        vec3 _3447 = _3479 * 12.9200000762939453125;
        vec3 _3451 = (pow(_3479, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3441;
        if (_3479.x <= 0.003130800090730190277099609375)
        {
            _3441 = _3447.x;
        }
        else
        {
            _3441 = _3451.x;
        }
        float _3442;
        if (_3479.y <= 0.003130800090730190277099609375)
        {
            _3442 = _3447.y;
        }
        else
        {
            _3442 = _3451.y;
        }
        float _3443;
        if (_3479.z <= 0.003130800090730190277099609375)
        {
            _3443 = _3447.z;
        }
        else
        {
            _3443 = _3451.z;
        }
        _3430 = vec4(vec3(_3441, _3442, _3443), _3002.w);
    }
    else
    {
        _3430 = _3002;
    }
    bool _3480;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3480 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3480 = false;
    }
    vec4 _3481;
    if (_3480)
    {
        _3481 = vec4(0.0, 0.0, 0.0, _3430.w);
    }
    else
    {
        _3481 = _3430;
    }
    if (_3015)
    {
        _3007 = S1_COLOR_OP != 22;
    }
    else
    {
        _3007 = false;
    }
    vec4 _3508;
    if (_3007)
    {
        vec3 _3557 = clamp(_3003.xyz, vec3(0.0), vec3(1.0));
        vec3 _3525 = _3557 * 12.9200000762939453125;
        vec3 _3529 = (pow(_3557, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3519;
        if (_3557.x <= 0.003130800090730190277099609375)
        {
            _3519 = _3525.x;
        }
        else
        {
            _3519 = _3529.x;
        }
        float _3520;
        if (_3557.y <= 0.003130800090730190277099609375)
        {
            _3520 = _3525.y;
        }
        else
        {
            _3520 = _3529.y;
        }
        float _3521;
        if (_3557.z <= 0.003130800090730190277099609375)
        {
            _3521 = _3525.z;
        }
        else
        {
            _3521 = _3529.z;
        }
        _3508 = vec4(vec3(_3519, _3520, _3521), _3003.w);
    }
    else
    {
        _3508 = _3003;
    }
    bool _3558;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3558 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3558 = false;
    }
    vec4 _3559;
    if (_3558)
    {
        _3559 = vec4(0.0, 0.0, 0.0, _3508.w);
    }
    else
    {
        _3559 = _3508;
    }
    if (_3015)
    {
        _3007 = S2_COLOR_OP != 22;
    }
    else
    {
        _3007 = false;
    }
    vec4 _3586;
    if (_3007)
    {
        vec3 _3635 = clamp(_3005.xyz, vec3(0.0), vec3(1.0));
        vec3 _3603 = _3635 * 12.9200000762939453125;
        vec3 _3607 = (pow(_3635, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3597;
        if (_3635.x <= 0.003130800090730190277099609375)
        {
            _3597 = _3603.x;
        }
        else
        {
            _3597 = _3607.x;
        }
        float _3598;
        if (_3635.y <= 0.003130800090730190277099609375)
        {
            _3598 = _3603.y;
        }
        else
        {
            _3598 = _3607.y;
        }
        float _3599;
        if (_3635.z <= 0.003130800090730190277099609375)
        {
            _3599 = _3603.z;
        }
        else
        {
            _3599 = _3607.z;
        }
        _3586 = vec4(vec3(_3597, _3598, _3599), _3005.w);
    }
    else
    {
        _3586 = _3005;
    }
    bool _3636;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3636 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3636 = false;
    }
    vec4 _3637;
    if (_3636)
    {
        _3637 = vec4(0.0, 0.0, 0.0, _3586.w);
    }
    else
    {
        _3637 = _3586;
    }
    vec4 _3664;
    if (_3015)
    {
        vec3 _3713 = clamp(_3006.xyz, vec3(0.0), vec3(1.0));
        vec3 _3681 = _3713 * 12.9200000762939453125;
        vec3 _3685 = (pow(_3713, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3675;
        if (_3713.x <= 0.003130800090730190277099609375)
        {
            _3675 = _3681.x;
        }
        else
        {
            _3675 = _3685.x;
        }
        float _3676;
        if (_3713.y <= 0.003130800090730190277099609375)
        {
            _3676 = _3681.y;
        }
        else
        {
            _3676 = _3685.y;
        }
        float _3677;
        if (_3713.z <= 0.003130800090730190277099609375)
        {
            _3677 = _3681.z;
        }
        else
        {
            _3677 = _3685.z;
        }
        _3664 = vec4(vec3(_3675, _3676, _3677), _3006.w);
    }
    else
    {
        _3664 = _3006;
    }
    bool _3714;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3714 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3714 = false;
    }
    vec4 _3715;
    if (_3714)
    {
        _3715 = vec4(0.0, 0.0, 0.0, _3664.w);
    }
    else
    {
        _3715 = _3664;
    }
    if (lit)
    {
        _3002 = _203;
    }
    else
    {
        _3002 = vDiffuse;
    }
    vec4 _3742;
    if (STAGES > 0)
    {
        int _3782 = S0_COLOR_ARG1 & 15;
        vec4 _3779;
        if (_3782 == 0)
        {
            _3779 = _3002;
        }
        else
        {
            if (_3782 == 2)
            {
                _3779 = _3481;
            }
            else
            {
                if (_3782 == 3)
                {
                    _3779 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3779 = _3002;
                }
            }
        }
        int _3799 = S0_COLOR_ARG2 & 15;
        vec4 _3796;
        if (_3799 == 0)
        {
            _3796 = _3002;
        }
        else
        {
            if (_3799 == 2)
            {
                _3796 = _3481;
            }
            else
            {
                if (_3799 == 3)
                {
                    _3796 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3796 = _3002;
                }
            }
        }
        vec4 _3813;
        if (S0_COLOR_OP == 2)
        {
            _3813 = _3779;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3813 = _3796;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3813 = _3779 * _3796;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3813 = (_3779 * _3796) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3813 = _3779 + _3796;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3813 = mix(_3796, _3779, vec4(_3481.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3813 = mix(_3796, _3779, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3813 = mix(_3796, _3779, vec4(_3002.w));
                                    }
                                    else
                                    {
                                        _3813 = _3002;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3865 = S0_ALPHA_ARG1 & 15;
        vec4 _3862;
        if (_3865 == 0)
        {
            _3862 = _3002;
        }
        else
        {
            if (_3865 == 2)
            {
                _3862 = _3481;
            }
            else
            {
                if (_3865 == 3)
                {
                    _3862 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3862 = _3002;
                }
            }
        }
        int _3882 = S0_ALPHA_ARG2 & 15;
        vec4 _3879;
        if (_3882 == 0)
        {
            _3879 = _3002;
        }
        else
        {
            if (_3882 == 2)
            {
                _3879 = _3481;
            }
            else
            {
                if (_3882 == 3)
                {
                    _3879 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3879 = _3002;
                }
            }
        }
        vec4 _3896;
        if (S0_ALPHA_OP == 2)
        {
            _3896 = _3862;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3896 = _3879;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3896 = _3862 * _3879;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3896 = (_3862 * _3879) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3896 = _3862 + _3879;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3896 = mix(_3879, _3862, vec4(_3481.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3896 = mix(_3879, _3862, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3896 = mix(_3879, _3862, vec4(_3002.w));
                                    }
                                    else
                                    {
                                        _3896 = _3002;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3742 = vec4(_3813.xyz, _3896.w);
    }
    else
    {
        _3742 = _3002;
    }
    if (STAGES > 1)
    {
        int _3959 = S1_COLOR_ARG1 & 15;
        vec4 _3956;
        if (_3959 == 0)
        {
            _3956 = _3002;
        }
        else
        {
            if (_3959 == 2)
            {
                _3956 = _3559;
            }
            else
            {
                if (_3959 == 3)
                {
                    _3956 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3956 = _3742;
                }
            }
        }
        int _3976 = S1_COLOR_ARG2 & 15;
        vec4 _3973;
        if (_3976 == 0)
        {
            _3973 = _3002;
        }
        else
        {
            if (_3976 == 2)
            {
                _3973 = _3559;
            }
            else
            {
                if (_3976 == 3)
                {
                    _3973 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3973 = _3742;
                }
            }
        }
        vec4 _3990;
        if (S1_COLOR_OP == 2)
        {
            _3990 = _3956;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3990 = _3973;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3990 = _3956 * _3973;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3990 = (_3956 * _3973) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3990 = _3956 + _3973;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3990 = mix(_3973, _3956, vec4(_3559.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3990 = mix(_3973, _3956, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3990 = mix(_3973, _3956, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _3990 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4042 = S1_ALPHA_ARG1 & 15;
        vec4 _4039;
        if (_4042 == 0)
        {
            _4039 = _3002;
        }
        else
        {
            if (_4042 == 2)
            {
                _4039 = _3559;
            }
            else
            {
                if (_4042 == 3)
                {
                    _4039 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4039 = _3742;
                }
            }
        }
        int _4059 = S1_ALPHA_ARG2 & 15;
        vec4 _4056;
        if (_4059 == 0)
        {
            _4056 = _3002;
        }
        else
        {
            if (_4059 == 2)
            {
                _4056 = _3559;
            }
            else
            {
                if (_4059 == 3)
                {
                    _4056 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4056 = _3742;
                }
            }
        }
        vec4 _4073;
        if (S1_ALPHA_OP == 2)
        {
            _4073 = _4039;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4073 = _4056;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4073 = _4039 * _4056;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4073 = (_4039 * _4056) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4073 = _4039 + _4056;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4073 = mix(_4056, _4039, vec4(_3559.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4073 = mix(_4056, _4039, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4073 = mix(_4056, _4039, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _4073 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3742 = vec4(_3990.xyz, _4073.w);
    }
    if (STAGES > 2)
    {
        int _4136 = S2_COLOR_ARG1 & 15;
        vec4 _4133;
        if (_4136 == 0)
        {
            _4133 = _3002;
        }
        else
        {
            if (_4136 == 2)
            {
                _4133 = _3637;
            }
            else
            {
                if (_4136 == 3)
                {
                    _4133 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4133 = _3742;
                }
            }
        }
        int _4153 = S2_COLOR_ARG2 & 15;
        vec4 _4150;
        if (_4153 == 0)
        {
            _4150 = _3002;
        }
        else
        {
            if (_4153 == 2)
            {
                _4150 = _3637;
            }
            else
            {
                if (_4153 == 3)
                {
                    _4150 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4150 = _3742;
                }
            }
        }
        vec4 _4167;
        if (S2_COLOR_OP == 2)
        {
            _4167 = _4133;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4167 = _4150;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4167 = _4133 * _4150;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4167 = (_4133 * _4150) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4167 = _4133 + _4150;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4167 = mix(_4150, _4133, vec4(_3637.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4167 = mix(_4150, _4133, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4167 = mix(_4150, _4133, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _4167 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4219 = S2_ALPHA_ARG1 & 15;
        vec4 _4216;
        if (_4219 == 0)
        {
            _4216 = _3002;
        }
        else
        {
            if (_4219 == 2)
            {
                _4216 = _3637;
            }
            else
            {
                if (_4219 == 3)
                {
                    _4216 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4216 = _3742;
                }
            }
        }
        int _4236 = S2_ALPHA_ARG2 & 15;
        vec4 _4233;
        if (_4236 == 0)
        {
            _4233 = _3002;
        }
        else
        {
            if (_4236 == 2)
            {
                _4233 = _3637;
            }
            else
            {
                if (_4236 == 3)
                {
                    _4233 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4233 = _3742;
                }
            }
        }
        vec4 _4250;
        if (S2_ALPHA_OP == 2)
        {
            _4250 = _4216;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4250 = _4233;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4250 = _4216 * _4233;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4250 = (_4216 * _4233) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4250 = _4216 + _4233;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4250 = mix(_4233, _4216, vec4(_3637.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4250 = mix(_4233, _4216, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4250 = mix(_4233, _4216, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _4250 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3742 = vec4(_4167.xyz, _4250.w);
    }
    if (STAGES > 3)
    {
        int _4313 = S3_COLOR_ARG1 & 15;
        vec4 _4310;
        if (_4313 == 0)
        {
            _4310 = _3002;
        }
        else
        {
            if (_4313 == 2)
            {
                _4310 = _3715;
            }
            else
            {
                if (_4313 == 3)
                {
                    _4310 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4310 = _3742;
                }
            }
        }
        int _4330 = S3_COLOR_ARG2 & 15;
        vec4 _4327;
        if (_4330 == 0)
        {
            _4327 = _3002;
        }
        else
        {
            if (_4330 == 2)
            {
                _4327 = _3715;
            }
            else
            {
                if (_4330 == 3)
                {
                    _4327 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4327 = _3742;
                }
            }
        }
        vec4 _4344;
        if (S3_COLOR_OP == 2)
        {
            _4344 = _4310;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4344 = _4327;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4344 = _4310 * _4327;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4344 = (_4310 * _4327) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4344 = _4310 + _4327;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4344 = mix(_4327, _4310, vec4(_3715.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4344 = mix(_4327, _4310, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4344 = mix(_4327, _4310, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _4344 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4396 = S3_ALPHA_ARG1 & 15;
        vec4 _4393;
        if (_4396 == 0)
        {
            _4393 = _3002;
        }
        else
        {
            if (_4396 == 2)
            {
                _4393 = _3715;
            }
            else
            {
                if (_4396 == 3)
                {
                    _4393 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4393 = _3742;
                }
            }
        }
        int _4413 = S3_ALPHA_ARG2 & 15;
        vec4 _4410;
        if (_4413 == 0)
        {
            _4410 = _3002;
        }
        else
        {
            if (_4413 == 2)
            {
                _4410 = _3715;
            }
            else
            {
                if (_4413 == 3)
                {
                    _4410 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4410 = _3742;
                }
            }
        }
        vec4 _4427;
        if (S3_ALPHA_OP == 2)
        {
            _4427 = _4393;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4427 = _4410;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4427 = _4393 * _4410;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4427 = (_4393 * _4410) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4427 = _4393 + _4410;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4427 = mix(_4410, _4393, vec4(_3715.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4427 = mix(_4410, _4393, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4427 = mix(_4410, _4393, vec4(_3742.w));
                                    }
                                    else
                                    {
                                        _4427 = _3742;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3742 = vec4(_4344.xyz, _4427.w);
    }
    vec4 _8542 = _3742;
    vec4 _8543 = _3742;
    vec4 _8544 = _3742;
    if (lit)
    {
        vec4 _3182 = vec4(0.0, 0.0, 0.0, _2954);
        vec4 _4476;
        if (STAGES > 0)
        {
            int _4516 = S0_COLOR_ARG1 & 15;
            vec4 _4513;
            if (_4516 == 0)
            {
                _4513 = _3182;
            }
            else
            {
                if (_4516 == 2)
                {
                    _4513 = _3481;
                }
                else
                {
                    if (_4516 == 3)
                    {
                        _4513 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4513 = _3182;
                    }
                }
            }
            int _4533 = S0_COLOR_ARG2 & 15;
            vec4 _4530;
            if (_4533 == 0)
            {
                _4530 = _3182;
            }
            else
            {
                if (_4533 == 2)
                {
                    _4530 = _3481;
                }
                else
                {
                    if (_4533 == 3)
                    {
                        _4530 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4530 = _3182;
                    }
                }
            }
            vec4 _4547;
            if (S0_COLOR_OP == 2)
            {
                _4547 = _4513;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4547 = _4530;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4547 = _4513 * _4530;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4547 = (_4513 * _4530) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4547 = _4513 + _4530;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4547 = mix(_4530, _4513, vec4(_3481.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4547 = mix(_4530, _4513, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4547 = mix(_4530, _4513, vec4(_2954));
                                        }
                                        else
                                        {
                                            _4547 = _3182;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4599 = S0_ALPHA_ARG1 & 15;
            vec4 _4596;
            if (_4599 == 0)
            {
                _4596 = _3182;
            }
            else
            {
                if (_4599 == 2)
                {
                    _4596 = _3481;
                }
                else
                {
                    if (_4599 == 3)
                    {
                        _4596 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4596 = _3182;
                    }
                }
            }
            int _4616 = S0_ALPHA_ARG2 & 15;
            vec4 _4613;
            if (_4616 == 0)
            {
                _4613 = _3182;
            }
            else
            {
                if (_4616 == 2)
                {
                    _4613 = _3481;
                }
                else
                {
                    if (_4616 == 3)
                    {
                        _4613 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4613 = _3182;
                    }
                }
            }
            vec4 _4630;
            if (S0_ALPHA_OP == 2)
            {
                _4630 = _4596;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4630 = _4613;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4630 = _4596 * _4613;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4630 = (_4596 * _4613) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4630 = _4596 + _4613;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4630 = mix(_4613, _4596, vec4(_3481.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4630 = mix(_4613, _4596, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4630 = mix(_4613, _4596, vec4(_2954));
                                        }
                                        else
                                        {
                                            _4630 = _3182;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4476 = vec4(_4547.xyz, _4630.w);
        }
        else
        {
            _4476 = _3182;
        }
        if (STAGES > 1)
        {
            int _4693 = S1_COLOR_ARG1 & 15;
            vec4 _4690;
            if (_4693 == 0)
            {
                _4690 = _3182;
            }
            else
            {
                if (_4693 == 2)
                {
                    _4690 = _3559;
                }
                else
                {
                    if (_4693 == 3)
                    {
                        _4690 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4690 = _4476;
                    }
                }
            }
            int _4710 = S1_COLOR_ARG2 & 15;
            vec4 _4707;
            if (_4710 == 0)
            {
                _4707 = _3182;
            }
            else
            {
                if (_4710 == 2)
                {
                    _4707 = _3559;
                }
                else
                {
                    if (_4710 == 3)
                    {
                        _4707 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4707 = _4476;
                    }
                }
            }
            vec4 _4724;
            if (S1_COLOR_OP == 2)
            {
                _4724 = _4690;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4724 = _4707;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4724 = _4690 * _4707;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4724 = (_4690 * _4707) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4724 = _4690 + _4707;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4724 = mix(_4707, _4690, vec4(_3559.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4724 = mix(_4707, _4690, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4724 = mix(_4707, _4690, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _4724 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4776 = S1_ALPHA_ARG1 & 15;
            vec4 _4773;
            if (_4776 == 0)
            {
                _4773 = _3182;
            }
            else
            {
                if (_4776 == 2)
                {
                    _4773 = _3559;
                }
                else
                {
                    if (_4776 == 3)
                    {
                        _4773 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4773 = _4476;
                    }
                }
            }
            int _4793 = S1_ALPHA_ARG2 & 15;
            vec4 _4790;
            if (_4793 == 0)
            {
                _4790 = _3182;
            }
            else
            {
                if (_4793 == 2)
                {
                    _4790 = _3559;
                }
                else
                {
                    if (_4793 == 3)
                    {
                        _4790 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4790 = _4476;
                    }
                }
            }
            vec4 _4807;
            if (S1_ALPHA_OP == 2)
            {
                _4807 = _4773;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4807 = _4790;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4807 = _4773 * _4790;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4807 = (_4773 * _4790) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4807 = _4773 + _4790;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4807 = mix(_4790, _4773, vec4(_3559.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4807 = mix(_4790, _4773, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4807 = mix(_4790, _4773, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _4807 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4476 = vec4(_4724.xyz, _4807.w);
        }
        if (STAGES > 2)
        {
            int _4870 = S2_COLOR_ARG1 & 15;
            vec4 _4867;
            if (_4870 == 0)
            {
                _4867 = _3182;
            }
            else
            {
                if (_4870 == 2)
                {
                    _4867 = _3637;
                }
                else
                {
                    if (_4870 == 3)
                    {
                        _4867 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4867 = _4476;
                    }
                }
            }
            int _4887 = S2_COLOR_ARG2 & 15;
            vec4 _4884;
            if (_4887 == 0)
            {
                _4884 = _3182;
            }
            else
            {
                if (_4887 == 2)
                {
                    _4884 = _3637;
                }
                else
                {
                    if (_4887 == 3)
                    {
                        _4884 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4884 = _4476;
                    }
                }
            }
            vec4 _4901;
            if (S2_COLOR_OP == 2)
            {
                _4901 = _4867;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4901 = _4884;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4901 = _4867 * _4884;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4901 = (_4867 * _4884) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4901 = _4867 + _4884;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4901 = mix(_4884, _4867, vec4(_3637.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4901 = mix(_4884, _4867, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4901 = mix(_4884, _4867, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _4901 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4953 = S2_ALPHA_ARG1 & 15;
            vec4 _4950;
            if (_4953 == 0)
            {
                _4950 = _3182;
            }
            else
            {
                if (_4953 == 2)
                {
                    _4950 = _3637;
                }
                else
                {
                    if (_4953 == 3)
                    {
                        _4950 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4950 = _4476;
                    }
                }
            }
            int _4970 = S2_ALPHA_ARG2 & 15;
            vec4 _4967;
            if (_4970 == 0)
            {
                _4967 = _3182;
            }
            else
            {
                if (_4970 == 2)
                {
                    _4967 = _3637;
                }
                else
                {
                    if (_4970 == 3)
                    {
                        _4967 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4967 = _4476;
                    }
                }
            }
            vec4 _4984;
            if (S2_ALPHA_OP == 2)
            {
                _4984 = _4950;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4984 = _4967;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4984 = _4950 * _4967;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4984 = (_4950 * _4967) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4984 = _4950 + _4967;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4984 = mix(_4967, _4950, vec4(_3637.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4984 = mix(_4967, _4950, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4984 = mix(_4967, _4950, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _4984 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4476 = vec4(_4901.xyz, _4984.w);
        }
        if (STAGES > 3)
        {
            int _5047 = S3_COLOR_ARG1 & 15;
            vec4 _5044;
            if (_5047 == 0)
            {
                _5044 = _3182;
            }
            else
            {
                if (_5047 == 2)
                {
                    _5044 = _3715;
                }
                else
                {
                    if (_5047 == 3)
                    {
                        _5044 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5044 = _4476;
                    }
                }
            }
            int _5064 = S3_COLOR_ARG2 & 15;
            vec4 _5061;
            if (_5064 == 0)
            {
                _5061 = _3182;
            }
            else
            {
                if (_5064 == 2)
                {
                    _5061 = _3715;
                }
                else
                {
                    if (_5064 == 3)
                    {
                        _5061 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5061 = _4476;
                    }
                }
            }
            vec4 _5078;
            if (S3_COLOR_OP == 2)
            {
                _5078 = _5044;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5078 = _5061;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5078 = _5044 * _5061;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5078 = (_5044 * _5061) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5078 = _5044 + _5061;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5078 = mix(_5061, _5044, vec4(_3715.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5078 = mix(_5061, _5044, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5078 = mix(_5061, _5044, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _5078 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5130 = S3_ALPHA_ARG1 & 15;
            vec4 _5127;
            if (_5130 == 0)
            {
                _5127 = _3182;
            }
            else
            {
                if (_5130 == 2)
                {
                    _5127 = _3715;
                }
                else
                {
                    if (_5130 == 3)
                    {
                        _5127 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5127 = _4476;
                    }
                }
            }
            int _5147 = S3_ALPHA_ARG2 & 15;
            vec4 _5144;
            if (_5147 == 0)
            {
                _5144 = _3182;
            }
            else
            {
                if (_5147 == 2)
                {
                    _5144 = _3715;
                }
                else
                {
                    if (_5147 == 3)
                    {
                        _5144 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5144 = _4476;
                    }
                }
            }
            vec4 _5161;
            if (S3_ALPHA_OP == 2)
            {
                _5161 = _5127;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5161 = _5144;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5161 = _5127 * _5144;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5161 = (_5127 * _5144) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5161 = _5127 + _5144;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5161 = mix(_5144, _5127, vec4(_3715.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5161 = mix(_5144, _5127, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5161 = mix(_5144, _5127, vec4(_4476.w));
                                        }
                                        else
                                        {
                                            _5161 = _4476;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4476 = vec4(_5078.xyz, _5161.w);
        }
        _8543 = _4476;
        vec4 _5211;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5211 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2954);
                break;
            }
            _5211 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2954);
            break;
        } while(false);
        vec4 _5255;
        if (STAGES > 0)
        {
            int _5295 = S0_COLOR_ARG1 & 15;
            vec4 _5292;
            if (_5295 == 0)
            {
                _5292 = _5211;
            }
            else
            {
                if (_5295 == 2)
                {
                    _5292 = _3481;
                }
                else
                {
                    if (_5295 == 3)
                    {
                        _5292 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5292 = _5211;
                    }
                }
            }
            int _5312 = S0_COLOR_ARG2 & 15;
            vec4 _5309;
            if (_5312 == 0)
            {
                _5309 = _5211;
            }
            else
            {
                if (_5312 == 2)
                {
                    _5309 = _3481;
                }
                else
                {
                    if (_5312 == 3)
                    {
                        _5309 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5309 = _5211;
                    }
                }
            }
            vec4 _5326;
            if (S0_COLOR_OP == 2)
            {
                _5326 = _5292;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5326 = _5309;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5326 = _5292 * _5309;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5326 = (_5292 * _5309) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5326 = _5292 + _5309;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5326 = mix(_5309, _5292, vec4(_3481.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5326 = mix(_5309, _5292, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5326 = mix(_5309, _5292, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5326 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5378 = S0_ALPHA_ARG1 & 15;
            vec4 _5375;
            if (_5378 == 0)
            {
                _5375 = _5211;
            }
            else
            {
                if (_5378 == 2)
                {
                    _5375 = _3481;
                }
                else
                {
                    if (_5378 == 3)
                    {
                        _5375 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5375 = _5211;
                    }
                }
            }
            int _5395 = S0_ALPHA_ARG2 & 15;
            vec4 _5392;
            if (_5395 == 0)
            {
                _5392 = _5211;
            }
            else
            {
                if (_5395 == 2)
                {
                    _5392 = _3481;
                }
                else
                {
                    if (_5395 == 3)
                    {
                        _5392 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5392 = _5211;
                    }
                }
            }
            vec4 _5409;
            if (S0_ALPHA_OP == 2)
            {
                _5409 = _5375;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5409 = _5392;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5409 = _5375 * _5392;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5409 = (_5375 * _5392) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5409 = _5375 + _5392;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5409 = mix(_5392, _5375, vec4(_3481.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5409 = mix(_5392, _5375, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5409 = mix(_5392, _5375, vec4(_5211.w));
                                        }
                                        else
                                        {
                                            _5409 = _5211;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5255 = vec4(_5326.xyz, _5409.w);
        }
        else
        {
            _5255 = _5211;
        }
        if (STAGES > 1)
        {
            int _5472 = S1_COLOR_ARG1 & 15;
            vec4 _5469;
            if (_5472 == 0)
            {
                _5469 = _5211;
            }
            else
            {
                if (_5472 == 2)
                {
                    _5469 = _3559;
                }
                else
                {
                    if (_5472 == 3)
                    {
                        _5469 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5469 = _5255;
                    }
                }
            }
            int _5489 = S1_COLOR_ARG2 & 15;
            vec4 _5486;
            if (_5489 == 0)
            {
                _5486 = _5211;
            }
            else
            {
                if (_5489 == 2)
                {
                    _5486 = _3559;
                }
                else
                {
                    if (_5489 == 3)
                    {
                        _5486 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5486 = _5255;
                    }
                }
            }
            vec4 _5503;
            if (S1_COLOR_OP == 2)
            {
                _5503 = _5469;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5503 = _5486;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5503 = _5469 * _5486;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5503 = (_5469 * _5486) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5503 = _5469 + _5486;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5503 = mix(_5486, _5469, vec4(_3559.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5503 = mix(_5486, _5469, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5503 = mix(_5486, _5469, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5503 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5555 = S1_ALPHA_ARG1 & 15;
            vec4 _5552;
            if (_5555 == 0)
            {
                _5552 = _5211;
            }
            else
            {
                if (_5555 == 2)
                {
                    _5552 = _3559;
                }
                else
                {
                    if (_5555 == 3)
                    {
                        _5552 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5552 = _5255;
                    }
                }
            }
            int _5572 = S1_ALPHA_ARG2 & 15;
            vec4 _5569;
            if (_5572 == 0)
            {
                _5569 = _5211;
            }
            else
            {
                if (_5572 == 2)
                {
                    _5569 = _3559;
                }
                else
                {
                    if (_5572 == 3)
                    {
                        _5569 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5569 = _5255;
                    }
                }
            }
            vec4 _5586;
            if (S1_ALPHA_OP == 2)
            {
                _5586 = _5552;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5586 = _5569;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5586 = _5552 * _5569;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5586 = (_5552 * _5569) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5586 = _5552 + _5569;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5586 = mix(_5569, _5552, vec4(_3559.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5586 = mix(_5569, _5552, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5586 = mix(_5569, _5552, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5586 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5255 = vec4(_5503.xyz, _5586.w);
        }
        if (STAGES > 2)
        {
            int _5649 = S2_COLOR_ARG1 & 15;
            vec4 _5646;
            if (_5649 == 0)
            {
                _5646 = _5211;
            }
            else
            {
                if (_5649 == 2)
                {
                    _5646 = _3637;
                }
                else
                {
                    if (_5649 == 3)
                    {
                        _5646 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5646 = _5255;
                    }
                }
            }
            int _5666 = S2_COLOR_ARG2 & 15;
            vec4 _5663;
            if (_5666 == 0)
            {
                _5663 = _5211;
            }
            else
            {
                if (_5666 == 2)
                {
                    _5663 = _3637;
                }
                else
                {
                    if (_5666 == 3)
                    {
                        _5663 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5663 = _5255;
                    }
                }
            }
            vec4 _5680;
            if (S2_COLOR_OP == 2)
            {
                _5680 = _5646;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5680 = _5663;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5680 = _5646 * _5663;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5680 = (_5646 * _5663) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5680 = _5646 + _5663;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5680 = mix(_5663, _5646, vec4(_3637.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5680 = mix(_5663, _5646, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5680 = mix(_5663, _5646, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5680 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5732 = S2_ALPHA_ARG1 & 15;
            vec4 _5729;
            if (_5732 == 0)
            {
                _5729 = _5211;
            }
            else
            {
                if (_5732 == 2)
                {
                    _5729 = _3637;
                }
                else
                {
                    if (_5732 == 3)
                    {
                        _5729 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5729 = _5255;
                    }
                }
            }
            int _5749 = S2_ALPHA_ARG2 & 15;
            vec4 _5746;
            if (_5749 == 0)
            {
                _5746 = _5211;
            }
            else
            {
                if (_5749 == 2)
                {
                    _5746 = _3637;
                }
                else
                {
                    if (_5749 == 3)
                    {
                        _5746 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5746 = _5255;
                    }
                }
            }
            vec4 _5763;
            if (S2_ALPHA_OP == 2)
            {
                _5763 = _5729;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5763 = _5746;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5763 = _5729 * _5746;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5763 = (_5729 * _5746) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5763 = _5729 + _5746;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5763 = mix(_5746, _5729, vec4(_3637.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5763 = mix(_5746, _5729, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5763 = mix(_5746, _5729, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5763 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5255 = vec4(_5680.xyz, _5763.w);
        }
        if (STAGES > 3)
        {
            int _5826 = S3_COLOR_ARG1 & 15;
            vec4 _5823;
            if (_5826 == 0)
            {
                _5823 = _5211;
            }
            else
            {
                if (_5826 == 2)
                {
                    _5823 = _3715;
                }
                else
                {
                    if (_5826 == 3)
                    {
                        _5823 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5823 = _5255;
                    }
                }
            }
            int _5843 = S3_COLOR_ARG2 & 15;
            vec4 _5840;
            if (_5843 == 0)
            {
                _5840 = _5211;
            }
            else
            {
                if (_5843 == 2)
                {
                    _5840 = _3715;
                }
                else
                {
                    if (_5843 == 3)
                    {
                        _5840 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5840 = _5255;
                    }
                }
            }
            vec4 _5857;
            if (S3_COLOR_OP == 2)
            {
                _5857 = _5823;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5857 = _5840;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5857 = _5823 * _5840;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5857 = (_5823 * _5840) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5857 = _5823 + _5840;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5857 = mix(_5840, _5823, vec4(_3715.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5857 = mix(_5840, _5823, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5857 = mix(_5840, _5823, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5857 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5909 = S3_ALPHA_ARG1 & 15;
            vec4 _5906;
            if (_5909 == 0)
            {
                _5906 = _5211;
            }
            else
            {
                if (_5909 == 2)
                {
                    _5906 = _3715;
                }
                else
                {
                    if (_5909 == 3)
                    {
                        _5906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5906 = _5255;
                    }
                }
            }
            int _5926 = S3_ALPHA_ARG2 & 15;
            vec4 _5923;
            if (_5926 == 0)
            {
                _5923 = _5211;
            }
            else
            {
                if (_5926 == 2)
                {
                    _5923 = _3715;
                }
                else
                {
                    if (_5926 == 3)
                    {
                        _5923 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5923 = _5255;
                    }
                }
            }
            vec4 _5940;
            if (S3_ALPHA_OP == 2)
            {
                _5940 = _5906;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5940 = _5923;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5940 = _5906 * _5923;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5940 = (_5906 * _5923) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5940 = _5906 + _5923;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5940 = mix(_5923, _5906, vec4(_3715.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5940 = mix(_5923, _5906, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5940 = mix(_5923, _5906, vec4(_5255.w));
                                        }
                                        else
                                        {
                                            _5940 = _5255;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5255 = vec4(_5857.xyz, _5940.w);
        }
        _8544 = _5255;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8542.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8549 = _8542;
    vec4 _8550 = _8543;
    vec4 _8551 = _8544;
    vec4 _5990;
    do
    {
        float _6139;
        if (vView.w != 0.0)
        {
            _6139 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6139 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6164 = clamp(_8549.xyz, vec3(0.0), vec3(1.0));
            vec3 _6012 = _6164 * clamp(_8549.w, 0.0, 1.0);
            vec3 _6170 = abs(_6012);
            vec3 _6172 = _6170 * vec3(0.077399380505084991455078125);
            vec3 _6177 = pow((_6170 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6165;
            if (_6170.x <= 0.040449999272823333740234375)
            {
                _6165 = _6172.x;
            }
            else
            {
                _6165 = _6177.x;
            }
            float _6166;
            if (_6170.y <= 0.040449999272823333740234375)
            {
                _6166 = _6172.y;
            }
            else
            {
                _6166 = _6177.y;
            }
            float _6167;
            if (_6170.z <= 0.040449999272823333740234375)
            {
                _6167 = _6172.z;
            }
            else
            {
                _6167 = _6177.z;
            }
            vec3 _6212 = abs(_6164);
            vec3 _6214 = _6212 * vec3(0.077399380505084991455078125);
            vec3 _6219 = pow((_6212 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6207;
            if (_6212.x <= 0.040449999272823333740234375)
            {
                _6207 = _6214.x;
            }
            else
            {
                _6207 = _6219.x;
            }
            float _6208;
            if (_6212.y <= 0.040449999272823333740234375)
            {
                _6208 = _6214.y;
            }
            else
            {
                _6208 = _6219.y;
            }
            float _6209;
            if (_6212.z <= 0.040449999272823333740234375)
            {
                _6209 = _6214.z;
            }
            else
            {
                _6209 = _6219.z;
            }
            _5990 = vec4(min((vec3(ivec3(sign(_6012))) * vec3(_6165, _6166, _6167)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6164))) * vec3(_6207, _6208, _6209)) * _6139, 1.0);
            break;
        }
        vec3 _6251 = clamp(_8549.xyz, vec3(0.0), vec3(1.0));
        vec3 _6257 = abs(_6251);
        vec3 _6259 = _6257 * vec3(0.077399380505084991455078125);
        vec3 _6264 = pow((_6257 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6252;
        if (_6257.x <= 0.040449999272823333740234375)
        {
            _6252 = _6259.x;
        }
        else
        {
            _6252 = _6264.x;
        }
        float _6253;
        if (_6257.y <= 0.040449999272823333740234375)
        {
            _6253 = _6259.y;
        }
        else
        {
            _6253 = _6264.y;
        }
        float _6254;
        if (_6257.z <= 0.040449999272823333740234375)
        {
            _6254 = _6259.z;
        }
        else
        {
            _6254 = _6264.z;
        }
        vec3 _6293 = vec3(ivec3(sign(_6251))) * vec3(_6252, _6253, _6254);
        vec3 _5991;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6296 = clamp(_8550.xyz, vec3(0.0), vec3(1.0));
            vec3 _6302 = abs(_6296);
            vec3 _6304 = _6302 * vec3(0.077399380505084991455078125);
            vec3 _6309 = pow((_6302 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6297;
            if (_6302.x <= 0.040449999272823333740234375)
            {
                _6297 = _6304.x;
            }
            else
            {
                _6297 = _6309.x;
            }
            float _6298;
            if (_6302.y <= 0.040449999272823333740234375)
            {
                _6298 = _6304.y;
            }
            else
            {
                _6298 = _6309.y;
            }
            float _6299;
            if (_6302.z <= 0.040449999272823333740234375)
            {
                _6299 = _6304.z;
            }
            else
            {
                _6299 = _6309.z;
            }
            vec3 _6338 = vec3(ivec3(sign(_6296))) * vec3(_6297, _6298, _6299);
            vec3 _6040 = normalize(-vView.xyz);
            float _6044 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5992 = vec3(0.0);
            vec3 _5993 = vec3(0.0);
            float _5994 = 1.0;
            int _5995 = 0;
            vec3 _6341 = clamp(_8551.xyz, vec3(0.0), vec3(1.0));
            vec3 _6347 = abs(_6341);
            vec3 _6349 = _6347 * vec3(0.077399380505084991455078125);
            vec3 _6354 = pow((_6347 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6342;
            if (_6347.x <= 0.040449999272823333740234375)
            {
                _6342 = _6349.x;
            }
            else
            {
                _6342 = _6354.x;
            }
            float _6343;
            if (_6347.y <= 0.040449999272823333740234375)
            {
                _6343 = _6349.y;
            }
            else
            {
                _6343 = _6354.y;
            }
            float _6344;
            if (_6347.z <= 0.040449999272823333740234375)
            {
                _6344 = _6349.z;
            }
            else
            {
                _6344 = _6354.z;
            }
            vec3 _6383 = vec3(ivec3(sign(_6341))) * vec3(_6342, _6343, _6344);
            float _5996;
            float _6398;
            bool _6402;
            float _6403;
            float _6553;
            bool _6554;
            float _6583;
            bool _6596;
            bool _6598;
            float _6599;
            float _6691;
            bool _6710;
            int _6711;
            float _6712;
            float _6797;
            bool _6798;
            float _6842;
            bool _6843;
            float _6872;
            bool _6913;
            int _6914;
            float _6915;
            float _7000;
            bool _7001;
            float _7045;
            bool _7046;
            float _7075;
            float _7117;
            float _7134;
            bool _7135;
            float _7235;
            float _7257;
            float _7279;
            float _7301;
            float _7323;
            vec4 _7344;
            vec4 _7345;
            vec4 _7346;
            vec4 _7347;
            float _7546;
            float _7620;
            float _7642;
            float _7664;
            float _7681;
            bool _7682;
            float _7782;
            float _7804;
            float _7826;
            float _7848;
            float _7870;
            vec4 _7891;
            vec4 _7892;
            vec4 _7893;
            vec4 _7894;
            float _8093;
            float _8167;
            float _8189;
            float _8211;
            float _8212;
            float _8213;
            vec3 _8214;
            vec2 _8463;
            float _8464;
            int _8465;
            float _8466;
            float _8467;
            vec2 _8490;
            float _8491;
            int _8492;
            float _8493;
            float _8494;
            vec4 _8559;
            float _8560;
            float _8561;
            vec4 _8580;
            float _8581;
            float _8582;
            for (;;)
            {
                if (!(_5995 < 10))
                {
                    break;
                }
                if (_5995 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5995].shadow.x > 0.5)
                {
                    do
                    {
                        int _6411 = int(SceneLights_1.gObjectLights.data[_5995].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5995].shadow.y <= 0.0)
                        {
                            _6398 = 1.0;
                            break;
                        }
                        float _6401 = 0.0;
                        if (_6411 == 16)
                        {
                            _6595 = false;
                            do
                            {
                                int _6607 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6401 = 0.0;
                                int _6597 = 0;
                                for (;;)
                                {
                                    bool _6615_ladder_break = false;
                                    do
                                    {
                                        if (!(_6597 < 4))
                                        {
                                            _6615_ladder_break = true;
                                            break;
                                        }
                                        if (_6597 >= _6607)
                                        {
                                            _6615_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6691 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6597].xyz);
                                        }
                                        else
                                        {
                                            _6691 = vView.z;
                                        }
                                        if (_6691 > DeferredShadows_1.gCascadeSplit[_6597])
                                        {
                                            _6598 = true;
                                        }
                                        else
                                        {
                                            int _6719 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6798 = true;
                                                }
                                                else
                                                {
                                                    _6798 = DeferredShadows_1.gCascadeTexel[_6597] <= 0.0;
                                                }
                                                if (_6798)
                                                {
                                                    _6797 = 1.0;
                                                    break;
                                                }
                                                _6797 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6597]);
                                                break;
                                            } while(false);
                                            if (_6719 >= 3)
                                            {
                                                _6710 = _6719 <= 5;
                                            }
                                            else
                                            {
                                                _6710 = false;
                                            }
                                            if (_6710)
                                            {
                                                _6711 = clamp(int(floor((((float(3 + (2 * (_6719 - 3))) * _6797) - 1.0) * 0.5) + 0.5)), 1, _6719 + (-2)) + 2;
                                                _6712 = 1.0;
                                            }
                                            else
                                            {
                                                _6711 = _6719;
                                                _6712 = _6797;
                                            }
                                            do
                                            {
                                                if (_6711 == 1)
                                                {
                                                    _6842 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6711 == 2)
                                                {
                                                    _6843 = true;
                                                }
                                                else
                                                {
                                                    _6843 = _6711 == 6;
                                                }
                                                if (_6843)
                                                {
                                                    _6842 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6711 >= 3)
                                                {
                                                    _6843 = _6711 <= 5;
                                                }
                                                else
                                                {
                                                    _6843 = false;
                                                }
                                                if (_6843)
                                                {
                                                    _6842 = float(_6711 - 3) + 1.5;
                                                    break;
                                                }
                                                _6842 = 0.0;
                                                break;
                                            } while(false);
                                            float _6735 = _6712;
                                            float _6736 = _6842 * _6735;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6872 = max(1.0, _6736);
                                            }
                                            else
                                            {
                                                _6872 = 1.0;
                                            }
                                            vec3 _6744 = vView.xyz + (_2918 * ((SceneLights_1.gObjectLights.data[_5995].shadow.z * _6872) * DeferredShadows_1.gCascadeTexel[_6597]));
                                            int _6886 = _6597 * 4;
                                            vec3 _6912 = (((DeferredShadows_1.gCascadeMatrix.data[_6886].xyz * _6744.x) + (DeferredShadows_1.gCascadeMatrix.data[_6886 + 1].xyz * _6744.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6886 + 2].xyz * _6744.z)) + DeferredShadows_1.gCascadeMatrix.data[_6886 + 3].xyz;
                                            float _6750 = (_6736 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6751 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6753 = 1.0 - _6751;
                                            float _6756 = _6912.z;
                                            _8559 = vec4(_6751, _6751, _6753, _6753);
                                            _8560 = float(_6597);
                                            _8561 = _6756;
                                            _8463 = _6912.xy;
                                            _8464 = DeferredShadows_1.gCascadeParams.z * _6712;
                                            _8465 = _6711;
                                            _8466 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6756 >= 1.0)
                                            {
                                                _6712 = 1.0;
                                            }
                                            else
                                            {
                                                _6712 = -1.0;
                                            }
                                            _8467 = _6712;
                                            float _6774 = _6912.x;
                                            if (_6774 < _6750)
                                            {
                                                _6710 = true;
                                            }
                                            else
                                            {
                                                _6710 = _6912.y < _6750;
                                            }
                                            if (_6710)
                                            {
                                                _6710 = true;
                                            }
                                            else
                                            {
                                                _6710 = _6774 > (1.0 - _6750);
                                            }
                                            if (_6710)
                                            {
                                                _6710 = true;
                                            }
                                            else
                                            {
                                                _6710 = _6912.y > (1.0 - _6750);
                                            }
                                            _6598 = !(!_6710);
                                        }
                                        if (_6598)
                                        {
                                            break;
                                        }
                                        _8580 = _8559;
                                        _8581 = _8560;
                                        _8582 = _8561;
                                        _8490 = _8463;
                                        _8491 = _8464;
                                        _8492 = _8465;
                                        _8493 = _8466;
                                        _8494 = _8467;
                                        if (_6597 > 0)
                                        {
                                            _6599 = DeferredShadows_1.gCascadeSplit[_6597 - 1];
                                        }
                                        else
                                        {
                                            _6599 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6656 = (DeferredShadows_1.gCascadeSplit[_6597] - _6599) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6656 > 0.0)
                                        {
                                            _6599 = clamp((_6691 - (DeferredShadows_1.gCascadeSplit[_6597] - _6656)) / _6656, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6599 = 0.0;
                                        }
                                        _6401 = _6599;
                                        if (_6599 > 0.0)
                                        {
                                            if ((_6597 + 1) >= _6607)
                                            {
                                                _8494 = 1.0;
                                            }
                                            else
                                            {
                                                int _6673 = _6597 + 1;
                                                int _6922 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _7001 = true;
                                                    }
                                                    else
                                                    {
                                                        _7001 = DeferredShadows_1.gCascadeTexel[_6673] <= 0.0;
                                                    }
                                                    if (_7001)
                                                    {
                                                        _7000 = 1.0;
                                                        break;
                                                    }
                                                    _7000 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6673]);
                                                    break;
                                                } while(false);
                                                if (_6922 >= 3)
                                                {
                                                    _6913 = _6922 <= 5;
                                                }
                                                else
                                                {
                                                    _6913 = false;
                                                }
                                                if (_6913)
                                                {
                                                    _6914 = clamp(int(floor((((float(3 + (2 * (_6922 - 3))) * _7000) - 1.0) * 0.5) + 0.5)), 1, _6922 + (-2)) + 2;
                                                    _6915 = 1.0;
                                                }
                                                else
                                                {
                                                    _6914 = _6922;
                                                    _6915 = _7000;
                                                }
                                                do
                                                {
                                                    if (_6914 == 1)
                                                    {
                                                        _7045 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6914 == 2)
                                                    {
                                                        _7046 = true;
                                                    }
                                                    else
                                                    {
                                                        _7046 = _6914 == 6;
                                                    }
                                                    if (_7046)
                                                    {
                                                        _7045 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6914 >= 3)
                                                    {
                                                        _7046 = _6914 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _7046 = false;
                                                    }
                                                    if (_7046)
                                                    {
                                                        _7045 = float(_6914 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _7045 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6938 = _6915;
                                                float _6939 = _7045 * _6938;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7075 = max(1.0, _6939);
                                                }
                                                else
                                                {
                                                    _7075 = 1.0;
                                                }
                                                vec3 _6947 = vView.xyz + (_2918 * ((SceneLights_1.gObjectLights.data[_5995].shadow.z * _7075) * DeferredShadows_1.gCascadeTexel[_6673]));
                                                int _7089 = _6673 * 4;
                                                vec3 _7115 = (((DeferredShadows_1.gCascadeMatrix.data[_7089].xyz * _6947.x) + (DeferredShadows_1.gCascadeMatrix.data[_7089 + 1].xyz * _6947.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7089 + 2].xyz * _6947.z)) + DeferredShadows_1.gCascadeMatrix.data[_7089 + 3].xyz;
                                                float _6953 = (_6939 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6954 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6956 = 1.0 - _6954;
                                                float _6959 = _7115.z;
                                                _8580 = vec4(_6954, _6954, _6956, _6956);
                                                _8581 = float(_6673);
                                                _8582 = _6959;
                                                _8490 = _7115.xy;
                                                _8491 = DeferredShadows_1.gCascadeParams.z * _6915;
                                                _8492 = _6914;
                                                _8493 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6959 >= 1.0)
                                                {
                                                    _6915 = 1.0;
                                                }
                                                else
                                                {
                                                    _6915 = -1.0;
                                                }
                                                _8494 = _6915;
                                                float _6977 = _7115.x;
                                                if (_6977 < _6953)
                                                {
                                                    _6913 = true;
                                                }
                                                else
                                                {
                                                    _6913 = _7115.y < _6953;
                                                }
                                                if (_6913)
                                                {
                                                    _6913 = true;
                                                }
                                                else
                                                {
                                                    _6913 = _6977 > (1.0 - _6953);
                                                }
                                                if (_6913)
                                                {
                                                    _6913 = true;
                                                }
                                                else
                                                {
                                                    _6913 = _7115.y > (1.0 - _6953);
                                                }
                                                if (!(!_6913))
                                                {
                                                    _6401 = 0.0;
                                                }
                                            }
                                        }
                                        _6595 = true;
                                        _6596 = true;
                                        _6615_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6615_ladder_break)
                                    {
                                        break;
                                    }
                                    _6597++;
                                    continue;
                                }
                                if (_6595)
                                {
                                    break;
                                }
                                _6595 = true;
                                _6596 = false;
                                break;
                            } while(false);
                            if (!_6596)
                            {
                                _6398 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6411 < 0)
                            {
                                _6402 = true;
                            }
                            else
                            {
                                _6402 = _6411 >= 16;
                            }
                            if (_6402)
                            {
                                _6398 = 1.0;
                                break;
                            }
                            int _6430 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6430 == 1)
                                {
                                    _6553 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6430 == 2)
                                {
                                    _6554 = true;
                                }
                                else
                                {
                                    _6554 = _6430 == 6;
                                }
                                if (_6554)
                                {
                                    _6553 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6430 >= 3)
                                {
                                    _6554 = _6430 <= 5;
                                }
                                else
                                {
                                    _6554 = false;
                                }
                                if (_6554)
                                {
                                    _6553 = float(_6430 - 3) + 1.5;
                                    break;
                                }
                                _6553 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6583 = max(1.0, _6553);
                            }
                            else
                            {
                                _6583 = 1.0;
                            }
                            vec3 _6443 = vView.xyz + (_2918 * ((SceneLights_1.gObjectLights.data[_5995].shadow.z * _6583) * length(SceneLights_1.gObjectLights.data[_5995].position.xyz - vView.xyz)));
                            int _6444 = _6411 * 4;
                            vec4 _6466 = (((DeferredShadows_1.gShadowMatrix.data[_6444] * _6443.x) + (DeferredShadows_1.gShadowMatrix.data[_6444 + 1] * _6443.y)) + (DeferredShadows_1.gShadowMatrix.data[_6444 + 2] * _6443.z)) + DeferredShadows_1.gShadowMatrix.data[_6444 + 3];
                            float _6467 = _6466.w;
                            if (_6467 <= 0.0)
                            {
                                _6398 = 1.0;
                                break;
                            }
                            vec3 _6473 = _6466.xyz / vec3(_6467);
                            float _6478 = _6473.z;
                            if (_6478 >= 1.0)
                            {
                                _6402 = true;
                            }
                            else
                            {
                                _6402 = _6473.x < DeferredShadows_1.gShadowRect.data[_6411].x;
                            }
                            if (_6402)
                            {
                                _6402 = true;
                            }
                            else
                            {
                                _6402 = _6473.y < DeferredShadows_1.gShadowRect.data[_6411].y;
                            }
                            if (_6402)
                            {
                                _6402 = true;
                            }
                            else
                            {
                                _6402 = _6473.x > DeferredShadows_1.gShadowRect.data[_6411].z;
                            }
                            if (_6402)
                            {
                                _6402 = true;
                            }
                            else
                            {
                                _6402 = _6473.y > DeferredShadows_1.gShadowRect.data[_6411].w;
                            }
                            if (_6402)
                            {
                                _6398 = 1.0;
                                break;
                            }
                            float _6512 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6520 = vec4(DeferredShadows_1.gShadowRect.data[_6411].xy + vec2(_6512), DeferredShadows_1.gShadowRect.data[_6411].zw - vec2(_6512));
                            _8559 = _6520;
                            _8560 = -1.0;
                            _8561 = _6478;
                            vec2 _6523 = _6473.xy;
                            _8463 = _6523;
                            _8464 = DeferredShadows_1.gShadowParams.x;
                            _8465 = _6430;
                            _8466 = DeferredShadows_1.gShadowParams.z;
                            _8467 = -1.0;
                            _8580 = _6520;
                            _8581 = -1.0;
                            _8582 = _6478;
                            _8490 = _6523;
                            _8491 = DeferredShadows_1.gShadowParams.x;
                            _8492 = _6430;
                            _8493 = DeferredShadows_1.gShadowParams.z;
                            _8494 = -1.0;
                        }
                        do
                        {
                            if (_8467 >= 0.0)
                            {
                                _7117 = _8467;
                                break;
                            }
                            do
                            {
                                if (_8465 == 1)
                                {
                                    float _7144 = _8466 * _8464;
                                    float _7145 = _7144 * 0.5;
                                    float _7146 = _7144 * (-0.5);
                                    do
                                    {
                                        vec2 _7242 = clamp(_8463 + vec2(_7146), _8559.xy, _8559.zw);
                                        if (_8560 < 0.0)
                                        {
                                            _7235 = texture(tex8, vec3(_7242, _8561));
                                            break;
                                        }
                                        _7235 = texture(tex9, vec4(vec3(_7242, _8560), _8561));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7264 = clamp(_8463 + vec2(_7145, _7146), _8559.xy, _8559.zw);
                                        if (_8560 < 0.0)
                                        {
                                            _7257 = texture(tex8, vec3(_7264, _8561));
                                            break;
                                        }
                                        _7257 = texture(tex9, vec4(vec3(_7264, _8560), _8561));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7286 = clamp(_8463 + vec2(_7146, _7145), _8559.xy, _8559.zw);
                                        if (_8560 < 0.0)
                                        {
                                            _7279 = texture(tex8, vec3(_7286, _8561));
                                            break;
                                        }
                                        _7279 = texture(tex9, vec4(vec3(_7286, _8560), _8561));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7308 = clamp(_8463 + vec2(_7145), _8559.xy, _8559.zw);
                                        if (_8560 < 0.0)
                                        {
                                            _7301 = texture(tex8, vec3(_7308, _8561));
                                            break;
                                        }
                                        _7301 = texture(tex9, vec4(vec3(_7308, _8560), _8561));
                                        break;
                                    } while(false);
                                    _7134 = (((_7235 + _7257) + _7279) + _7301) * 0.25;
                                    break;
                                }
                                if (_8465 == 2)
                                {
                                    int _7136 = -1;
                                    float _7137 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7136 <= 1))
                                        {
                                            break;
                                        }
                                        int _7138 = -1;
                                        for (;;)
                                        {
                                            if (!(_7138 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7330 = clamp(_8463 + (vec2(float(_7138), float(_7136)) * (_8466 * _8464)), _8559.xy, _8559.zw);
                                                if (_8560 < 0.0)
                                                {
                                                    _7323 = texture(tex8, vec3(_7330, _8561));
                                                    break;
                                                }
                                                _7323 = texture(tex9, vec4(vec3(_7330, _8560), _8561));
                                                break;
                                            } while(false);
                                            _7138++;
                                            _7137 += _7323;
                                            continue;
                                        }
                                        _7136++;
                                        continue;
                                    }
                                    _7134 = _7137 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8465 >= 3)
                                {
                                    _7135 = _8465 <= 5;
                                }
                                else
                                {
                                    _7135 = false;
                                }
                                if (_7135)
                                {
                                    int _7217 = 3 + (2 * (_8465 - 3));
                                    vec2 _7356 = (_8463 / vec2(_8464)) + vec2(0.5);
                                    vec2 _7357 = floor(_7356);
                                    vec2 _7358 = _7356 - _7357;
                                    vec2 _7361 = (_7357 - vec2(0.5)) * _8464;
                                    float _7362 = _7358.x;
                                    if (_7217 == 3)
                                    {
                                        float _7477 = 2.0 * _7362;
                                        float _7478 = 3.0 - _7477;
                                        float _7479 = 1.0 + _7477;
                                        _7344 = vec4(_7478, _7479, 0.0, 0.0);
                                        _7345 = vec4(((2.0 - _7362) / _7478) - 1.0, (_7362 / _7479) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7217 == 5)
                                        {
                                            float _7462 = 3.0 * _7362;
                                            float _7463 = 4.0 - _7462;
                                            float _7464 = 1.0 + _7462;
                                            _7344 = vec4(_7463, 7.0, _7464, 0.0);
                                            _7345 = vec4(((3.0 - (2.0 * _7362)) / _7463) - 2.0, (3.0 + _7362) * 0.14285714924335479736328125, (_7362 / _7464) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7436 = 5.0 * _7362;
                                            float _7437 = _7436 - 6.0;
                                            float _7438 = 11.0 * _7362;
                                            float _7439 = _7438 - 28.0;
                                            float _7441 = (-17.0) - _7438;
                                            float _7443 = (-1.0) - _7436;
                                            _7344 = vec4(_7437, _7439, _7441, _7443);
                                            float _7445 = 4.0 * _7362;
                                            _7345 = vec4(((_7445 - 5.0) / _7437) - 3.0, ((_7445 - 16.0) / _7439) - 1.0, (((-5.0) - (7.0 * _7362)) / _7441) + 1.0, ((-_7362) / _7443) + 3.0);
                                        }
                                    }
                                    float _7364 = _7358.y;
                                    if (_7217 == 3)
                                    {
                                        float _7534 = 2.0 * _7364;
                                        float _7535 = 3.0 - _7534;
                                        float _7536 = 1.0 + _7534;
                                        _7346 = vec4(_7535, _7536, 0.0, 0.0);
                                        _7347 = vec4(((2.0 - _7364) / _7535) - 1.0, (_7364 / _7536) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7217 == 5)
                                        {
                                            float _7519 = 3.0 * _7364;
                                            float _7520 = 4.0 - _7519;
                                            float _7521 = 1.0 + _7519;
                                            _7346 = vec4(_7520, 7.0, _7521, 0.0);
                                            _7347 = vec4(((3.0 - (2.0 * _7364)) / _7520) - 2.0, (3.0 + _7364) * 0.14285714924335479736328125, (_7364 / _7521) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7493 = 5.0 * _7364;
                                            float _7494 = _7493 - 6.0;
                                            float _7495 = 11.0 * _7364;
                                            float _7496 = _7495 - 28.0;
                                            float _7498 = (-17.0) - _7495;
                                            float _7500 = (-1.0) - _7493;
                                            _7346 = vec4(_7494, _7496, _7498, _7500);
                                            float _7502 = 4.0 * _7364;
                                            _7347 = vec4(((_7502 - 5.0) / _7494) - 3.0, ((_7502 - 16.0) / _7496) - 1.0, (((-5.0) - (7.0 * _7364)) / _7498) + 1.0, ((-_7364) / _7500) + 3.0);
                                        }
                                    }
                                    int _7367 = (_7217 / 2) + 1;
                                    int _7348 = 0;
                                    float _7349 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7348 < 4))
                                        {
                                            break;
                                        }
                                        if (_7348 >= _7367)
                                        {
                                            break;
                                        }
                                        int _7350 = 0;
                                        for (;;)
                                        {
                                            if (!(_7350 < 4))
                                            {
                                                break;
                                            }
                                            if (_7350 >= _7367)
                                            {
                                                break;
                                            }
                                            int _7392 = _7350;
                                            do
                                            {
                                                vec2 _7553 = clamp(_7361 + (vec2(_7345[_7392], _7347[_7348]) * _8464), _8559.xy, _8559.zw);
                                                if (_8560 < 0.0)
                                                {
                                                    _7546 = texture(tex8, vec3(_7553, _8561));
                                                    break;
                                                }
                                                _7546 = texture(tex9, vec4(vec3(_7553, _8560), _8561));
                                                break;
                                            } while(false);
                                            _7350++;
                                            _7349 += ((_7344[_7392] * _7346[_7348]) * _7546);
                                            continue;
                                        }
                                        _7348++;
                                        continue;
                                    }
                                    _7134 = _7349 / (dot(_7344, vec4(1.0)) * dot(_7346, vec4(1.0)));
                                    break;
                                }
                                if (_8465 == 6)
                                {
                                    int _7227 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7228 = _8466 * _8464;
                                    float _7572 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7567 = 0;
                                    float _7568 = 0.0;
                                    float _7573 = float(_7227);
                                    for (;;)
                                    {
                                        if (!(_7567 < 32))
                                        {
                                            break;
                                        }
                                        if (_7567 >= _7227)
                                        {
                                            break;
                                        }
                                        float _7594 = (float(_7567) * 2.3999631404876708984375) + _7572;
                                        do
                                        {
                                            vec2 _7627 = clamp(_8463 + (vec2(cos(_7594), sin(_7594)) * (sqrt((float(_7567) + 0.5) / _7573) * _7228)), _8559.xy, _8559.zw);
                                            if (_8560 < 0.0)
                                            {
                                                _7620 = texture(tex8, vec3(_7627, _8561));
                                                break;
                                            }
                                            _7620 = texture(tex9, vec4(vec3(_7627, _8560), _8561));
                                            break;
                                        } while(false);
                                        _7567++;
                                        _7568 += _7620;
                                        continue;
                                    }
                                    _7134 = _7568 / _7573;
                                    break;
                                }
                                do
                                {
                                    vec2 _7649 = clamp(_8463, _8559.xy, _8559.zw);
                                    if (_8560 < 0.0)
                                    {
                                        _7642 = texture(tex8, vec3(_7649, _8561));
                                        break;
                                    }
                                    _7642 = texture(tex9, vec4(vec3(_7649, _8560), _8561));
                                    break;
                                } while(false);
                                _7134 = _7642;
                                break;
                            } while(false);
                            _7117 = _7134;
                            break;
                        } while(false);
                        if (_6401 > 0.0)
                        {
                            do
                            {
                                if (_8494 >= 0.0)
                                {
                                    _7664 = _8494;
                                    break;
                                }
                                do
                                {
                                    if (_8492 == 1)
                                    {
                                        float _7691 = _8493 * _8491;
                                        float _7692 = _7691 * 0.5;
                                        float _7693 = _7691 * (-0.5);
                                        do
                                        {
                                            vec2 _7789 = clamp(_8490 + vec2(_7693), _8580.xy, _8580.zw);
                                            if (_8581 < 0.0)
                                            {
                                                _7782 = texture(tex8, vec3(_7789, _8582));
                                                break;
                                            }
                                            _7782 = texture(tex9, vec4(vec3(_7789, _8581), _8582));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7811 = clamp(_8490 + vec2(_7692, _7693), _8580.xy, _8580.zw);
                                            if (_8581 < 0.0)
                                            {
                                                _7804 = texture(tex8, vec3(_7811, _8582));
                                                break;
                                            }
                                            _7804 = texture(tex9, vec4(vec3(_7811, _8581), _8582));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7833 = clamp(_8490 + vec2(_7693, _7692), _8580.xy, _8580.zw);
                                            if (_8581 < 0.0)
                                            {
                                                _7826 = texture(tex8, vec3(_7833, _8582));
                                                break;
                                            }
                                            _7826 = texture(tex9, vec4(vec3(_7833, _8581), _8582));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7855 = clamp(_8490 + vec2(_7692), _8580.xy, _8580.zw);
                                            if (_8581 < 0.0)
                                            {
                                                _7848 = texture(tex8, vec3(_7855, _8582));
                                                break;
                                            }
                                            _7848 = texture(tex9, vec4(vec3(_7855, _8581), _8582));
                                            break;
                                        } while(false);
                                        _7681 = (((_7782 + _7804) + _7826) + _7848) * 0.25;
                                        break;
                                    }
                                    if (_8492 == 2)
                                    {
                                        int _7683 = -1;
                                        float _7684 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7683 <= 1))
                                            {
                                                break;
                                            }
                                            int _7685 = -1;
                                            for (;;)
                                            {
                                                if (!(_7685 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7877 = clamp(_8490 + (vec2(float(_7685), float(_7683)) * (_8493 * _8491)), _8580.xy, _8580.zw);
                                                    if (_8581 < 0.0)
                                                    {
                                                        _7870 = texture(tex8, vec3(_7877, _8582));
                                                        break;
                                                    }
                                                    _7870 = texture(tex9, vec4(vec3(_7877, _8581), _8582));
                                                    break;
                                                } while(false);
                                                _7685++;
                                                _7684 += _7870;
                                                continue;
                                            }
                                            _7683++;
                                            continue;
                                        }
                                        _7681 = _7684 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8492 >= 3)
                                    {
                                        _7682 = _8492 <= 5;
                                    }
                                    else
                                    {
                                        _7682 = false;
                                    }
                                    if (_7682)
                                    {
                                        int _7764 = 3 + (2 * (_8492 - 3));
                                        vec2 _7903 = (_8490 / vec2(_8491)) + vec2(0.5);
                                        vec2 _7904 = floor(_7903);
                                        vec2 _7905 = _7903 - _7904;
                                        vec2 _7908 = (_7904 - vec2(0.5)) * _8491;
                                        float _7909 = _7905.x;
                                        if (_7764 == 3)
                                        {
                                            float _8024 = 2.0 * _7909;
                                            float _8025 = 3.0 - _8024;
                                            float _8026 = 1.0 + _8024;
                                            _7891 = vec4(_8025, _8026, 0.0, 0.0);
                                            _7892 = vec4(((2.0 - _7909) / _8025) - 1.0, (_7909 / _8026) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7764 == 5)
                                            {
                                                float _8009 = 3.0 * _7909;
                                                float _8010 = 4.0 - _8009;
                                                float _8011 = 1.0 + _8009;
                                                _7891 = vec4(_8010, 7.0, _8011, 0.0);
                                                _7892 = vec4(((3.0 - (2.0 * _7909)) / _8010) - 2.0, (3.0 + _7909) * 0.14285714924335479736328125, (_7909 / _8011) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7983 = 5.0 * _7909;
                                                float _7984 = _7983 - 6.0;
                                                float _7985 = 11.0 * _7909;
                                                float _7986 = _7985 - 28.0;
                                                float _7988 = (-17.0) - _7985;
                                                float _7990 = (-1.0) - _7983;
                                                _7891 = vec4(_7984, _7986, _7988, _7990);
                                                float _7992 = 4.0 * _7909;
                                                _7892 = vec4(((_7992 - 5.0) / _7984) - 3.0, ((_7992 - 16.0) / _7986) - 1.0, (((-5.0) - (7.0 * _7909)) / _7988) + 1.0, ((-_7909) / _7990) + 3.0);
                                            }
                                        }
                                        float _7911 = _7905.y;
                                        if (_7764 == 3)
                                        {
                                            float _8081 = 2.0 * _7911;
                                            float _8082 = 3.0 - _8081;
                                            float _8083 = 1.0 + _8081;
                                            _7893 = vec4(_8082, _8083, 0.0, 0.0);
                                            _7894 = vec4(((2.0 - _7911) / _8082) - 1.0, (_7911 / _8083) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7764 == 5)
                                            {
                                                float _8066 = 3.0 * _7911;
                                                float _8067 = 4.0 - _8066;
                                                float _8068 = 1.0 + _8066;
                                                _7893 = vec4(_8067, 7.0, _8068, 0.0);
                                                _7894 = vec4(((3.0 - (2.0 * _7911)) / _8067) - 2.0, (3.0 + _7911) * 0.14285714924335479736328125, (_7911 / _8068) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _8040 = 5.0 * _7911;
                                                float _8041 = _8040 - 6.0;
                                                float _8042 = 11.0 * _7911;
                                                float _8043 = _8042 - 28.0;
                                                float _8045 = (-17.0) - _8042;
                                                float _8047 = (-1.0) - _8040;
                                                _7893 = vec4(_8041, _8043, _8045, _8047);
                                                float _8049 = 4.0 * _7911;
                                                _7894 = vec4(((_8049 - 5.0) / _8041) - 3.0, ((_8049 - 16.0) / _8043) - 1.0, (((-5.0) - (7.0 * _7911)) / _8045) + 1.0, ((-_7911) / _8047) + 3.0);
                                            }
                                        }
                                        int _7914 = (_7764 / 2) + 1;
                                        int _7895 = 0;
                                        float _7896 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7895 < 4))
                                            {
                                                break;
                                            }
                                            if (_7895 >= _7914)
                                            {
                                                break;
                                            }
                                            int _7897 = 0;
                                            for (;;)
                                            {
                                                if (!(_7897 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7897 >= _7914)
                                                {
                                                    break;
                                                }
                                                int _7939 = _7897;
                                                do
                                                {
                                                    vec2 _8100 = clamp(_7908 + (vec2(_7892[_7939], _7894[_7895]) * _8491), _8580.xy, _8580.zw);
                                                    if (_8581 < 0.0)
                                                    {
                                                        _8093 = texture(tex8, vec3(_8100, _8582));
                                                        break;
                                                    }
                                                    _8093 = texture(tex9, vec4(vec3(_8100, _8581), _8582));
                                                    break;
                                                } while(false);
                                                _7897++;
                                                _7896 += ((_7891[_7939] * _7893[_7895]) * _8093);
                                                continue;
                                            }
                                            _7895++;
                                            continue;
                                        }
                                        _7681 = _7896 / (dot(_7891, vec4(1.0)) * dot(_7893, vec4(1.0)));
                                        break;
                                    }
                                    if (_8492 == 6)
                                    {
                                        int _7774 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7775 = _8493 * _8491;
                                        float _8119 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8114 = 0;
                                        float _8115 = 0.0;
                                        float _8120 = float(_7774);
                                        for (;;)
                                        {
                                            if (!(_8114 < 32))
                                            {
                                                break;
                                            }
                                            if (_8114 >= _7774)
                                            {
                                                break;
                                            }
                                            float _8141 = (float(_8114) * 2.3999631404876708984375) + _8119;
                                            do
                                            {
                                                vec2 _8174 = clamp(_8490 + (vec2(cos(_8141), sin(_8141)) * (sqrt((float(_8114) + 0.5) / _8120) * _7775)), _8580.xy, _8580.zw);
                                                if (_8581 < 0.0)
                                                {
                                                    _8167 = texture(tex8, vec3(_8174, _8582));
                                                    break;
                                                }
                                                _8167 = texture(tex9, vec4(vec3(_8174, _8581), _8582));
                                                break;
                                            } while(false);
                                            _8114++;
                                            _8115 += _8167;
                                            continue;
                                        }
                                        _7681 = _8115 / _8120;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8196 = clamp(_8490, _8580.xy, _8580.zw);
                                        if (_8581 < 0.0)
                                        {
                                            _8189 = texture(tex8, vec3(_8196, _8582));
                                            break;
                                        }
                                        _8189 = texture(tex9, vec4(vec3(_8196, _8581), _8582));
                                        break;
                                    } while(false);
                                    _7681 = _8189;
                                    break;
                                } while(false);
                                _7664 = _7681;
                                break;
                            } while(false);
                            _6403 = mix(_7117, _7664, _6401);
                        }
                        else
                        {
                            _6403 = _7117;
                        }
                        _6398 = mix(1.0, _6403, SceneLights_1.gObjectLights.data[_5995].shadow.y);
                        break;
                    } while(false);
                    _5996 = _6398;
                }
                else
                {
                    _5996 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5995].shadow.x + 0.5) - 1) == 16)
                {
                    _5994 = _5996;
                }
                do
                {
                    int _8219 = int(SceneLights_1.gObjectLights.data[_5995].color.w);
                    if (_8219 == 3)
                    {
                        _8214 = -SceneLights_1.gObjectLights.data[_5995].direction.xyz;
                        _8211 = 0.0;
                        _8212 = 1.0;
                        _8213 = 1.0;
                    }
                    else
                    {
                        vec3 _8224 = SceneLights_1.gObjectLights.data[_5995].position.xyz - vView.xyz;
                        float _8226 = max(length(_8224), 9.9999999747524270787835121154785e-07);
                        if (_8226 >= SceneLights_1.gObjectLights.data[_5995].position.w)
                        {
                            break;
                        }
                        vec3 _8232 = _8224 / vec3(_8226);
                        float _8233 = _8226 / SceneLights_1.gObjectLights.data[_5995].position.w;
                        float _8238 = clamp(1.0 - (((_8233 * _8233) * _8233) * _8233), 0.0, 1.0);
                        float _8250 = (_8238 * _8238) / max((SceneLights_1.gObjectLights.data[_5995].attenuation.x + (SceneLights_1.gObjectLights.data[_5995].attenuation.y * _8226)) + ((SceneLights_1.gObjectLights.data[_5995].attenuation.z * _8226) * _8226), 9.9999999747524270787835121154785e-07);
                        if (_8219 == 2)
                        {
                            float _8323 = dot(-_8232, SceneLights_1.gObjectLights.data[_5995].direction.xyz);
                            if (_8323 <= SceneLights_1.gObjectLights.data[_5995].spot.y)
                            {
                                break;
                            }
                            if (_8323 < SceneLights_1.gObjectLights.data[_5995].spot.x)
                            {
                                _8213 = _8250 * pow(max((_8323 - SceneLights_1.gObjectLights.data[_5995].spot.y) / max(SceneLights_1.gObjectLights.data[_5995].spot.x - SceneLights_1.gObjectLights.data[_5995].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5995].direction.w);
                            }
                            else
                            {
                                _8213 = _8250;
                            }
                            _8211 = 0.0;
                            _8212 = 1.0;
                        }
                        else
                        {
                            if (_8219 == 4)
                            {
                                vec3 _8288 = -_8224;
                                float _8291 = dot(_8288, SceneLights_1.gObjectLights.data[_5995].direction.xyz);
                                if (_8291 <= SceneLights_1.gObjectLights.data[_5995].attenuation.w)
                                {
                                    break;
                                }
                                float _8303 = sqrt(SceneLights_1.gObjectLights.data[_5995].attenuation.w * 0.5);
                                if (_8303 > 0.0)
                                {
                                    _8211 = smoothstep(SceneLights_1.gObjectLights.data[_5995].attenuation.w, SceneLights_1.gObjectLights.data[_5995].attenuation.w + _8303, _8291);
                                }
                                else
                                {
                                    _8211 = 1.0;
                                }
                                float _8311 = dot(_8288, cross(SceneLights_1.gObjectLights.data[_5995].direction.xyz, SceneLights_1.gObjectLights.data[_5995].up.xyz) * SceneLights_1.gObjectLights.data[_5995].up.w) / _8291;
                                float _8313 = dot(_8288, SceneLights_1.gObjectLights.data[_5995].up.xyz) / _8291;
                                float _8396 = SceneLights_1.gObjectLights.data[_5995].beam.y + (SceneLights_1.gObjectLights.data[_5995].beam.w * clamp(_8311 / SceneLights_1.gObjectLights.data[_5995].shape.z, 0.0, 1.0));
                                float _8413 = SceneLights_1.gObjectLights.data[_5995].spot.y / max(abs(_8313 - SceneLights_1.gObjectLights.data[_5995].spot.x), SceneLights_1.gObjectLights.data[_5995].spot.y);
                                float _8315 = _8211;
                                _8211 = max(0.0, SceneLights_1.gObjectLights.data[_5995].direction.w);
                                _8212 = 1.0;
                                _8213 = _8250 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5995].shape.x, SceneLights_1.gObjectLights.data[_5995].beam.x, abs(_8311))) * (1.0 - smoothstep(_8396 - SceneLights_1.gObjectLights.data[_5995].spot.w, _8396 + SceneLights_1.gObjectLights.data[_5995].spot.w, _8313))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5995].shape.y, SceneLights_1.gObjectLights.data[_5995].beam.z, -_8313))) * mix(SceneLights_1.gObjectLights.data[_5995].shape.w, 1.0, _8413 * _8413)) * _8315);
                            }
                            else
                            {
                                if (_8219 == 5)
                                {
                                    float _8262 = dot(-_8224, SceneLights_1.gObjectLights.data[_5995].direction.xyz);
                                    if (_8262 <= SceneLights_1.gObjectLights.data[_5995].attenuation.w)
                                    {
                                        break;
                                    }
                                    float _8271 = sqrt(SceneLights_1.gObjectLights.data[_5995].attenuation.w * 0.5);
                                    if (_8271 > 0.0)
                                    {
                                        _8211 = smoothstep(SceneLights_1.gObjectLights.data[_5995].attenuation.w, SceneLights_1.gObjectLights.data[_5995].attenuation.w + _8271, _8262);
                                    }
                                    else
                                    {
                                        _8211 = 1.0;
                                    }
                                    float _8282 = _8211;
                                    _8211 = max(0.0, SceneLights_1.gObjectLights.data[_5995].direction.w);
                                    _8212 = SceneLights_1.gObjectLights.data[_5995].spot.w;
                                    _8213 = _8250 * (smoothstep(SceneLights_1.gObjectLights.data[_5995].spot.y, SceneLights_1.gObjectLights.data[_5995].spot.x, _8262 / _8226) * _8282);
                                }
                                else
                                {
                                    _8211 = 0.0;
                                    _8212 = 1.0;
                                    _8213 = _8250;
                                }
                            }
                        }
                        _8214 = _8232;
                    }
                    float _8349 = _8213 * _5996;
                    float _8351 = dot(_2918, _8214);
                    float _8356 = (_8351 + _8211) / (1.0 + _8211);
                    if (_8356 <= 0.0)
                    {
                        break;
                    }
                    _5992 += ((SceneLights_1.gObjectLights.data[_5995].color.xyz * _8356) * _8349);
                    if (_8351 <= 0.0)
                    {
                        break;
                    }
                    _5993 += (((SceneLights_1.gObjectLights.data[_5995].color.xyz * pow(max(dot(_2918, normalize(_8214 + _6040)), 0.0), _6044)) * _8349) * _8212);
                    break;
                } while(false);
                _5995++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5996 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5996 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5991 = max(_6383 - (_6338 * ((1.0 - _5994) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5991 = _6383;
            }
            _5991 = (_5991 + (max(_6293 - _6338, vec3(0.0)) * min(_5992, vec3(1.0)))) + min(_5993 * _5996, vec3(1.0));
        }
        else
        {
            _5991 = _6293;
        }
        vec3 _8425 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8427 = _8425 * vec3(0.077399380505084991455078125);
        vec3 _8432 = pow((_8425 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8420;
        if (_8425.x <= 0.040449999272823333740234375)
        {
            _8420 = _8427.x;
        }
        else
        {
            _8420 = _8432.x;
        }
        float _8421;
        if (_8425.y <= 0.040449999272823333740234375)
        {
            _8421 = _8427.y;
        }
        else
        {
            _8421 = _8432.y;
        }
        float _8422;
        if (_8425.z <= 0.040449999272823333740234375)
        {
            _8422 = _8427.z;
        }
        else
        {
            _8422 = _8432.z;
        }
        _5990 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8420, _8421, _8422), _5991, vec3(_6139)), _8549.w);
        break;
    } while(false);
    rhi_FragColor = _5990;
}

