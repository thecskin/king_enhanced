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
    bool _6544 = false;
    vec3 _2898 = dFdx(vView.xyz);
    vec3 _2901 = dFdy(vView.xyz);
    vec3 _2873 = normalize(cross(_2898, _2901));
    vec3 _2867;
    if (dot(_2873, vView.xyz) > 0.0)
    {
        _2867 = -_2873;
    }
    else
    {
        _2867 = _2873;
    }
    float _2880 = length(vNormal.xyz);
    if (_2880 > 9.9999999747524270787835121154785e-07)
    {
        _2867 = vNormal.xyz / vec3(_2880);
    }
    else
    {
        _2867 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_2867, _2867) < (-0.89999997615814208984375))
    {
        _2867 = -_2867;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _2903;
    do
    {
        int _2904;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _2904 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _2904 = -1;
        }
        bool _2905;
        if (_2904 >= 0)
        {
            _2905 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _2905 = false;
        }
        if (_2905)
        {
            float _2939 = (SceneMaterial_1.gMatParams.z * float(_2904)) * 0.0039215688593685626983642578125;
            float _2906;
            if (_2939 > 0.9900000095367431640625)
            {
                _2906 = 1.0;
            }
            else
            {
                _2906 = _2939;
            }
            _2903 = _2906;
            break;
        }
        _2903 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _2903);
    bool _2964 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2965 = STAGES > 0;
    vec4 _2951;
    if (_2965)
    {
        if (S0_TEX != 0)
        {
            vec2 _3149;
            if (S0_UV == 1)
            {
                _3149 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _3149 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _3149 = vUv3;
                    }
                    else
                    {
                        _3149 = vUv0;
                    }
                }
            }
            _2951 = texture(tex0, _3149);
        }
        else
        {
            _2951 = vec4(1.0);
        }
    }
    else
    {
        _2951 = vec4(1.0);
    }
    bool _2977 = STAGES > 1;
    vec4 _2952;
    vec2 _2953;
    if (_2977)
    {
        if (S1_TEX != 0)
        {
            vec2 _3169;
            if (S1_UV == 1)
            {
                _3169 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _3169 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _3169 = vUv3;
                    }
                    else
                    {
                        _3169 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _3189;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _3208 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _3211 = cos(_3208) * SceneMaterial_1.gStageBump.data[0].x;
                        float _3213 = sin(_3208) * SceneMaterial_1.gStageBump.data[0].x;
                        _3189 = vec4(_3211, _3213, -_3213, _3211);
                    }
                    else
                    {
                        _3189 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _3225 = ((_2951.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3227 = _3225.x;
                    float _3230 = _3225.y;
                    _2953 = _3169 + vec2((_3189.x * _3227) + (_3189.z * _3230), (_3189.y * _3227) + (_3189.w * _3230));
                }
                else
                {
                    _2953 = _3169;
                }
            }
            else
            {
                _2953 = _3169;
            }
            _2952 = texture(tex1, _2953);
        }
        else
        {
            _2952 = vec4(1.0);
        }
    }
    else
    {
        _2952 = vec4(1.0);
    }
    bool _3002 = STAGES > 2;
    vec4 _2954;
    if (_3002)
    {
        if (S2_TEX != 0)
        {
            vec2 _3239;
            if (S2_UV == 1)
            {
                _3239 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _3239 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _3239 = vUv3;
                    }
                    else
                    {
                        _3239 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _3259;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _3278 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _3281 = cos(_3278) * SceneMaterial_1.gStageBump.data[1].x;
                        float _3283 = sin(_3278) * SceneMaterial_1.gStageBump.data[1].x;
                        _3259 = vec4(_3281, _3283, -_3283, _3281);
                    }
                    else
                    {
                        _3259 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _3295 = ((_2952.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3297 = _3295.x;
                    float _3300 = _3295.y;
                    _2953 = _3239 + vec2((_3259.x * _3297) + (_3259.z * _3300), (_3259.y * _3297) + (_3259.w * _3300));
                }
                else
                {
                    _2953 = _3239;
                }
            }
            else
            {
                _2953 = _3239;
            }
            _2954 = texture(tex2, _2953);
        }
        else
        {
            _2954 = vec4(1.0);
        }
    }
    else
    {
        _2954 = vec4(1.0);
    }
    bool _3027 = STAGES > 3;
    vec4 _2955;
    if (_3027)
    {
        if (S3_TEX != 0)
        {
            vec2 _3309;
            if (S3_UV == 1)
            {
                _3309 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _3309 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _3309 = vUv3;
                    }
                    else
                    {
                        _3309 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _3329;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _3348 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _3351 = cos(_3348) * SceneMaterial_1.gStageBump.data[2].x;
                        float _3353 = sin(_3348) * SceneMaterial_1.gStageBump.data[2].x;
                        _3329 = vec4(_3351, _3353, -_3353, _3351);
                    }
                    else
                    {
                        _3329 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _3365 = ((_2954.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _3367 = _3365.x;
                    float _3370 = _3365.y;
                    _2953 = _3309 + vec2((_3329.x * _3367) + (_3329.z * _3370), (_3329.y * _3367) + (_3329.w * _3370));
                }
                else
                {
                    _2953 = _3309;
                }
            }
            else
            {
                _2953 = _3309;
            }
            _2955 = texture(tex3, _2953);
        }
        else
        {
            _2955 = vec4(1.0);
        }
    }
    else
    {
        _2955 = vec4(1.0);
    }
    if (_2965)
    {
        if (S0_TEX == 2)
        {
            if (_2951.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2977)
    {
        if (S1_TEX == 2)
        {
            if (_2952.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3002)
    {
        if (S2_TEX == 2)
        {
            if (_2954.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_3027)
    {
        if (S3_TEX == 2)
        {
            if (_2955.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _2956;
    if (_2964)
    {
        _2956 = S0_COLOR_OP != 22;
    }
    else
    {
        _2956 = false;
    }
    vec4 _3379;
    if (_2956)
    {
        vec3 _3428 = clamp(_2951.xyz, vec3(0.0), vec3(1.0));
        vec3 _3396 = _3428 * 12.9200000762939453125;
        vec3 _3400 = (pow(_3428, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3390;
        if (_3428.x <= 0.003130800090730190277099609375)
        {
            _3390 = _3396.x;
        }
        else
        {
            _3390 = _3400.x;
        }
        float _3391;
        if (_3428.y <= 0.003130800090730190277099609375)
        {
            _3391 = _3396.y;
        }
        else
        {
            _3391 = _3400.y;
        }
        float _3392;
        if (_3428.z <= 0.003130800090730190277099609375)
        {
            _3392 = _3396.z;
        }
        else
        {
            _3392 = _3400.z;
        }
        _3379 = vec4(vec3(_3390, _3391, _3392), _2951.w);
    }
    else
    {
        _3379 = _2951;
    }
    bool _3429;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3429 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _3429 = false;
    }
    vec4 _3430;
    if (_3429)
    {
        _3430 = vec4(0.0, 0.0, 0.0, _3379.w);
    }
    else
    {
        _3430 = _3379;
    }
    if (_2964)
    {
        _2956 = S1_COLOR_OP != 22;
    }
    else
    {
        _2956 = false;
    }
    vec4 _3457;
    if (_2956)
    {
        vec3 _3506 = clamp(_2952.xyz, vec3(0.0), vec3(1.0));
        vec3 _3474 = _3506 * 12.9200000762939453125;
        vec3 _3478 = (pow(_3506, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3468;
        if (_3506.x <= 0.003130800090730190277099609375)
        {
            _3468 = _3474.x;
        }
        else
        {
            _3468 = _3478.x;
        }
        float _3469;
        if (_3506.y <= 0.003130800090730190277099609375)
        {
            _3469 = _3474.y;
        }
        else
        {
            _3469 = _3478.y;
        }
        float _3470;
        if (_3506.z <= 0.003130800090730190277099609375)
        {
            _3470 = _3474.z;
        }
        else
        {
            _3470 = _3478.z;
        }
        _3457 = vec4(vec3(_3468, _3469, _3470), _2952.w);
    }
    else
    {
        _3457 = _2952;
    }
    bool _3507;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3507 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _3507 = false;
    }
    vec4 _3508;
    if (_3507)
    {
        _3508 = vec4(0.0, 0.0, 0.0, _3457.w);
    }
    else
    {
        _3508 = _3457;
    }
    if (_2964)
    {
        _2956 = S2_COLOR_OP != 22;
    }
    else
    {
        _2956 = false;
    }
    vec4 _3535;
    if (_2956)
    {
        vec3 _3584 = clamp(_2954.xyz, vec3(0.0), vec3(1.0));
        vec3 _3552 = _3584 * 12.9200000762939453125;
        vec3 _3556 = (pow(_3584, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3546;
        if (_3584.x <= 0.003130800090730190277099609375)
        {
            _3546 = _3552.x;
        }
        else
        {
            _3546 = _3556.x;
        }
        float _3547;
        if (_3584.y <= 0.003130800090730190277099609375)
        {
            _3547 = _3552.y;
        }
        else
        {
            _3547 = _3556.y;
        }
        float _3548;
        if (_3584.z <= 0.003130800090730190277099609375)
        {
            _3548 = _3552.z;
        }
        else
        {
            _3548 = _3556.z;
        }
        _3535 = vec4(vec3(_3546, _3547, _3548), _2954.w);
    }
    else
    {
        _3535 = _2954;
    }
    bool _3585;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3585 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _3585 = false;
    }
    vec4 _3586;
    if (_3585)
    {
        _3586 = vec4(0.0, 0.0, 0.0, _3535.w);
    }
    else
    {
        _3586 = _3535;
    }
    vec4 _3613;
    if (_2964)
    {
        vec3 _3662 = clamp(_2955.xyz, vec3(0.0), vec3(1.0));
        vec3 _3630 = _3662 * 12.9200000762939453125;
        vec3 _3634 = (pow(_3662, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _3624;
        if (_3662.x <= 0.003130800090730190277099609375)
        {
            _3624 = _3630.x;
        }
        else
        {
            _3624 = _3634.x;
        }
        float _3625;
        if (_3662.y <= 0.003130800090730190277099609375)
        {
            _3625 = _3630.y;
        }
        else
        {
            _3625 = _3634.y;
        }
        float _3626;
        if (_3662.z <= 0.003130800090730190277099609375)
        {
            _3626 = _3630.z;
        }
        else
        {
            _3626 = _3634.z;
        }
        _3613 = vec4(vec3(_3624, _3625, _3626), _2955.w);
    }
    else
    {
        _3613 = _2955;
    }
    bool _3663;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _3663 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _3663 = false;
    }
    vec4 _3664;
    if (_3663)
    {
        _3664 = vec4(0.0, 0.0, 0.0, _3613.w);
    }
    else
    {
        _3664 = _3613;
    }
    if (lit)
    {
        _2951 = _203;
    }
    else
    {
        _2951 = vDiffuse;
    }
    vec4 _3691;
    if (STAGES > 0)
    {
        int _3731 = S0_COLOR_ARG1 & 15;
        vec4 _3728;
        if (_3731 == 0)
        {
            _3728 = _2951;
        }
        else
        {
            if (_3731 == 2)
            {
                _3728 = _3430;
            }
            else
            {
                if (_3731 == 3)
                {
                    _3728 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3728 = _2951;
                }
            }
        }
        int _3748 = S0_COLOR_ARG2 & 15;
        vec4 _3745;
        if (_3748 == 0)
        {
            _3745 = _2951;
        }
        else
        {
            if (_3748 == 2)
            {
                _3745 = _3430;
            }
            else
            {
                if (_3748 == 3)
                {
                    _3745 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3745 = _2951;
                }
            }
        }
        vec4 _3762;
        if (S0_COLOR_OP == 2)
        {
            _3762 = _3728;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _3762 = _3745;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _3762 = _3728 * _3745;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _3762 = (_3728 * _3745) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _3762 = _3728 + _3745;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _3762 = mix(_3745, _3728, vec4(_3430.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _3762 = mix(_3745, _3728, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _3762 = mix(_3745, _3728, vec4(_2951.w));
                                    }
                                    else
                                    {
                                        _3762 = _2951;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3814 = S0_ALPHA_ARG1 & 15;
        vec4 _3811;
        if (_3814 == 0)
        {
            _3811 = _2951;
        }
        else
        {
            if (_3814 == 2)
            {
                _3811 = _3430;
            }
            else
            {
                if (_3814 == 3)
                {
                    _3811 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3811 = _2951;
                }
            }
        }
        int _3831 = S0_ALPHA_ARG2 & 15;
        vec4 _3828;
        if (_3831 == 0)
        {
            _3828 = _2951;
        }
        else
        {
            if (_3831 == 2)
            {
                _3828 = _3430;
            }
            else
            {
                if (_3831 == 3)
                {
                    _3828 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3828 = _2951;
                }
            }
        }
        vec4 _3845;
        if (S0_ALPHA_OP == 2)
        {
            _3845 = _3811;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _3845 = _3828;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _3845 = _3811 * _3828;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _3845 = (_3811 * _3828) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _3845 = _3811 + _3828;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _3845 = mix(_3828, _3811, vec4(_3430.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _3845 = mix(_3828, _3811, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _3845 = mix(_3828, _3811, vec4(_2951.w));
                                    }
                                    else
                                    {
                                        _3845 = _2951;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3691 = vec4(_3762.xyz, _3845.w);
    }
    else
    {
        _3691 = _2951;
    }
    if (STAGES > 1)
    {
        int _3908 = S1_COLOR_ARG1 & 15;
        vec4 _3905;
        if (_3908 == 0)
        {
            _3905 = _2951;
        }
        else
        {
            if (_3908 == 2)
            {
                _3905 = _3508;
            }
            else
            {
                if (_3908 == 3)
                {
                    _3905 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3905 = _3691;
                }
            }
        }
        int _3925 = S1_COLOR_ARG2 & 15;
        vec4 _3922;
        if (_3925 == 0)
        {
            _3922 = _2951;
        }
        else
        {
            if (_3925 == 2)
            {
                _3922 = _3508;
            }
            else
            {
                if (_3925 == 3)
                {
                    _3922 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3922 = _3691;
                }
            }
        }
        vec4 _3939;
        if (S1_COLOR_OP == 2)
        {
            _3939 = _3905;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3939 = _3922;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3939 = _3905 * _3922;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3939 = (_3905 * _3922) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3939 = _3905 + _3922;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3939 = mix(_3922, _3905, vec4(_3508.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3939 = mix(_3922, _3905, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3939 = mix(_3922, _3905, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _3939 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3991 = S1_ALPHA_ARG1 & 15;
        vec4 _3988;
        if (_3991 == 0)
        {
            _3988 = _2951;
        }
        else
        {
            if (_3991 == 2)
            {
                _3988 = _3508;
            }
            else
            {
                if (_3991 == 3)
                {
                    _3988 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3988 = _3691;
                }
            }
        }
        int _4008 = S1_ALPHA_ARG2 & 15;
        vec4 _4005;
        if (_4008 == 0)
        {
            _4005 = _2951;
        }
        else
        {
            if (_4008 == 2)
            {
                _4005 = _3508;
            }
            else
            {
                if (_4008 == 3)
                {
                    _4005 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4005 = _3691;
                }
            }
        }
        vec4 _4022;
        if (S1_ALPHA_OP == 2)
        {
            _4022 = _3988;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4022 = _4005;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4022 = _3988 * _4005;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4022 = (_3988 * _4005) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4022 = _3988 + _4005;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4022 = mix(_4005, _3988, vec4(_3508.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4022 = mix(_4005, _3988, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4022 = mix(_4005, _3988, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _4022 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3691 = vec4(_3939.xyz, _4022.w);
    }
    if (STAGES > 2)
    {
        int _4085 = S2_COLOR_ARG1 & 15;
        vec4 _4082;
        if (_4085 == 0)
        {
            _4082 = _2951;
        }
        else
        {
            if (_4085 == 2)
            {
                _4082 = _3586;
            }
            else
            {
                if (_4085 == 3)
                {
                    _4082 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4082 = _3691;
                }
            }
        }
        int _4102 = S2_COLOR_ARG2 & 15;
        vec4 _4099;
        if (_4102 == 0)
        {
            _4099 = _2951;
        }
        else
        {
            if (_4102 == 2)
            {
                _4099 = _3586;
            }
            else
            {
                if (_4102 == 3)
                {
                    _4099 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4099 = _3691;
                }
            }
        }
        vec4 _4116;
        if (S2_COLOR_OP == 2)
        {
            _4116 = _4082;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4116 = _4099;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4116 = _4082 * _4099;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4116 = (_4082 * _4099) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4116 = _4082 + _4099;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4116 = mix(_4099, _4082, vec4(_3586.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4116 = mix(_4099, _4082, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4116 = mix(_4099, _4082, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _4116 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4168 = S2_ALPHA_ARG1 & 15;
        vec4 _4165;
        if (_4168 == 0)
        {
            _4165 = _2951;
        }
        else
        {
            if (_4168 == 2)
            {
                _4165 = _3586;
            }
            else
            {
                if (_4168 == 3)
                {
                    _4165 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4165 = _3691;
                }
            }
        }
        int _4185 = S2_ALPHA_ARG2 & 15;
        vec4 _4182;
        if (_4185 == 0)
        {
            _4182 = _2951;
        }
        else
        {
            if (_4185 == 2)
            {
                _4182 = _3586;
            }
            else
            {
                if (_4185 == 3)
                {
                    _4182 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4182 = _3691;
                }
            }
        }
        vec4 _4199;
        if (S2_ALPHA_OP == 2)
        {
            _4199 = _4165;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4199 = _4182;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4199 = _4165 * _4182;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4199 = (_4165 * _4182) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4199 = _4165 + _4182;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4199 = mix(_4182, _4165, vec4(_3586.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4199 = mix(_4182, _4165, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4199 = mix(_4182, _4165, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _4199 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3691 = vec4(_4116.xyz, _4199.w);
    }
    if (STAGES > 3)
    {
        int _4262 = S3_COLOR_ARG1 & 15;
        vec4 _4259;
        if (_4262 == 0)
        {
            _4259 = _2951;
        }
        else
        {
            if (_4262 == 2)
            {
                _4259 = _3664;
            }
            else
            {
                if (_4262 == 3)
                {
                    _4259 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4259 = _3691;
                }
            }
        }
        int _4279 = S3_COLOR_ARG2 & 15;
        vec4 _4276;
        if (_4279 == 0)
        {
            _4276 = _2951;
        }
        else
        {
            if (_4279 == 2)
            {
                _4276 = _3664;
            }
            else
            {
                if (_4279 == 3)
                {
                    _4276 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4276 = _3691;
                }
            }
        }
        vec4 _4293;
        if (S3_COLOR_OP == 2)
        {
            _4293 = _4259;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _4293 = _4276;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _4293 = _4259 * _4276;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _4293 = (_4259 * _4276) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _4293 = _4259 + _4276;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _4293 = mix(_4276, _4259, vec4(_3664.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _4293 = mix(_4276, _4259, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _4293 = mix(_4276, _4259, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _4293 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4345 = S3_ALPHA_ARG1 & 15;
        vec4 _4342;
        if (_4345 == 0)
        {
            _4342 = _2951;
        }
        else
        {
            if (_4345 == 2)
            {
                _4342 = _3664;
            }
            else
            {
                if (_4345 == 3)
                {
                    _4342 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4342 = _3691;
                }
            }
        }
        int _4362 = S3_ALPHA_ARG2 & 15;
        vec4 _4359;
        if (_4362 == 0)
        {
            _4359 = _2951;
        }
        else
        {
            if (_4362 == 2)
            {
                _4359 = _3664;
            }
            else
            {
                if (_4362 == 3)
                {
                    _4359 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4359 = _3691;
                }
            }
        }
        vec4 _4376;
        if (S3_ALPHA_OP == 2)
        {
            _4376 = _4342;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _4376 = _4359;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _4376 = _4342 * _4359;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _4376 = (_4342 * _4359) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _4376 = _4342 + _4359;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _4376 = mix(_4359, _4342, vec4(_3664.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _4376 = mix(_4359, _4342, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _4376 = mix(_4359, _4342, vec4(_3691.w));
                                    }
                                    else
                                    {
                                        _4376 = _3691;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _3691 = vec4(_4293.xyz, _4376.w);
    }
    vec4 _8457 = _3691;
    vec4 _8458 = _3691;
    vec4 _8459 = _3691;
    if (lit)
    {
        vec4 _3131 = vec4(0.0, 0.0, 0.0, _2903);
        vec4 _4425;
        if (STAGES > 0)
        {
            int _4465 = S0_COLOR_ARG1 & 15;
            vec4 _4462;
            if (_4465 == 0)
            {
                _4462 = _3131;
            }
            else
            {
                if (_4465 == 2)
                {
                    _4462 = _3430;
                }
                else
                {
                    if (_4465 == 3)
                    {
                        _4462 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4462 = _3131;
                    }
                }
            }
            int _4482 = S0_COLOR_ARG2 & 15;
            vec4 _4479;
            if (_4482 == 0)
            {
                _4479 = _3131;
            }
            else
            {
                if (_4482 == 2)
                {
                    _4479 = _3430;
                }
                else
                {
                    if (_4482 == 3)
                    {
                        _4479 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4479 = _3131;
                    }
                }
            }
            vec4 _4496;
            if (S0_COLOR_OP == 2)
            {
                _4496 = _4462;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4496 = _4479;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4496 = _4462 * _4479;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4496 = (_4462 * _4479) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4496 = _4462 + _4479;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4496 = mix(_4479, _4462, vec4(_3430.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4496 = mix(_4479, _4462, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4496 = mix(_4479, _4462, vec4(_2903));
                                        }
                                        else
                                        {
                                            _4496 = _3131;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4548 = S0_ALPHA_ARG1 & 15;
            vec4 _4545;
            if (_4548 == 0)
            {
                _4545 = _3131;
            }
            else
            {
                if (_4548 == 2)
                {
                    _4545 = _3430;
                }
                else
                {
                    if (_4548 == 3)
                    {
                        _4545 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4545 = _3131;
                    }
                }
            }
            int _4565 = S0_ALPHA_ARG2 & 15;
            vec4 _4562;
            if (_4565 == 0)
            {
                _4562 = _3131;
            }
            else
            {
                if (_4565 == 2)
                {
                    _4562 = _3430;
                }
                else
                {
                    if (_4565 == 3)
                    {
                        _4562 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4562 = _3131;
                    }
                }
            }
            vec4 _4579;
            if (S0_ALPHA_OP == 2)
            {
                _4579 = _4545;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4579 = _4562;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4579 = _4545 * _4562;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4579 = (_4545 * _4562) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4579 = _4545 + _4562;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4579 = mix(_4562, _4545, vec4(_3430.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4579 = mix(_4562, _4545, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4579 = mix(_4562, _4545, vec4(_2903));
                                        }
                                        else
                                        {
                                            _4579 = _3131;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4425 = vec4(_4496.xyz, _4579.w);
        }
        else
        {
            _4425 = _3131;
        }
        if (STAGES > 1)
        {
            int _4642 = S1_COLOR_ARG1 & 15;
            vec4 _4639;
            if (_4642 == 0)
            {
                _4639 = _3131;
            }
            else
            {
                if (_4642 == 2)
                {
                    _4639 = _3508;
                }
                else
                {
                    if (_4642 == 3)
                    {
                        _4639 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4639 = _4425;
                    }
                }
            }
            int _4659 = S1_COLOR_ARG2 & 15;
            vec4 _4656;
            if (_4659 == 0)
            {
                _4656 = _3131;
            }
            else
            {
                if (_4659 == 2)
                {
                    _4656 = _3508;
                }
                else
                {
                    if (_4659 == 3)
                    {
                        _4656 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4656 = _4425;
                    }
                }
            }
            vec4 _4673;
            if (S1_COLOR_OP == 2)
            {
                _4673 = _4639;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4673 = _4656;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4673 = _4639 * _4656;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4673 = (_4639 * _4656) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4673 = _4639 + _4656;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4673 = mix(_4656, _4639, vec4(_3508.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4673 = mix(_4656, _4639, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4673 = mix(_4656, _4639, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _4673 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4725 = S1_ALPHA_ARG1 & 15;
            vec4 _4722;
            if (_4725 == 0)
            {
                _4722 = _3131;
            }
            else
            {
                if (_4725 == 2)
                {
                    _4722 = _3508;
                }
                else
                {
                    if (_4725 == 3)
                    {
                        _4722 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4722 = _4425;
                    }
                }
            }
            int _4742 = S1_ALPHA_ARG2 & 15;
            vec4 _4739;
            if (_4742 == 0)
            {
                _4739 = _3131;
            }
            else
            {
                if (_4742 == 2)
                {
                    _4739 = _3508;
                }
                else
                {
                    if (_4742 == 3)
                    {
                        _4739 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4739 = _4425;
                    }
                }
            }
            vec4 _4756;
            if (S1_ALPHA_OP == 2)
            {
                _4756 = _4722;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4756 = _4739;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4756 = _4722 * _4739;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4756 = (_4722 * _4739) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4756 = _4722 + _4739;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4756 = mix(_4739, _4722, vec4(_3508.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4756 = mix(_4739, _4722, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4756 = mix(_4739, _4722, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _4756 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4425 = vec4(_4673.xyz, _4756.w);
        }
        if (STAGES > 2)
        {
            int _4819 = S2_COLOR_ARG1 & 15;
            vec4 _4816;
            if (_4819 == 0)
            {
                _4816 = _3131;
            }
            else
            {
                if (_4819 == 2)
                {
                    _4816 = _3586;
                }
                else
                {
                    if (_4819 == 3)
                    {
                        _4816 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4816 = _4425;
                    }
                }
            }
            int _4836 = S2_COLOR_ARG2 & 15;
            vec4 _4833;
            if (_4836 == 0)
            {
                _4833 = _3131;
            }
            else
            {
                if (_4836 == 2)
                {
                    _4833 = _3586;
                }
                else
                {
                    if (_4836 == 3)
                    {
                        _4833 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4833 = _4425;
                    }
                }
            }
            vec4 _4850;
            if (S2_COLOR_OP == 2)
            {
                _4850 = _4816;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4850 = _4833;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4850 = _4816 * _4833;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4850 = (_4816 * _4833) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4850 = _4816 + _4833;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4850 = mix(_4833, _4816, vec4(_3586.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4850 = mix(_4833, _4816, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4850 = mix(_4833, _4816, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _4850 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4902 = S2_ALPHA_ARG1 & 15;
            vec4 _4899;
            if (_4902 == 0)
            {
                _4899 = _3131;
            }
            else
            {
                if (_4902 == 2)
                {
                    _4899 = _3586;
                }
                else
                {
                    if (_4902 == 3)
                    {
                        _4899 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4899 = _4425;
                    }
                }
            }
            int _4919 = S2_ALPHA_ARG2 & 15;
            vec4 _4916;
            if (_4919 == 0)
            {
                _4916 = _3131;
            }
            else
            {
                if (_4919 == 2)
                {
                    _4916 = _3586;
                }
                else
                {
                    if (_4919 == 3)
                    {
                        _4916 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4916 = _4425;
                    }
                }
            }
            vec4 _4933;
            if (S2_ALPHA_OP == 2)
            {
                _4933 = _4899;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4933 = _4916;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4933 = _4899 * _4916;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4933 = (_4899 * _4916) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4933 = _4899 + _4916;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4933 = mix(_4916, _4899, vec4(_3586.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4933 = mix(_4916, _4899, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4933 = mix(_4916, _4899, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _4933 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4425 = vec4(_4850.xyz, _4933.w);
        }
        if (STAGES > 3)
        {
            int _4996 = S3_COLOR_ARG1 & 15;
            vec4 _4993;
            if (_4996 == 0)
            {
                _4993 = _3131;
            }
            else
            {
                if (_4996 == 2)
                {
                    _4993 = _3664;
                }
                else
                {
                    if (_4996 == 3)
                    {
                        _4993 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4993 = _4425;
                    }
                }
            }
            int _5013 = S3_COLOR_ARG2 & 15;
            vec4 _5010;
            if (_5013 == 0)
            {
                _5010 = _3131;
            }
            else
            {
                if (_5013 == 2)
                {
                    _5010 = _3664;
                }
                else
                {
                    if (_5013 == 3)
                    {
                        _5010 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5010 = _4425;
                    }
                }
            }
            vec4 _5027;
            if (S3_COLOR_OP == 2)
            {
                _5027 = _4993;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5027 = _5010;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5027 = _4993 * _5010;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5027 = (_4993 * _5010) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5027 = _4993 + _5010;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5027 = mix(_5010, _4993, vec4(_3664.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5027 = mix(_5010, _4993, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5027 = mix(_5010, _4993, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _5027 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5079 = S3_ALPHA_ARG1 & 15;
            vec4 _5076;
            if (_5079 == 0)
            {
                _5076 = _3131;
            }
            else
            {
                if (_5079 == 2)
                {
                    _5076 = _3664;
                }
                else
                {
                    if (_5079 == 3)
                    {
                        _5076 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5076 = _4425;
                    }
                }
            }
            int _5096 = S3_ALPHA_ARG2 & 15;
            vec4 _5093;
            if (_5096 == 0)
            {
                _5093 = _3131;
            }
            else
            {
                if (_5096 == 2)
                {
                    _5093 = _3664;
                }
                else
                {
                    if (_5096 == 3)
                    {
                        _5093 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5093 = _4425;
                    }
                }
            }
            vec4 _5110;
            if (S3_ALPHA_OP == 2)
            {
                _5110 = _5076;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5110 = _5093;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5110 = _5076 * _5093;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5110 = (_5076 * _5093) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5110 = _5076 + _5093;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5110 = mix(_5093, _5076, vec4(_3664.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5110 = mix(_5093, _5076, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5110 = mix(_5093, _5076, vec4(_4425.w));
                                        }
                                        else
                                        {
                                            _5110 = _4425;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4425 = vec4(_5027.xyz, _5110.w);
        }
        _8458 = _4425;
        vec4 _5160;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _5160 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _2903);
                break;
            }
            _5160 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _2903);
            break;
        } while(false);
        vec4 _5204;
        if (STAGES > 0)
        {
            int _5244 = S0_COLOR_ARG1 & 15;
            vec4 _5241;
            if (_5244 == 0)
            {
                _5241 = _5160;
            }
            else
            {
                if (_5244 == 2)
                {
                    _5241 = _3430;
                }
                else
                {
                    if (_5244 == 3)
                    {
                        _5241 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5241 = _5160;
                    }
                }
            }
            int _5261 = S0_COLOR_ARG2 & 15;
            vec4 _5258;
            if (_5261 == 0)
            {
                _5258 = _5160;
            }
            else
            {
                if (_5261 == 2)
                {
                    _5258 = _3430;
                }
                else
                {
                    if (_5261 == 3)
                    {
                        _5258 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5258 = _5160;
                    }
                }
            }
            vec4 _5275;
            if (S0_COLOR_OP == 2)
            {
                _5275 = _5241;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _5275 = _5258;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _5275 = _5241 * _5258;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _5275 = (_5241 * _5258) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _5275 = _5241 + _5258;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _5275 = mix(_5258, _5241, vec4(_3430.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _5275 = mix(_5258, _5241, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _5275 = mix(_5258, _5241, vec4(_5160.w));
                                        }
                                        else
                                        {
                                            _5275 = _5160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5327 = S0_ALPHA_ARG1 & 15;
            vec4 _5324;
            if (_5327 == 0)
            {
                _5324 = _5160;
            }
            else
            {
                if (_5327 == 2)
                {
                    _5324 = _3430;
                }
                else
                {
                    if (_5327 == 3)
                    {
                        _5324 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5324 = _5160;
                    }
                }
            }
            int _5344 = S0_ALPHA_ARG2 & 15;
            vec4 _5341;
            if (_5344 == 0)
            {
                _5341 = _5160;
            }
            else
            {
                if (_5344 == 2)
                {
                    _5341 = _3430;
                }
                else
                {
                    if (_5344 == 3)
                    {
                        _5341 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5341 = _5160;
                    }
                }
            }
            vec4 _5358;
            if (S0_ALPHA_OP == 2)
            {
                _5358 = _5324;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _5358 = _5341;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _5358 = _5324 * _5341;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _5358 = (_5324 * _5341) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _5358 = _5324 + _5341;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _5358 = mix(_5341, _5324, vec4(_3430.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _5358 = mix(_5341, _5324, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _5358 = mix(_5341, _5324, vec4(_5160.w));
                                        }
                                        else
                                        {
                                            _5358 = _5160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5204 = vec4(_5275.xyz, _5358.w);
        }
        else
        {
            _5204 = _5160;
        }
        if (STAGES > 1)
        {
            int _5421 = S1_COLOR_ARG1 & 15;
            vec4 _5418;
            if (_5421 == 0)
            {
                _5418 = _5160;
            }
            else
            {
                if (_5421 == 2)
                {
                    _5418 = _3508;
                }
                else
                {
                    if (_5421 == 3)
                    {
                        _5418 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5418 = _5204;
                    }
                }
            }
            int _5438 = S1_COLOR_ARG2 & 15;
            vec4 _5435;
            if (_5438 == 0)
            {
                _5435 = _5160;
            }
            else
            {
                if (_5438 == 2)
                {
                    _5435 = _3508;
                }
                else
                {
                    if (_5438 == 3)
                    {
                        _5435 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5435 = _5204;
                    }
                }
            }
            vec4 _5452;
            if (S1_COLOR_OP == 2)
            {
                _5452 = _5418;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _5452 = _5435;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _5452 = _5418 * _5435;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _5452 = (_5418 * _5435) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _5452 = _5418 + _5435;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _5452 = mix(_5435, _5418, vec4(_3508.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _5452 = mix(_5435, _5418, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _5452 = mix(_5435, _5418, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5452 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5504 = S1_ALPHA_ARG1 & 15;
            vec4 _5501;
            if (_5504 == 0)
            {
                _5501 = _5160;
            }
            else
            {
                if (_5504 == 2)
                {
                    _5501 = _3508;
                }
                else
                {
                    if (_5504 == 3)
                    {
                        _5501 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5501 = _5204;
                    }
                }
            }
            int _5521 = S1_ALPHA_ARG2 & 15;
            vec4 _5518;
            if (_5521 == 0)
            {
                _5518 = _5160;
            }
            else
            {
                if (_5521 == 2)
                {
                    _5518 = _3508;
                }
                else
                {
                    if (_5521 == 3)
                    {
                        _5518 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5518 = _5204;
                    }
                }
            }
            vec4 _5535;
            if (S1_ALPHA_OP == 2)
            {
                _5535 = _5501;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _5535 = _5518;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _5535 = _5501 * _5518;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _5535 = (_5501 * _5518) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _5535 = _5501 + _5518;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _5535 = mix(_5518, _5501, vec4(_3508.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _5535 = mix(_5518, _5501, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _5535 = mix(_5518, _5501, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5535 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5204 = vec4(_5452.xyz, _5535.w);
        }
        if (STAGES > 2)
        {
            int _5598 = S2_COLOR_ARG1 & 15;
            vec4 _5595;
            if (_5598 == 0)
            {
                _5595 = _5160;
            }
            else
            {
                if (_5598 == 2)
                {
                    _5595 = _3586;
                }
                else
                {
                    if (_5598 == 3)
                    {
                        _5595 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5595 = _5204;
                    }
                }
            }
            int _5615 = S2_COLOR_ARG2 & 15;
            vec4 _5612;
            if (_5615 == 0)
            {
                _5612 = _5160;
            }
            else
            {
                if (_5615 == 2)
                {
                    _5612 = _3586;
                }
                else
                {
                    if (_5615 == 3)
                    {
                        _5612 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5612 = _5204;
                    }
                }
            }
            vec4 _5629;
            if (S2_COLOR_OP == 2)
            {
                _5629 = _5595;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _5629 = _5612;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _5629 = _5595 * _5612;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _5629 = (_5595 * _5612) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _5629 = _5595 + _5612;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _5629 = mix(_5612, _5595, vec4(_3586.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _5629 = mix(_5612, _5595, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _5629 = mix(_5612, _5595, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5629 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5681 = S2_ALPHA_ARG1 & 15;
            vec4 _5678;
            if (_5681 == 0)
            {
                _5678 = _5160;
            }
            else
            {
                if (_5681 == 2)
                {
                    _5678 = _3586;
                }
                else
                {
                    if (_5681 == 3)
                    {
                        _5678 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5678 = _5204;
                    }
                }
            }
            int _5698 = S2_ALPHA_ARG2 & 15;
            vec4 _5695;
            if (_5698 == 0)
            {
                _5695 = _5160;
            }
            else
            {
                if (_5698 == 2)
                {
                    _5695 = _3586;
                }
                else
                {
                    if (_5698 == 3)
                    {
                        _5695 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5695 = _5204;
                    }
                }
            }
            vec4 _5712;
            if (S2_ALPHA_OP == 2)
            {
                _5712 = _5678;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _5712 = _5695;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _5712 = _5678 * _5695;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _5712 = (_5678 * _5695) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _5712 = _5678 + _5695;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _5712 = mix(_5695, _5678, vec4(_3586.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _5712 = mix(_5695, _5678, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _5712 = mix(_5695, _5678, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5712 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5204 = vec4(_5629.xyz, _5712.w);
        }
        if (STAGES > 3)
        {
            int _5775 = S3_COLOR_ARG1 & 15;
            vec4 _5772;
            if (_5775 == 0)
            {
                _5772 = _5160;
            }
            else
            {
                if (_5775 == 2)
                {
                    _5772 = _3664;
                }
                else
                {
                    if (_5775 == 3)
                    {
                        _5772 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5772 = _5204;
                    }
                }
            }
            int _5792 = S3_COLOR_ARG2 & 15;
            vec4 _5789;
            if (_5792 == 0)
            {
                _5789 = _5160;
            }
            else
            {
                if (_5792 == 2)
                {
                    _5789 = _3664;
                }
                else
                {
                    if (_5792 == 3)
                    {
                        _5789 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5789 = _5204;
                    }
                }
            }
            vec4 _5806;
            if (S3_COLOR_OP == 2)
            {
                _5806 = _5772;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _5806 = _5789;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _5806 = _5772 * _5789;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _5806 = (_5772 * _5789) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _5806 = _5772 + _5789;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _5806 = mix(_5789, _5772, vec4(_3664.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _5806 = mix(_5789, _5772, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _5806 = mix(_5789, _5772, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5806 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5858 = S3_ALPHA_ARG1 & 15;
            vec4 _5855;
            if (_5858 == 0)
            {
                _5855 = _5160;
            }
            else
            {
                if (_5858 == 2)
                {
                    _5855 = _3664;
                }
                else
                {
                    if (_5858 == 3)
                    {
                        _5855 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5855 = _5204;
                    }
                }
            }
            int _5875 = S3_ALPHA_ARG2 & 15;
            vec4 _5872;
            if (_5875 == 0)
            {
                _5872 = _5160;
            }
            else
            {
                if (_5875 == 2)
                {
                    _5872 = _3664;
                }
                else
                {
                    if (_5875 == 3)
                    {
                        _5872 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5872 = _5204;
                    }
                }
            }
            vec4 _5889;
            if (S3_ALPHA_OP == 2)
            {
                _5889 = _5855;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5889 = _5872;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5889 = _5855 * _5872;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5889 = (_5855 * _5872) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5889 = _5855 + _5872;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5889 = mix(_5872, _5855, vec4(_3664.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5889 = mix(_5872, _5855, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5889 = mix(_5872, _5855, vec4(_5204.w));
                                        }
                                        else
                                        {
                                            _5889 = _5204;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _5204 = vec4(_5806.xyz, _5889.w);
        }
        _8459 = _5204;
    }
    if (ALPHA_TEST != 0)
    {
        if (_8457.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _8464 = _8457;
    vec4 _8465 = _8458;
    vec4 _8466 = _8459;
    vec4 _5939;
    do
    {
        float _6088;
        if (vView.w != 0.0)
        {
            _6088 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _6088 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _6113 = clamp(_8464.xyz, vec3(0.0), vec3(1.0));
            vec3 _5961 = _6113 * clamp(_8464.w, 0.0, 1.0);
            vec3 _6119 = abs(_5961);
            vec3 _6121 = _6119 * vec3(0.077399380505084991455078125);
            vec3 _6126 = pow((_6119 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6114;
            if (_6119.x <= 0.040449999272823333740234375)
            {
                _6114 = _6121.x;
            }
            else
            {
                _6114 = _6126.x;
            }
            float _6115;
            if (_6119.y <= 0.040449999272823333740234375)
            {
                _6115 = _6121.y;
            }
            else
            {
                _6115 = _6126.y;
            }
            float _6116;
            if (_6119.z <= 0.040449999272823333740234375)
            {
                _6116 = _6121.z;
            }
            else
            {
                _6116 = _6126.z;
            }
            vec3 _6161 = abs(_6113);
            vec3 _6163 = _6161 * vec3(0.077399380505084991455078125);
            vec3 _6168 = pow((_6161 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6156;
            if (_6161.x <= 0.040449999272823333740234375)
            {
                _6156 = _6163.x;
            }
            else
            {
                _6156 = _6168.x;
            }
            float _6157;
            if (_6161.y <= 0.040449999272823333740234375)
            {
                _6157 = _6163.y;
            }
            else
            {
                _6157 = _6168.y;
            }
            float _6158;
            if (_6161.z <= 0.040449999272823333740234375)
            {
                _6158 = _6163.z;
            }
            else
            {
                _6158 = _6168.z;
            }
            _5939 = vec4(min((vec3(ivec3(sign(_5961))) * vec3(_6114, _6115, _6116)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_6113))) * vec3(_6156, _6157, _6158)) * _6088, 1.0);
            break;
        }
        vec3 _6200 = clamp(_8464.xyz, vec3(0.0), vec3(1.0));
        vec3 _6206 = abs(_6200);
        vec3 _6208 = _6206 * vec3(0.077399380505084991455078125);
        vec3 _6213 = pow((_6206 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _6201;
        if (_6206.x <= 0.040449999272823333740234375)
        {
            _6201 = _6208.x;
        }
        else
        {
            _6201 = _6213.x;
        }
        float _6202;
        if (_6206.y <= 0.040449999272823333740234375)
        {
            _6202 = _6208.y;
        }
        else
        {
            _6202 = _6213.y;
        }
        float _6203;
        if (_6206.z <= 0.040449999272823333740234375)
        {
            _6203 = _6208.z;
        }
        else
        {
            _6203 = _6213.z;
        }
        vec3 _6242 = vec3(ivec3(sign(_6200))) * vec3(_6201, _6202, _6203);
        vec3 _5940;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _6245 = clamp(_8465.xyz, vec3(0.0), vec3(1.0));
            vec3 _6251 = abs(_6245);
            vec3 _6253 = _6251 * vec3(0.077399380505084991455078125);
            vec3 _6258 = pow((_6251 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6246;
            if (_6251.x <= 0.040449999272823333740234375)
            {
                _6246 = _6253.x;
            }
            else
            {
                _6246 = _6258.x;
            }
            float _6247;
            if (_6251.y <= 0.040449999272823333740234375)
            {
                _6247 = _6253.y;
            }
            else
            {
                _6247 = _6258.y;
            }
            float _6248;
            if (_6251.z <= 0.040449999272823333740234375)
            {
                _6248 = _6253.z;
            }
            else
            {
                _6248 = _6258.z;
            }
            vec3 _6287 = vec3(ivec3(sign(_6245))) * vec3(_6246, _6247, _6248);
            vec3 _5989 = normalize(-vView.xyz);
            float _5993 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _5941 = vec3(0.0);
            vec3 _5942 = vec3(0.0);
            float _5943 = 1.0;
            int _5944 = 0;
            vec3 _6290 = clamp(_8466.xyz, vec3(0.0), vec3(1.0));
            vec3 _6296 = abs(_6290);
            vec3 _6298 = _6296 * vec3(0.077399380505084991455078125);
            vec3 _6303 = pow((_6296 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _6291;
            if (_6296.x <= 0.040449999272823333740234375)
            {
                _6291 = _6298.x;
            }
            else
            {
                _6291 = _6303.x;
            }
            float _6292;
            if (_6296.y <= 0.040449999272823333740234375)
            {
                _6292 = _6298.y;
            }
            else
            {
                _6292 = _6303.y;
            }
            float _6293;
            if (_6296.z <= 0.040449999272823333740234375)
            {
                _6293 = _6298.z;
            }
            else
            {
                _6293 = _6303.z;
            }
            vec3 _6332 = vec3(ivec3(sign(_6290))) * vec3(_6291, _6292, _6293);
            float _5945;
            float _6347;
            bool _6351;
            float _6352;
            float _6502;
            bool _6503;
            float _6532;
            bool _6545;
            bool _6547;
            float _6548;
            float _6640;
            bool _6659;
            int _6660;
            float _6661;
            float _6746;
            bool _6747;
            float _6791;
            bool _6792;
            float _6821;
            bool _6862;
            int _6863;
            float _6864;
            float _6949;
            bool _6950;
            float _6994;
            bool _6995;
            float _7024;
            float _7066;
            float _7083;
            bool _7084;
            float _7184;
            float _7206;
            float _7228;
            float _7250;
            float _7272;
            vec4 _7293;
            vec4 _7294;
            vec4 _7295;
            vec4 _7296;
            float _7495;
            float _7569;
            float _7591;
            float _7613;
            float _7630;
            bool _7631;
            float _7731;
            float _7753;
            float _7775;
            float _7797;
            float _7819;
            vec4 _7840;
            vec4 _7841;
            vec4 _7842;
            vec4 _7843;
            float _8042;
            float _8116;
            float _8138;
            float _8160;
            float _8161;
            vec3 _8162;
            vec2 _8378;
            float _8379;
            int _8380;
            float _8381;
            float _8382;
            vec2 _8405;
            float _8406;
            int _8407;
            float _8408;
            float _8409;
            vec4 _8474;
            float _8475;
            float _8476;
            vec4 _8495;
            float _8496;
            float _8497;
            for (;;)
            {
                if (!(_5944 < 10))
                {
                    break;
                }
                if (_5944 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_5944].shadow.x > 0.5)
                {
                    do
                    {
                        int _6360 = int(SceneLights_1.gObjectLights.data[_5944].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_5944].shadow.y <= 0.0)
                        {
                            _6347 = 1.0;
                            break;
                        }
                        float _6350 = 0.0;
                        if (_6360 == 16)
                        {
                            _6544 = false;
                            do
                            {
                                int _6556 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _6350 = 0.0;
                                int _6546 = 0;
                                for (;;)
                                {
                                    bool _6564_ladder_break = false;
                                    do
                                    {
                                        if (!(_6546 < 4))
                                        {
                                            _6564_ladder_break = true;
                                            break;
                                        }
                                        if (_6546 >= _6556)
                                        {
                                            _6564_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _6640 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_6546].xyz);
                                        }
                                        else
                                        {
                                            _6640 = vView.z;
                                        }
                                        if (_6640 > DeferredShadows_1.gCascadeSplit[_6546])
                                        {
                                            _6547 = true;
                                        }
                                        else
                                        {
                                            int _6668 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _6747 = true;
                                                }
                                                else
                                                {
                                                    _6747 = DeferredShadows_1.gCascadeTexel[_6546] <= 0.0;
                                                }
                                                if (_6747)
                                                {
                                                    _6746 = 1.0;
                                                    break;
                                                }
                                                _6746 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6546]);
                                                break;
                                            } while(false);
                                            if (_6668 >= 3)
                                            {
                                                _6659 = _6668 <= 5;
                                            }
                                            else
                                            {
                                                _6659 = false;
                                            }
                                            if (_6659)
                                            {
                                                _6660 = clamp(int(floor((((float(3 + (2 * (_6668 - 3))) * _6746) - 1.0) * 0.5) + 0.5)), 1, _6668 + (-2)) + 2;
                                                _6661 = 1.0;
                                            }
                                            else
                                            {
                                                _6660 = _6668;
                                                _6661 = _6746;
                                            }
                                            do
                                            {
                                                if (_6660 == 1)
                                                {
                                                    _6791 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_6660 == 2)
                                                {
                                                    _6792 = true;
                                                }
                                                else
                                                {
                                                    _6792 = _6660 == 6;
                                                }
                                                if (_6792)
                                                {
                                                    _6791 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_6660 >= 3)
                                                {
                                                    _6792 = _6660 <= 5;
                                                }
                                                else
                                                {
                                                    _6792 = false;
                                                }
                                                if (_6792)
                                                {
                                                    _6791 = float(_6660 - 3) + 1.5;
                                                    break;
                                                }
                                                _6791 = 0.0;
                                                break;
                                            } while(false);
                                            float _6684 = _6661;
                                            float _6685 = _6791 * _6684;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _6821 = max(1.0, _6685);
                                            }
                                            else
                                            {
                                                _6821 = 1.0;
                                            }
                                            vec3 _6693 = vView.xyz + (_2867 * ((SceneLights_1.gObjectLights.data[_5944].shadow.z * _6821) * DeferredShadows_1.gCascadeTexel[_6546]));
                                            int _6835 = _6546 * 4;
                                            vec3 _6861 = (((DeferredShadows_1.gCascadeMatrix.data[_6835].xyz * _6693.x) + (DeferredShadows_1.gCascadeMatrix.data[_6835 + 1].xyz * _6693.y)) + (DeferredShadows_1.gCascadeMatrix.data[_6835 + 2].xyz * _6693.z)) + DeferredShadows_1.gCascadeMatrix.data[_6835 + 3].xyz;
                                            float _6699 = (_6685 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _6700 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _6702 = 1.0 - _6700;
                                            float _6705 = _6861.z;
                                            _8474 = vec4(_6700, _6700, _6702, _6702);
                                            _8475 = float(_6546);
                                            _8476 = _6705;
                                            _8378 = _6861.xy;
                                            _8379 = DeferredShadows_1.gCascadeParams.z * _6661;
                                            _8380 = _6660;
                                            _8381 = DeferredShadows_1.gCascadePcf.y;
                                            if (_6705 >= 1.0)
                                            {
                                                _6661 = 1.0;
                                            }
                                            else
                                            {
                                                _6661 = -1.0;
                                            }
                                            _8382 = _6661;
                                            float _6723 = _6861.x;
                                            if (_6723 < _6699)
                                            {
                                                _6659 = true;
                                            }
                                            else
                                            {
                                                _6659 = _6861.y < _6699;
                                            }
                                            if (_6659)
                                            {
                                                _6659 = true;
                                            }
                                            else
                                            {
                                                _6659 = _6723 > (1.0 - _6699);
                                            }
                                            if (_6659)
                                            {
                                                _6659 = true;
                                            }
                                            else
                                            {
                                                _6659 = _6861.y > (1.0 - _6699);
                                            }
                                            _6547 = !(!_6659);
                                        }
                                        if (_6547)
                                        {
                                            break;
                                        }
                                        _8495 = _8474;
                                        _8496 = _8475;
                                        _8497 = _8476;
                                        _8405 = _8378;
                                        _8406 = _8379;
                                        _8407 = _8380;
                                        _8408 = _8381;
                                        _8409 = _8382;
                                        if (_6546 > 0)
                                        {
                                            _6548 = DeferredShadows_1.gCascadeSplit[_6546 - 1];
                                        }
                                        else
                                        {
                                            _6548 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _6605 = (DeferredShadows_1.gCascadeSplit[_6546] - _6548) * DeferredShadows_1.gCascadeParams.y;
                                        if (_6605 > 0.0)
                                        {
                                            _6548 = clamp((_6640 - (DeferredShadows_1.gCascadeSplit[_6546] - _6605)) / _6605, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _6548 = 0.0;
                                        }
                                        _6350 = _6548;
                                        if (_6548 > 0.0)
                                        {
                                            if ((_6546 + 1) >= _6556)
                                            {
                                                _8409 = 1.0;
                                            }
                                            else
                                            {
                                                int _6622 = _6546 + 1;
                                                int _6871 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _6950 = true;
                                                    }
                                                    else
                                                    {
                                                        _6950 = DeferredShadows_1.gCascadeTexel[_6622] <= 0.0;
                                                    }
                                                    if (_6950)
                                                    {
                                                        _6949 = 1.0;
                                                        break;
                                                    }
                                                    _6949 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_6622]);
                                                    break;
                                                } while(false);
                                                if (_6871 >= 3)
                                                {
                                                    _6862 = _6871 <= 5;
                                                }
                                                else
                                                {
                                                    _6862 = false;
                                                }
                                                if (_6862)
                                                {
                                                    _6863 = clamp(int(floor((((float(3 + (2 * (_6871 - 3))) * _6949) - 1.0) * 0.5) + 0.5)), 1, _6871 + (-2)) + 2;
                                                    _6864 = 1.0;
                                                }
                                                else
                                                {
                                                    _6863 = _6871;
                                                    _6864 = _6949;
                                                }
                                                do
                                                {
                                                    if (_6863 == 1)
                                                    {
                                                        _6994 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_6863 == 2)
                                                    {
                                                        _6995 = true;
                                                    }
                                                    else
                                                    {
                                                        _6995 = _6863 == 6;
                                                    }
                                                    if (_6995)
                                                    {
                                                        _6994 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_6863 >= 3)
                                                    {
                                                        _6995 = _6863 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _6995 = false;
                                                    }
                                                    if (_6995)
                                                    {
                                                        _6994 = float(_6863 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _6994 = 0.0;
                                                    break;
                                                } while(false);
                                                float _6887 = _6864;
                                                float _6888 = _6994 * _6887;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _7024 = max(1.0, _6888);
                                                }
                                                else
                                                {
                                                    _7024 = 1.0;
                                                }
                                                vec3 _6896 = vView.xyz + (_2867 * ((SceneLights_1.gObjectLights.data[_5944].shadow.z * _7024) * DeferredShadows_1.gCascadeTexel[_6622]));
                                                int _7038 = _6622 * 4;
                                                vec3 _7064 = (((DeferredShadows_1.gCascadeMatrix.data[_7038].xyz * _6896.x) + (DeferredShadows_1.gCascadeMatrix.data[_7038 + 1].xyz * _6896.y)) + (DeferredShadows_1.gCascadeMatrix.data[_7038 + 2].xyz * _6896.z)) + DeferredShadows_1.gCascadeMatrix.data[_7038 + 3].xyz;
                                                float _6902 = (_6888 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _6903 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _6905 = 1.0 - _6903;
                                                float _6908 = _7064.z;
                                                _8495 = vec4(_6903, _6903, _6905, _6905);
                                                _8496 = float(_6622);
                                                _8497 = _6908;
                                                _8405 = _7064.xy;
                                                _8406 = DeferredShadows_1.gCascadeParams.z * _6864;
                                                _8407 = _6863;
                                                _8408 = DeferredShadows_1.gCascadePcf.y;
                                                if (_6908 >= 1.0)
                                                {
                                                    _6864 = 1.0;
                                                }
                                                else
                                                {
                                                    _6864 = -1.0;
                                                }
                                                _8409 = _6864;
                                                float _6926 = _7064.x;
                                                if (_6926 < _6902)
                                                {
                                                    _6862 = true;
                                                }
                                                else
                                                {
                                                    _6862 = _7064.y < _6902;
                                                }
                                                if (_6862)
                                                {
                                                    _6862 = true;
                                                }
                                                else
                                                {
                                                    _6862 = _6926 > (1.0 - _6902);
                                                }
                                                if (_6862)
                                                {
                                                    _6862 = true;
                                                }
                                                else
                                                {
                                                    _6862 = _7064.y > (1.0 - _6902);
                                                }
                                                if (!(!_6862))
                                                {
                                                    _6350 = 0.0;
                                                }
                                            }
                                        }
                                        _6544 = true;
                                        _6545 = true;
                                        _6564_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_6564_ladder_break)
                                    {
                                        break;
                                    }
                                    _6546++;
                                    continue;
                                }
                                if (_6544)
                                {
                                    break;
                                }
                                _6544 = true;
                                _6545 = false;
                                break;
                            } while(false);
                            if (!_6545)
                            {
                                _6347 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_6360 < 0)
                            {
                                _6351 = true;
                            }
                            else
                            {
                                _6351 = _6360 >= 16;
                            }
                            if (_6351)
                            {
                                _6347 = 1.0;
                                break;
                            }
                            int _6379 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_6379 == 1)
                                {
                                    _6502 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_6379 == 2)
                                {
                                    _6503 = true;
                                }
                                else
                                {
                                    _6503 = _6379 == 6;
                                }
                                if (_6503)
                                {
                                    _6502 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_6379 >= 3)
                                {
                                    _6503 = _6379 <= 5;
                                }
                                else
                                {
                                    _6503 = false;
                                }
                                if (_6503)
                                {
                                    _6502 = float(_6379 - 3) + 1.5;
                                    break;
                                }
                                _6502 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _6532 = max(1.0, _6502);
                            }
                            else
                            {
                                _6532 = 1.0;
                            }
                            vec3 _6392 = vView.xyz + (_2867 * ((SceneLights_1.gObjectLights.data[_5944].shadow.z * _6532) * length(SceneLights_1.gObjectLights.data[_5944].position.xyz - vView.xyz)));
                            int _6393 = _6360 * 4;
                            vec4 _6415 = (((DeferredShadows_1.gShadowMatrix.data[_6393] * _6392.x) + (DeferredShadows_1.gShadowMatrix.data[_6393 + 1] * _6392.y)) + (DeferredShadows_1.gShadowMatrix.data[_6393 + 2] * _6392.z)) + DeferredShadows_1.gShadowMatrix.data[_6393 + 3];
                            float _6416 = _6415.w;
                            if (_6416 <= 0.0)
                            {
                                _6347 = 1.0;
                                break;
                            }
                            vec3 _6422 = _6415.xyz / vec3(_6416);
                            float _6427 = _6422.z;
                            if (_6427 >= 1.0)
                            {
                                _6351 = true;
                            }
                            else
                            {
                                _6351 = _6422.x < DeferredShadows_1.gShadowRect.data[_6360].x;
                            }
                            if (_6351)
                            {
                                _6351 = true;
                            }
                            else
                            {
                                _6351 = _6422.y < DeferredShadows_1.gShadowRect.data[_6360].y;
                            }
                            if (_6351)
                            {
                                _6351 = true;
                            }
                            else
                            {
                                _6351 = _6422.x > DeferredShadows_1.gShadowRect.data[_6360].z;
                            }
                            if (_6351)
                            {
                                _6351 = true;
                            }
                            else
                            {
                                _6351 = _6422.y > DeferredShadows_1.gShadowRect.data[_6360].w;
                            }
                            if (_6351)
                            {
                                _6347 = 1.0;
                                break;
                            }
                            float _6461 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _6469 = vec4(DeferredShadows_1.gShadowRect.data[_6360].xy + vec2(_6461), DeferredShadows_1.gShadowRect.data[_6360].zw - vec2(_6461));
                            _8474 = _6469;
                            _8475 = -1.0;
                            _8476 = _6427;
                            vec2 _6472 = _6422.xy;
                            _8378 = _6472;
                            _8379 = DeferredShadows_1.gShadowParams.x;
                            _8380 = _6379;
                            _8381 = DeferredShadows_1.gShadowParams.z;
                            _8382 = -1.0;
                            _8495 = _6469;
                            _8496 = -1.0;
                            _8497 = _6427;
                            _8405 = _6472;
                            _8406 = DeferredShadows_1.gShadowParams.x;
                            _8407 = _6379;
                            _8408 = DeferredShadows_1.gShadowParams.z;
                            _8409 = -1.0;
                        }
                        do
                        {
                            if (_8382 >= 0.0)
                            {
                                _7066 = _8382;
                                break;
                            }
                            do
                            {
                                if (_8380 == 1)
                                {
                                    float _7093 = _8381 * _8379;
                                    float _7094 = _7093 * 0.5;
                                    float _7095 = _7093 * (-0.5);
                                    do
                                    {
                                        vec2 _7191 = clamp(_8378 + vec2(_7095), _8474.xy, _8474.zw);
                                        if (_8475 < 0.0)
                                        {
                                            _7184 = texture(tex8, vec3(_7191, _8476));
                                            break;
                                        }
                                        _7184 = texture(tex9, vec4(vec3(_7191, _8475), _8476));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7213 = clamp(_8378 + vec2(_7094, _7095), _8474.xy, _8474.zw);
                                        if (_8475 < 0.0)
                                        {
                                            _7206 = texture(tex8, vec3(_7213, _8476));
                                            break;
                                        }
                                        _7206 = texture(tex9, vec4(vec3(_7213, _8475), _8476));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7235 = clamp(_8378 + vec2(_7095, _7094), _8474.xy, _8474.zw);
                                        if (_8475 < 0.0)
                                        {
                                            _7228 = texture(tex8, vec3(_7235, _8476));
                                            break;
                                        }
                                        _7228 = texture(tex9, vec4(vec3(_7235, _8475), _8476));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _7257 = clamp(_8378 + vec2(_7094), _8474.xy, _8474.zw);
                                        if (_8475 < 0.0)
                                        {
                                            _7250 = texture(tex8, vec3(_7257, _8476));
                                            break;
                                        }
                                        _7250 = texture(tex9, vec4(vec3(_7257, _8475), _8476));
                                        break;
                                    } while(false);
                                    _7083 = (((_7184 + _7206) + _7228) + _7250) * 0.25;
                                    break;
                                }
                                if (_8380 == 2)
                                {
                                    int _7085 = -1;
                                    float _7086 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7085 <= 1))
                                        {
                                            break;
                                        }
                                        int _7087 = -1;
                                        for (;;)
                                        {
                                            if (!(_7087 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _7279 = clamp(_8378 + (vec2(float(_7087), float(_7085)) * (_8381 * _8379)), _8474.xy, _8474.zw);
                                                if (_8475 < 0.0)
                                                {
                                                    _7272 = texture(tex8, vec3(_7279, _8476));
                                                    break;
                                                }
                                                _7272 = texture(tex9, vec4(vec3(_7279, _8475), _8476));
                                                break;
                                            } while(false);
                                            _7087++;
                                            _7086 += _7272;
                                            continue;
                                        }
                                        _7085++;
                                        continue;
                                    }
                                    _7083 = _7086 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_8380 >= 3)
                                {
                                    _7084 = _8380 <= 5;
                                }
                                else
                                {
                                    _7084 = false;
                                }
                                if (_7084)
                                {
                                    int _7166 = 3 + (2 * (_8380 - 3));
                                    vec2 _7305 = (_8378 / vec2(_8379)) + vec2(0.5);
                                    vec2 _7306 = floor(_7305);
                                    vec2 _7307 = _7305 - _7306;
                                    vec2 _7310 = (_7306 - vec2(0.5)) * _8379;
                                    float _7311 = _7307.x;
                                    if (_7166 == 3)
                                    {
                                        float _7426 = 2.0 * _7311;
                                        float _7427 = 3.0 - _7426;
                                        float _7428 = 1.0 + _7426;
                                        _7293 = vec4(_7427, _7428, 0.0, 0.0);
                                        _7294 = vec4(((2.0 - _7311) / _7427) - 1.0, (_7311 / _7428) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7166 == 5)
                                        {
                                            float _7411 = 3.0 * _7311;
                                            float _7412 = 4.0 - _7411;
                                            float _7413 = 1.0 + _7411;
                                            _7293 = vec4(_7412, 7.0, _7413, 0.0);
                                            _7294 = vec4(((3.0 - (2.0 * _7311)) / _7412) - 2.0, (3.0 + _7311) * 0.14285714924335479736328125, (_7311 / _7413) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7385 = 5.0 * _7311;
                                            float _7386 = _7385 - 6.0;
                                            float _7387 = 11.0 * _7311;
                                            float _7388 = _7387 - 28.0;
                                            float _7390 = (-17.0) - _7387;
                                            float _7392 = (-1.0) - _7385;
                                            _7293 = vec4(_7386, _7388, _7390, _7392);
                                            float _7394 = 4.0 * _7311;
                                            _7294 = vec4(((_7394 - 5.0) / _7386) - 3.0, ((_7394 - 16.0) / _7388) - 1.0, (((-5.0) - (7.0 * _7311)) / _7390) + 1.0, ((-_7311) / _7392) + 3.0);
                                        }
                                    }
                                    float _7313 = _7307.y;
                                    if (_7166 == 3)
                                    {
                                        float _7483 = 2.0 * _7313;
                                        float _7484 = 3.0 - _7483;
                                        float _7485 = 1.0 + _7483;
                                        _7295 = vec4(_7484, _7485, 0.0, 0.0);
                                        _7296 = vec4(((2.0 - _7313) / _7484) - 1.0, (_7313 / _7485) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_7166 == 5)
                                        {
                                            float _7468 = 3.0 * _7313;
                                            float _7469 = 4.0 - _7468;
                                            float _7470 = 1.0 + _7468;
                                            _7295 = vec4(_7469, 7.0, _7470, 0.0);
                                            _7296 = vec4(((3.0 - (2.0 * _7313)) / _7469) - 2.0, (3.0 + _7313) * 0.14285714924335479736328125, (_7313 / _7470) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _7442 = 5.0 * _7313;
                                            float _7443 = _7442 - 6.0;
                                            float _7444 = 11.0 * _7313;
                                            float _7445 = _7444 - 28.0;
                                            float _7447 = (-17.0) - _7444;
                                            float _7449 = (-1.0) - _7442;
                                            _7295 = vec4(_7443, _7445, _7447, _7449);
                                            float _7451 = 4.0 * _7313;
                                            _7296 = vec4(((_7451 - 5.0) / _7443) - 3.0, ((_7451 - 16.0) / _7445) - 1.0, (((-5.0) - (7.0 * _7313)) / _7447) + 1.0, ((-_7313) / _7449) + 3.0);
                                        }
                                    }
                                    int _7316 = (_7166 / 2) + 1;
                                    int _7297 = 0;
                                    float _7298 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_7297 < 4))
                                        {
                                            break;
                                        }
                                        if (_7297 >= _7316)
                                        {
                                            break;
                                        }
                                        int _7299 = 0;
                                        for (;;)
                                        {
                                            if (!(_7299 < 4))
                                            {
                                                break;
                                            }
                                            if (_7299 >= _7316)
                                            {
                                                break;
                                            }
                                            int _7341 = _7299;
                                            do
                                            {
                                                vec2 _7502 = clamp(_7310 + (vec2(_7294[_7341], _7296[_7297]) * _8379), _8474.xy, _8474.zw);
                                                if (_8475 < 0.0)
                                                {
                                                    _7495 = texture(tex8, vec3(_7502, _8476));
                                                    break;
                                                }
                                                _7495 = texture(tex9, vec4(vec3(_7502, _8475), _8476));
                                                break;
                                            } while(false);
                                            _7299++;
                                            _7298 += ((_7293[_7341] * _7295[_7297]) * _7495);
                                            continue;
                                        }
                                        _7297++;
                                        continue;
                                    }
                                    _7083 = _7298 / (dot(_7293, vec4(1.0)) * dot(_7295, vec4(1.0)));
                                    break;
                                }
                                if (_8380 == 6)
                                {
                                    int _7176 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _7177 = _8381 * _8379;
                                    float _7521 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _7516 = 0;
                                    float _7517 = 0.0;
                                    float _7522 = float(_7176);
                                    for (;;)
                                    {
                                        if (!(_7516 < 32))
                                        {
                                            break;
                                        }
                                        if (_7516 >= _7176)
                                        {
                                            break;
                                        }
                                        float _7543 = (float(_7516) * 2.3999631404876708984375) + _7521;
                                        do
                                        {
                                            vec2 _7576 = clamp(_8378 + (vec2(cos(_7543), sin(_7543)) * (sqrt((float(_7516) + 0.5) / _7522) * _7177)), _8474.xy, _8474.zw);
                                            if (_8475 < 0.0)
                                            {
                                                _7569 = texture(tex8, vec3(_7576, _8476));
                                                break;
                                            }
                                            _7569 = texture(tex9, vec4(vec3(_7576, _8475), _8476));
                                            break;
                                        } while(false);
                                        _7516++;
                                        _7517 += _7569;
                                        continue;
                                    }
                                    _7083 = _7517 / _7522;
                                    break;
                                }
                                do
                                {
                                    vec2 _7598 = clamp(_8378, _8474.xy, _8474.zw);
                                    if (_8475 < 0.0)
                                    {
                                        _7591 = texture(tex8, vec3(_7598, _8476));
                                        break;
                                    }
                                    _7591 = texture(tex9, vec4(vec3(_7598, _8475), _8476));
                                    break;
                                } while(false);
                                _7083 = _7591;
                                break;
                            } while(false);
                            _7066 = _7083;
                            break;
                        } while(false);
                        if (_6350 > 0.0)
                        {
                            do
                            {
                                if (_8409 >= 0.0)
                                {
                                    _7613 = _8409;
                                    break;
                                }
                                do
                                {
                                    if (_8407 == 1)
                                    {
                                        float _7640 = _8408 * _8406;
                                        float _7641 = _7640 * 0.5;
                                        float _7642 = _7640 * (-0.5);
                                        do
                                        {
                                            vec2 _7738 = clamp(_8405 + vec2(_7642), _8495.xy, _8495.zw);
                                            if (_8496 < 0.0)
                                            {
                                                _7731 = texture(tex8, vec3(_7738, _8497));
                                                break;
                                            }
                                            _7731 = texture(tex9, vec4(vec3(_7738, _8496), _8497));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7760 = clamp(_8405 + vec2(_7641, _7642), _8495.xy, _8495.zw);
                                            if (_8496 < 0.0)
                                            {
                                                _7753 = texture(tex8, vec3(_7760, _8497));
                                                break;
                                            }
                                            _7753 = texture(tex9, vec4(vec3(_7760, _8496), _8497));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7782 = clamp(_8405 + vec2(_7642, _7641), _8495.xy, _8495.zw);
                                            if (_8496 < 0.0)
                                            {
                                                _7775 = texture(tex8, vec3(_7782, _8497));
                                                break;
                                            }
                                            _7775 = texture(tex9, vec4(vec3(_7782, _8496), _8497));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _7804 = clamp(_8405 + vec2(_7641), _8495.xy, _8495.zw);
                                            if (_8496 < 0.0)
                                            {
                                                _7797 = texture(tex8, vec3(_7804, _8497));
                                                break;
                                            }
                                            _7797 = texture(tex9, vec4(vec3(_7804, _8496), _8497));
                                            break;
                                        } while(false);
                                        _7630 = (((_7731 + _7753) + _7775) + _7797) * 0.25;
                                        break;
                                    }
                                    if (_8407 == 2)
                                    {
                                        int _7632 = -1;
                                        float _7633 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7632 <= 1))
                                            {
                                                break;
                                            }
                                            int _7634 = -1;
                                            for (;;)
                                            {
                                                if (!(_7634 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _7826 = clamp(_8405 + (vec2(float(_7634), float(_7632)) * (_8408 * _8406)), _8495.xy, _8495.zw);
                                                    if (_8496 < 0.0)
                                                    {
                                                        _7819 = texture(tex8, vec3(_7826, _8497));
                                                        break;
                                                    }
                                                    _7819 = texture(tex9, vec4(vec3(_7826, _8496), _8497));
                                                    break;
                                                } while(false);
                                                _7634++;
                                                _7633 += _7819;
                                                continue;
                                            }
                                            _7632++;
                                            continue;
                                        }
                                        _7630 = _7633 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_8407 >= 3)
                                    {
                                        _7631 = _8407 <= 5;
                                    }
                                    else
                                    {
                                        _7631 = false;
                                    }
                                    if (_7631)
                                    {
                                        int _7713 = 3 + (2 * (_8407 - 3));
                                        vec2 _7852 = (_8405 / vec2(_8406)) + vec2(0.5);
                                        vec2 _7853 = floor(_7852);
                                        vec2 _7854 = _7852 - _7853;
                                        vec2 _7857 = (_7853 - vec2(0.5)) * _8406;
                                        float _7858 = _7854.x;
                                        if (_7713 == 3)
                                        {
                                            float _7973 = 2.0 * _7858;
                                            float _7974 = 3.0 - _7973;
                                            float _7975 = 1.0 + _7973;
                                            _7840 = vec4(_7974, _7975, 0.0, 0.0);
                                            _7841 = vec4(((2.0 - _7858) / _7974) - 1.0, (_7858 / _7975) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7713 == 5)
                                            {
                                                float _7958 = 3.0 * _7858;
                                                float _7959 = 4.0 - _7958;
                                                float _7960 = 1.0 + _7958;
                                                _7840 = vec4(_7959, 7.0, _7960, 0.0);
                                                _7841 = vec4(((3.0 - (2.0 * _7858)) / _7959) - 2.0, (3.0 + _7858) * 0.14285714924335479736328125, (_7858 / _7960) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7932 = 5.0 * _7858;
                                                float _7933 = _7932 - 6.0;
                                                float _7934 = 11.0 * _7858;
                                                float _7935 = _7934 - 28.0;
                                                float _7937 = (-17.0) - _7934;
                                                float _7939 = (-1.0) - _7932;
                                                _7840 = vec4(_7933, _7935, _7937, _7939);
                                                float _7941 = 4.0 * _7858;
                                                _7841 = vec4(((_7941 - 5.0) / _7933) - 3.0, ((_7941 - 16.0) / _7935) - 1.0, (((-5.0) - (7.0 * _7858)) / _7937) + 1.0, ((-_7858) / _7939) + 3.0);
                                            }
                                        }
                                        float _7860 = _7854.y;
                                        if (_7713 == 3)
                                        {
                                            float _8030 = 2.0 * _7860;
                                            float _8031 = 3.0 - _8030;
                                            float _8032 = 1.0 + _8030;
                                            _7842 = vec4(_8031, _8032, 0.0, 0.0);
                                            _7843 = vec4(((2.0 - _7860) / _8031) - 1.0, (_7860 / _8032) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_7713 == 5)
                                            {
                                                float _8015 = 3.0 * _7860;
                                                float _8016 = 4.0 - _8015;
                                                float _8017 = 1.0 + _8015;
                                                _7842 = vec4(_8016, 7.0, _8017, 0.0);
                                                _7843 = vec4(((3.0 - (2.0 * _7860)) / _8016) - 2.0, (3.0 + _7860) * 0.14285714924335479736328125, (_7860 / _8017) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _7989 = 5.0 * _7860;
                                                float _7990 = _7989 - 6.0;
                                                float _7991 = 11.0 * _7860;
                                                float _7992 = _7991 - 28.0;
                                                float _7994 = (-17.0) - _7991;
                                                float _7996 = (-1.0) - _7989;
                                                _7842 = vec4(_7990, _7992, _7994, _7996);
                                                float _7998 = 4.0 * _7860;
                                                _7843 = vec4(((_7998 - 5.0) / _7990) - 3.0, ((_7998 - 16.0) / _7992) - 1.0, (((-5.0) - (7.0 * _7860)) / _7994) + 1.0, ((-_7860) / _7996) + 3.0);
                                            }
                                        }
                                        int _7863 = (_7713 / 2) + 1;
                                        int _7844 = 0;
                                        float _7845 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_7844 < 4))
                                            {
                                                break;
                                            }
                                            if (_7844 >= _7863)
                                            {
                                                break;
                                            }
                                            int _7846 = 0;
                                            for (;;)
                                            {
                                                if (!(_7846 < 4))
                                                {
                                                    break;
                                                }
                                                if (_7846 >= _7863)
                                                {
                                                    break;
                                                }
                                                int _7888 = _7846;
                                                do
                                                {
                                                    vec2 _8049 = clamp(_7857 + (vec2(_7841[_7888], _7843[_7844]) * _8406), _8495.xy, _8495.zw);
                                                    if (_8496 < 0.0)
                                                    {
                                                        _8042 = texture(tex8, vec3(_8049, _8497));
                                                        break;
                                                    }
                                                    _8042 = texture(tex9, vec4(vec3(_8049, _8496), _8497));
                                                    break;
                                                } while(false);
                                                _7846++;
                                                _7845 += ((_7840[_7888] * _7842[_7844]) * _8042);
                                                continue;
                                            }
                                            _7844++;
                                            continue;
                                        }
                                        _7630 = _7845 / (dot(_7840, vec4(1.0)) * dot(_7842, vec4(1.0)));
                                        break;
                                    }
                                    if (_8407 == 6)
                                    {
                                        int _7723 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _7724 = _8408 * _8406;
                                        float _8068 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _8063 = 0;
                                        float _8064 = 0.0;
                                        float _8069 = float(_7723);
                                        for (;;)
                                        {
                                            if (!(_8063 < 32))
                                            {
                                                break;
                                            }
                                            if (_8063 >= _7723)
                                            {
                                                break;
                                            }
                                            float _8090 = (float(_8063) * 2.3999631404876708984375) + _8068;
                                            do
                                            {
                                                vec2 _8123 = clamp(_8405 + (vec2(cos(_8090), sin(_8090)) * (sqrt((float(_8063) + 0.5) / _8069) * _7724)), _8495.xy, _8495.zw);
                                                if (_8496 < 0.0)
                                                {
                                                    _8116 = texture(tex8, vec3(_8123, _8497));
                                                    break;
                                                }
                                                _8116 = texture(tex9, vec4(vec3(_8123, _8496), _8497));
                                                break;
                                            } while(false);
                                            _8063++;
                                            _8064 += _8116;
                                            continue;
                                        }
                                        _7630 = _8064 / _8069;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _8145 = clamp(_8405, _8495.xy, _8495.zw);
                                        if (_8496 < 0.0)
                                        {
                                            _8138 = texture(tex8, vec3(_8145, _8497));
                                            break;
                                        }
                                        _8138 = texture(tex9, vec4(vec3(_8145, _8496), _8497));
                                        break;
                                    } while(false);
                                    _7630 = _8138;
                                    break;
                                } while(false);
                                _7613 = _7630;
                                break;
                            } while(false);
                            _6352 = mix(_7066, _7613, _6350);
                        }
                        else
                        {
                            _6352 = _7066;
                        }
                        _6347 = mix(1.0, _6352, SceneLights_1.gObjectLights.data[_5944].shadow.y);
                        break;
                    } while(false);
                    _5945 = _6347;
                }
                else
                {
                    _5945 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_5944].shadow.x + 0.5) - 1) == 16)
                {
                    _5943 = _5945;
                }
                do
                {
                    int _8167 = int(SceneLights_1.gObjectLights.data[_5944].color.w);
                    if (_8167 == 3)
                    {
                        _8162 = -SceneLights_1.gObjectLights.data[_5944].direction.xyz;
                        _8160 = 0.0;
                        _8161 = 1.0;
                    }
                    else
                    {
                        vec3 _8172 = SceneLights_1.gObjectLights.data[_5944].position.xyz - vView.xyz;
                        float _8174 = max(length(_8172), 9.9999999747524270787835121154785e-07);
                        if (_8174 >= SceneLights_1.gObjectLights.data[_5944].position.w)
                        {
                            break;
                        }
                        vec3 _8180 = _8172 / vec3(_8174);
                        float _8181 = _8174 / SceneLights_1.gObjectLights.data[_5944].position.w;
                        float _8186 = clamp(1.0 - (((_8181 * _8181) * _8181) * _8181), 0.0, 1.0);
                        float _8198 = (_8186 * _8186) / max((SceneLights_1.gObjectLights.data[_5944].attenuation.x + (SceneLights_1.gObjectLights.data[_5944].attenuation.y * _8174)) + ((SceneLights_1.gObjectLights.data[_5944].attenuation.z * _8174) * _8174), 9.9999999747524270787835121154785e-07);
                        if (_8167 == 2)
                        {
                            float _8240 = dot(-_8180, SceneLights_1.gObjectLights.data[_5944].direction.xyz);
                            if (_8240 <= SceneLights_1.gObjectLights.data[_5944].spot.y)
                            {
                                break;
                            }
                            if (_8240 < SceneLights_1.gObjectLights.data[_5944].spot.x)
                            {
                                _8161 = _8198 * pow(max((_8240 - SceneLights_1.gObjectLights.data[_5944].spot.y) / max(SceneLights_1.gObjectLights.data[_5944].spot.x - SceneLights_1.gObjectLights.data[_5944].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_5944].direction.w);
                            }
                            else
                            {
                                _8161 = _8198;
                            }
                            _8160 = 0.0;
                        }
                        else
                        {
                            if (_8167 == 4)
                            {
                                vec3 _8205 = -_8172;
                                float _8208 = dot(_8205, SceneLights_1.gObjectLights.data[_5944].direction.xyz);
                                if (_8208 <= SceneLights_1.gObjectLights.data[_5944].attenuation.w)
                                {
                                    break;
                                }
                                float _8220 = sqrt(SceneLights_1.gObjectLights.data[_5944].attenuation.w * 0.5);
                                if (_8220 > 0.0)
                                {
                                    _8160 = smoothstep(SceneLights_1.gObjectLights.data[_5944].attenuation.w, SceneLights_1.gObjectLights.data[_5944].attenuation.w + _8220, _8208);
                                }
                                else
                                {
                                    _8160 = 1.0;
                                }
                                float _8228 = dot(_8205, cross(SceneLights_1.gObjectLights.data[_5944].direction.xyz, SceneLights_1.gObjectLights.data[_5944].up.xyz) * SceneLights_1.gObjectLights.data[_5944].up.w) / _8208;
                                float _8230 = dot(_8205, SceneLights_1.gObjectLights.data[_5944].up.xyz) / _8208;
                                float _8311 = SceneLights_1.gObjectLights.data[_5944].beam.y + (SceneLights_1.gObjectLights.data[_5944].beam.w * clamp(_8228 / SceneLights_1.gObjectLights.data[_5944].shape.z, 0.0, 1.0));
                                float _8328 = SceneLights_1.gObjectLights.data[_5944].spot.y / max(abs(_8230 - SceneLights_1.gObjectLights.data[_5944].spot.x), SceneLights_1.gObjectLights.data[_5944].spot.y);
                                float _8232 = _8160;
                                _8160 = max(0.0, SceneLights_1.gObjectLights.data[_5944].direction.w);
                                _8161 = _8198 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5944].shape.x, SceneLights_1.gObjectLights.data[_5944].beam.x, abs(_8228))) * (1.0 - smoothstep(_8311 - SceneLights_1.gObjectLights.data[_5944].spot.w, _8311 + SceneLights_1.gObjectLights.data[_5944].spot.w, _8230))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_5944].shape.y, SceneLights_1.gObjectLights.data[_5944].beam.z, -_8230))) * mix(SceneLights_1.gObjectLights.data[_5944].shape.w, 1.0, _8328 * _8328)) * _8232);
                            }
                            else
                            {
                                _8160 = 0.0;
                                _8161 = _8198;
                            }
                        }
                        _8162 = _8180;
                    }
                    float _8266 = _8161 * _5945;
                    float _8268 = dot(_2867, _8162);
                    float _8273 = (_8268 + _8160) / (1.0 + _8160);
                    if (_8273 <= 0.0)
                    {
                        break;
                    }
                    _5941 += ((SceneLights_1.gObjectLights.data[_5944].color.xyz * _8273) * _8266);
                    if (_8268 <= 0.0)
                    {
                        break;
                    }
                    _5942 += ((SceneLights_1.gObjectLights.data[_5944].color.xyz * pow(max(dot(_2867, normalize(_8162 + _5989)), 0.0), _5993)) * _8266);
                    break;
                } while(false);
                _5944++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _5945 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _5945 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _5940 = max(_6332 - (_6287 * ((1.0 - _5943) * SceneLights_1.gLateParams.y)), vec3(0.0));
            }
            else
            {
                _5940 = _6332;
            }
            _5940 = (_5940 + (max(_6242 - _6287, vec3(0.0)) * min(_5941, vec3(1.0)))) + min(_5942 * _5945, vec3(1.0));
        }
        else
        {
            _5940 = _6242;
        }
        vec3 _8340 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _8342 = _8340 * vec3(0.077399380505084991455078125);
        vec3 _8347 = pow((_8340 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _8335;
        if (_8340.x <= 0.040449999272823333740234375)
        {
            _8335 = _8342.x;
        }
        else
        {
            _8335 = _8347.x;
        }
        float _8336;
        if (_8340.y <= 0.040449999272823333740234375)
        {
            _8336 = _8342.y;
        }
        else
        {
            _8336 = _8347.y;
        }
        float _8337;
        if (_8340.z <= 0.040449999272823333740234375)
        {
            _8337 = _8342.z;
        }
        else
        {
            _8337 = _8347.z;
        }
        _5939 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_8335, _8336, _8337), _5940, vec3(_6088)), _8464.w);
        break;
    } while(false);
    rhi_FragColor = _5939;
}

