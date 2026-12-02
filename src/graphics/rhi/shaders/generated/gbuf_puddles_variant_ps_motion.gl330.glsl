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
float _6013;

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
    vec4 _1829;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1829 = vDiffuse;
    }
    else
    {
        _1829 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1860 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1861 = STAGES > 0;
    vec4 _1847;
    if (_1861)
    {
        if (S0_TEX != 0)
        {
            vec2 _2045;
            if (S0_UV == 1)
            {
                _2045 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _2045 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _2045 = vUv3;
                    }
                    else
                    {
                        _2045 = vUv0;
                    }
                }
            }
            _1847 = texture(tex0, _2045);
        }
        else
        {
            _1847 = vec4(1.0);
        }
    }
    else
    {
        _1847 = vec4(1.0);
    }
    bool _1873 = STAGES > 1;
    vec4 _1848;
    vec2 _1849;
    if (_1873)
    {
        if (S1_TEX != 0)
        {
            vec2 _2065;
            if (S1_UV == 1)
            {
                _2065 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _2065 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _2065 = vUv3;
                    }
                    else
                    {
                        _2065 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _2085;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _2104 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _2107 = cos(_2104) * SceneMaterial_1.gStageBump.data[0].x;
                        float _2109 = sin(_2104) * SceneMaterial_1.gStageBump.data[0].x;
                        _2085 = vec4(_2107, _2109, -_2109, _2107);
                    }
                    else
                    {
                        _2085 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _2121 = ((_1847.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2123 = _2121.x;
                    float _2126 = _2121.y;
                    _1849 = _2065 + vec2((_2085.x * _2123) + (_2085.z * _2126), (_2085.y * _2123) + (_2085.w * _2126));
                }
                else
                {
                    _1849 = _2065;
                }
            }
            else
            {
                _1849 = _2065;
            }
            _1848 = texture(tex1, _1849);
        }
        else
        {
            _1848 = vec4(1.0);
        }
    }
    else
    {
        _1848 = vec4(1.0);
    }
    bool _1898 = STAGES > 2;
    vec4 _1850;
    if (_1898)
    {
        if (S2_TEX != 0)
        {
            vec2 _2135;
            if (S2_UV == 1)
            {
                _2135 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _2135 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _2135 = vUv3;
                    }
                    else
                    {
                        _2135 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _2155;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _2174 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _2177 = cos(_2174) * SceneMaterial_1.gStageBump.data[1].x;
                        float _2179 = sin(_2174) * SceneMaterial_1.gStageBump.data[1].x;
                        _2155 = vec4(_2177, _2179, -_2179, _2177);
                    }
                    else
                    {
                        _2155 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _2191 = ((_1848.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2193 = _2191.x;
                    float _2196 = _2191.y;
                    _1849 = _2135 + vec2((_2155.x * _2193) + (_2155.z * _2196), (_2155.y * _2193) + (_2155.w * _2196));
                }
                else
                {
                    _1849 = _2135;
                }
            }
            else
            {
                _1849 = _2135;
            }
            _1850 = texture(tex2, _1849);
        }
        else
        {
            _1850 = vec4(1.0);
        }
    }
    else
    {
        _1850 = vec4(1.0);
    }
    bool _1923 = STAGES > 3;
    vec4 _1851;
    if (_1923)
    {
        if (S3_TEX != 0)
        {
            vec2 _2205;
            if (S3_UV == 1)
            {
                _2205 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _2205 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _2205 = vUv3;
                    }
                    else
                    {
                        _2205 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _2225;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2244 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2247 = cos(_2244) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2249 = sin(_2244) * SceneMaterial_1.gStageBump.data[2].x;
                        _2225 = vec4(_2247, _2249, -_2249, _2247);
                    }
                    else
                    {
                        _2225 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2261 = ((_1850.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2263 = _2261.x;
                    float _2266 = _2261.y;
                    _1849 = _2205 + vec2((_2225.x * _2263) + (_2225.z * _2266), (_2225.y * _2263) + (_2225.w * _2266));
                }
                else
                {
                    _1849 = _2205;
                }
            }
            else
            {
                _1849 = _2205;
            }
            _1851 = texture(tex3, _1849);
        }
        else
        {
            _1851 = vec4(1.0);
        }
    }
    else
    {
        _1851 = vec4(1.0);
    }
    if (_1861)
    {
        if (S0_TEX == 2)
        {
            if (_1847.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1873)
    {
        if (S1_TEX == 2)
        {
            if (_1848.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1898)
    {
        if (S2_TEX == 2)
        {
            if (_1850.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1923)
    {
        if (S3_TEX == 2)
        {
            if (_1851.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1852;
    if (_1860)
    {
        _1852 = S0_COLOR_OP != 22;
    }
    else
    {
        _1852 = false;
    }
    vec4 _2275;
    if (_1852)
    {
        vec3 _2324 = clamp(_1847.xyz, vec3(0.0), vec3(1.0));
        vec3 _2292 = _2324 * 12.9200000762939453125;
        vec3 _2296 = (pow(_2324, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2286;
        if (_2324.x <= 0.003130800090730190277099609375)
        {
            _2286 = _2292.x;
        }
        else
        {
            _2286 = _2296.x;
        }
        float _2287;
        if (_2324.y <= 0.003130800090730190277099609375)
        {
            _2287 = _2292.y;
        }
        else
        {
            _2287 = _2296.y;
        }
        float _2288;
        if (_2324.z <= 0.003130800090730190277099609375)
        {
            _2288 = _2292.z;
        }
        else
        {
            _2288 = _2296.z;
        }
        _2275 = vec4(vec3(_2286, _2287, _2288), _1847.w);
    }
    else
    {
        _2275 = _1847;
    }
    bool _2325;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2325 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2325 = false;
    }
    vec4 _2326;
    if (_2325)
    {
        _2326 = vec4(0.0, 0.0, 0.0, _2275.w);
    }
    else
    {
        _2326 = _2275;
    }
    if (_1860)
    {
        _1852 = S1_COLOR_OP != 22;
    }
    else
    {
        _1852 = false;
    }
    vec4 _2353;
    if (_1852)
    {
        vec3 _2402 = clamp(_1848.xyz, vec3(0.0), vec3(1.0));
        vec3 _2370 = _2402 * 12.9200000762939453125;
        vec3 _2374 = (pow(_2402, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2364;
        if (_2402.x <= 0.003130800090730190277099609375)
        {
            _2364 = _2370.x;
        }
        else
        {
            _2364 = _2374.x;
        }
        float _2365;
        if (_2402.y <= 0.003130800090730190277099609375)
        {
            _2365 = _2370.y;
        }
        else
        {
            _2365 = _2374.y;
        }
        float _2366;
        if (_2402.z <= 0.003130800090730190277099609375)
        {
            _2366 = _2370.z;
        }
        else
        {
            _2366 = _2374.z;
        }
        _2353 = vec4(vec3(_2364, _2365, _2366), _1848.w);
    }
    else
    {
        _2353 = _1848;
    }
    bool _2403;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2403 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2403 = false;
    }
    vec4 _2404;
    if (_2403)
    {
        _2404 = vec4(0.0, 0.0, 0.0, _2353.w);
    }
    else
    {
        _2404 = _2353;
    }
    if (_1860)
    {
        _1852 = S2_COLOR_OP != 22;
    }
    else
    {
        _1852 = false;
    }
    vec4 _2431;
    if (_1852)
    {
        vec3 _2480 = clamp(_1850.xyz, vec3(0.0), vec3(1.0));
        vec3 _2448 = _2480 * 12.9200000762939453125;
        vec3 _2452 = (pow(_2480, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2442;
        if (_2480.x <= 0.003130800090730190277099609375)
        {
            _2442 = _2448.x;
        }
        else
        {
            _2442 = _2452.x;
        }
        float _2443;
        if (_2480.y <= 0.003130800090730190277099609375)
        {
            _2443 = _2448.y;
        }
        else
        {
            _2443 = _2452.y;
        }
        float _2444;
        if (_2480.z <= 0.003130800090730190277099609375)
        {
            _2444 = _2448.z;
        }
        else
        {
            _2444 = _2452.z;
        }
        _2431 = vec4(vec3(_2442, _2443, _2444), _1850.w);
    }
    else
    {
        _2431 = _1850;
    }
    bool _2481;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2481 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2481 = false;
    }
    vec4 _2482;
    if (_2481)
    {
        _2482 = vec4(0.0, 0.0, 0.0, _2431.w);
    }
    else
    {
        _2482 = _2431;
    }
    vec4 _2509;
    if (_1860)
    {
        vec3 _2558 = clamp(_1851.xyz, vec3(0.0), vec3(1.0));
        vec3 _2526 = _2558 * 12.9200000762939453125;
        vec3 _2530 = (pow(_2558, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2520;
        if (_2558.x <= 0.003130800090730190277099609375)
        {
            _2520 = _2526.x;
        }
        else
        {
            _2520 = _2530.x;
        }
        float _2521;
        if (_2558.y <= 0.003130800090730190277099609375)
        {
            _2521 = _2526.y;
        }
        else
        {
            _2521 = _2530.y;
        }
        float _2522;
        if (_2558.z <= 0.003130800090730190277099609375)
        {
            _2522 = _2526.z;
        }
        else
        {
            _2522 = _2530.z;
        }
        _2509 = vec4(vec3(_2520, _2521, _2522), _1851.w);
    }
    else
    {
        _2509 = _1851;
    }
    bool _2559;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2559 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2559 = false;
    }
    vec4 _2560;
    if (_2559)
    {
        _2560 = vec4(0.0, 0.0, 0.0, _2509.w);
    }
    else
    {
        _2560 = _2509;
    }
    if (lit)
    {
        _1847 = _1829;
    }
    else
    {
        _1847 = vDiffuse;
    }
    vec4 _2587;
    if (STAGES > 0)
    {
        int _2627 = S0_COLOR_ARG1 & 15;
        vec4 _2624;
        if (_2627 == 0)
        {
            _2624 = _1847;
        }
        else
        {
            if (_2627 == 2)
            {
                _2624 = _2326;
            }
            else
            {
                if (_2627 == 3)
                {
                    _2624 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2624 = _1847;
                }
            }
        }
        int _2644 = S0_COLOR_ARG2 & 15;
        vec4 _2641;
        if (_2644 == 0)
        {
            _2641 = _1847;
        }
        else
        {
            if (_2644 == 2)
            {
                _2641 = _2326;
            }
            else
            {
                if (_2644 == 3)
                {
                    _2641 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2641 = _1847;
                }
            }
        }
        vec4 _2658;
        if (S0_COLOR_OP == 2)
        {
            _2658 = _2624;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2658 = _2641;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2658 = _2624 * _2641;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2658 = (_2624 * _2641) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2658 = _2624 + _2641;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2658 = mix(_2641, _2624, vec4(_2326.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2658 = mix(_2641, _2624, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2658 = mix(_2641, _2624, vec4(_1847.w));
                                    }
                                    else
                                    {
                                        _2658 = _1847;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2710 = S0_ALPHA_ARG1 & 15;
        vec4 _2707;
        if (_2710 == 0)
        {
            _2707 = _1847;
        }
        else
        {
            if (_2710 == 2)
            {
                _2707 = _2326;
            }
            else
            {
                if (_2710 == 3)
                {
                    _2707 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2707 = _1847;
                }
            }
        }
        int _2727 = S0_ALPHA_ARG2 & 15;
        vec4 _2724;
        if (_2727 == 0)
        {
            _2724 = _1847;
        }
        else
        {
            if (_2727 == 2)
            {
                _2724 = _2326;
            }
            else
            {
                if (_2727 == 3)
                {
                    _2724 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2724 = _1847;
                }
            }
        }
        vec4 _2741;
        if (S0_ALPHA_OP == 2)
        {
            _2741 = _2707;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2741 = _2724;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2741 = _2707 * _2724;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2741 = (_2707 * _2724) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2741 = _2707 + _2724;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2741 = mix(_2724, _2707, vec4(_2326.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2741 = mix(_2724, _2707, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2741 = mix(_2724, _2707, vec4(_1847.w));
                                    }
                                    else
                                    {
                                        _2741 = _1847;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2587 = vec4(_2658.xyz, _2741.w);
    }
    else
    {
        _2587 = _1847;
    }
    if (STAGES > 1)
    {
        int _2804 = S1_COLOR_ARG1 & 15;
        vec4 _2801;
        if (_2804 == 0)
        {
            _2801 = _1847;
        }
        else
        {
            if (_2804 == 2)
            {
                _2801 = _2404;
            }
            else
            {
                if (_2804 == 3)
                {
                    _2801 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2801 = _2587;
                }
            }
        }
        int _2821 = S1_COLOR_ARG2 & 15;
        vec4 _2818;
        if (_2821 == 0)
        {
            _2818 = _1847;
        }
        else
        {
            if (_2821 == 2)
            {
                _2818 = _2404;
            }
            else
            {
                if (_2821 == 3)
                {
                    _2818 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2818 = _2587;
                }
            }
        }
        vec4 _2835;
        if (S1_COLOR_OP == 2)
        {
            _2835 = _2801;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2835 = _2818;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2835 = _2801 * _2818;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2835 = (_2801 * _2818) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2835 = _2801 + _2818;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2835 = mix(_2818, _2801, vec4(_2404.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2835 = mix(_2818, _2801, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2835 = mix(_2818, _2801, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _2835 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2887 = S1_ALPHA_ARG1 & 15;
        vec4 _2884;
        if (_2887 == 0)
        {
            _2884 = _1847;
        }
        else
        {
            if (_2887 == 2)
            {
                _2884 = _2404;
            }
            else
            {
                if (_2887 == 3)
                {
                    _2884 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2884 = _2587;
                }
            }
        }
        int _2904 = S1_ALPHA_ARG2 & 15;
        vec4 _2901;
        if (_2904 == 0)
        {
            _2901 = _1847;
        }
        else
        {
            if (_2904 == 2)
            {
                _2901 = _2404;
            }
            else
            {
                if (_2904 == 3)
                {
                    _2901 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2901 = _2587;
                }
            }
        }
        vec4 _2918;
        if (S1_ALPHA_OP == 2)
        {
            _2918 = _2884;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2918 = _2901;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2918 = _2884 * _2901;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2918 = (_2884 * _2901) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2918 = _2884 + _2901;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2918 = mix(_2901, _2884, vec4(_2404.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2918 = mix(_2901, _2884, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2918 = mix(_2901, _2884, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _2918 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2587 = vec4(_2835.xyz, _2918.w);
    }
    if (STAGES > 2)
    {
        int _2981 = S2_COLOR_ARG1 & 15;
        vec4 _2978;
        if (_2981 == 0)
        {
            _2978 = _1847;
        }
        else
        {
            if (_2981 == 2)
            {
                _2978 = _2482;
            }
            else
            {
                if (_2981 == 3)
                {
                    _2978 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2978 = _2587;
                }
            }
        }
        int _2998 = S2_COLOR_ARG2 & 15;
        vec4 _2995;
        if (_2998 == 0)
        {
            _2995 = _1847;
        }
        else
        {
            if (_2998 == 2)
            {
                _2995 = _2482;
            }
            else
            {
                if (_2998 == 3)
                {
                    _2995 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2995 = _2587;
                }
            }
        }
        vec4 _3012;
        if (S2_COLOR_OP == 2)
        {
            _3012 = _2978;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _3012 = _2995;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _3012 = _2978 * _2995;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _3012 = (_2978 * _2995) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _3012 = _2978 + _2995;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _3012 = mix(_2995, _2978, vec4(_2482.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _3012 = mix(_2995, _2978, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _3012 = mix(_2995, _2978, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _3012 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3064 = S2_ALPHA_ARG1 & 15;
        vec4 _3061;
        if (_3064 == 0)
        {
            _3061 = _1847;
        }
        else
        {
            if (_3064 == 2)
            {
                _3061 = _2482;
            }
            else
            {
                if (_3064 == 3)
                {
                    _3061 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3061 = _2587;
                }
            }
        }
        int _3081 = S2_ALPHA_ARG2 & 15;
        vec4 _3078;
        if (_3081 == 0)
        {
            _3078 = _1847;
        }
        else
        {
            if (_3081 == 2)
            {
                _3078 = _2482;
            }
            else
            {
                if (_3081 == 3)
                {
                    _3078 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3078 = _2587;
                }
            }
        }
        vec4 _3095;
        if (S2_ALPHA_OP == 2)
        {
            _3095 = _3061;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _3095 = _3078;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _3095 = _3061 * _3078;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _3095 = (_3061 * _3078) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _3095 = _3061 + _3078;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _3095 = mix(_3078, _3061, vec4(_2482.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _3095 = mix(_3078, _3061, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _3095 = mix(_3078, _3061, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _3095 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2587 = vec4(_3012.xyz, _3095.w);
    }
    if (STAGES > 3)
    {
        int _3158 = S3_COLOR_ARG1 & 15;
        vec4 _3155;
        if (_3158 == 0)
        {
            _3155 = _1847;
        }
        else
        {
            if (_3158 == 2)
            {
                _3155 = _2560;
            }
            else
            {
                if (_3158 == 3)
                {
                    _3155 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3155 = _2587;
                }
            }
        }
        int _3175 = S3_COLOR_ARG2 & 15;
        vec4 _3172;
        if (_3175 == 0)
        {
            _3172 = _1847;
        }
        else
        {
            if (_3175 == 2)
            {
                _3172 = _2560;
            }
            else
            {
                if (_3175 == 3)
                {
                    _3172 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3172 = _2587;
                }
            }
        }
        vec4 _3189;
        if (S3_COLOR_OP == 2)
        {
            _3189 = _3155;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3189 = _3172;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3189 = _3155 * _3172;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3189 = (_3155 * _3172) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3189 = _3155 + _3172;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3189 = mix(_3172, _3155, vec4(_2560.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3189 = mix(_3172, _3155, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3189 = mix(_3172, _3155, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _3189 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3241 = S3_ALPHA_ARG1 & 15;
        vec4 _3238;
        if (_3241 == 0)
        {
            _3238 = _1847;
        }
        else
        {
            if (_3241 == 2)
            {
                _3238 = _2560;
            }
            else
            {
                if (_3241 == 3)
                {
                    _3238 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3238 = _2587;
                }
            }
        }
        int _3258 = S3_ALPHA_ARG2 & 15;
        vec4 _3255;
        if (_3258 == 0)
        {
            _3255 = _1847;
        }
        else
        {
            if (_3258 == 2)
            {
                _3255 = _2560;
            }
            else
            {
                if (_3258 == 3)
                {
                    _3255 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3255 = _2587;
                }
            }
        }
        vec4 _3272;
        if (S3_ALPHA_OP == 2)
        {
            _3272 = _3238;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3272 = _3255;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3272 = _3238 * _3255;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3272 = (_3238 * _3255) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3272 = _3238 + _3255;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3272 = mix(_3255, _3238, vec4(_2560.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3272 = mix(_3255, _3238, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3272 = mix(_3255, _3238, vec4(_2587.w));
                                    }
                                    else
                                    {
                                        _3272 = _2587;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2587 = vec4(_3189.xyz, _3272.w);
    }
    vec4 _5970 = _2587;
    vec4 _5971 = _2587;
    vec4 _5972 = _2587;
    if (lit)
    {
        vec4 _2027 = vec4(0.0, 0.0, 0.0, _1829.w);
        vec4 _3321;
        if (STAGES > 0)
        {
            int _3361 = S0_COLOR_ARG1 & 15;
            vec4 _3358;
            if (_3361 == 0)
            {
                _3358 = _2027;
            }
            else
            {
                if (_3361 == 2)
                {
                    _3358 = _2326;
                }
                else
                {
                    if (_3361 == 3)
                    {
                        _3358 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3358 = _2027;
                    }
                }
            }
            int _3378 = S0_COLOR_ARG2 & 15;
            vec4 _3375;
            if (_3378 == 0)
            {
                _3375 = _2027;
            }
            else
            {
                if (_3378 == 2)
                {
                    _3375 = _2326;
                }
                else
                {
                    if (_3378 == 3)
                    {
                        _3375 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3375 = _2027;
                    }
                }
            }
            vec4 _3392;
            if (S0_COLOR_OP == 2)
            {
                _3392 = _3358;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3392 = _3375;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3392 = _3358 * _3375;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3392 = (_3358 * _3375) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3392 = _3358 + _3375;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3392 = mix(_3375, _3358, vec4(_2326.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3392 = mix(_3375, _3358, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3392 = mix(_3375, _3358, vec4(_1829.w));
                                        }
                                        else
                                        {
                                            _3392 = _2027;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3444 = S0_ALPHA_ARG1 & 15;
            vec4 _3441;
            if (_3444 == 0)
            {
                _3441 = _2027;
            }
            else
            {
                if (_3444 == 2)
                {
                    _3441 = _2326;
                }
                else
                {
                    if (_3444 == 3)
                    {
                        _3441 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3441 = _2027;
                    }
                }
            }
            int _3461 = S0_ALPHA_ARG2 & 15;
            vec4 _3458;
            if (_3461 == 0)
            {
                _3458 = _2027;
            }
            else
            {
                if (_3461 == 2)
                {
                    _3458 = _2326;
                }
                else
                {
                    if (_3461 == 3)
                    {
                        _3458 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3458 = _2027;
                    }
                }
            }
            vec4 _3475;
            if (S0_ALPHA_OP == 2)
            {
                _3475 = _3441;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3475 = _3458;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3475 = _3441 * _3458;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3475 = (_3441 * _3458) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3475 = _3441 + _3458;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3475 = mix(_3458, _3441, vec4(_2326.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3475 = mix(_3458, _3441, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3475 = mix(_3458, _3441, vec4(_1829.w));
                                        }
                                        else
                                        {
                                            _3475 = _2027;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3321 = vec4(_3392.xyz, _3475.w);
        }
        else
        {
            _3321 = _2027;
        }
        if (STAGES > 1)
        {
            int _3538 = S1_COLOR_ARG1 & 15;
            vec4 _3535;
            if (_3538 == 0)
            {
                _3535 = _2027;
            }
            else
            {
                if (_3538 == 2)
                {
                    _3535 = _2404;
                }
                else
                {
                    if (_3538 == 3)
                    {
                        _3535 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3535 = _3321;
                    }
                }
            }
            int _3555 = S1_COLOR_ARG2 & 15;
            vec4 _3552;
            if (_3555 == 0)
            {
                _3552 = _2027;
            }
            else
            {
                if (_3555 == 2)
                {
                    _3552 = _2404;
                }
                else
                {
                    if (_3555 == 3)
                    {
                        _3552 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3552 = _3321;
                    }
                }
            }
            vec4 _3569;
            if (S1_COLOR_OP == 2)
            {
                _3569 = _3535;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3569 = _3552;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3569 = _3535 * _3552;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3569 = (_3535 * _3552) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3569 = _3535 + _3552;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3569 = mix(_3552, _3535, vec4(_2404.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3569 = mix(_3552, _3535, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3569 = mix(_3552, _3535, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _3569 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3621 = S1_ALPHA_ARG1 & 15;
            vec4 _3618;
            if (_3621 == 0)
            {
                _3618 = _2027;
            }
            else
            {
                if (_3621 == 2)
                {
                    _3618 = _2404;
                }
                else
                {
                    if (_3621 == 3)
                    {
                        _3618 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3618 = _3321;
                    }
                }
            }
            int _3638 = S1_ALPHA_ARG2 & 15;
            vec4 _3635;
            if (_3638 == 0)
            {
                _3635 = _2027;
            }
            else
            {
                if (_3638 == 2)
                {
                    _3635 = _2404;
                }
                else
                {
                    if (_3638 == 3)
                    {
                        _3635 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3635 = _3321;
                    }
                }
            }
            vec4 _3652;
            if (S1_ALPHA_OP == 2)
            {
                _3652 = _3618;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3652 = _3635;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3652 = _3618 * _3635;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3652 = (_3618 * _3635) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3652 = _3618 + _3635;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3652 = mix(_3635, _3618, vec4(_2404.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3652 = mix(_3635, _3618, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3652 = mix(_3635, _3618, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _3652 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3321 = vec4(_3569.xyz, _3652.w);
        }
        if (STAGES > 2)
        {
            int _3715 = S2_COLOR_ARG1 & 15;
            vec4 _3712;
            if (_3715 == 0)
            {
                _3712 = _2027;
            }
            else
            {
                if (_3715 == 2)
                {
                    _3712 = _2482;
                }
                else
                {
                    if (_3715 == 3)
                    {
                        _3712 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3712 = _3321;
                    }
                }
            }
            int _3732 = S2_COLOR_ARG2 & 15;
            vec4 _3729;
            if (_3732 == 0)
            {
                _3729 = _2027;
            }
            else
            {
                if (_3732 == 2)
                {
                    _3729 = _2482;
                }
                else
                {
                    if (_3732 == 3)
                    {
                        _3729 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3729 = _3321;
                    }
                }
            }
            vec4 _3746;
            if (S2_COLOR_OP == 2)
            {
                _3746 = _3712;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3746 = _3729;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3746 = _3712 * _3729;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3746 = (_3712 * _3729) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3746 = _3712 + _3729;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3746 = mix(_3729, _3712, vec4(_2482.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3746 = mix(_3729, _3712, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3746 = mix(_3729, _3712, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _3746 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3798 = S2_ALPHA_ARG1 & 15;
            vec4 _3795;
            if (_3798 == 0)
            {
                _3795 = _2027;
            }
            else
            {
                if (_3798 == 2)
                {
                    _3795 = _2482;
                }
                else
                {
                    if (_3798 == 3)
                    {
                        _3795 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3795 = _3321;
                    }
                }
            }
            int _3815 = S2_ALPHA_ARG2 & 15;
            vec4 _3812;
            if (_3815 == 0)
            {
                _3812 = _2027;
            }
            else
            {
                if (_3815 == 2)
                {
                    _3812 = _2482;
                }
                else
                {
                    if (_3815 == 3)
                    {
                        _3812 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3812 = _3321;
                    }
                }
            }
            vec4 _3829;
            if (S2_ALPHA_OP == 2)
            {
                _3829 = _3795;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3829 = _3812;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3829 = _3795 * _3812;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3829 = (_3795 * _3812) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3829 = _3795 + _3812;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3829 = mix(_3812, _3795, vec4(_2482.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3829 = mix(_3812, _3795, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3829 = mix(_3812, _3795, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _3829 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3321 = vec4(_3746.xyz, _3829.w);
        }
        if (STAGES > 3)
        {
            int _3892 = S3_COLOR_ARG1 & 15;
            vec4 _3889;
            if (_3892 == 0)
            {
                _3889 = _2027;
            }
            else
            {
                if (_3892 == 2)
                {
                    _3889 = _2560;
                }
                else
                {
                    if (_3892 == 3)
                    {
                        _3889 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3889 = _3321;
                    }
                }
            }
            int _3909 = S3_COLOR_ARG2 & 15;
            vec4 _3906;
            if (_3909 == 0)
            {
                _3906 = _2027;
            }
            else
            {
                if (_3909 == 2)
                {
                    _3906 = _2560;
                }
                else
                {
                    if (_3909 == 3)
                    {
                        _3906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3906 = _3321;
                    }
                }
            }
            vec4 _3923;
            if (S3_COLOR_OP == 2)
            {
                _3923 = _3889;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3923 = _3906;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3923 = _3889 * _3906;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3923 = (_3889 * _3906) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3923 = _3889 + _3906;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3923 = mix(_3906, _3889, vec4(_2560.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3923 = mix(_3906, _3889, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3923 = mix(_3906, _3889, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _3923 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3975 = S3_ALPHA_ARG1 & 15;
            vec4 _3972;
            if (_3975 == 0)
            {
                _3972 = _2027;
            }
            else
            {
                if (_3975 == 2)
                {
                    _3972 = _2560;
                }
                else
                {
                    if (_3975 == 3)
                    {
                        _3972 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3972 = _3321;
                    }
                }
            }
            int _3992 = S3_ALPHA_ARG2 & 15;
            vec4 _3989;
            if (_3992 == 0)
            {
                _3989 = _2027;
            }
            else
            {
                if (_3992 == 2)
                {
                    _3989 = _2560;
                }
                else
                {
                    if (_3992 == 3)
                    {
                        _3989 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3989 = _3321;
                    }
                }
            }
            vec4 _4006;
            if (S3_ALPHA_OP == 2)
            {
                _4006 = _3972;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4006 = _3989;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4006 = _3972 * _3989;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4006 = (_3972 * _3989) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4006 = _3972 + _3989;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4006 = mix(_3989, _3972, vec4(_2560.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4006 = mix(_3989, _3972, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4006 = mix(_3989, _3972, vec4(_3321.w));
                                        }
                                        else
                                        {
                                            _4006 = _3321;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3321 = vec4(_3923.xyz, _4006.w);
        }
        _5971 = _3321;
        vec4 _4056;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _4056 = vec4(clamp(_1829.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1829.w);
                break;
            }
            _4056 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1829.w);
            break;
        } while(false);
        vec4 _4100;
        if (STAGES > 0)
        {
            int _4140 = S0_COLOR_ARG1 & 15;
            vec4 _4137;
            if (_4140 == 0)
            {
                _4137 = _4056;
            }
            else
            {
                if (_4140 == 2)
                {
                    _4137 = _2326;
                }
                else
                {
                    if (_4140 == 3)
                    {
                        _4137 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4137 = _4056;
                    }
                }
            }
            int _4157 = S0_COLOR_ARG2 & 15;
            vec4 _4154;
            if (_4157 == 0)
            {
                _4154 = _4056;
            }
            else
            {
                if (_4157 == 2)
                {
                    _4154 = _2326;
                }
                else
                {
                    if (_4157 == 3)
                    {
                        _4154 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4154 = _4056;
                    }
                }
            }
            vec4 _4171;
            if (S0_COLOR_OP == 2)
            {
                _4171 = _4137;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4171 = _4154;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4171 = _4137 * _4154;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4171 = (_4137 * _4154) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4171 = _4137 + _4154;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4171 = mix(_4154, _4137, vec4(_2326.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4171 = mix(_4154, _4137, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4171 = mix(_4154, _4137, vec4(_4056.w));
                                        }
                                        else
                                        {
                                            _4171 = _4056;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4223 = S0_ALPHA_ARG1 & 15;
            vec4 _4220;
            if (_4223 == 0)
            {
                _4220 = _4056;
            }
            else
            {
                if (_4223 == 2)
                {
                    _4220 = _2326;
                }
                else
                {
                    if (_4223 == 3)
                    {
                        _4220 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4220 = _4056;
                    }
                }
            }
            int _4240 = S0_ALPHA_ARG2 & 15;
            vec4 _4237;
            if (_4240 == 0)
            {
                _4237 = _4056;
            }
            else
            {
                if (_4240 == 2)
                {
                    _4237 = _2326;
                }
                else
                {
                    if (_4240 == 3)
                    {
                        _4237 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4237 = _4056;
                    }
                }
            }
            vec4 _4254;
            if (S0_ALPHA_OP == 2)
            {
                _4254 = _4220;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4254 = _4237;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4254 = _4220 * _4237;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4254 = (_4220 * _4237) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4254 = _4220 + _4237;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4254 = mix(_4237, _4220, vec4(_2326.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4254 = mix(_4237, _4220, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4254 = mix(_4237, _4220, vec4(_4056.w));
                                        }
                                        else
                                        {
                                            _4254 = _4056;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4100 = vec4(_4171.xyz, _4254.w);
        }
        else
        {
            _4100 = _4056;
        }
        if (STAGES > 1)
        {
            int _4317 = S1_COLOR_ARG1 & 15;
            vec4 _4314;
            if (_4317 == 0)
            {
                _4314 = _4056;
            }
            else
            {
                if (_4317 == 2)
                {
                    _4314 = _2404;
                }
                else
                {
                    if (_4317 == 3)
                    {
                        _4314 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4314 = _4100;
                    }
                }
            }
            int _4334 = S1_COLOR_ARG2 & 15;
            vec4 _4331;
            if (_4334 == 0)
            {
                _4331 = _4056;
            }
            else
            {
                if (_4334 == 2)
                {
                    _4331 = _2404;
                }
                else
                {
                    if (_4334 == 3)
                    {
                        _4331 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4331 = _4100;
                    }
                }
            }
            vec4 _4348;
            if (S1_COLOR_OP == 2)
            {
                _4348 = _4314;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4348 = _4331;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4348 = _4314 * _4331;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4348 = (_4314 * _4331) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4348 = _4314 + _4331;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4348 = mix(_4331, _4314, vec4(_2404.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4348 = mix(_4331, _4314, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4348 = mix(_4331, _4314, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4348 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4400 = S1_ALPHA_ARG1 & 15;
            vec4 _4397;
            if (_4400 == 0)
            {
                _4397 = _4056;
            }
            else
            {
                if (_4400 == 2)
                {
                    _4397 = _2404;
                }
                else
                {
                    if (_4400 == 3)
                    {
                        _4397 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4397 = _4100;
                    }
                }
            }
            int _4417 = S1_ALPHA_ARG2 & 15;
            vec4 _4414;
            if (_4417 == 0)
            {
                _4414 = _4056;
            }
            else
            {
                if (_4417 == 2)
                {
                    _4414 = _2404;
                }
                else
                {
                    if (_4417 == 3)
                    {
                        _4414 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4414 = _4100;
                    }
                }
            }
            vec4 _4431;
            if (S1_ALPHA_OP == 2)
            {
                _4431 = _4397;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4431 = _4414;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4431 = _4397 * _4414;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4431 = (_4397 * _4414) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4431 = _4397 + _4414;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4431 = mix(_4414, _4397, vec4(_2404.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4431 = mix(_4414, _4397, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4431 = mix(_4414, _4397, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4431 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4100 = vec4(_4348.xyz, _4431.w);
        }
        if (STAGES > 2)
        {
            int _4494 = S2_COLOR_ARG1 & 15;
            vec4 _4491;
            if (_4494 == 0)
            {
                _4491 = _4056;
            }
            else
            {
                if (_4494 == 2)
                {
                    _4491 = _2482;
                }
                else
                {
                    if (_4494 == 3)
                    {
                        _4491 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4491 = _4100;
                    }
                }
            }
            int _4511 = S2_COLOR_ARG2 & 15;
            vec4 _4508;
            if (_4511 == 0)
            {
                _4508 = _4056;
            }
            else
            {
                if (_4511 == 2)
                {
                    _4508 = _2482;
                }
                else
                {
                    if (_4511 == 3)
                    {
                        _4508 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4508 = _4100;
                    }
                }
            }
            vec4 _4525;
            if (S2_COLOR_OP == 2)
            {
                _4525 = _4491;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4525 = _4508;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4525 = _4491 * _4508;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4525 = (_4491 * _4508) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4525 = _4491 + _4508;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4525 = mix(_4508, _4491, vec4(_2482.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4525 = mix(_4508, _4491, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4525 = mix(_4508, _4491, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4525 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4577 = S2_ALPHA_ARG1 & 15;
            vec4 _4574;
            if (_4577 == 0)
            {
                _4574 = _4056;
            }
            else
            {
                if (_4577 == 2)
                {
                    _4574 = _2482;
                }
                else
                {
                    if (_4577 == 3)
                    {
                        _4574 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4574 = _4100;
                    }
                }
            }
            int _4594 = S2_ALPHA_ARG2 & 15;
            vec4 _4591;
            if (_4594 == 0)
            {
                _4591 = _4056;
            }
            else
            {
                if (_4594 == 2)
                {
                    _4591 = _2482;
                }
                else
                {
                    if (_4594 == 3)
                    {
                        _4591 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4591 = _4100;
                    }
                }
            }
            vec4 _4608;
            if (S2_ALPHA_OP == 2)
            {
                _4608 = _4574;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4608 = _4591;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4608 = _4574 * _4591;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4608 = (_4574 * _4591) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4608 = _4574 + _4591;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4608 = mix(_4591, _4574, vec4(_2482.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4608 = mix(_4591, _4574, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4608 = mix(_4591, _4574, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4608 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4100 = vec4(_4525.xyz, _4608.w);
        }
        if (STAGES > 3)
        {
            int _4671 = S3_COLOR_ARG1 & 15;
            vec4 _4668;
            if (_4671 == 0)
            {
                _4668 = _4056;
            }
            else
            {
                if (_4671 == 2)
                {
                    _4668 = _2560;
                }
                else
                {
                    if (_4671 == 3)
                    {
                        _4668 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4668 = _4100;
                    }
                }
            }
            int _4688 = S3_COLOR_ARG2 & 15;
            vec4 _4685;
            if (_4688 == 0)
            {
                _4685 = _4056;
            }
            else
            {
                if (_4688 == 2)
                {
                    _4685 = _2560;
                }
                else
                {
                    if (_4688 == 3)
                    {
                        _4685 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4685 = _4100;
                    }
                }
            }
            vec4 _4702;
            if (S3_COLOR_OP == 2)
            {
                _4702 = _4668;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4702 = _4685;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4702 = _4668 * _4685;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4702 = (_4668 * _4685) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4702 = _4668 + _4685;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4702 = mix(_4685, _4668, vec4(_2560.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4702 = mix(_4685, _4668, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4702 = mix(_4685, _4668, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4702 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4754 = S3_ALPHA_ARG1 & 15;
            vec4 _4751;
            if (_4754 == 0)
            {
                _4751 = _4056;
            }
            else
            {
                if (_4754 == 2)
                {
                    _4751 = _2560;
                }
                else
                {
                    if (_4754 == 3)
                    {
                        _4751 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4751 = _4100;
                    }
                }
            }
            int _4771 = S3_ALPHA_ARG2 & 15;
            vec4 _4768;
            if (_4771 == 0)
            {
                _4768 = _4056;
            }
            else
            {
                if (_4771 == 2)
                {
                    _4768 = _2560;
                }
                else
                {
                    if (_4771 == 3)
                    {
                        _4768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4768 = _4100;
                    }
                }
            }
            vec4 _4785;
            if (S3_ALPHA_OP == 2)
            {
                _4785 = _4751;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4785 = _4768;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4785 = _4751 * _4768;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4785 = (_4751 * _4768) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4785 = _4751 + _4768;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4785 = mix(_4768, _4751, vec4(_2560.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4785 = mix(_4768, _4751, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4785 = mix(_4768, _4751, vec4(_4100.w));
                                        }
                                        else
                                        {
                                            _4785 = _4100;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4100 = vec4(_4702.xyz, _4785.w);
        }
        _5972 = _4100;
    }
    if (ALPHA_TEST != 0)
    {
        if (_5970.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5977 = _5970;
    vec4 _5978 = _5971;
    vec4 _5979 = _5972;
    vec3 _4834;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4895 = length(vNormal.xyz);
        vec3 _4892;
        if (_4895 > 9.9999999747524270787835121154785e-07)
        {
            _4892 = vNormal.xyz / vec3(_4895);
        }
        else
        {
            _4892 = vec3(0.0, 0.0, -1.0);
        }
        _4834 = _4892;
    }
    else
    {
        vec3 _4888 = dFdx(vView.xyz);
        vec3 _4891 = dFdy(vView.xyz);
        vec3 _4863 = normalize(cross(_4888, _4891));
        vec3 _4857;
        if (dot(_4863, vView.xyz) > 0.0)
        {
            _4857 = -_4863;
        }
        else
        {
            _4857 = _4863;
        }
        float _4870 = length(vNormal.xyz);
        if (_4870 > 9.9999999747524270787835121154785e-07)
        {
            _4857 = vNormal.xyz / vec3(_4870);
        }
        else
        {
            _4857 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4857, _4857) < (-0.89999997615814208984375))
        {
            _4857 = -_4857;
        }
        _4834 = _4857;
    }
    vec3 _4904;
    if (lit)
    {
        vec3 _5032 = clamp(_5977.xyz, vec3(0.0), vec3(1.0));
        vec3 _5038 = abs(_5032);
        vec3 _5040 = _5038 * vec3(0.077399380505084991455078125);
        vec3 _5045 = pow((_5038 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5033;
        if (_5038.x <= 0.040449999272823333740234375)
        {
            _5033 = _5040.x;
        }
        else
        {
            _5033 = _5045.x;
        }
        float _5034;
        if (_5038.y <= 0.040449999272823333740234375)
        {
            _5034 = _5040.y;
        }
        else
        {
            _5034 = _5045.y;
        }
        float _5035;
        if (_5038.z <= 0.040449999272823333740234375)
        {
            _5035 = _5040.z;
        }
        else
        {
            _5035 = _5045.z;
        }
        vec3 _5077 = clamp(_5978.xyz, vec3(0.0), vec3(1.0));
        vec3 _5083 = abs(_5077);
        vec3 _5085 = _5083 * vec3(0.077399380505084991455078125);
        vec3 _5090 = pow((_5083 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5078;
        if (_5083.x <= 0.040449999272823333740234375)
        {
            _5078 = _5085.x;
        }
        else
        {
            _5078 = _5090.x;
        }
        float _5079;
        if (_5083.y <= 0.040449999272823333740234375)
        {
            _5079 = _5085.y;
        }
        else
        {
            _5079 = _5090.y;
        }
        float _5080;
        if (_5083.z <= 0.040449999272823333740234375)
        {
            _5080 = _5085.z;
        }
        else
        {
            _5080 = _5090.z;
        }
        _4904 = max((vec3(ivec3(sign(_5032))) * vec3(_5033, _5034, _5035)) - (vec3(ivec3(sign(_5077))) * vec3(_5078, _5079, _5080)), vec3(0.0));
    }
    else
    {
        _4904 = vec3(0.0);
    }
    bool _5126 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4905;
    if (lit)
    {
        _4905 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4905 = false;
    }
    float _4906;
    if (_4905)
    {
        _4906 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4906 = 0.0;
    }
    vec3 _4907;
    float _4908;
    if (_5126)
    {
        vec3 _5134 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5171 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5175 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5179 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5180 = cross(_5175, _5179);
        vec2 _4950 = (vec3(dot(_5134, _5180), dot(_5134, cross(_5179, _5171)), _6013) / vec3(dot(_5171, _5180))).xy;
        float _5275;
        do
        {
            if (ScenePuddles_1.gPuddleShape.y >= 1.0)
            {
                _5275 = 0.0;
                break;
            }
            vec2 _5286 = _4950 * ScenePuddles_1.gPuddleShape.x;
            float _5287 = _5286.x;
            float _5289 = _5286.y;
            vec2 _5298 = (vec2((_5287 * 0.800000011920928955078125) - (_5289 * 0.60000002384185791015625), (_5287 * 0.60000002384185791015625) + (_5289 * 0.800000011920928955078125)) * 2.730000019073486328125) + vec2(17.299999237060546875);
            vec2 _5314 = floor(_5286);
            vec2 _5315 = _5286 - _5314;
            vec2 _5320 = (_5315 * _5315) * (vec2(3.0) - (_5315 * 2.0));
            vec3 _5339 = fract(vec3(_5314.xyx) * 0.103100001811981201171875);
            vec3 _5345 = _5339 + vec3(dot(_5339, _5339.yzx + vec3(33.3300018310546875)));
            vec3 _5358 = fract(vec3((_5314 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5364 = _5358 + vec3(dot(_5358, _5358.yzx + vec3(33.3300018310546875)));
            vec3 _5377 = fract(vec3((_5314 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5383 = _5377 + vec3(dot(_5377, _5377.yzx + vec3(33.3300018310546875)));
            vec3 _5396 = fract(vec3((_5314 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5402 = _5396 + vec3(dot(_5396, _5396.yzx + vec3(33.3300018310546875)));
            float _5328 = _5320.x;
            vec2 _5411 = floor(_5298);
            vec2 _5412 = _5298 - _5411;
            vec2 _5417 = (_5412 * _5412) * (vec2(3.0) - (_5412 * 2.0));
            vec3 _5436 = fract(vec3(_5411.xyx) * 0.103100001811981201171875);
            vec3 _5442 = _5436 + vec3(dot(_5436, _5436.yzx + vec3(33.3300018310546875)));
            vec3 _5455 = fract(vec3((_5411 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5461 = _5455 + vec3(dot(_5455, _5455.yzx + vec3(33.3300018310546875)));
            vec3 _5474 = fract(vec3((_5411 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5480 = _5474 + vec3(dot(_5474, _5474.yzx + vec3(33.3300018310546875)));
            vec3 _5493 = fract(vec3((_5411 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5499 = _5493 + vec3(dot(_5493, _5493.yzx + vec3(33.3300018310546875)));
            float _5425 = _5417.x;
            float _5304 = mix(mix(mix(fract((_5345.x + _5345.y) * _5345.z), fract((_5364.x + _5364.y) * _5364.z), _5328), mix(fract((_5383.x + _5383.y) * _5383.z), fract((_5402.x + _5402.y) * _5402.z), _5328), _5320.y), mix(mix(fract((_5442.x + _5442.y) * _5442.z), fract((_5461.x + _5461.y) * _5461.z), _5425), mix(fract((_5480.x + _5480.y) * _5480.z), fract((_5499.x + _5499.y) * _5499.z), _5425), _5417.y), 0.3499999940395355224609375) - ScenePuddles_1.gPuddleShape.y;
            _5275 = clamp(_5304 * ScenePuddles_1.gPuddleShape.z, 0.0, 1.0);
            break;
        } while(false);
        vec3 _4956 = _4904;
        vec3 _5507;
        do
        {
            bool _5508;
            if (ScenePuddles_1.gPuddleRipple.x <= 0.0)
            {
                _5508 = true;
            }
            else
            {
                _5508 = _5275 <= 0.0;
            }
            if (_5508)
            {
                _5507 = _4834;
                break;
            }
            vec2 _5524 = _4950 * ScenePuddles_1.gPuddleRipple.y;
            vec2 _5550;
            do
            {
                vec2 _5555 = floor(_5524);
                vec3 _5609 = fract(vec3(_5555.xyx) * 0.103100001811981201171875);
                vec3 _5615 = _5609 + vec3(dot(_5609, _5609.yzx + vec3(33.3300018310546875)));
                float _5621 = fract((_5615.x + _5615.y) * _5615.z);
                vec3 _5628 = fract(vec3(_5555.yxy) * 0.103100001811981201171875);
                vec3 _5634 = _5628 + vec3(dot(_5628, _5628.yzx + vec3(33.3300018310546875)));
                float _5640 = fract((_5634.x + _5634.y) * _5634.z);
                float _5574 = fract(((SceneFrame_1.gFrameTime.x * ScenePuddles_1.gPuddleRipple.z) + _5621) + _5640);
                vec2 _5575 = (_5524 - _5555) - (vec2(0.300000011920928955078125) + (vec2(_5621, _5640) * 0.39999997615814208984375));
                float _5576 = length(_5575);
                float _5578 = _5576 - (_5574 * 0.300000011920928955078125);
                bool _5551;
                if (abs(_5578 * 16.666667938232421875) >= 1.0)
                {
                    _5551 = true;
                }
                else
                {
                    _5551 = _5576 < 9.9999999747524270787835121154785e-07;
                }
                if (_5551)
                {
                    _5550 = vec2(0.0);
                    break;
                }
                float _5588 = 1.0 - _5574;
                _5550 = (_5575 / vec2(_5576)) * (((_5588 * _5588) * 0.5) * (cos(_5578 * 52.359882354736328125) + cos(_5578 * 104.71976470947265625)));
                break;
            } while(false);
            vec2 _5530 = _5524 + vec2(0.5);
            vec2 _5642;
            do
            {
                vec2 _5647 = floor(_5530);
                vec3 _5701 = fract(vec3((_5647 + vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5707 = _5701 + vec3(dot(_5701, _5701.yzx + vec3(33.3300018310546875)));
                float _5713 = fract((_5707.x + _5707.y) * _5707.z);
                vec3 _5720 = fract(vec3((_5647.yx - vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5726 = _5720 + vec3(dot(_5720, _5720.yzx + vec3(33.3300018310546875)));
                float _5732 = fract((_5726.x + _5726.y) * _5726.z);
                float _5666 = fract((((SceneFrame_1.gFrameTime.x + 0.37000000476837158203125) * ScenePuddles_1.gPuddleRipple.z) + _5713) + _5732);
                vec2 _5667 = (_5530 - _5647) - (vec2(0.300000011920928955078125) + (vec2(_5713, _5732) * 0.39999997615814208984375));
                float _5668 = length(_5667);
                float _5670 = _5668 - (_5666 * 0.300000011920928955078125);
                bool _5643;
                if (abs(_5670 * 16.666667938232421875) >= 1.0)
                {
                    _5643 = true;
                }
                else
                {
                    _5643 = _5668 < 9.9999999747524270787835121154785e-07;
                }
                if (_5643)
                {
                    _5642 = vec2(0.0);
                    break;
                }
                float _5680 = 1.0 - _5666;
                _5642 = (_5667 / vec2(_5668)) * (((_5680 * _5680) * 0.5) * (cos(_5670 * 52.359882354736328125) + cos(_5670 * 104.71976470947265625)));
                break;
            } while(false);
            _5507 = normalize(_4834 - (vec4((_5550 + _5642) * (ScenePuddles_1.gPuddleRipple.x * _5275), 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
            break;
        } while(false);
        _4904 = _5507;
        _4908 = _5275;
        _4907 = _4956 * mix(1.0, ScenePuddles_1.gPuddleShape.w, _5275);
    }
    else
    {
        vec3 _4945 = _4904;
        _4904 = _4834;
        _4908 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
        _4907 = _4945;
    }
    if (_5126)
    {
        _4906 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5943 = vec4(_4907, _4906);
    int _4909;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4909 = 3;
        }
        else
        {
            _4909 = 1;
        }
    }
    else
    {
        _4909 = 0;
    }
    vec3 _5782 = _4904 / vec3((abs(_4904.x) + abs(_4904.y)) + abs(_4904.z));
    vec2 _5768;
    if (_5782.z < 0.0)
    {
        float _5769;
        if (_5782.x >= 0.0)
        {
            _5769 = 1.0;
        }
        else
        {
            _5769 = -1.0;
        }
        float _5770;
        if (_5782.y >= 0.0)
        {
            _5770 = 1.0;
        }
        else
        {
            _5770 = -1.0;
        }
        _5768 = (vec2(1.0) - abs(_5782.yx)) * vec2(_5769, _5770);
    }
    else
    {
        _5768 = _5782.xy;
    }
    if (lit)
    {
        int _4988 = _4909;
        if (_5126)
        {
            _4909 = 1024;
        }
        else
        {
            _4909 = 0;
        }
        _4906 = float((_4988 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4909);
    }
    else
    {
        _4906 = 0.0;
    }
    vec4 _5944 = vec4((_5768 * 0.5) + vec2(0.5), _4908, _4906);
    if (_5126)
    {
        vec3 _5826 = _4904.xzy / vec3((abs(_4904.x) + abs(_4904.y)) + abs(_4904.z));
        vec2 _5811;
        if (_5826.z < 0.0)
        {
            float _5812;
            if (_5826.x >= 0.0)
            {
                _5812 = 1.0;
            }
            else
            {
                _5812 = -1.0;
            }
            float _5813;
            if (_5826.y >= 0.0)
            {
                _5813 = 1.0;
            }
            else
            {
                _5813 = -1.0;
            }
            _5811 = (vec2(1.0) - abs(_5826.yx)) * vec2(_5812, _5813);
        }
        else
        {
            _5811 = _5826.xy;
        }
        vec4 _6007 = _5944;
        _6007.x = _5811.x;
        _6007.y = _5811.y;
        _6007.z = 2.0 + _4908;
        _5944 = _6007;
    }
    float _5852;
    if (vView.w != 0.0)
    {
        _5852 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _5852 = 1.0;
    }
    vec4 _5945 = vec4(SceneEnvironment_1.gFogColor.xyz, _5852);
    vec3 _5877 = clamp(_5979.xyz, vec3(0.0), vec3(1.0));
    vec3 _5883 = abs(_5877);
    vec3 _5885 = _5883 * vec3(0.077399380505084991455078125);
    vec3 _5890 = pow((_5883 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5878;
    if (_5883.x <= 0.040449999272823333740234375)
    {
        _5878 = _5885.x;
    }
    else
    {
        _5878 = _5890.x;
    }
    float _5879;
    if (_5883.y <= 0.040449999272823333740234375)
    {
        _5879 = _5885.y;
    }
    else
    {
        _5879 = _5890.y;
    }
    float _5880;
    if (_5883.z <= 0.040449999272823333740234375)
    {
        _5880 = _5885.z;
    }
    else
    {
        _5880 = _5890.z;
    }
    rhi_FragColor = _5943;
    rhi_FragColor1 = _5944;
    rhi_FragColor2 = _5945;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5877))) * vec3(_5878, _5879, _5880), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

