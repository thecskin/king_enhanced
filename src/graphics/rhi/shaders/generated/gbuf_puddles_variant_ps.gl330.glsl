#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_SURFACE=1), не править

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
float _6188;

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
    vec4 gDialTint;
    vec4 gDialParams;
} SceneEnvironment_1;

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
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
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;

void main()
{
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _1931;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1931 = vDiffuse;
    }
    else
    {
        _1931 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1963 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1964 = STAGES > 0;
    vec4 _1949;
    if (_1964)
    {
        if (S0_TEX != 0)
        {
            vec2 _2175;
            if (S0_UV == 1)
            {
                _2175 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _2175 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _2175 = vUv3;
                    }
                    else
                    {
                        _2175 = vUv0;
                    }
                }
            }
            _1949 = texture(tex0, _2175);
        }
        else
        {
            _1949 = vec4(1.0);
        }
    }
    else
    {
        _1949 = vec4(1.0);
    }
    bool _1976 = STAGES > 1;
    vec4 _1950;
    vec2 _1951;
    if (_1976)
    {
        if (S1_TEX != 0)
        {
            vec2 _2195;
            if (S1_UV == 1)
            {
                _2195 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _2195 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _2195 = vUv3;
                    }
                    else
                    {
                        _2195 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _2215;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _2234 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _2237 = cos(_2234) * SceneMaterial_1.gStageBump.data[0].x;
                        float _2239 = sin(_2234) * SceneMaterial_1.gStageBump.data[0].x;
                        _2215 = vec4(_2237, _2239, -_2239, _2237);
                    }
                    else
                    {
                        _2215 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _2251 = ((_1949.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2253 = _2251.x;
                    float _2256 = _2251.y;
                    _1951 = _2195 + vec2((_2215.x * _2253) + (_2215.z * _2256), (_2215.y * _2253) + (_2215.w * _2256));
                }
                else
                {
                    _1951 = _2195;
                }
            }
            else
            {
                _1951 = _2195;
            }
            _1950 = texture(tex1, _1951);
        }
        else
        {
            _1950 = vec4(1.0);
        }
    }
    else
    {
        _1950 = vec4(1.0);
    }
    bool _2001 = STAGES > 2;
    vec4 _1952;
    if (_2001)
    {
        if (S2_TEX != 0)
        {
            vec2 _2265;
            if (S2_UV == 1)
            {
                _2265 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _2265 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _2265 = vUv3;
                    }
                    else
                    {
                        _2265 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _2285;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _2304 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _2307 = cos(_2304) * SceneMaterial_1.gStageBump.data[1].x;
                        float _2309 = sin(_2304) * SceneMaterial_1.gStageBump.data[1].x;
                        _2285 = vec4(_2307, _2309, -_2309, _2307);
                    }
                    else
                    {
                        _2285 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _2321 = ((_1950.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2323 = _2321.x;
                    float _2326 = _2321.y;
                    _1951 = _2265 + vec2((_2285.x * _2323) + (_2285.z * _2326), (_2285.y * _2323) + (_2285.w * _2326));
                }
                else
                {
                    _1951 = _2265;
                }
            }
            else
            {
                _1951 = _2265;
            }
            _1952 = texture(tex2, _1951);
        }
        else
        {
            _1952 = vec4(1.0);
        }
    }
    else
    {
        _1952 = vec4(1.0);
    }
    bool _2026 = STAGES > 3;
    vec4 _1953;
    if (_2026)
    {
        if (S3_TEX != 0)
        {
            vec2 _2335;
            if (S3_UV == 1)
            {
                _2335 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _2335 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _2335 = vUv3;
                    }
                    else
                    {
                        _2335 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _2355;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2374 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2377 = cos(_2374) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2379 = sin(_2374) * SceneMaterial_1.gStageBump.data[2].x;
                        _2355 = vec4(_2377, _2379, -_2379, _2377);
                    }
                    else
                    {
                        _2355 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2391 = ((_1952.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2393 = _2391.x;
                    float _2396 = _2391.y;
                    _1951 = _2335 + vec2((_2355.x * _2393) + (_2355.z * _2396), (_2355.y * _2393) + (_2355.w * _2396));
                }
                else
                {
                    _1951 = _2335;
                }
            }
            else
            {
                _1951 = _2335;
            }
            _1953 = texture(tex3, _1951);
        }
        else
        {
            _1953 = vec4(1.0);
        }
    }
    else
    {
        _1953 = vec4(1.0);
    }
    if (_1964)
    {
        if (S0_TEX == 2)
        {
            if (_1949.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1976)
    {
        if (S1_TEX == 2)
        {
            if (_1950.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2001)
    {
        if (S2_TEX == 2)
        {
            if (_1952.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_2026)
    {
        if (S3_TEX == 2)
        {
            if (_1953.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1954;
    if (_1963)
    {
        _1954 = S0_COLOR_OP != 22;
    }
    else
    {
        _1954 = false;
    }
    vec4 _2405;
    if (_1954)
    {
        vec3 _2454 = clamp(_1949.xyz, vec3(0.0), vec3(1.0));
        vec3 _2422 = _2454 * 12.9200000762939453125;
        vec3 _2426 = (pow(_2454, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2416;
        if (_2454.x <= 0.003130800090730190277099609375)
        {
            _2416 = _2422.x;
        }
        else
        {
            _2416 = _2426.x;
        }
        float _2417;
        if (_2454.y <= 0.003130800090730190277099609375)
        {
            _2417 = _2422.y;
        }
        else
        {
            _2417 = _2426.y;
        }
        float _2418;
        if (_2454.z <= 0.003130800090730190277099609375)
        {
            _2418 = _2422.z;
        }
        else
        {
            _2418 = _2426.z;
        }
        _2405 = vec4(vec3(_2416, _2417, _2418), _1949.w);
    }
    else
    {
        _2405 = _1949;
    }
    bool _2455;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2455 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2455 = false;
    }
    vec4 _2456;
    if (_2455)
    {
        _2456 = vec4(0.0, 0.0, 0.0, _2405.w);
    }
    else
    {
        _2456 = _2405;
    }
    if (_1963)
    {
        _1954 = S1_COLOR_OP != 22;
    }
    else
    {
        _1954 = false;
    }
    vec4 _2483;
    if (_1954)
    {
        vec3 _2532 = clamp(_1950.xyz, vec3(0.0), vec3(1.0));
        vec3 _2500 = _2532 * 12.9200000762939453125;
        vec3 _2504 = (pow(_2532, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2494;
        if (_2532.x <= 0.003130800090730190277099609375)
        {
            _2494 = _2500.x;
        }
        else
        {
            _2494 = _2504.x;
        }
        float _2495;
        if (_2532.y <= 0.003130800090730190277099609375)
        {
            _2495 = _2500.y;
        }
        else
        {
            _2495 = _2504.y;
        }
        float _2496;
        if (_2532.z <= 0.003130800090730190277099609375)
        {
            _2496 = _2500.z;
        }
        else
        {
            _2496 = _2504.z;
        }
        _2483 = vec4(vec3(_2494, _2495, _2496), _1950.w);
    }
    else
    {
        _2483 = _1950;
    }
    bool _2533;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2533 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2533 = false;
    }
    vec4 _2534;
    if (_2533)
    {
        _2534 = vec4(0.0, 0.0, 0.0, _2483.w);
    }
    else
    {
        _2534 = _2483;
    }
    if (_1963)
    {
        _1954 = S2_COLOR_OP != 22;
    }
    else
    {
        _1954 = false;
    }
    vec4 _2561;
    if (_1954)
    {
        vec3 _2610 = clamp(_1952.xyz, vec3(0.0), vec3(1.0));
        vec3 _2578 = _2610 * 12.9200000762939453125;
        vec3 _2582 = (pow(_2610, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2572;
        if (_2610.x <= 0.003130800090730190277099609375)
        {
            _2572 = _2578.x;
        }
        else
        {
            _2572 = _2582.x;
        }
        float _2573;
        if (_2610.y <= 0.003130800090730190277099609375)
        {
            _2573 = _2578.y;
        }
        else
        {
            _2573 = _2582.y;
        }
        float _2574;
        if (_2610.z <= 0.003130800090730190277099609375)
        {
            _2574 = _2578.z;
        }
        else
        {
            _2574 = _2582.z;
        }
        _2561 = vec4(vec3(_2572, _2573, _2574), _1952.w);
    }
    else
    {
        _2561 = _1952;
    }
    bool _2611;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2611 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2611 = false;
    }
    vec4 _2612;
    if (_2611)
    {
        _2612 = vec4(0.0, 0.0, 0.0, _2561.w);
    }
    else
    {
        _2612 = _2561;
    }
    vec4 _2639;
    if (_1963)
    {
        vec3 _2688 = clamp(_1953.xyz, vec3(0.0), vec3(1.0));
        vec3 _2656 = _2688 * 12.9200000762939453125;
        vec3 _2660 = (pow(_2688, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2650;
        if (_2688.x <= 0.003130800090730190277099609375)
        {
            _2650 = _2656.x;
        }
        else
        {
            _2650 = _2660.x;
        }
        float _2651;
        if (_2688.y <= 0.003130800090730190277099609375)
        {
            _2651 = _2656.y;
        }
        else
        {
            _2651 = _2660.y;
        }
        float _2652;
        if (_2688.z <= 0.003130800090730190277099609375)
        {
            _2652 = _2656.z;
        }
        else
        {
            _2652 = _2660.z;
        }
        _2639 = vec4(vec3(_2650, _2651, _2652), _1953.w);
    }
    else
    {
        _2639 = _1953;
    }
    bool _2689;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2689 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2689 = false;
    }
    vec4 _2690;
    if (_2689)
    {
        _2690 = vec4(0.0, 0.0, 0.0, _2639.w);
    }
    else
    {
        _2690 = _2639;
    }
    if (_1976)
    {
        _1954 = S1_TEX != 0;
    }
    else
    {
        _1954 = false;
    }
    if (_1954)
    {
        _1954 = S1_COLOR_OP != 22;
    }
    else
    {
        _1954 = false;
    }
    if (_1954)
    {
        _1954 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _1954 = false;
    }
    vec4 _1955;
    if (_1954)
    {
        vec4 _2718;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _2718 = _1950;
                break;
            }
            bool _2730 = _1950.w > 0.5;
            vec3 _2719;
            if (_2730)
            {
                _2719 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
            }
            else
            {
                _2719 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
            }
            vec3 _2750 = _2719;
            vec3 _2751 = _1950.xyz * _2750;
            float _2757 = max(max(_2751.x, _2751.y), max(_2751.z, 0.001000000047497451305389404296875));
            vec3 _2764 = _2751 * ((0.800000011920928955078125 * (1.0 - exp(_2757 * (-1.25)))) / _2757);
            if (!_2730)
            {
                _2719 = _2764 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _1950.w) * (1.0 - dot(_2456.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _2719 = _2764;
            }
            _2718 = vec4(_2719 * SceneEnvironment_1.gDialTint.w, _1950.w);
            break;
        } while(false);
        _1955 = _2718;
    }
    else
    {
        _1955 = _2534;
    }
    if (lit)
    {
        _1949 = _1931;
    }
    else
    {
        _1949 = vDiffuse;
    }
    vec4 _2792;
    if (STAGES > 0)
    {
        int _2832 = S0_COLOR_ARG1 & 15;
        vec4 _2829;
        if (_2832 == 0)
        {
            _2829 = _1949;
        }
        else
        {
            if (_2832 == 2)
            {
                _2829 = _2456;
            }
            else
            {
                if (_2832 == 3)
                {
                    _2829 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2829 = _1949;
                }
            }
        }
        int _2849 = S0_COLOR_ARG2 & 15;
        vec4 _2846;
        if (_2849 == 0)
        {
            _2846 = _1949;
        }
        else
        {
            if (_2849 == 2)
            {
                _2846 = _2456;
            }
            else
            {
                if (_2849 == 3)
                {
                    _2846 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2846 = _1949;
                }
            }
        }
        vec4 _2863;
        if (S0_COLOR_OP == 2)
        {
            _2863 = _2829;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2863 = _2846;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2863 = _2829 * _2846;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2863 = (_2829 * _2846) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2863 = _2829 + _2846;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2863 = mix(_2846, _2829, vec4(_2456.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2863 = mix(_2846, _2829, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2863 = mix(_2846, _2829, vec4(_1949.w));
                                    }
                                    else
                                    {
                                        _2863 = _1949;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2915 = S0_ALPHA_ARG1 & 15;
        vec4 _2912;
        if (_2915 == 0)
        {
            _2912 = _1949;
        }
        else
        {
            if (_2915 == 2)
            {
                _2912 = _2456;
            }
            else
            {
                if (_2915 == 3)
                {
                    _2912 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2912 = _1949;
                }
            }
        }
        int _2932 = S0_ALPHA_ARG2 & 15;
        vec4 _2929;
        if (_2932 == 0)
        {
            _2929 = _1949;
        }
        else
        {
            if (_2932 == 2)
            {
                _2929 = _2456;
            }
            else
            {
                if (_2932 == 3)
                {
                    _2929 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2929 = _1949;
                }
            }
        }
        vec4 _2946;
        if (S0_ALPHA_OP == 2)
        {
            _2946 = _2912;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2946 = _2929;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2946 = _2912 * _2929;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2946 = (_2912 * _2929) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2946 = _2912 + _2929;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2946 = mix(_2929, _2912, vec4(_2456.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2946 = mix(_2929, _2912, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2946 = mix(_2929, _2912, vec4(_1949.w));
                                    }
                                    else
                                    {
                                        _2946 = _1949;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2792 = vec4(_2863.xyz, _2946.w);
    }
    else
    {
        _2792 = _1949;
    }
    if (STAGES > 1)
    {
        int _3009 = S1_COLOR_ARG1 & 15;
        vec4 _3006;
        if (_3009 == 0)
        {
            _3006 = _1949;
        }
        else
        {
            if (_3009 == 2)
            {
                _3006 = _1955;
            }
            else
            {
                if (_3009 == 3)
                {
                    _3006 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3006 = _2792;
                }
            }
        }
        int _3026 = S1_COLOR_ARG2 & 15;
        vec4 _3023;
        if (_3026 == 0)
        {
            _3023 = _1949;
        }
        else
        {
            if (_3026 == 2)
            {
                _3023 = _1955;
            }
            else
            {
                if (_3026 == 3)
                {
                    _3023 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3023 = _2792;
                }
            }
        }
        vec4 _3040;
        if (S1_COLOR_OP == 2)
        {
            _3040 = _3006;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _3040 = _3023;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _3040 = _3006 * _3023;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _3040 = (_3006 * _3023) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _3040 = _3006 + _3023;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _3040 = mix(_3023, _3006, vec4(_1955.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _3040 = mix(_3023, _3006, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _3040 = mix(_3023, _3006, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3040 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3092 = S1_ALPHA_ARG1 & 15;
        vec4 _3089;
        if (_3092 == 0)
        {
            _3089 = _1949;
        }
        else
        {
            if (_3092 == 2)
            {
                _3089 = _1955;
            }
            else
            {
                if (_3092 == 3)
                {
                    _3089 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3089 = _2792;
                }
            }
        }
        int _3109 = S1_ALPHA_ARG2 & 15;
        vec4 _3106;
        if (_3109 == 0)
        {
            _3106 = _1949;
        }
        else
        {
            if (_3109 == 2)
            {
                _3106 = _1955;
            }
            else
            {
                if (_3109 == 3)
                {
                    _3106 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3106 = _2792;
                }
            }
        }
        vec4 _3123;
        if (S1_ALPHA_OP == 2)
        {
            _3123 = _3089;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _3123 = _3106;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _3123 = _3089 * _3106;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _3123 = (_3089 * _3106) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _3123 = _3089 + _3106;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _3123 = mix(_3106, _3089, vec4(_1955.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _3123 = mix(_3106, _3089, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _3123 = mix(_3106, _3089, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3123 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2792 = vec4(_3040.xyz, _3123.w);
    }
    if (STAGES > 2)
    {
        int _3186 = S2_COLOR_ARG1 & 15;
        vec4 _3183;
        if (_3186 == 0)
        {
            _3183 = _1949;
        }
        else
        {
            if (_3186 == 2)
            {
                _3183 = _2612;
            }
            else
            {
                if (_3186 == 3)
                {
                    _3183 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3183 = _2792;
                }
            }
        }
        int _3203 = S2_COLOR_ARG2 & 15;
        vec4 _3200;
        if (_3203 == 0)
        {
            _3200 = _1949;
        }
        else
        {
            if (_3203 == 2)
            {
                _3200 = _2612;
            }
            else
            {
                if (_3203 == 3)
                {
                    _3200 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3200 = _2792;
                }
            }
        }
        vec4 _3217;
        if (S2_COLOR_OP == 2)
        {
            _3217 = _3183;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _3217 = _3200;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _3217 = _3183 * _3200;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _3217 = (_3183 * _3200) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _3217 = _3183 + _3200;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _3217 = mix(_3200, _3183, vec4(_2612.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _3217 = mix(_3200, _3183, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _3217 = mix(_3200, _3183, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3217 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3269 = S2_ALPHA_ARG1 & 15;
        vec4 _3266;
        if (_3269 == 0)
        {
            _3266 = _1949;
        }
        else
        {
            if (_3269 == 2)
            {
                _3266 = _2612;
            }
            else
            {
                if (_3269 == 3)
                {
                    _3266 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3266 = _2792;
                }
            }
        }
        int _3286 = S2_ALPHA_ARG2 & 15;
        vec4 _3283;
        if (_3286 == 0)
        {
            _3283 = _1949;
        }
        else
        {
            if (_3286 == 2)
            {
                _3283 = _2612;
            }
            else
            {
                if (_3286 == 3)
                {
                    _3283 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3283 = _2792;
                }
            }
        }
        vec4 _3300;
        if (S2_ALPHA_OP == 2)
        {
            _3300 = _3266;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _3300 = _3283;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _3300 = _3266 * _3283;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _3300 = (_3266 * _3283) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _3300 = _3266 + _3283;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _3300 = mix(_3283, _3266, vec4(_2612.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _3300 = mix(_3283, _3266, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _3300 = mix(_3283, _3266, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3300 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2792 = vec4(_3217.xyz, _3300.w);
    }
    if (STAGES > 3)
    {
        int _3363 = S3_COLOR_ARG1 & 15;
        vec4 _3360;
        if (_3363 == 0)
        {
            _3360 = _1949;
        }
        else
        {
            if (_3363 == 2)
            {
                _3360 = _2690;
            }
            else
            {
                if (_3363 == 3)
                {
                    _3360 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3360 = _2792;
                }
            }
        }
        int _3380 = S3_COLOR_ARG2 & 15;
        vec4 _3377;
        if (_3380 == 0)
        {
            _3377 = _1949;
        }
        else
        {
            if (_3380 == 2)
            {
                _3377 = _2690;
            }
            else
            {
                if (_3380 == 3)
                {
                    _3377 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3377 = _2792;
                }
            }
        }
        vec4 _3394;
        if (S3_COLOR_OP == 2)
        {
            _3394 = _3360;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3394 = _3377;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3394 = _3360 * _3377;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3394 = (_3360 * _3377) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3394 = _3360 + _3377;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3394 = mix(_3377, _3360, vec4(_2690.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3394 = mix(_3377, _3360, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3394 = mix(_3377, _3360, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3394 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3446 = S3_ALPHA_ARG1 & 15;
        vec4 _3443;
        if (_3446 == 0)
        {
            _3443 = _1949;
        }
        else
        {
            if (_3446 == 2)
            {
                _3443 = _2690;
            }
            else
            {
                if (_3446 == 3)
                {
                    _3443 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3443 = _2792;
                }
            }
        }
        int _3463 = S3_ALPHA_ARG2 & 15;
        vec4 _3460;
        if (_3463 == 0)
        {
            _3460 = _1949;
        }
        else
        {
            if (_3463 == 2)
            {
                _3460 = _2690;
            }
            else
            {
                if (_3463 == 3)
                {
                    _3460 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3460 = _2792;
                }
            }
        }
        vec4 _3477;
        if (S3_ALPHA_OP == 2)
        {
            _3477 = _3443;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3477 = _3460;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3477 = _3443 * _3460;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3477 = (_3443 * _3460) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3477 = _3443 + _3460;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3477 = mix(_3460, _3443, vec4(_2690.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3477 = mix(_3460, _3443, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3477 = mix(_3460, _3443, vec4(_2792.w));
                                    }
                                    else
                                    {
                                        _3477 = _2792;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2792 = vec4(_3394.xyz, _3477.w);
    }
    vec4 _6143 = _2792;
    vec4 _6144 = _2792;
    vec4 _6145 = _2792;
    if (lit)
    {
        vec4 _2155 = vec4(0.0, 0.0, 0.0, _1931.w);
        vec4 _3526;
        if (STAGES > 0)
        {
            int _3566 = S0_COLOR_ARG1 & 15;
            vec4 _3563;
            if (_3566 == 0)
            {
                _3563 = _2155;
            }
            else
            {
                if (_3566 == 2)
                {
                    _3563 = _2456;
                }
                else
                {
                    if (_3566 == 3)
                    {
                        _3563 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3563 = _2155;
                    }
                }
            }
            int _3583 = S0_COLOR_ARG2 & 15;
            vec4 _3580;
            if (_3583 == 0)
            {
                _3580 = _2155;
            }
            else
            {
                if (_3583 == 2)
                {
                    _3580 = _2456;
                }
                else
                {
                    if (_3583 == 3)
                    {
                        _3580 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3580 = _2155;
                    }
                }
            }
            vec4 _3597;
            if (S0_COLOR_OP == 2)
            {
                _3597 = _3563;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3597 = _3580;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3597 = _3563 * _3580;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3597 = (_3563 * _3580) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3597 = _3563 + _3580;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3597 = mix(_3580, _3563, vec4(_2456.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3597 = mix(_3580, _3563, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3597 = mix(_3580, _3563, vec4(_1931.w));
                                        }
                                        else
                                        {
                                            _3597 = _2155;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3649 = S0_ALPHA_ARG1 & 15;
            vec4 _3646;
            if (_3649 == 0)
            {
                _3646 = _2155;
            }
            else
            {
                if (_3649 == 2)
                {
                    _3646 = _2456;
                }
                else
                {
                    if (_3649 == 3)
                    {
                        _3646 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3646 = _2155;
                    }
                }
            }
            int _3666 = S0_ALPHA_ARG2 & 15;
            vec4 _3663;
            if (_3666 == 0)
            {
                _3663 = _2155;
            }
            else
            {
                if (_3666 == 2)
                {
                    _3663 = _2456;
                }
                else
                {
                    if (_3666 == 3)
                    {
                        _3663 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3663 = _2155;
                    }
                }
            }
            vec4 _3680;
            if (S0_ALPHA_OP == 2)
            {
                _3680 = _3646;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3680 = _3663;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3680 = _3646 * _3663;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3680 = (_3646 * _3663) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3680 = _3646 + _3663;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3680 = mix(_3663, _3646, vec4(_2456.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3680 = mix(_3663, _3646, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3680 = mix(_3663, _3646, vec4(_1931.w));
                                        }
                                        else
                                        {
                                            _3680 = _2155;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3526 = vec4(_3597.xyz, _3680.w);
        }
        else
        {
            _3526 = _2155;
        }
        if (STAGES > 1)
        {
            int _3743 = S1_COLOR_ARG1 & 15;
            vec4 _3740;
            if (_3743 == 0)
            {
                _3740 = _2155;
            }
            else
            {
                if (_3743 == 2)
                {
                    _3740 = _1955;
                }
                else
                {
                    if (_3743 == 3)
                    {
                        _3740 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3740 = _3526;
                    }
                }
            }
            int _3760 = S1_COLOR_ARG2 & 15;
            vec4 _3757;
            if (_3760 == 0)
            {
                _3757 = _2155;
            }
            else
            {
                if (_3760 == 2)
                {
                    _3757 = _1955;
                }
                else
                {
                    if (_3760 == 3)
                    {
                        _3757 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3757 = _3526;
                    }
                }
            }
            vec4 _3774;
            if (S1_COLOR_OP == 2)
            {
                _3774 = _3740;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3774 = _3757;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3774 = _3740 * _3757;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3774 = (_3740 * _3757) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3774 = _3740 + _3757;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3774 = mix(_3757, _3740, vec4(_1955.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3774 = mix(_3757, _3740, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3774 = mix(_3757, _3740, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _3774 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3826 = S1_ALPHA_ARG1 & 15;
            vec4 _3823;
            if (_3826 == 0)
            {
                _3823 = _2155;
            }
            else
            {
                if (_3826 == 2)
                {
                    _3823 = _1955;
                }
                else
                {
                    if (_3826 == 3)
                    {
                        _3823 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3823 = _3526;
                    }
                }
            }
            int _3843 = S1_ALPHA_ARG2 & 15;
            vec4 _3840;
            if (_3843 == 0)
            {
                _3840 = _2155;
            }
            else
            {
                if (_3843 == 2)
                {
                    _3840 = _1955;
                }
                else
                {
                    if (_3843 == 3)
                    {
                        _3840 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3840 = _3526;
                    }
                }
            }
            vec4 _3857;
            if (S1_ALPHA_OP == 2)
            {
                _3857 = _3823;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3857 = _3840;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3857 = _3823 * _3840;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3857 = (_3823 * _3840) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3857 = _3823 + _3840;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3857 = mix(_3840, _3823, vec4(_1955.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3857 = mix(_3840, _3823, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3857 = mix(_3840, _3823, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _3857 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3526 = vec4(_3774.xyz, _3857.w);
        }
        if (STAGES > 2)
        {
            int _3920 = S2_COLOR_ARG1 & 15;
            vec4 _3917;
            if (_3920 == 0)
            {
                _3917 = _2155;
            }
            else
            {
                if (_3920 == 2)
                {
                    _3917 = _2612;
                }
                else
                {
                    if (_3920 == 3)
                    {
                        _3917 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3917 = _3526;
                    }
                }
            }
            int _3937 = S2_COLOR_ARG2 & 15;
            vec4 _3934;
            if (_3937 == 0)
            {
                _3934 = _2155;
            }
            else
            {
                if (_3937 == 2)
                {
                    _3934 = _2612;
                }
                else
                {
                    if (_3937 == 3)
                    {
                        _3934 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3934 = _3526;
                    }
                }
            }
            vec4 _3951;
            if (S2_COLOR_OP == 2)
            {
                _3951 = _3917;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3951 = _3934;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3951 = _3917 * _3934;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3951 = (_3917 * _3934) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3951 = _3917 + _3934;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3951 = mix(_3934, _3917, vec4(_2612.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3951 = mix(_3934, _3917, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3951 = mix(_3934, _3917, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _3951 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4003 = S2_ALPHA_ARG1 & 15;
            vec4 _4000;
            if (_4003 == 0)
            {
                _4000 = _2155;
            }
            else
            {
                if (_4003 == 2)
                {
                    _4000 = _2612;
                }
                else
                {
                    if (_4003 == 3)
                    {
                        _4000 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4000 = _3526;
                    }
                }
            }
            int _4020 = S2_ALPHA_ARG2 & 15;
            vec4 _4017;
            if (_4020 == 0)
            {
                _4017 = _2155;
            }
            else
            {
                if (_4020 == 2)
                {
                    _4017 = _2612;
                }
                else
                {
                    if (_4020 == 3)
                    {
                        _4017 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4017 = _3526;
                    }
                }
            }
            vec4 _4034;
            if (S2_ALPHA_OP == 2)
            {
                _4034 = _4000;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4034 = _4017;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4034 = _4000 * _4017;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4034 = (_4000 * _4017) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4034 = _4000 + _4017;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4034 = mix(_4017, _4000, vec4(_2612.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4034 = mix(_4017, _4000, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4034 = mix(_4017, _4000, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _4034 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3526 = vec4(_3951.xyz, _4034.w);
        }
        if (STAGES > 3)
        {
            int _4097 = S3_COLOR_ARG1 & 15;
            vec4 _4094;
            if (_4097 == 0)
            {
                _4094 = _2155;
            }
            else
            {
                if (_4097 == 2)
                {
                    _4094 = _2690;
                }
                else
                {
                    if (_4097 == 3)
                    {
                        _4094 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4094 = _3526;
                    }
                }
            }
            int _4114 = S3_COLOR_ARG2 & 15;
            vec4 _4111;
            if (_4114 == 0)
            {
                _4111 = _2155;
            }
            else
            {
                if (_4114 == 2)
                {
                    _4111 = _2690;
                }
                else
                {
                    if (_4114 == 3)
                    {
                        _4111 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4111 = _3526;
                    }
                }
            }
            vec4 _4128;
            if (S3_COLOR_OP == 2)
            {
                _4128 = _4094;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4128 = _4111;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4128 = _4094 * _4111;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4128 = (_4094 * _4111) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4128 = _4094 + _4111;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4128 = mix(_4111, _4094, vec4(_2690.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4128 = mix(_4111, _4094, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4128 = mix(_4111, _4094, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _4128 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4180 = S3_ALPHA_ARG1 & 15;
            vec4 _4177;
            if (_4180 == 0)
            {
                _4177 = _2155;
            }
            else
            {
                if (_4180 == 2)
                {
                    _4177 = _2690;
                }
                else
                {
                    if (_4180 == 3)
                    {
                        _4177 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4177 = _3526;
                    }
                }
            }
            int _4197 = S3_ALPHA_ARG2 & 15;
            vec4 _4194;
            if (_4197 == 0)
            {
                _4194 = _2155;
            }
            else
            {
                if (_4197 == 2)
                {
                    _4194 = _2690;
                }
                else
                {
                    if (_4197 == 3)
                    {
                        _4194 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4194 = _3526;
                    }
                }
            }
            vec4 _4211;
            if (S3_ALPHA_OP == 2)
            {
                _4211 = _4177;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4211 = _4194;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4211 = _4177 * _4194;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4211 = (_4177 * _4194) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4211 = _4177 + _4194;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4211 = mix(_4194, _4177, vec4(_2690.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4211 = mix(_4194, _4177, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4211 = mix(_4194, _4177, vec4(_3526.w));
                                        }
                                        else
                                        {
                                            _4211 = _3526;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3526 = vec4(_4128.xyz, _4211.w);
        }
        _6144 = _3526;
        vec4 _4261;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _4261 = vec4(clamp(_1931.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1931.w);
                break;
            }
            _4261 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1931.w);
            break;
        } while(false);
        vec4 _4305;
        if (STAGES > 0)
        {
            int _4345 = S0_COLOR_ARG1 & 15;
            vec4 _4342;
            if (_4345 == 0)
            {
                _4342 = _4261;
            }
            else
            {
                if (_4345 == 2)
                {
                    _4342 = _2456;
                }
                else
                {
                    if (_4345 == 3)
                    {
                        _4342 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4342 = _4261;
                    }
                }
            }
            int _4362 = S0_COLOR_ARG2 & 15;
            vec4 _4359;
            if (_4362 == 0)
            {
                _4359 = _4261;
            }
            else
            {
                if (_4362 == 2)
                {
                    _4359 = _2456;
                }
                else
                {
                    if (_4362 == 3)
                    {
                        _4359 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4359 = _4261;
                    }
                }
            }
            vec4 _4376;
            if (S0_COLOR_OP == 2)
            {
                _4376 = _4342;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4376 = _4359;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4376 = _4342 * _4359;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4376 = (_4342 * _4359) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4376 = _4342 + _4359;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4376 = mix(_4359, _4342, vec4(_2456.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4376 = mix(_4359, _4342, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4376 = mix(_4359, _4342, vec4(_4261.w));
                                        }
                                        else
                                        {
                                            _4376 = _4261;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4428 = S0_ALPHA_ARG1 & 15;
            vec4 _4425;
            if (_4428 == 0)
            {
                _4425 = _4261;
            }
            else
            {
                if (_4428 == 2)
                {
                    _4425 = _2456;
                }
                else
                {
                    if (_4428 == 3)
                    {
                        _4425 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4425 = _4261;
                    }
                }
            }
            int _4445 = S0_ALPHA_ARG2 & 15;
            vec4 _4442;
            if (_4445 == 0)
            {
                _4442 = _4261;
            }
            else
            {
                if (_4445 == 2)
                {
                    _4442 = _2456;
                }
                else
                {
                    if (_4445 == 3)
                    {
                        _4442 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4442 = _4261;
                    }
                }
            }
            vec4 _4459;
            if (S0_ALPHA_OP == 2)
            {
                _4459 = _4425;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4459 = _4442;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4459 = _4425 * _4442;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4459 = (_4425 * _4442) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4459 = _4425 + _4442;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4459 = mix(_4442, _4425, vec4(_2456.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4459 = mix(_4442, _4425, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4459 = mix(_4442, _4425, vec4(_4261.w));
                                        }
                                        else
                                        {
                                            _4459 = _4261;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4305 = vec4(_4376.xyz, _4459.w);
        }
        else
        {
            _4305 = _4261;
        }
        if (STAGES > 1)
        {
            int _4522 = S1_COLOR_ARG1 & 15;
            vec4 _4519;
            if (_4522 == 0)
            {
                _4519 = _4261;
            }
            else
            {
                if (_4522 == 2)
                {
                    _4519 = _1955;
                }
                else
                {
                    if (_4522 == 3)
                    {
                        _4519 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4519 = _4305;
                    }
                }
            }
            int _4539 = S1_COLOR_ARG2 & 15;
            vec4 _4536;
            if (_4539 == 0)
            {
                _4536 = _4261;
            }
            else
            {
                if (_4539 == 2)
                {
                    _4536 = _1955;
                }
                else
                {
                    if (_4539 == 3)
                    {
                        _4536 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4536 = _4305;
                    }
                }
            }
            vec4 _4553;
            if (S1_COLOR_OP == 2)
            {
                _4553 = _4519;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4553 = _4536;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4553 = _4519 * _4536;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4553 = (_4519 * _4536) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4553 = _4519 + _4536;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4553 = mix(_4536, _4519, vec4(_1955.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4553 = mix(_4536, _4519, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4553 = mix(_4536, _4519, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4553 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4605 = S1_ALPHA_ARG1 & 15;
            vec4 _4602;
            if (_4605 == 0)
            {
                _4602 = _4261;
            }
            else
            {
                if (_4605 == 2)
                {
                    _4602 = _1955;
                }
                else
                {
                    if (_4605 == 3)
                    {
                        _4602 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4602 = _4305;
                    }
                }
            }
            int _4622 = S1_ALPHA_ARG2 & 15;
            vec4 _4619;
            if (_4622 == 0)
            {
                _4619 = _4261;
            }
            else
            {
                if (_4622 == 2)
                {
                    _4619 = _1955;
                }
                else
                {
                    if (_4622 == 3)
                    {
                        _4619 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4619 = _4305;
                    }
                }
            }
            vec4 _4636;
            if (S1_ALPHA_OP == 2)
            {
                _4636 = _4602;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4636 = _4619;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4636 = _4602 * _4619;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4636 = (_4602 * _4619) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4636 = _4602 + _4619;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4636 = mix(_4619, _4602, vec4(_1955.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4636 = mix(_4619, _4602, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4636 = mix(_4619, _4602, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4636 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4305 = vec4(_4553.xyz, _4636.w);
        }
        if (STAGES > 2)
        {
            int _4699 = S2_COLOR_ARG1 & 15;
            vec4 _4696;
            if (_4699 == 0)
            {
                _4696 = _4261;
            }
            else
            {
                if (_4699 == 2)
                {
                    _4696 = _2612;
                }
                else
                {
                    if (_4699 == 3)
                    {
                        _4696 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4696 = _4305;
                    }
                }
            }
            int _4716 = S2_COLOR_ARG2 & 15;
            vec4 _4713;
            if (_4716 == 0)
            {
                _4713 = _4261;
            }
            else
            {
                if (_4716 == 2)
                {
                    _4713 = _2612;
                }
                else
                {
                    if (_4716 == 3)
                    {
                        _4713 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4713 = _4305;
                    }
                }
            }
            vec4 _4730;
            if (S2_COLOR_OP == 2)
            {
                _4730 = _4696;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4730 = _4713;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4730 = _4696 * _4713;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4730 = (_4696 * _4713) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4730 = _4696 + _4713;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4730 = mix(_4713, _4696, vec4(_2612.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4730 = mix(_4713, _4696, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4730 = mix(_4713, _4696, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4730 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4782 = S2_ALPHA_ARG1 & 15;
            vec4 _4779;
            if (_4782 == 0)
            {
                _4779 = _4261;
            }
            else
            {
                if (_4782 == 2)
                {
                    _4779 = _2612;
                }
                else
                {
                    if (_4782 == 3)
                    {
                        _4779 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4779 = _4305;
                    }
                }
            }
            int _4799 = S2_ALPHA_ARG2 & 15;
            vec4 _4796;
            if (_4799 == 0)
            {
                _4796 = _4261;
            }
            else
            {
                if (_4799 == 2)
                {
                    _4796 = _2612;
                }
                else
                {
                    if (_4799 == 3)
                    {
                        _4796 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4796 = _4305;
                    }
                }
            }
            vec4 _4813;
            if (S2_ALPHA_OP == 2)
            {
                _4813 = _4779;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4813 = _4796;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4813 = _4779 * _4796;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4813 = (_4779 * _4796) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4813 = _4779 + _4796;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4813 = mix(_4796, _4779, vec4(_2612.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4813 = mix(_4796, _4779, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4813 = mix(_4796, _4779, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4813 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4305 = vec4(_4730.xyz, _4813.w);
        }
        if (STAGES > 3)
        {
            int _4876 = S3_COLOR_ARG1 & 15;
            vec4 _4873;
            if (_4876 == 0)
            {
                _4873 = _4261;
            }
            else
            {
                if (_4876 == 2)
                {
                    _4873 = _2690;
                }
                else
                {
                    if (_4876 == 3)
                    {
                        _4873 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4873 = _4305;
                    }
                }
            }
            int _4893 = S3_COLOR_ARG2 & 15;
            vec4 _4890;
            if (_4893 == 0)
            {
                _4890 = _4261;
            }
            else
            {
                if (_4893 == 2)
                {
                    _4890 = _2690;
                }
                else
                {
                    if (_4893 == 3)
                    {
                        _4890 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4890 = _4305;
                    }
                }
            }
            vec4 _4907;
            if (S3_COLOR_OP == 2)
            {
                _4907 = _4873;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4907 = _4890;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4907 = _4873 * _4890;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4907 = (_4873 * _4890) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4907 = _4873 + _4890;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4907 = mix(_4890, _4873, vec4(_2690.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4907 = mix(_4890, _4873, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4907 = mix(_4890, _4873, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4907 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4959 = S3_ALPHA_ARG1 & 15;
            vec4 _4956;
            if (_4959 == 0)
            {
                _4956 = _4261;
            }
            else
            {
                if (_4959 == 2)
                {
                    _4956 = _2690;
                }
                else
                {
                    if (_4959 == 3)
                    {
                        _4956 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4956 = _4305;
                    }
                }
            }
            int _4976 = S3_ALPHA_ARG2 & 15;
            vec4 _4973;
            if (_4976 == 0)
            {
                _4973 = _4261;
            }
            else
            {
                if (_4976 == 2)
                {
                    _4973 = _2690;
                }
                else
                {
                    if (_4976 == 3)
                    {
                        _4973 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4973 = _4305;
                    }
                }
            }
            vec4 _4990;
            if (S3_ALPHA_OP == 2)
            {
                _4990 = _4956;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4990 = _4973;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4990 = _4956 * _4973;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4990 = (_4956 * _4973) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4990 = _4956 + _4973;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4990 = mix(_4973, _4956, vec4(_2690.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4990 = mix(_4973, _4956, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4990 = mix(_4973, _4956, vec4(_4305.w));
                                        }
                                        else
                                        {
                                            _4990 = _4305;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4305 = vec4(_4907.xyz, _4990.w);
        }
        _6145 = _4305;
    }
    if (ALPHA_TEST != 0)
    {
        if (_6143.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _6150 = _6143;
    vec4 _6151 = _6144;
    vec4 _6152 = _6145;
    vec3 _5039;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _5100 = length(vNormal.xyz);
        vec3 _5097;
        if (_5100 > 9.9999999747524270787835121154785e-07)
        {
            _5097 = vNormal.xyz / vec3(_5100);
        }
        else
        {
            _5097 = vec3(0.0, 0.0, -1.0);
        }
        _5039 = _5097;
    }
    else
    {
        vec3 _5093 = dFdx(vView.xyz);
        vec3 _5096 = dFdy(vView.xyz);
        vec3 _5068 = normalize(cross(_5093, _5096));
        vec3 _5062;
        if (dot(_5068, vView.xyz) > 0.0)
        {
            _5062 = -_5068;
        }
        else
        {
            _5062 = _5068;
        }
        float _5075 = length(vNormal.xyz);
        if (_5075 > 9.9999999747524270787835121154785e-07)
        {
            _5062 = vNormal.xyz / vec3(_5075);
        }
        else
        {
            _5062 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_5062, _5062) < (-0.89999997615814208984375))
        {
            _5062 = -_5062;
        }
        _5039 = _5062;
    }
    vec3 _5109;
    if (lit)
    {
        vec3 _5233 = clamp(_6150.xyz, vec3(0.0), vec3(1.0));
        vec3 _5239 = abs(_5233);
        vec3 _5241 = _5239 * vec3(0.077399380505084991455078125);
        vec3 _5246 = pow((_5239 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5234;
        if (_5239.x <= 0.040449999272823333740234375)
        {
            _5234 = _5241.x;
        }
        else
        {
            _5234 = _5246.x;
        }
        float _5235;
        if (_5239.y <= 0.040449999272823333740234375)
        {
            _5235 = _5241.y;
        }
        else
        {
            _5235 = _5246.y;
        }
        float _5236;
        if (_5239.z <= 0.040449999272823333740234375)
        {
            _5236 = _5241.z;
        }
        else
        {
            _5236 = _5246.z;
        }
        vec3 _5278 = clamp(_6151.xyz, vec3(0.0), vec3(1.0));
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
        _5109 = max((vec3(ivec3(sign(_5233))) * vec3(_5234, _5235, _5236)) - (vec3(ivec3(sign(_5278))) * vec3(_5279, _5280, _5281)), vec3(0.0));
    }
    else
    {
        _5109 = vec3(0.0);
    }
    bool _5327 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _5110;
    if (lit)
    {
        _5110 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _5110 = false;
    }
    float _5111;
    if (_5110)
    {
        _5111 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _5111 = 0.0;
    }
    vec3 _5112;
    float _5113;
    if (_5327)
    {
        vec3 _5335 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5372 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5376 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5380 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5381 = cross(_5376, _5380);
        vec2 _5155 = (vec3(dot(_5335, _5381), dot(_5335, cross(_5380, _5372)), _6188) / vec3(dot(_5372, _5381))).xy;
        float _5476;
        do
        {
            if (ScenePuddles_1.gPuddleShape.y >= 1.0)
            {
                _5476 = 0.0;
                break;
            }
            vec2 _5487 = _5155 * ScenePuddles_1.gPuddleShape.x;
            float _5488 = _5487.x;
            float _5490 = _5487.y;
            vec2 _5499 = (vec2((_5488 * 0.800000011920928955078125) - (_5490 * 0.60000002384185791015625), (_5488 * 0.60000002384185791015625) + (_5490 * 0.800000011920928955078125)) * 2.730000019073486328125) + vec2(17.299999237060546875);
            vec2 _5515 = floor(_5487);
            vec2 _5516 = _5487 - _5515;
            vec2 _5521 = (_5516 * _5516) * (vec2(3.0) - (_5516 * 2.0));
            vec3 _5540 = fract(vec3(_5515.xyx) * 0.103100001811981201171875);
            vec3 _5546 = _5540 + vec3(dot(_5540, _5540.yzx + vec3(33.3300018310546875)));
            vec3 _5559 = fract(vec3((_5515 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5565 = _5559 + vec3(dot(_5559, _5559.yzx + vec3(33.3300018310546875)));
            vec3 _5578 = fract(vec3((_5515 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5584 = _5578 + vec3(dot(_5578, _5578.yzx + vec3(33.3300018310546875)));
            vec3 _5597 = fract(vec3((_5515 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5603 = _5597 + vec3(dot(_5597, _5597.yzx + vec3(33.3300018310546875)));
            float _5529 = _5521.x;
            vec2 _5612 = floor(_5499);
            vec2 _5613 = _5499 - _5612;
            vec2 _5618 = (_5613 * _5613) * (vec2(3.0) - (_5613 * 2.0));
            vec3 _5637 = fract(vec3(_5612.xyx) * 0.103100001811981201171875);
            vec3 _5643 = _5637 + vec3(dot(_5637, _5637.yzx + vec3(33.3300018310546875)));
            vec3 _5656 = fract(vec3((_5612 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5662 = _5656 + vec3(dot(_5656, _5656.yzx + vec3(33.3300018310546875)));
            vec3 _5675 = fract(vec3((_5612 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5681 = _5675 + vec3(dot(_5675, _5675.yzx + vec3(33.3300018310546875)));
            vec3 _5694 = fract(vec3((_5612 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5700 = _5694 + vec3(dot(_5694, _5694.yzx + vec3(33.3300018310546875)));
            float _5626 = _5618.x;
            float _5505 = mix(mix(mix(fract((_5546.x + _5546.y) * _5546.z), fract((_5565.x + _5565.y) * _5565.z), _5529), mix(fract((_5584.x + _5584.y) * _5584.z), fract((_5603.x + _5603.y) * _5603.z), _5529), _5521.y), mix(mix(fract((_5643.x + _5643.y) * _5643.z), fract((_5662.x + _5662.y) * _5662.z), _5626), mix(fract((_5681.x + _5681.y) * _5681.z), fract((_5700.x + _5700.y) * _5700.z), _5626), _5618.y), 0.3499999940395355224609375) - ScenePuddles_1.gPuddleShape.y;
            _5476 = clamp(_5505 * ScenePuddles_1.gPuddleShape.z, 0.0, 1.0);
            break;
        } while(false);
        vec3 _5161 = _5109;
        vec3 _5708;
        do
        {
            bool _5709;
            if (ScenePuddles_1.gPuddleRipple.x <= 0.0)
            {
                _5709 = true;
            }
            else
            {
                _5709 = _5476 <= 0.0;
            }
            if (_5709)
            {
                _5708 = _5039;
                break;
            }
            vec2 _5725 = _5155 * ScenePuddles_1.gPuddleRipple.y;
            vec2 _5751;
            do
            {
                vec2 _5756 = floor(_5725);
                vec3 _5810 = fract(vec3(_5756.xyx) * 0.103100001811981201171875);
                vec3 _5816 = _5810 + vec3(dot(_5810, _5810.yzx + vec3(33.3300018310546875)));
                float _5822 = fract((_5816.x + _5816.y) * _5816.z);
                vec3 _5829 = fract(vec3(_5756.yxy) * 0.103100001811981201171875);
                vec3 _5835 = _5829 + vec3(dot(_5829, _5829.yzx + vec3(33.3300018310546875)));
                float _5841 = fract((_5835.x + _5835.y) * _5835.z);
                float _5775 = fract(((SceneFrame_1.gFrameTime.x * ScenePuddles_1.gPuddleRipple.z) + _5822) + _5841);
                vec2 _5776 = (_5725 - _5756) - (vec2(0.300000011920928955078125) + (vec2(_5822, _5841) * 0.39999997615814208984375));
                float _5777 = length(_5776);
                float _5779 = _5777 - (_5775 * 0.300000011920928955078125);
                bool _5752;
                if (abs(_5779 * 16.666667938232421875) >= 1.0)
                {
                    _5752 = true;
                }
                else
                {
                    _5752 = _5777 < 9.9999999747524270787835121154785e-07;
                }
                if (_5752)
                {
                    _5751 = vec2(0.0);
                    break;
                }
                float _5789 = 1.0 - _5775;
                _5751 = (_5776 / vec2(_5777)) * (((_5789 * _5789) * 0.5) * (cos(_5779 * 52.359882354736328125) + cos(_5779 * 104.71976470947265625)));
                break;
            } while(false);
            vec2 _5731 = _5725 + vec2(0.5);
            vec2 _5843;
            do
            {
                vec2 _5848 = floor(_5731);
                vec3 _5902 = fract(vec3((_5848 + vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5908 = _5902 + vec3(dot(_5902, _5902.yzx + vec3(33.3300018310546875)));
                float _5914 = fract((_5908.x + _5908.y) * _5908.z);
                vec3 _5921 = fract(vec3((_5848.yx - vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5927 = _5921 + vec3(dot(_5921, _5921.yzx + vec3(33.3300018310546875)));
                float _5933 = fract((_5927.x + _5927.y) * _5927.z);
                float _5867 = fract((((SceneFrame_1.gFrameTime.x + 0.37000000476837158203125) * ScenePuddles_1.gPuddleRipple.z) + _5914) + _5933);
                vec2 _5868 = (_5731 - _5848) - (vec2(0.300000011920928955078125) + (vec2(_5914, _5933) * 0.39999997615814208984375));
                float _5869 = length(_5868);
                float _5871 = _5869 - (_5867 * 0.300000011920928955078125);
                bool _5844;
                if (abs(_5871 * 16.666667938232421875) >= 1.0)
                {
                    _5844 = true;
                }
                else
                {
                    _5844 = _5869 < 9.9999999747524270787835121154785e-07;
                }
                if (_5844)
                {
                    _5843 = vec2(0.0);
                    break;
                }
                float _5881 = 1.0 - _5867;
                _5843 = (_5868 / vec2(_5869)) * (((_5881 * _5881) * 0.5) * (cos(_5871 * 52.359882354736328125) + cos(_5871 * 104.71976470947265625)));
                break;
            } while(false);
            _5708 = normalize(_5039 - (vec4((_5751 + _5843) * (ScenePuddles_1.gPuddleRipple.x * _5476), 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
            break;
        } while(false);
        _5109 = _5708;
        _5113 = _5476;
        _5112 = _5161 * mix(1.0, ScenePuddles_1.gPuddleShape.w, _5476);
    }
    else
    {
        vec3 _5150 = _5109;
        _5109 = _5039;
        _5113 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
        _5112 = _5150;
    }
    if (_5327)
    {
        _5111 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _6121 = vec4(_5112, _5111);
    int _5114;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _5114 = 3;
        }
        else
        {
            _5114 = 1;
        }
    }
    else
    {
        _5114 = 0;
    }
    vec3 _5983 = _5109 / vec3((abs(_5109.x) + abs(_5109.y)) + abs(_5109.z));
    vec2 _5969;
    if (_5983.z < 0.0)
    {
        float _5970;
        if (_5983.x >= 0.0)
        {
            _5970 = 1.0;
        }
        else
        {
            _5970 = -1.0;
        }
        float _5971;
        if (_5983.y >= 0.0)
        {
            _5971 = 1.0;
        }
        else
        {
            _5971 = -1.0;
        }
        _5969 = (vec2(1.0) - abs(_5983.yx)) * vec2(_5970, _5971);
    }
    else
    {
        _5969 = _5983.xy;
    }
    if (lit)
    {
        int _5193 = _5114;
        if (_5327)
        {
            _5114 = 1024;
        }
        else
        {
            _5114 = 0;
        }
        _5111 = float((_5193 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _5114);
    }
    else
    {
        _5111 = 0.0;
    }
    vec4 _6122 = vec4((_5969 * 0.5) + vec2(0.5), _5113, _5111);
    if (_5327)
    {
        vec3 _6027 = _5109.xzy / vec3((abs(_5109.x) + abs(_5109.y)) + abs(_5109.z));
        vec2 _6012;
        if (_6027.z < 0.0)
        {
            float _6013;
            if (_6027.x >= 0.0)
            {
                _6013 = 1.0;
            }
            else
            {
                _6013 = -1.0;
            }
            float _6014;
            if (_6027.y >= 0.0)
            {
                _6014 = 1.0;
            }
            else
            {
                _6014 = -1.0;
            }
            _6012 = (vec2(1.0) - abs(_6027.yx)) * vec2(_6013, _6014);
        }
        else
        {
            _6012 = _6027.xy;
        }
        vec4 _6182 = _6122;
        _6182.x = _6012.x;
        _6182.y = _6012.y;
        _6182.z = 2.0 + _5113;
        _6122 = _6182;
    }
    float _6053;
    if (vView.w != 0.0)
    {
        _6053 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _6053 = 1.0;
    }
    vec4 _6123 = vec4(SceneEnvironment_1.gFogColor.xyz, _6053);
    vec3 _6078 = clamp(_6152.xyz, vec3(0.0), vec3(1.0));
    vec3 _6084 = abs(_6078);
    vec3 _6086 = _6084 * vec3(0.077399380505084991455078125);
    vec3 _6091 = pow((_6084 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _6079;
    if (_6084.x <= 0.040449999272823333740234375)
    {
        _6079 = _6086.x;
    }
    else
    {
        _6079 = _6091.x;
    }
    float _6080;
    if (_6084.y <= 0.040449999272823333740234375)
    {
        _6080 = _6086.y;
    }
    else
    {
        _6080 = _6091.y;
    }
    float _6081;
    if (_6084.z <= 0.040449999272823333740234375)
    {
        _6081 = _6086.z;
    }
    else
    {
        _6081 = _6091.z;
    }
    rhi_FragColor = _6121;
    rhi_FragColor1 = _6122;
    rhi_FragColor2 = _6123;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_6078))) * vec3(_6079, _6080, _6081), 1.0);
}

