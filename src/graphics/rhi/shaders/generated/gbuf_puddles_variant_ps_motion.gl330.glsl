#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_MOTION=1 SCENE_SURFACE=1), не править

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
float _6261;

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

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    vec4 gViewMotion;
} SceneView_1;

layout(std140) uniform ScenePuddles
{
    vec4 gPuddleShape;
    vec4 gPuddleRipple;
} ScenePuddles_1;

uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex2;
uniform sampler2D tex3;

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
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;
layout(location = 4) out vec4 rhi_FragColor4;

void main()
{
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _1973;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1973 = vDiffuse;
    }
    else
    {
        _1973 = SceneMaterial_1.gMatDiffuse;
    }
    bool _2005 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _2006 = STAGES > 0;
    vec4 _1991;
    if (_2006)
    {
        if (S0_TEX != 0)
        {
            vec2 _2217;
            if (S0_UV == 1)
            {
                _2217 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _2217 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _2217 = vUv3;
                    }
                    else
                    {
                        _2217 = vUv0;
                    }
                }
            }
            _1991 = texture(tex0, _2217);
        }
        else
        {
            _1991 = vec4(1.0);
        }
    }
    else
    {
        _1991 = vec4(1.0);
    }
    bool _2018 = STAGES > 1;
    vec4 _1992;
    vec2 _1993;
    if (_2018)
    {
        if (S1_TEX != 0)
        {
            vec2 _2237;
            if (S1_UV == 1)
            {
                _2237 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _2237 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _2237 = vUv3;
                    }
                    else
                    {
                        _2237 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _2257;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _2276 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _2279 = cos(_2276) * SceneMaterial_1.gStageBump.data[0].x;
                        float _2281 = sin(_2276) * SceneMaterial_1.gStageBump.data[0].x;
                        _2257 = vec4(_2279, _2281, -_2281, _2279);
                    }
                    else
                    {
                        _2257 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _2293 = ((_1991.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2295 = _2293.x;
                    float _2298 = _2293.y;
                    _1993 = _2237 + vec2((_2257.x * _2295) + (_2257.z * _2298), (_2257.y * _2295) + (_2257.w * _2298));
                }
                else
                {
                    _1993 = _2237;
                }
            }
            else
            {
                _1993 = _2237;
            }
            _1992 = texture(tex1, _1993);
        }
        else
        {
            _1992 = vec4(1.0);
        }
    }
    else
    {
        _1992 = vec4(1.0);
    }
    bool _2043 = STAGES > 2;
    vec4 _1994;
    if (_2043)
    {
        if (S2_TEX != 0)
        {
            vec2 _2307;
            if (S2_UV == 1)
            {
                _2307 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _2307 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _2307 = vUv3;
                    }
                    else
                    {
                        _2307 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _2327;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _2346 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _2349 = cos(_2346) * SceneMaterial_1.gStageBump.data[1].x;
                        float _2351 = sin(_2346) * SceneMaterial_1.gStageBump.data[1].x;
                        _2327 = vec4(_2349, _2351, -_2351, _2349);
                    }
                    else
                    {
                        _2327 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _2363 = ((_1992.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2365 = _2363.x;
                    float _2368 = _2363.y;
                    _1993 = _2307 + vec2((_2327.x * _2365) + (_2327.z * _2368), (_2327.y * _2365) + (_2327.w * _2368));
                }
                else
                {
                    _1993 = _2307;
                }
            }
            else
            {
                _1993 = _2307;
            }
            _1994 = texture(tex2, _1993);
        }
        else
        {
            _1994 = vec4(1.0);
        }
    }
    else
    {
        _1994 = vec4(1.0);
    }
    bool _2068 = STAGES > 3;
    vec4 _1995;
    if (_2068)
    {
        if (S3_TEX != 0)
        {
            vec2 _2377;
            if (S3_UV == 1)
            {
                _2377 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _2377 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _2377 = vUv3;
                    }
                    else
                    {
                        _2377 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _2397;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2416 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2419 = cos(_2416) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2421 = sin(_2416) * SceneMaterial_1.gStageBump.data[2].x;
                        _2397 = vec4(_2419, _2421, -_2421, _2419);
                    }
                    else
                    {
                        _2397 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2433 = ((_1994.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2435 = _2433.x;
                    float _2438 = _2433.y;
                    _1993 = _2377 + vec2((_2397.x * _2435) + (_2397.z * _2438), (_2397.y * _2435) + (_2397.w * _2438));
                }
                else
                {
                    _1993 = _2377;
                }
            }
            else
            {
                _1993 = _2377;
            }
            _1995 = texture(tex3, _1993);
        }
        else
        {
            _1995 = vec4(1.0);
        }
    }
    else
    {
        _1995 = vec4(1.0);
    }
    if (_2006)
    {
        if (S0_TEX == 2)
        {
            if (_1991.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2018)
    {
        if (S1_TEX == 2)
        {
            if (_1992.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2043)
    {
        if (S2_TEX == 2)
        {
            if (_1994.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2068)
    {
        if (S3_TEX == 2)
        {
            if (_1995.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1996;
    if (_2005)
    {
        _1996 = S0_COLOR_OP != 22;
    }
    else
    {
        _1996 = false;
    }
    vec4 _2447;
    if (_1996)
    {
        vec3 _2496 = clamp(_1991.xyz, vec3(0.0), vec3(1.0));
        vec3 _2464 = _2496 * 12.9200000762939453125;
        vec3 _2468 = (pow(_2496, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2458;
        if (_2496.x <= 0.003130800090730190277099609375)
        {
            _2458 = _2464.x;
        }
        else
        {
            _2458 = _2468.x;
        }
        float _2459;
        if (_2496.y <= 0.003130800090730190277099609375)
        {
            _2459 = _2464.y;
        }
        else
        {
            _2459 = _2468.y;
        }
        float _2460;
        if (_2496.z <= 0.003130800090730190277099609375)
        {
            _2460 = _2464.z;
        }
        else
        {
            _2460 = _2468.z;
        }
        _2447 = vec4(vec3(_2458, _2459, _2460), _1991.w);
    }
    else
    {
        _2447 = _1991;
    }
    bool _2497;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2497 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2497 = false;
    }
    vec4 _2498;
    if (_2497)
    {
        _2498 = vec4(0.0, 0.0, 0.0, _2447.w);
    }
    else
    {
        _2498 = _2447;
    }
    if (_2005)
    {
        _1996 = S1_COLOR_OP != 22;
    }
    else
    {
        _1996 = false;
    }
    vec4 _2525;
    if (_1996)
    {
        vec3 _2574 = clamp(_1992.xyz, vec3(0.0), vec3(1.0));
        vec3 _2542 = _2574 * 12.9200000762939453125;
        vec3 _2546 = (pow(_2574, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2536;
        if (_2574.x <= 0.003130800090730190277099609375)
        {
            _2536 = _2542.x;
        }
        else
        {
            _2536 = _2546.x;
        }
        float _2537;
        if (_2574.y <= 0.003130800090730190277099609375)
        {
            _2537 = _2542.y;
        }
        else
        {
            _2537 = _2546.y;
        }
        float _2538;
        if (_2574.z <= 0.003130800090730190277099609375)
        {
            _2538 = _2542.z;
        }
        else
        {
            _2538 = _2546.z;
        }
        _2525 = vec4(vec3(_2536, _2537, _2538), _1992.w);
    }
    else
    {
        _2525 = _1992;
    }
    bool _2575;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2575 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2575 = false;
    }
    vec4 _2576;
    if (_2575)
    {
        _2576 = vec4(0.0, 0.0, 0.0, _2525.w);
    }
    else
    {
        _2576 = _2525;
    }
    if (_2005)
    {
        _1996 = S2_COLOR_OP != 22;
    }
    else
    {
        _1996 = false;
    }
    vec4 _2603;
    if (_1996)
    {
        vec3 _2652 = clamp(_1994.xyz, vec3(0.0), vec3(1.0));
        vec3 _2620 = _2652 * 12.9200000762939453125;
        vec3 _2624 = (pow(_2652, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2614;
        if (_2652.x <= 0.003130800090730190277099609375)
        {
            _2614 = _2620.x;
        }
        else
        {
            _2614 = _2624.x;
        }
        float _2615;
        if (_2652.y <= 0.003130800090730190277099609375)
        {
            _2615 = _2620.y;
        }
        else
        {
            _2615 = _2624.y;
        }
        float _2616;
        if (_2652.z <= 0.003130800090730190277099609375)
        {
            _2616 = _2620.z;
        }
        else
        {
            _2616 = _2624.z;
        }
        _2603 = vec4(vec3(_2614, _2615, _2616), _1994.w);
    }
    else
    {
        _2603 = _1994;
    }
    bool _2653;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2653 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2653 = false;
    }
    vec4 _2654;
    if (_2653)
    {
        _2654 = vec4(0.0, 0.0, 0.0, _2603.w);
    }
    else
    {
        _2654 = _2603;
    }
    vec4 _2681;
    if (_2005)
    {
        vec3 _2730 = clamp(_1995.xyz, vec3(0.0), vec3(1.0));
        vec3 _2698 = _2730 * 12.9200000762939453125;
        vec3 _2702 = (pow(_2730, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2692;
        if (_2730.x <= 0.003130800090730190277099609375)
        {
            _2692 = _2698.x;
        }
        else
        {
            _2692 = _2702.x;
        }
        float _2693;
        if (_2730.y <= 0.003130800090730190277099609375)
        {
            _2693 = _2698.y;
        }
        else
        {
            _2693 = _2702.y;
        }
        float _2694;
        if (_2730.z <= 0.003130800090730190277099609375)
        {
            _2694 = _2698.z;
        }
        else
        {
            _2694 = _2702.z;
        }
        _2681 = vec4(vec3(_2692, _2693, _2694), _1995.w);
    }
    else
    {
        _2681 = _1995;
    }
    bool _2731;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2731 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2731 = false;
    }
    vec4 _2732;
    if (_2731)
    {
        _2732 = vec4(0.0, 0.0, 0.0, _2681.w);
    }
    else
    {
        _2732 = _2681;
    }
    if (_2018)
    {
        _1996 = S1_TEX != 0;
    }
    else
    {
        _1996 = false;
    }
    if (_1996)
    {
        _1996 = S1_COLOR_OP != 22;
    }
    else
    {
        _1996 = false;
    }
    if (_1996)
    {
        _1996 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _1996 = false;
    }
    vec4 _1997;
    if (_1996)
    {
        vec4 _2760;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _2760 = _1992;
                break;
            }
            bool _2772 = _1992.w > 0.5;
            vec3 _2761;
            if (_2772)
            {
                _2761 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _2761 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _2792 = _2761;
            vec3 _2793 = _1992.xyz * _2792;
            float _2799 = max(max(_2793.x, _2793.y), max(_2793.z, 0.001000000047497451305389404296875));
            vec3 _2806 = _2793 * ((0.800000011920928955078125 * (1.0 - exp(_2799 * (-1.25)))) / _2799);
            if (!_2772)
            {
                _2761 = _2806 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _1992.w) * (1.0 - dot(_2498.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _2761 = _2806;
            }
            _2760 = vec4(_2761 * SceneEnvironment_1.gDialTint.w, _1992.w);
            break;
        } while(false);
        _1997 = _2760;
    }
    else
    {
        _1997 = _2576;
    }
    if (lit)
    {
        _1991 = _1973;
    }
    else
    {
        _1991 = vDiffuse;
    }
    vec4 _2833;
    if (STAGES > 0)
    {
        int _2873 = S0_COLOR_ARG1 & 15;
        vec4 _2870;
        if (_2873 == 0)
        {
            _2870 = _1991;
        }
        else
        {
            if (_2873 == 2)
            {
                _2870 = _2498;
            }
            else
            {
                if (_2873 == 3)
                {
                    _2870 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2870 = _1991;
                }
            }
        }
        int _2890 = S0_COLOR_ARG2 & 15;
        vec4 _2887;
        if (_2890 == 0)
        {
            _2887 = _1991;
        }
        else
        {
            if (_2890 == 2)
            {
                _2887 = _2498;
            }
            else
            {
                if (_2890 == 3)
                {
                    _2887 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2887 = _1991;
                }
            }
        }
        vec4 _2904;
        if (S0_COLOR_OP == 2)
        {
            _2904 = _2870;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2904 = _2887;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2904 = _2870 * _2887;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2904 = (_2870 * _2887) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2904 = _2870 + _2887;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2904 = mix(_2887, _2870, vec4(_2498.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2904 = mix(_2887, _2870, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2904 = mix(_2887, _2870, vec4(_1991.w));
                                    }
                                    else
                                    {
                                        _2904 = _1991;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2956 = S0_ALPHA_ARG1 & 15;
        vec4 _2953;
        if (_2956 == 0)
        {
            _2953 = _1991;
        }
        else
        {
            if (_2956 == 2)
            {
                _2953 = _2498;
            }
            else
            {
                if (_2956 == 3)
                {
                    _2953 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2953 = _1991;
                }
            }
        }
        int _2973 = S0_ALPHA_ARG2 & 15;
        vec4 _2970;
        if (_2973 == 0)
        {
            _2970 = _1991;
        }
        else
        {
            if (_2973 == 2)
            {
                _2970 = _2498;
            }
            else
            {
                if (_2973 == 3)
                {
                    _2970 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2970 = _1991;
                }
            }
        }
        vec4 _2987;
        if (S0_ALPHA_OP == 2)
        {
            _2987 = _2953;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2987 = _2970;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2987 = _2953 * _2970;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2987 = (_2953 * _2970) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2987 = _2953 + _2970;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2987 = mix(_2970, _2953, vec4(_2498.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2987 = mix(_2970, _2953, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2987 = mix(_2970, _2953, vec4(_1991.w));
                                    }
                                    else
                                    {
                                        _2987 = _1991;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2833 = vec4(_2904.xyz, _2987.w);
    }
    else
    {
        _2833 = _1991;
    }
    if (STAGES > 1)
    {
        int _3050 = S1_COLOR_ARG1 & 15;
        vec4 _3047;
        if (_3050 == 0)
        {
            _3047 = _1991;
        }
        else
        {
            if (_3050 == 2)
            {
                _3047 = _1997;
            }
            else
            {
                if (_3050 == 3)
                {
                    _3047 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3047 = _2833;
                }
            }
        }
        int _3067 = S1_COLOR_ARG2 & 15;
        vec4 _3064;
        if (_3067 == 0)
        {
            _3064 = _1991;
        }
        else
        {
            if (_3067 == 2)
            {
                _3064 = _1997;
            }
            else
            {
                if (_3067 == 3)
                {
                    _3064 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3064 = _2833;
                }
            }
        }
        vec4 _3081;
        if (S1_COLOR_OP == 2)
        {
            _3081 = _3047;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3081 = _3064;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3081 = _3047 * _3064;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3081 = (_3047 * _3064) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3081 = _3047 + _3064;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3081 = mix(_3064, _3047, vec4(_1997.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3081 = mix(_3064, _3047, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3081 = mix(_3064, _3047, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3081 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3133 = S1_ALPHA_ARG1 & 15;
        vec4 _3130;
        if (_3133 == 0)
        {
            _3130 = _1991;
        }
        else
        {
            if (_3133 == 2)
            {
                _3130 = _1997;
            }
            else
            {
                if (_3133 == 3)
                {
                    _3130 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3130 = _2833;
                }
            }
        }
        int _3150 = S1_ALPHA_ARG2 & 15;
        vec4 _3147;
        if (_3150 == 0)
        {
            _3147 = _1991;
        }
        else
        {
            if (_3150 == 2)
            {
                _3147 = _1997;
            }
            else
            {
                if (_3150 == 3)
                {
                    _3147 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3147 = _2833;
                }
            }
        }
        vec4 _3164;
        if (S1_ALPHA_OP == 2)
        {
            _3164 = _3130;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _3164 = _3147;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _3164 = _3130 * _3147;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _3164 = (_3130 * _3147) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _3164 = _3130 + _3147;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _3164 = mix(_3147, _3130, vec4(_1997.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _3164 = mix(_3147, _3130, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _3164 = mix(_3147, _3130, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3164 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2833 = vec4(_3081.xyz, _3164.w);
    }
    if (STAGES > 2)
    {
        int _3227 = S2_COLOR_ARG1 & 15;
        vec4 _3224;
        if (_3227 == 0)
        {
            _3224 = _1991;
        }
        else
        {
            if (_3227 == 2)
            {
                _3224 = _2654;
            }
            else
            {
                if (_3227 == 3)
                {
                    _3224 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3224 = _2833;
                }
            }
        }
        int _3244 = S2_COLOR_ARG2 & 15;
        vec4 _3241;
        if (_3244 == 0)
        {
            _3241 = _1991;
        }
        else
        {
            if (_3244 == 2)
            {
                _3241 = _2654;
            }
            else
            {
                if (_3244 == 3)
                {
                    _3241 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3241 = _2833;
                }
            }
        }
        vec4 _3258;
        if (S2_COLOR_OP == 2)
        {
            _3258 = _3224;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _3258 = _3241;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _3258 = _3224 * _3241;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _3258 = (_3224 * _3241) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _3258 = _3224 + _3241;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _3258 = mix(_3241, _3224, vec4(_2654.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _3258 = mix(_3241, _3224, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _3258 = mix(_3241, _3224, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3258 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3310 = S2_ALPHA_ARG1 & 15;
        vec4 _3307;
        if (_3310 == 0)
        {
            _3307 = _1991;
        }
        else
        {
            if (_3310 == 2)
            {
                _3307 = _2654;
            }
            else
            {
                if (_3310 == 3)
                {
                    _3307 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3307 = _2833;
                }
            }
        }
        int _3327 = S2_ALPHA_ARG2 & 15;
        vec4 _3324;
        if (_3327 == 0)
        {
            _3324 = _1991;
        }
        else
        {
            if (_3327 == 2)
            {
                _3324 = _2654;
            }
            else
            {
                if (_3327 == 3)
                {
                    _3324 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3324 = _2833;
                }
            }
        }
        vec4 _3341;
        if (S2_ALPHA_OP == 2)
        {
            _3341 = _3307;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _3341 = _3324;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _3341 = _3307 * _3324;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _3341 = (_3307 * _3324) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _3341 = _3307 + _3324;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _3341 = mix(_3324, _3307, vec4(_2654.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _3341 = mix(_3324, _3307, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _3341 = mix(_3324, _3307, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3341 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2833 = vec4(_3258.xyz, _3341.w);
    }
    if (STAGES > 3)
    {
        int _3404 = S3_COLOR_ARG1 & 15;
        vec4 _3401;
        if (_3404 == 0)
        {
            _3401 = _1991;
        }
        else
        {
            if (_3404 == 2)
            {
                _3401 = _2732;
            }
            else
            {
                if (_3404 == 3)
                {
                    _3401 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3401 = _2833;
                }
            }
        }
        int _3421 = S3_COLOR_ARG2 & 15;
        vec4 _3418;
        if (_3421 == 0)
        {
            _3418 = _1991;
        }
        else
        {
            if (_3421 == 2)
            {
                _3418 = _2732;
            }
            else
            {
                if (_3421 == 3)
                {
                    _3418 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3418 = _2833;
                }
            }
        }
        vec4 _3435;
        if (S3_COLOR_OP == 2)
        {
            _3435 = _3401;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3435 = _3418;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3435 = _3401 * _3418;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3435 = (_3401 * _3418) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3435 = _3401 + _3418;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3435 = mix(_3418, _3401, vec4(_2732.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3435 = mix(_3418, _3401, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3435 = mix(_3418, _3401, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3435 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3487 = S3_ALPHA_ARG1 & 15;
        vec4 _3484;
        if (_3487 == 0)
        {
            _3484 = _1991;
        }
        else
        {
            if (_3487 == 2)
            {
                _3484 = _2732;
            }
            else
            {
                if (_3487 == 3)
                {
                    _3484 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3484 = _2833;
                }
            }
        }
        int _3504 = S3_ALPHA_ARG2 & 15;
        vec4 _3501;
        if (_3504 == 0)
        {
            _3501 = _1991;
        }
        else
        {
            if (_3504 == 2)
            {
                _3501 = _2732;
            }
            else
            {
                if (_3504 == 3)
                {
                    _3501 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3501 = _2833;
                }
            }
        }
        vec4 _3518;
        if (S3_ALPHA_OP == 2)
        {
            _3518 = _3484;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3518 = _3501;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3518 = _3484 * _3501;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3518 = (_3484 * _3501) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3518 = _3484 + _3501;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3518 = mix(_3501, _3484, vec4(_2732.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3518 = mix(_3501, _3484, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3518 = mix(_3501, _3484, vec4(_2833.w));
                                    }
                                    else
                                    {
                                        _3518 = _2833;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2833 = vec4(_3435.xyz, _3518.w);
    }
    vec4 _6216 = _2833;
    vec4 _6217 = _2833;
    vec4 _6218 = _2833;
    if (lit)
    {
        vec4 _2197 = vec4(0.0, 0.0, 0.0, _1973.w);
        vec4 _3567;
        if (STAGES > 0)
        {
            int _3607 = S0_COLOR_ARG1 & 15;
            vec4 _3604;
            if (_3607 == 0)
            {
                _3604 = _2197;
            }
            else
            {
                if (_3607 == 2)
                {
                    _3604 = _2498;
                }
                else
                {
                    if (_3607 == 3)
                    {
                        _3604 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3604 = _2197;
                    }
                }
            }
            int _3624 = S0_COLOR_ARG2 & 15;
            vec4 _3621;
            if (_3624 == 0)
            {
                _3621 = _2197;
            }
            else
            {
                if (_3624 == 2)
                {
                    _3621 = _2498;
                }
                else
                {
                    if (_3624 == 3)
                    {
                        _3621 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3621 = _2197;
                    }
                }
            }
            vec4 _3638;
            if (S0_COLOR_OP == 2)
            {
                _3638 = _3604;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3638 = _3621;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3638 = _3604 * _3621;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3638 = (_3604 * _3621) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3638 = _3604 + _3621;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3638 = mix(_3621, _3604, vec4(_2498.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3638 = mix(_3621, _3604, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3638 = mix(_3621, _3604, vec4(_1973.w));
                                        }
                                        else
                                        {
                                            _3638 = _2197;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3690 = S0_ALPHA_ARG1 & 15;
            vec4 _3687;
            if (_3690 == 0)
            {
                _3687 = _2197;
            }
            else
            {
                if (_3690 == 2)
                {
                    _3687 = _2498;
                }
                else
                {
                    if (_3690 == 3)
                    {
                        _3687 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3687 = _2197;
                    }
                }
            }
            int _3707 = S0_ALPHA_ARG2 & 15;
            vec4 _3704;
            if (_3707 == 0)
            {
                _3704 = _2197;
            }
            else
            {
                if (_3707 == 2)
                {
                    _3704 = _2498;
                }
                else
                {
                    if (_3707 == 3)
                    {
                        _3704 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3704 = _2197;
                    }
                }
            }
            vec4 _3721;
            if (S0_ALPHA_OP == 2)
            {
                _3721 = _3687;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3721 = _3704;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3721 = _3687 * _3704;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3721 = (_3687 * _3704) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3721 = _3687 + _3704;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3721 = mix(_3704, _3687, vec4(_2498.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3721 = mix(_3704, _3687, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3721 = mix(_3704, _3687, vec4(_1973.w));
                                        }
                                        else
                                        {
                                            _3721 = _2197;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3567 = vec4(_3638.xyz, _3721.w);
        }
        else
        {
            _3567 = _2197;
        }
        if (STAGES > 1)
        {
            int _3784 = S1_COLOR_ARG1 & 15;
            vec4 _3781;
            if (_3784 == 0)
            {
                _3781 = _2197;
            }
            else
            {
                if (_3784 == 2)
                {
                    _3781 = _1997;
                }
                else
                {
                    if (_3784 == 3)
                    {
                        _3781 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3781 = _3567;
                    }
                }
            }
            int _3801 = S1_COLOR_ARG2 & 15;
            vec4 _3798;
            if (_3801 == 0)
            {
                _3798 = _2197;
            }
            else
            {
                if (_3801 == 2)
                {
                    _3798 = _1997;
                }
                else
                {
                    if (_3801 == 3)
                    {
                        _3798 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3798 = _3567;
                    }
                }
            }
            vec4 _3815;
            if (S1_COLOR_OP == 2)
            {
                _3815 = _3781;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3815 = _3798;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3815 = _3781 * _3798;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3815 = (_3781 * _3798) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3815 = _3781 + _3798;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3815 = mix(_3798, _3781, vec4(_1997.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3815 = mix(_3798, _3781, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3815 = mix(_3798, _3781, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _3815 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3867 = S1_ALPHA_ARG1 & 15;
            vec4 _3864;
            if (_3867 == 0)
            {
                _3864 = _2197;
            }
            else
            {
                if (_3867 == 2)
                {
                    _3864 = _1997;
                }
                else
                {
                    if (_3867 == 3)
                    {
                        _3864 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3864 = _3567;
                    }
                }
            }
            int _3884 = S1_ALPHA_ARG2 & 15;
            vec4 _3881;
            if (_3884 == 0)
            {
                _3881 = _2197;
            }
            else
            {
                if (_3884 == 2)
                {
                    _3881 = _1997;
                }
                else
                {
                    if (_3884 == 3)
                    {
                        _3881 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3881 = _3567;
                    }
                }
            }
            vec4 _3898;
            if (S1_ALPHA_OP == 2)
            {
                _3898 = _3864;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3898 = _3881;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3898 = _3864 * _3881;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3898 = (_3864 * _3881) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3898 = _3864 + _3881;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3898 = mix(_3881, _3864, vec4(_1997.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3898 = mix(_3881, _3864, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3898 = mix(_3881, _3864, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _3898 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3567 = vec4(_3815.xyz, _3898.w);
        }
        if (STAGES > 2)
        {
            int _3961 = S2_COLOR_ARG1 & 15;
            vec4 _3958;
            if (_3961 == 0)
            {
                _3958 = _2197;
            }
            else
            {
                if (_3961 == 2)
                {
                    _3958 = _2654;
                }
                else
                {
                    if (_3961 == 3)
                    {
                        _3958 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3958 = _3567;
                    }
                }
            }
            int _3978 = S2_COLOR_ARG2 & 15;
            vec4 _3975;
            if (_3978 == 0)
            {
                _3975 = _2197;
            }
            else
            {
                if (_3978 == 2)
                {
                    _3975 = _2654;
                }
                else
                {
                    if (_3978 == 3)
                    {
                        _3975 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3975 = _3567;
                    }
                }
            }
            vec4 _3992;
            if (S2_COLOR_OP == 2)
            {
                _3992 = _3958;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3992 = _3975;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3992 = _3958 * _3975;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3992 = (_3958 * _3975) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3992 = _3958 + _3975;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3992 = mix(_3975, _3958, vec4(_2654.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3992 = mix(_3975, _3958, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3992 = mix(_3975, _3958, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _3992 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4044 = S2_ALPHA_ARG1 & 15;
            vec4 _4041;
            if (_4044 == 0)
            {
                _4041 = _2197;
            }
            else
            {
                if (_4044 == 2)
                {
                    _4041 = _2654;
                }
                else
                {
                    if (_4044 == 3)
                    {
                        _4041 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4041 = _3567;
                    }
                }
            }
            int _4061 = S2_ALPHA_ARG2 & 15;
            vec4 _4058;
            if (_4061 == 0)
            {
                _4058 = _2197;
            }
            else
            {
                if (_4061 == 2)
                {
                    _4058 = _2654;
                }
                else
                {
                    if (_4061 == 3)
                    {
                        _4058 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4058 = _3567;
                    }
                }
            }
            vec4 _4075;
            if (S2_ALPHA_OP == 2)
            {
                _4075 = _4041;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4075 = _4058;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4075 = _4041 * _4058;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4075 = (_4041 * _4058) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4075 = _4041 + _4058;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4075 = mix(_4058, _4041, vec4(_2654.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4075 = mix(_4058, _4041, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4075 = mix(_4058, _4041, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _4075 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3567 = vec4(_3992.xyz, _4075.w);
        }
        if (STAGES > 3)
        {
            int _4138 = S3_COLOR_ARG1 & 15;
            vec4 _4135;
            if (_4138 == 0)
            {
                _4135 = _2197;
            }
            else
            {
                if (_4138 == 2)
                {
                    _4135 = _2732;
                }
                else
                {
                    if (_4138 == 3)
                    {
                        _4135 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4135 = _3567;
                    }
                }
            }
            int _4155 = S3_COLOR_ARG2 & 15;
            vec4 _4152;
            if (_4155 == 0)
            {
                _4152 = _2197;
            }
            else
            {
                if (_4155 == 2)
                {
                    _4152 = _2732;
                }
                else
                {
                    if (_4155 == 3)
                    {
                        _4152 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4152 = _3567;
                    }
                }
            }
            vec4 _4169;
            if (S3_COLOR_OP == 2)
            {
                _4169 = _4135;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4169 = _4152;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4169 = _4135 * _4152;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4169 = (_4135 * _4152) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4169 = _4135 + _4152;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4169 = mix(_4152, _4135, vec4(_2732.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4169 = mix(_4152, _4135, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4169 = mix(_4152, _4135, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _4169 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4221 = S3_ALPHA_ARG1 & 15;
            vec4 _4218;
            if (_4221 == 0)
            {
                _4218 = _2197;
            }
            else
            {
                if (_4221 == 2)
                {
                    _4218 = _2732;
                }
                else
                {
                    if (_4221 == 3)
                    {
                        _4218 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4218 = _3567;
                    }
                }
            }
            int _4238 = S3_ALPHA_ARG2 & 15;
            vec4 _4235;
            if (_4238 == 0)
            {
                _4235 = _2197;
            }
            else
            {
                if (_4238 == 2)
                {
                    _4235 = _2732;
                }
                else
                {
                    if (_4238 == 3)
                    {
                        _4235 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4235 = _3567;
                    }
                }
            }
            vec4 _4252;
            if (S3_ALPHA_OP == 2)
            {
                _4252 = _4218;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4252 = _4235;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4252 = _4218 * _4235;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4252 = (_4218 * _4235) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4252 = _4218 + _4235;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4252 = mix(_4235, _4218, vec4(_2732.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4252 = mix(_4235, _4218, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4252 = mix(_4235, _4218, vec4(_3567.w));
                                        }
                                        else
                                        {
                                            _4252 = _3567;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3567 = vec4(_4169.xyz, _4252.w);
        }
        _6217 = _3567;
        vec4 _4302;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _4302 = vec4(clamp(_1973.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1973.w);
                break;
            }
            _4302 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1973.w);
            break;
        } while(false);
        vec4 _4346;
        if (STAGES > 0)
        {
            int _4386 = S0_COLOR_ARG1 & 15;
            vec4 _4383;
            if (_4386 == 0)
            {
                _4383 = _4302;
            }
            else
            {
                if (_4386 == 2)
                {
                    _4383 = _2498;
                }
                else
                {
                    if (_4386 == 3)
                    {
                        _4383 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4383 = _4302;
                    }
                }
            }
            int _4403 = S0_COLOR_ARG2 & 15;
            vec4 _4400;
            if (_4403 == 0)
            {
                _4400 = _4302;
            }
            else
            {
                if (_4403 == 2)
                {
                    _4400 = _2498;
                }
                else
                {
                    if (_4403 == 3)
                    {
                        _4400 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4400 = _4302;
                    }
                }
            }
            vec4 _4417;
            if (S0_COLOR_OP == 2)
            {
                _4417 = _4383;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4417 = _4400;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4417 = _4383 * _4400;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4417 = (_4383 * _4400) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4417 = _4383 + _4400;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4417 = mix(_4400, _4383, vec4(_2498.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4417 = mix(_4400, _4383, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4417 = mix(_4400, _4383, vec4(_4302.w));
                                        }
                                        else
                                        {
                                            _4417 = _4302;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4469 = S0_ALPHA_ARG1 & 15;
            vec4 _4466;
            if (_4469 == 0)
            {
                _4466 = _4302;
            }
            else
            {
                if (_4469 == 2)
                {
                    _4466 = _2498;
                }
                else
                {
                    if (_4469 == 3)
                    {
                        _4466 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4466 = _4302;
                    }
                }
            }
            int _4486 = S0_ALPHA_ARG2 & 15;
            vec4 _4483;
            if (_4486 == 0)
            {
                _4483 = _4302;
            }
            else
            {
                if (_4486 == 2)
                {
                    _4483 = _2498;
                }
                else
                {
                    if (_4486 == 3)
                    {
                        _4483 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4483 = _4302;
                    }
                }
            }
            vec4 _4500;
            if (S0_ALPHA_OP == 2)
            {
                _4500 = _4466;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4500 = _4483;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4500 = _4466 * _4483;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4500 = (_4466 * _4483) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4500 = _4466 + _4483;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4500 = mix(_4483, _4466, vec4(_2498.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4500 = mix(_4483, _4466, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4500 = mix(_4483, _4466, vec4(_4302.w));
                                        }
                                        else
                                        {
                                            _4500 = _4302;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4346 = vec4(_4417.xyz, _4500.w);
        }
        else
        {
            _4346 = _4302;
        }
        if (STAGES > 1)
        {
            int _4563 = S1_COLOR_ARG1 & 15;
            vec4 _4560;
            if (_4563 == 0)
            {
                _4560 = _4302;
            }
            else
            {
                if (_4563 == 2)
                {
                    _4560 = _1997;
                }
                else
                {
                    if (_4563 == 3)
                    {
                        _4560 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4560 = _4346;
                    }
                }
            }
            int _4580 = S1_COLOR_ARG2 & 15;
            vec4 _4577;
            if (_4580 == 0)
            {
                _4577 = _4302;
            }
            else
            {
                if (_4580 == 2)
                {
                    _4577 = _1997;
                }
                else
                {
                    if (_4580 == 3)
                    {
                        _4577 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4577 = _4346;
                    }
                }
            }
            vec4 _4594;
            if (S1_COLOR_OP == 2)
            {
                _4594 = _4560;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4594 = _4577;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4594 = _4560 * _4577;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4594 = (_4560 * _4577) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4594 = _4560 + _4577;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4594 = mix(_4577, _4560, vec4(_1997.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4594 = mix(_4577, _4560, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4594 = mix(_4577, _4560, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _4594 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4646 = S1_ALPHA_ARG1 & 15;
            vec4 _4643;
            if (_4646 == 0)
            {
                _4643 = _4302;
            }
            else
            {
                if (_4646 == 2)
                {
                    _4643 = _1997;
                }
                else
                {
                    if (_4646 == 3)
                    {
                        _4643 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4643 = _4346;
                    }
                }
            }
            int _4663 = S1_ALPHA_ARG2 & 15;
            vec4 _4660;
            if (_4663 == 0)
            {
                _4660 = _4302;
            }
            else
            {
                if (_4663 == 2)
                {
                    _4660 = _1997;
                }
                else
                {
                    if (_4663 == 3)
                    {
                        _4660 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4660 = _4346;
                    }
                }
            }
            vec4 _4677;
            if (S1_ALPHA_OP == 2)
            {
                _4677 = _4643;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4677 = _4660;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4677 = _4643 * _4660;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4677 = (_4643 * _4660) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4677 = _4643 + _4660;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4677 = mix(_4660, _4643, vec4(_1997.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4677 = mix(_4660, _4643, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4677 = mix(_4660, _4643, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _4677 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4346 = vec4(_4594.xyz, _4677.w);
        }
        if (STAGES > 2)
        {
            int _4740 = S2_COLOR_ARG1 & 15;
            vec4 _4737;
            if (_4740 == 0)
            {
                _4737 = _4302;
            }
            else
            {
                if (_4740 == 2)
                {
                    _4737 = _2654;
                }
                else
                {
                    if (_4740 == 3)
                    {
                        _4737 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4737 = _4346;
                    }
                }
            }
            int _4757 = S2_COLOR_ARG2 & 15;
            vec4 _4754;
            if (_4757 == 0)
            {
                _4754 = _4302;
            }
            else
            {
                if (_4757 == 2)
                {
                    _4754 = _2654;
                }
                else
                {
                    if (_4757 == 3)
                    {
                        _4754 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4754 = _4346;
                    }
                }
            }
            vec4 _4771;
            if (S2_COLOR_OP == 2)
            {
                _4771 = _4737;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4771 = _4754;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4771 = _4737 * _4754;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4771 = (_4737 * _4754) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4771 = _4737 + _4754;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4771 = mix(_4754, _4737, vec4(_2654.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4771 = mix(_4754, _4737, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4771 = mix(_4754, _4737, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _4771 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4823 = S2_ALPHA_ARG1 & 15;
            vec4 _4820;
            if (_4823 == 0)
            {
                _4820 = _4302;
            }
            else
            {
                if (_4823 == 2)
                {
                    _4820 = _2654;
                }
                else
                {
                    if (_4823 == 3)
                    {
                        _4820 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4820 = _4346;
                    }
                }
            }
            int _4840 = S2_ALPHA_ARG2 & 15;
            vec4 _4837;
            if (_4840 == 0)
            {
                _4837 = _4302;
            }
            else
            {
                if (_4840 == 2)
                {
                    _4837 = _2654;
                }
                else
                {
                    if (_4840 == 3)
                    {
                        _4837 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4837 = _4346;
                    }
                }
            }
            vec4 _4854;
            if (S2_ALPHA_OP == 2)
            {
                _4854 = _4820;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4854 = _4837;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4854 = _4820 * _4837;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4854 = (_4820 * _4837) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4854 = _4820 + _4837;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4854 = mix(_4837, _4820, vec4(_2654.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4854 = mix(_4837, _4820, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4854 = mix(_4837, _4820, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _4854 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4346 = vec4(_4771.xyz, _4854.w);
        }
        if (STAGES > 3)
        {
            int _4917 = S3_COLOR_ARG1 & 15;
            vec4 _4914;
            if (_4917 == 0)
            {
                _4914 = _4302;
            }
            else
            {
                if (_4917 == 2)
                {
                    _4914 = _2732;
                }
                else
                {
                    if (_4917 == 3)
                    {
                        _4914 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4914 = _4346;
                    }
                }
            }
            int _4934 = S3_COLOR_ARG2 & 15;
            vec4 _4931;
            if (_4934 == 0)
            {
                _4931 = _4302;
            }
            else
            {
                if (_4934 == 2)
                {
                    _4931 = _2732;
                }
                else
                {
                    if (_4934 == 3)
                    {
                        _4931 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4931 = _4346;
                    }
                }
            }
            vec4 _4948;
            if (S3_COLOR_OP == 2)
            {
                _4948 = _4914;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4948 = _4931;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4948 = _4914 * _4931;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4948 = (_4914 * _4931) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4948 = _4914 + _4931;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4948 = mix(_4931, _4914, vec4(_2732.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4948 = mix(_4931, _4914, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4948 = mix(_4931, _4914, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _4948 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _5000 = S3_ALPHA_ARG1 & 15;
            vec4 _4997;
            if (_5000 == 0)
            {
                _4997 = _4302;
            }
            else
            {
                if (_5000 == 2)
                {
                    _4997 = _2732;
                }
                else
                {
                    if (_5000 == 3)
                    {
                        _4997 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4997 = _4346;
                    }
                }
            }
            int _5017 = S3_ALPHA_ARG2 & 15;
            vec4 _5014;
            if (_5017 == 0)
            {
                _5014 = _4302;
            }
            else
            {
                if (_5017 == 2)
                {
                    _5014 = _2732;
                }
                else
                {
                    if (_5017 == 3)
                    {
                        _5014 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _5014 = _4346;
                    }
                }
            }
            vec4 _5031;
            if (S3_ALPHA_OP == 2)
            {
                _5031 = _4997;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _5031 = _5014;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _5031 = _4997 * _5014;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _5031 = (_4997 * _5014) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _5031 = _4997 + _5014;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _5031 = mix(_5014, _4997, vec4(_2732.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _5031 = mix(_5014, _4997, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _5031 = mix(_5014, _4997, vec4(_4346.w));
                                        }
                                        else
                                        {
                                            _5031 = _4346;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4346 = vec4(_4948.xyz, _5031.w);
        }
        _6218 = _4346;
    }
    if (ALPHA_TEST != 0)
    {
        if (_6216.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _6223 = _6216;
    vec4 _6224 = _6217;
    vec4 _6225 = _6218;
    vec3 _5080;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _5141 = length(vNormal.xyz);
        vec3 _5138;
        if (_5141 > 9.9999999747524270787835121154785e-07)
        {
            _5138 = vNormal.xyz / vec3(_5141);
        }
        else
        {
            _5138 = vec3(0.0, 0.0, -1.0);
        }
        _5080 = _5138;
    }
    else
    {
        vec3 _5134 = dFdx(vView.xyz);
        vec3 _5137 = dFdy(vView.xyz);
        vec3 _5109 = normalize(cross(_5134, _5137));
        vec3 _5103;
        if (dot(_5109, vView.xyz) > 0.0)
        {
            _5103 = -_5109;
        }
        else
        {
            _5103 = _5109;
        }
        float _5116 = length(vNormal.xyz);
        if (_5116 > 9.9999999747524270787835121154785e-07)
        {
            _5103 = vNormal.xyz / vec3(_5116);
        }
        else
        {
            _5103 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_5103, _5103) < (-0.89999997615814208984375))
        {
            _5103 = -_5103;
        }
        _5080 = _5103;
    }
    vec3 _5150;
    if (lit)
    {
        vec3 _5278 = clamp(_6223.xyz, vec3(0.0), vec3(1.0));
        vec3 _5284 = abs(_5278);
        vec3 _5286 = _5284 * vec3(0.077399380505084991455078125);
        vec3 _5291 = pow((_5284 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5279;
        if (_5284.x <= 0.040449999272823333740234375)
        {
            _5279 = _5286.x;
        }
        else
        {
            _5279 = _5291.x;
        }
        float _5280;
        if (_5284.y <= 0.040449999272823333740234375)
        {
            _5280 = _5286.y;
        }
        else
        {
            _5280 = _5291.y;
        }
        float _5281;
        if (_5284.z <= 0.040449999272823333740234375)
        {
            _5281 = _5286.z;
        }
        else
        {
            _5281 = _5291.z;
        }
        vec3 _5323 = clamp(_6224.xyz, vec3(0.0), vec3(1.0));
        vec3 _5329 = abs(_5323);
        vec3 _5331 = _5329 * vec3(0.077399380505084991455078125);
        vec3 _5336 = pow((_5329 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5324;
        if (_5329.x <= 0.040449999272823333740234375)
        {
            _5324 = _5331.x;
        }
        else
        {
            _5324 = _5336.x;
        }
        float _5325;
        if (_5329.y <= 0.040449999272823333740234375)
        {
            _5325 = _5331.y;
        }
        else
        {
            _5325 = _5336.y;
        }
        float _5326;
        if (_5329.z <= 0.040449999272823333740234375)
        {
            _5326 = _5331.z;
        }
        else
        {
            _5326 = _5336.z;
        }
        _5150 = max((vec3(ivec3(sign(_5278))) * vec3(_5279, _5280, _5281)) - (vec3(ivec3(sign(_5323))) * vec3(_5324, _5325, _5326)), vec3(0.0));
    }
    else
    {
        _5150 = vec3(0.0);
    }
    bool _5372 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _5151;
    if (lit)
    {
        _5151 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _5151 = false;
    }
    float _5152;
    if (_5151)
    {
        _5152 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _5152 = 0.0;
    }
    vec3 _5153;
    float _5154;
    if (_5372)
    {
        vec3 _5380 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5417 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5421 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5425 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5426 = cross(_5421, _5425);
        vec2 _5196 = (vec3(dot(_5380, _5426), dot(_5380, cross(_5425, _5417)), _6261) / vec3(dot(_5417, _5426))).xy;
        float _5521;
        do
        {
            if (ScenePuddles_1.gPuddleShape.y >= 1.0)
            {
                _5521 = 0.0;
                break;
            }
            vec2 _5532 = _5196 * ScenePuddles_1.gPuddleShape.x;
            float _5533 = _5532.x;
            float _5535 = _5532.y;
            vec2 _5544 = (vec2((_5533 * 0.800000011920928955078125) - (_5535 * 0.60000002384185791015625), (_5533 * 0.60000002384185791015625) + (_5535 * 0.800000011920928955078125)) * 2.730000019073486328125) + vec2(17.299999237060546875);
            vec2 _5560 = floor(_5532);
            vec2 _5561 = _5532 - _5560;
            vec2 _5566 = (_5561 * _5561) * (vec2(3.0) - (_5561 * 2.0));
            vec3 _5585 = fract(vec3(_5560.xyx) * 0.103100001811981201171875);
            vec3 _5591 = _5585 + vec3(dot(_5585, _5585.yzx + vec3(33.3300018310546875)));
            vec3 _5604 = fract(vec3((_5560 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5610 = _5604 + vec3(dot(_5604, _5604.yzx + vec3(33.3300018310546875)));
            vec3 _5623 = fract(vec3((_5560 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5629 = _5623 + vec3(dot(_5623, _5623.yzx + vec3(33.3300018310546875)));
            vec3 _5642 = fract(vec3((_5560 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5648 = _5642 + vec3(dot(_5642, _5642.yzx + vec3(33.3300018310546875)));
            float _5574 = _5566.x;
            vec2 _5657 = floor(_5544);
            vec2 _5658 = _5544 - _5657;
            vec2 _5663 = (_5658 * _5658) * (vec2(3.0) - (_5658 * 2.0));
            vec3 _5682 = fract(vec3(_5657.xyx) * 0.103100001811981201171875);
            vec3 _5688 = _5682 + vec3(dot(_5682, _5682.yzx + vec3(33.3300018310546875)));
            vec3 _5701 = fract(vec3((_5657 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5707 = _5701 + vec3(dot(_5701, _5701.yzx + vec3(33.3300018310546875)));
            vec3 _5720 = fract(vec3((_5657 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5726 = _5720 + vec3(dot(_5720, _5720.yzx + vec3(33.3300018310546875)));
            vec3 _5739 = fract(vec3((_5657 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5745 = _5739 + vec3(dot(_5739, _5739.yzx + vec3(33.3300018310546875)));
            float _5671 = _5663.x;
            float _5550 = mix(mix(mix(fract((_5591.x + _5591.y) * _5591.z), fract((_5610.x + _5610.y) * _5610.z), _5574), mix(fract((_5629.x + _5629.y) * _5629.z), fract((_5648.x + _5648.y) * _5648.z), _5574), _5566.y), mix(mix(fract((_5688.x + _5688.y) * _5688.z), fract((_5707.x + _5707.y) * _5707.z), _5671), mix(fract((_5726.x + _5726.y) * _5726.z), fract((_5745.x + _5745.y) * _5745.z), _5671), _5663.y), 0.3499999940395355224609375) - ScenePuddles_1.gPuddleShape.y;
            _5521 = clamp(_5550 * ScenePuddles_1.gPuddleShape.z, 0.0, 1.0);
            break;
        } while(false);
        vec3 _5202 = _5150;
        vec3 _5753;
        do
        {
            bool _5754;
            if (ScenePuddles_1.gPuddleRipple.x <= 0.0)
            {
                _5754 = true;
            }
            else
            {
                _5754 = _5521 <= 0.0;
            }
            if (_5754)
            {
                _5753 = _5080;
                break;
            }
            vec2 _5770 = _5196 * ScenePuddles_1.gPuddleRipple.y;
            vec2 _5796;
            do
            {
                vec2 _5801 = floor(_5770);
                vec3 _5855 = fract(vec3(_5801.xyx) * 0.103100001811981201171875);
                vec3 _5861 = _5855 + vec3(dot(_5855, _5855.yzx + vec3(33.3300018310546875)));
                float _5867 = fract((_5861.x + _5861.y) * _5861.z);
                vec3 _5874 = fract(vec3(_5801.yxy) * 0.103100001811981201171875);
                vec3 _5880 = _5874 + vec3(dot(_5874, _5874.yzx + vec3(33.3300018310546875)));
                float _5886 = fract((_5880.x + _5880.y) * _5880.z);
                float _5820 = fract(((SceneFrame_1.gFrameTime.x * ScenePuddles_1.gPuddleRipple.z) + _5867) + _5886);
                vec2 _5821 = (_5770 - _5801) - (vec2(0.300000011920928955078125) + (vec2(_5867, _5886) * 0.39999997615814208984375));
                float _5822 = length(_5821);
                float _5824 = _5822 - (_5820 * 0.300000011920928955078125);
                bool _5797;
                if (abs(_5824 * 16.666667938232421875) >= 1.0)
                {
                    _5797 = true;
                }
                else
                {
                    _5797 = _5822 < 9.9999999747524270787835121154785e-07;
                }
                if (_5797)
                {
                    _5796 = vec2(0.0);
                    break;
                }
                float _5834 = 1.0 - _5820;
                _5796 = (_5821 / vec2(_5822)) * (((_5834 * _5834) * 0.5) * (cos(_5824 * 52.359882354736328125) + cos(_5824 * 104.71976470947265625)));
                break;
            } while(false);
            vec2 _5776 = _5770 + vec2(0.5);
            vec2 _5888;
            do
            {
                vec2 _5893 = floor(_5776);
                vec3 _5947 = fract(vec3((_5893 + vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5953 = _5947 + vec3(dot(_5947, _5947.yzx + vec3(33.3300018310546875)));
                float _5959 = fract((_5953.x + _5953.y) * _5953.z);
                vec3 _5966 = fract(vec3((_5893.yx - vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5972 = _5966 + vec3(dot(_5966, _5966.yzx + vec3(33.3300018310546875)));
                float _5978 = fract((_5972.x + _5972.y) * _5972.z);
                float _5912 = fract((((SceneFrame_1.gFrameTime.x + 0.37000000476837158203125) * ScenePuddles_1.gPuddleRipple.z) + _5959) + _5978);
                vec2 _5913 = (_5776 - _5893) - (vec2(0.300000011920928955078125) + (vec2(_5959, _5978) * 0.39999997615814208984375));
                float _5914 = length(_5913);
                float _5916 = _5914 - (_5912 * 0.300000011920928955078125);
                bool _5889;
                if (abs(_5916 * 16.666667938232421875) >= 1.0)
                {
                    _5889 = true;
                }
                else
                {
                    _5889 = _5914 < 9.9999999747524270787835121154785e-07;
                }
                if (_5889)
                {
                    _5888 = vec2(0.0);
                    break;
                }
                float _5926 = 1.0 - _5912;
                _5888 = (_5913 / vec2(_5914)) * (((_5926 * _5926) * 0.5) * (cos(_5916 * 52.359882354736328125) + cos(_5916 * 104.71976470947265625)));
                break;
            } while(false);
            _5753 = normalize(_5080 - (vec4((_5796 + _5888) * (ScenePuddles_1.gPuddleRipple.x * _5521), 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
            break;
        } while(false);
        _5150 = _5753;
        _5154 = _5521;
        _5153 = _5202 * mix(1.0, ScenePuddles_1.gPuddleShape.w, _5521);
    }
    else
    {
        vec3 _5191 = _5150;
        _5150 = _5080;
        _5154 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
        _5153 = _5191;
    }
    if (_5372)
    {
        _5152 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _6189 = vec4(_5153, _5152);
    int _5155;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _5155 = 3;
        }
        else
        {
            _5155 = 1;
        }
    }
    else
    {
        _5155 = 0;
    }
    vec3 _6028 = _5150 / vec3((abs(_5150.x) + abs(_5150.y)) + abs(_5150.z));
    vec2 _6014;
    if (_6028.z < 0.0)
    {
        float _6015;
        if (_6028.x >= 0.0)
        {
            _6015 = 1.0;
        }
        else
        {
            _6015 = -1.0;
        }
        float _6016;
        if (_6028.y >= 0.0)
        {
            _6016 = 1.0;
        }
        else
        {
            _6016 = -1.0;
        }
        _6014 = (vec2(1.0) - abs(_6028.yx)) * vec2(_6015, _6016);
    }
    else
    {
        _6014 = _6028.xy;
    }
    if (lit)
    {
        int _5234 = _5155;
        if (_5372)
        {
            _5155 = 1024;
        }
        else
        {
            _5155 = 0;
        }
        _5152 = float((_5234 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _5155);
    }
    else
    {
        _5152 = 0.0;
    }
    vec4 _6190 = vec4((_6014 * 0.5) + vec2(0.5), _5154, _5152);
    if (_5372)
    {
        vec3 _6072 = _5150.xzy / vec3((abs(_5150.x) + abs(_5150.y)) + abs(_5150.z));
        vec2 _6057;
        if (_6072.z < 0.0)
        {
            float _6058;
            if (_6072.x >= 0.0)
            {
                _6058 = 1.0;
            }
            else
            {
                _6058 = -1.0;
            }
            float _6059;
            if (_6072.y >= 0.0)
            {
                _6059 = 1.0;
            }
            else
            {
                _6059 = -1.0;
            }
            _6057 = (vec2(1.0) - abs(_6072.yx)) * vec2(_6058, _6059);
        }
        else
        {
            _6057 = _6072.xy;
        }
        vec4 _6255 = _6190;
        _6255.x = _6057.x;
        _6255.y = _6057.y;
        _6255.z = 2.0 + _5154;
        _6190 = _6255;
    }
    float _6098;
    if (vView.w != 0.0)
    {
        _6098 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _6098 = 1.0;
    }
    vec4 _6191 = vec4(SceneEnvironment_1.gFogColor.xyz, _6098);
    vec3 _6123 = clamp(_6225.xyz, vec3(0.0), vec3(1.0));
    vec3 _6129 = abs(_6123);
    vec3 _6131 = _6129 * vec3(0.077399380505084991455078125);
    vec3 _6136 = pow((_6129 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _6124;
    if (_6129.x <= 0.040449999272823333740234375)
    {
        _6124 = _6131.x;
    }
    else
    {
        _6124 = _6136.x;
    }
    float _6125;
    if (_6129.y <= 0.040449999272823333740234375)
    {
        _6125 = _6131.y;
    }
    else
    {
        _6125 = _6136.y;
    }
    float _6126;
    if (_6129.z <= 0.040449999272823333740234375)
    {
        _6126 = _6131.z;
    }
    else
    {
        _6126 = _6136.z;
    }
    rhi_FragColor = _6189;
    rhi_FragColor1 = _6190;
    rhi_FragColor2 = _6191;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_6123))) * vec3(_6124, _6125, _6126), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

