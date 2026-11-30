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

struct _Array_std140_vector_float_4_6
{
    vec4 data[6];
};

#ifndef SPIRV_CROSS_CONSTANT_ID_1
#define SPIRV_CROSS_CONSTANT_ID_1 0
#endif
const int ALPHA_TEST = SPIRV_CROSS_CONSTANT_ID_1;
float _6015;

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
    vec4 _1831;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1831 = vDiffuse;
    }
    else
    {
        _1831 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1862 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1863 = STAGES > 0;
    vec4 _1849;
    if (_1863)
    {
        if (S0_TEX != 0)
        {
            vec2 _2047;
            if (S0_UV == 1)
            {
                _2047 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _2047 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _2047 = vUv3;
                    }
                    else
                    {
                        _2047 = vUv0;
                    }
                }
            }
            _1849 = texture(tex0, _2047);
        }
        else
        {
            _1849 = vec4(1.0);
        }
    }
    else
    {
        _1849 = vec4(1.0);
    }
    bool _1875 = STAGES > 1;
    vec4 _1850;
    vec2 _1851;
    if (_1875)
    {
        if (S1_TEX != 0)
        {
            vec2 _2067;
            if (S1_UV == 1)
            {
                _2067 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _2067 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _2067 = vUv3;
                    }
                    else
                    {
                        _2067 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _2087;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _2106 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _2109 = cos(_2106) * SceneMaterial_1.gStageBump.data[0].x;
                        float _2111 = sin(_2106) * SceneMaterial_1.gStageBump.data[0].x;
                        _2087 = vec4(_2109, _2111, -_2111, _2109);
                    }
                    else
                    {
                        _2087 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _2123 = ((_1849.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2125 = _2123.x;
                    float _2128 = _2123.y;
                    _1851 = _2067 + vec2((_2087.x * _2125) + (_2087.z * _2128), (_2087.y * _2125) + (_2087.w * _2128));
                }
                else
                {
                    _1851 = _2067;
                }
            }
            else
            {
                _1851 = _2067;
            }
            _1850 = texture(tex1, _1851);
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
    bool _1900 = STAGES > 2;
    vec4 _1852;
    if (_1900)
    {
        if (S2_TEX != 0)
        {
            vec2 _2137;
            if (S2_UV == 1)
            {
                _2137 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _2137 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _2137 = vUv3;
                    }
                    else
                    {
                        _2137 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _2157;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _2176 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _2179 = cos(_2176) * SceneMaterial_1.gStageBump.data[1].x;
                        float _2181 = sin(_2176) * SceneMaterial_1.gStageBump.data[1].x;
                        _2157 = vec4(_2179, _2181, -_2181, _2179);
                    }
                    else
                    {
                        _2157 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _2193 = ((_1850.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2195 = _2193.x;
                    float _2198 = _2193.y;
                    _1851 = _2137 + vec2((_2157.x * _2195) + (_2157.z * _2198), (_2157.y * _2195) + (_2157.w * _2198));
                }
                else
                {
                    _1851 = _2137;
                }
            }
            else
            {
                _1851 = _2137;
            }
            _1852 = texture(tex2, _1851);
        }
        else
        {
            _1852 = vec4(1.0);
        }
    }
    else
    {
        _1852 = vec4(1.0);
    }
    bool _1925 = STAGES > 3;
    vec4 _1853;
    if (_1925)
    {
        if (S3_TEX != 0)
        {
            vec2 _2207;
            if (S3_UV == 1)
            {
                _2207 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _2207 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _2207 = vUv3;
                    }
                    else
                    {
                        _2207 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _2227;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2246 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2249 = cos(_2246) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2251 = sin(_2246) * SceneMaterial_1.gStageBump.data[2].x;
                        _2227 = vec4(_2249, _2251, -_2251, _2249);
                    }
                    else
                    {
                        _2227 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2263 = ((_1852.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2265 = _2263.x;
                    float _2268 = _2263.y;
                    _1851 = _2207 + vec2((_2227.x * _2265) + (_2227.z * _2268), (_2227.y * _2265) + (_2227.w * _2268));
                }
                else
                {
                    _1851 = _2207;
                }
            }
            else
            {
                _1851 = _2207;
            }
            _1853 = texture(tex3, _1851);
        }
        else
        {
            _1853 = vec4(1.0);
        }
    }
    else
    {
        _1853 = vec4(1.0);
    }
    if (_1863)
    {
        if (S0_TEX == 2)
        {
            if (_1849.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1875)
    {
        if (S1_TEX == 2)
        {
            if (_1850.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1900)
    {
        if (S2_TEX == 2)
        {
            if (_1852.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1925)
    {
        if (S3_TEX == 2)
        {
            if (_1853.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1854;
    if (_1862)
    {
        _1854 = S0_COLOR_OP != 22;
    }
    else
    {
        _1854 = false;
    }
    vec4 _2277;
    if (_1854)
    {
        vec3 _2326 = clamp(_1849.xyz, vec3(0.0), vec3(1.0));
        vec3 _2294 = _2326 * 12.9200000762939453125;
        vec3 _2298 = (pow(_2326, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2288;
        if (_2326.x <= 0.003130800090730190277099609375)
        {
            _2288 = _2294.x;
        }
        else
        {
            _2288 = _2298.x;
        }
        float _2289;
        if (_2326.y <= 0.003130800090730190277099609375)
        {
            _2289 = _2294.y;
        }
        else
        {
            _2289 = _2298.y;
        }
        float _2290;
        if (_2326.z <= 0.003130800090730190277099609375)
        {
            _2290 = _2294.z;
        }
        else
        {
            _2290 = _2298.z;
        }
        _2277 = vec4(vec3(_2288, _2289, _2290), _1849.w);
    }
    else
    {
        _2277 = _1849;
    }
    bool _2327;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2327 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2327 = false;
    }
    vec4 _2328;
    if (_2327)
    {
        _2328 = vec4(0.0, 0.0, 0.0, _2277.w);
    }
    else
    {
        _2328 = _2277;
    }
    if (_1862)
    {
        _1854 = S1_COLOR_OP != 22;
    }
    else
    {
        _1854 = false;
    }
    vec4 _2355;
    if (_1854)
    {
        vec3 _2404 = clamp(_1850.xyz, vec3(0.0), vec3(1.0));
        vec3 _2372 = _2404 * 12.9200000762939453125;
        vec3 _2376 = (pow(_2404, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2366;
        if (_2404.x <= 0.003130800090730190277099609375)
        {
            _2366 = _2372.x;
        }
        else
        {
            _2366 = _2376.x;
        }
        float _2367;
        if (_2404.y <= 0.003130800090730190277099609375)
        {
            _2367 = _2372.y;
        }
        else
        {
            _2367 = _2376.y;
        }
        float _2368;
        if (_2404.z <= 0.003130800090730190277099609375)
        {
            _2368 = _2372.z;
        }
        else
        {
            _2368 = _2376.z;
        }
        _2355 = vec4(vec3(_2366, _2367, _2368), _1850.w);
    }
    else
    {
        _2355 = _1850;
    }
    bool _2405;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2405 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2405 = false;
    }
    vec4 _2406;
    if (_2405)
    {
        _2406 = vec4(0.0, 0.0, 0.0, _2355.w);
    }
    else
    {
        _2406 = _2355;
    }
    if (_1862)
    {
        _1854 = S2_COLOR_OP != 22;
    }
    else
    {
        _1854 = false;
    }
    vec4 _2433;
    if (_1854)
    {
        vec3 _2482 = clamp(_1852.xyz, vec3(0.0), vec3(1.0));
        vec3 _2450 = _2482 * 12.9200000762939453125;
        vec3 _2454 = (pow(_2482, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2444;
        if (_2482.x <= 0.003130800090730190277099609375)
        {
            _2444 = _2450.x;
        }
        else
        {
            _2444 = _2454.x;
        }
        float _2445;
        if (_2482.y <= 0.003130800090730190277099609375)
        {
            _2445 = _2450.y;
        }
        else
        {
            _2445 = _2454.y;
        }
        float _2446;
        if (_2482.z <= 0.003130800090730190277099609375)
        {
            _2446 = _2450.z;
        }
        else
        {
            _2446 = _2454.z;
        }
        _2433 = vec4(vec3(_2444, _2445, _2446), _1852.w);
    }
    else
    {
        _2433 = _1852;
    }
    bool _2483;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2483 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2483 = false;
    }
    vec4 _2484;
    if (_2483)
    {
        _2484 = vec4(0.0, 0.0, 0.0, _2433.w);
    }
    else
    {
        _2484 = _2433;
    }
    vec4 _2511;
    if (_1862)
    {
        vec3 _2560 = clamp(_1853.xyz, vec3(0.0), vec3(1.0));
        vec3 _2528 = _2560 * 12.9200000762939453125;
        vec3 _2532 = (pow(_2560, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2522;
        if (_2560.x <= 0.003130800090730190277099609375)
        {
            _2522 = _2528.x;
        }
        else
        {
            _2522 = _2532.x;
        }
        float _2523;
        if (_2560.y <= 0.003130800090730190277099609375)
        {
            _2523 = _2528.y;
        }
        else
        {
            _2523 = _2532.y;
        }
        float _2524;
        if (_2560.z <= 0.003130800090730190277099609375)
        {
            _2524 = _2528.z;
        }
        else
        {
            _2524 = _2532.z;
        }
        _2511 = vec4(vec3(_2522, _2523, _2524), _1853.w);
    }
    else
    {
        _2511 = _1853;
    }
    bool _2561;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2561 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2561 = false;
    }
    vec4 _2562;
    if (_2561)
    {
        _2562 = vec4(0.0, 0.0, 0.0, _2511.w);
    }
    else
    {
        _2562 = _2511;
    }
    if (lit)
    {
        _1849 = _1831;
    }
    else
    {
        _1849 = vDiffuse;
    }
    vec4 _2589;
    if (STAGES > 0)
    {
        int _2629 = S0_COLOR_ARG1 & 15;
        vec4 _2626;
        if (_2629 == 0)
        {
            _2626 = _1849;
        }
        else
        {
            if (_2629 == 2)
            {
                _2626 = _2328;
            }
            else
            {
                if (_2629 == 3)
                {
                    _2626 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2626 = _1849;
                }
            }
        }
        int _2646 = S0_COLOR_ARG2 & 15;
        vec4 _2643;
        if (_2646 == 0)
        {
            _2643 = _1849;
        }
        else
        {
            if (_2646 == 2)
            {
                _2643 = _2328;
            }
            else
            {
                if (_2646 == 3)
                {
                    _2643 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2643 = _1849;
                }
            }
        }
        vec4 _2660;
        if (S0_COLOR_OP == 2)
        {
            _2660 = _2626;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2660 = _2643;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2660 = _2626 * _2643;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2660 = (_2626 * _2643) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2660 = _2626 + _2643;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2660 = mix(_2643, _2626, vec4(_2328.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2660 = mix(_2643, _2626, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2660 = mix(_2643, _2626, vec4(_1849.w));
                                    }
                                    else
                                    {
                                        _2660 = _1849;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2712 = S0_ALPHA_ARG1 & 15;
        vec4 _2709;
        if (_2712 == 0)
        {
            _2709 = _1849;
        }
        else
        {
            if (_2712 == 2)
            {
                _2709 = _2328;
            }
            else
            {
                if (_2712 == 3)
                {
                    _2709 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2709 = _1849;
                }
            }
        }
        int _2729 = S0_ALPHA_ARG2 & 15;
        vec4 _2726;
        if (_2729 == 0)
        {
            _2726 = _1849;
        }
        else
        {
            if (_2729 == 2)
            {
                _2726 = _2328;
            }
            else
            {
                if (_2729 == 3)
                {
                    _2726 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2726 = _1849;
                }
            }
        }
        vec4 _2743;
        if (S0_ALPHA_OP == 2)
        {
            _2743 = _2709;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2743 = _2726;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2743 = _2709 * _2726;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2743 = (_2709 * _2726) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2743 = _2709 + _2726;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2743 = mix(_2726, _2709, vec4(_2328.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2743 = mix(_2726, _2709, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2743 = mix(_2726, _2709, vec4(_1849.w));
                                    }
                                    else
                                    {
                                        _2743 = _1849;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2589 = vec4(_2660.xyz, _2743.w);
    }
    else
    {
        _2589 = _1849;
    }
    if (STAGES > 1)
    {
        int _2806 = S1_COLOR_ARG1 & 15;
        vec4 _2803;
        if (_2806 == 0)
        {
            _2803 = _1849;
        }
        else
        {
            if (_2806 == 2)
            {
                _2803 = _2406;
            }
            else
            {
                if (_2806 == 3)
                {
                    _2803 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2803 = _2589;
                }
            }
        }
        int _2823 = S1_COLOR_ARG2 & 15;
        vec4 _2820;
        if (_2823 == 0)
        {
            _2820 = _1849;
        }
        else
        {
            if (_2823 == 2)
            {
                _2820 = _2406;
            }
            else
            {
                if (_2823 == 3)
                {
                    _2820 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2820 = _2589;
                }
            }
        }
        vec4 _2837;
        if (S1_COLOR_OP == 2)
        {
            _2837 = _2803;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2837 = _2820;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2837 = _2803 * _2820;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2837 = (_2803 * _2820) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2837 = _2803 + _2820;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2837 = mix(_2820, _2803, vec4(_2406.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2837 = mix(_2820, _2803, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2837 = mix(_2820, _2803, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _2837 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2889 = S1_ALPHA_ARG1 & 15;
        vec4 _2886;
        if (_2889 == 0)
        {
            _2886 = _1849;
        }
        else
        {
            if (_2889 == 2)
            {
                _2886 = _2406;
            }
            else
            {
                if (_2889 == 3)
                {
                    _2886 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2886 = _2589;
                }
            }
        }
        int _2906 = S1_ALPHA_ARG2 & 15;
        vec4 _2903;
        if (_2906 == 0)
        {
            _2903 = _1849;
        }
        else
        {
            if (_2906 == 2)
            {
                _2903 = _2406;
            }
            else
            {
                if (_2906 == 3)
                {
                    _2903 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2903 = _2589;
                }
            }
        }
        vec4 _2920;
        if (S1_ALPHA_OP == 2)
        {
            _2920 = _2886;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2920 = _2903;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2920 = _2886 * _2903;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2920 = (_2886 * _2903) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2920 = _2886 + _2903;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2920 = mix(_2903, _2886, vec4(_2406.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2920 = mix(_2903, _2886, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2920 = mix(_2903, _2886, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _2920 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2589 = vec4(_2837.xyz, _2920.w);
    }
    if (STAGES > 2)
    {
        int _2983 = S2_COLOR_ARG1 & 15;
        vec4 _2980;
        if (_2983 == 0)
        {
            _2980 = _1849;
        }
        else
        {
            if (_2983 == 2)
            {
                _2980 = _2484;
            }
            else
            {
                if (_2983 == 3)
                {
                    _2980 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2980 = _2589;
                }
            }
        }
        int _3000 = S2_COLOR_ARG2 & 15;
        vec4 _2997;
        if (_3000 == 0)
        {
            _2997 = _1849;
        }
        else
        {
            if (_3000 == 2)
            {
                _2997 = _2484;
            }
            else
            {
                if (_3000 == 3)
                {
                    _2997 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2997 = _2589;
                }
            }
        }
        vec4 _3014;
        if (S2_COLOR_OP == 2)
        {
            _3014 = _2980;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _3014 = _2997;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _3014 = _2980 * _2997;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _3014 = (_2980 * _2997) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _3014 = _2980 + _2997;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _3014 = mix(_2997, _2980, vec4(_2484.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _3014 = mix(_2997, _2980, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _3014 = mix(_2997, _2980, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _3014 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3066 = S2_ALPHA_ARG1 & 15;
        vec4 _3063;
        if (_3066 == 0)
        {
            _3063 = _1849;
        }
        else
        {
            if (_3066 == 2)
            {
                _3063 = _2484;
            }
            else
            {
                if (_3066 == 3)
                {
                    _3063 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3063 = _2589;
                }
            }
        }
        int _3083 = S2_ALPHA_ARG2 & 15;
        vec4 _3080;
        if (_3083 == 0)
        {
            _3080 = _1849;
        }
        else
        {
            if (_3083 == 2)
            {
                _3080 = _2484;
            }
            else
            {
                if (_3083 == 3)
                {
                    _3080 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3080 = _2589;
                }
            }
        }
        vec4 _3097;
        if (S2_ALPHA_OP == 2)
        {
            _3097 = _3063;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _3097 = _3080;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _3097 = _3063 * _3080;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _3097 = (_3063 * _3080) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _3097 = _3063 + _3080;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _3097 = mix(_3080, _3063, vec4(_2484.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _3097 = mix(_3080, _3063, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _3097 = mix(_3080, _3063, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _3097 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2589 = vec4(_3014.xyz, _3097.w);
    }
    if (STAGES > 3)
    {
        int _3160 = S3_COLOR_ARG1 & 15;
        vec4 _3157;
        if (_3160 == 0)
        {
            _3157 = _1849;
        }
        else
        {
            if (_3160 == 2)
            {
                _3157 = _2562;
            }
            else
            {
                if (_3160 == 3)
                {
                    _3157 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3157 = _2589;
                }
            }
        }
        int _3177 = S3_COLOR_ARG2 & 15;
        vec4 _3174;
        if (_3177 == 0)
        {
            _3174 = _1849;
        }
        else
        {
            if (_3177 == 2)
            {
                _3174 = _2562;
            }
            else
            {
                if (_3177 == 3)
                {
                    _3174 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3174 = _2589;
                }
            }
        }
        vec4 _3191;
        if (S3_COLOR_OP == 2)
        {
            _3191 = _3157;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3191 = _3174;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3191 = _3157 * _3174;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3191 = (_3157 * _3174) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3191 = _3157 + _3174;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3191 = mix(_3174, _3157, vec4(_2562.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3191 = mix(_3174, _3157, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3191 = mix(_3174, _3157, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _3191 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3243 = S3_ALPHA_ARG1 & 15;
        vec4 _3240;
        if (_3243 == 0)
        {
            _3240 = _1849;
        }
        else
        {
            if (_3243 == 2)
            {
                _3240 = _2562;
            }
            else
            {
                if (_3243 == 3)
                {
                    _3240 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3240 = _2589;
                }
            }
        }
        int _3260 = S3_ALPHA_ARG2 & 15;
        vec4 _3257;
        if (_3260 == 0)
        {
            _3257 = _1849;
        }
        else
        {
            if (_3260 == 2)
            {
                _3257 = _2562;
            }
            else
            {
                if (_3260 == 3)
                {
                    _3257 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3257 = _2589;
                }
            }
        }
        vec4 _3274;
        if (S3_ALPHA_OP == 2)
        {
            _3274 = _3240;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3274 = _3257;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3274 = _3240 * _3257;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3274 = (_3240 * _3257) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3274 = _3240 + _3257;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3274 = mix(_3257, _3240, vec4(_2562.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3274 = mix(_3257, _3240, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3274 = mix(_3257, _3240, vec4(_2589.w));
                                    }
                                    else
                                    {
                                        _3274 = _2589;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2589 = vec4(_3191.xyz, _3274.w);
    }
    vec4 _5972 = _2589;
    vec4 _5973 = _2589;
    vec4 _5974 = _2589;
    if (lit)
    {
        vec4 _2029 = vec4(0.0, 0.0, 0.0, _1831.w);
        vec4 _3323;
        if (STAGES > 0)
        {
            int _3363 = S0_COLOR_ARG1 & 15;
            vec4 _3360;
            if (_3363 == 0)
            {
                _3360 = _2029;
            }
            else
            {
                if (_3363 == 2)
                {
                    _3360 = _2328;
                }
                else
                {
                    if (_3363 == 3)
                    {
                        _3360 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3360 = _2029;
                    }
                }
            }
            int _3380 = S0_COLOR_ARG2 & 15;
            vec4 _3377;
            if (_3380 == 0)
            {
                _3377 = _2029;
            }
            else
            {
                if (_3380 == 2)
                {
                    _3377 = _2328;
                }
                else
                {
                    if (_3380 == 3)
                    {
                        _3377 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3377 = _2029;
                    }
                }
            }
            vec4 _3394;
            if (S0_COLOR_OP == 2)
            {
                _3394 = _3360;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3394 = _3377;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3394 = _3360 * _3377;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3394 = (_3360 * _3377) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3394 = _3360 + _3377;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3394 = mix(_3377, _3360, vec4(_2328.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3394 = mix(_3377, _3360, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3394 = mix(_3377, _3360, vec4(_1831.w));
                                        }
                                        else
                                        {
                                            _3394 = _2029;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3446 = S0_ALPHA_ARG1 & 15;
            vec4 _3443;
            if (_3446 == 0)
            {
                _3443 = _2029;
            }
            else
            {
                if (_3446 == 2)
                {
                    _3443 = _2328;
                }
                else
                {
                    if (_3446 == 3)
                    {
                        _3443 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3443 = _2029;
                    }
                }
            }
            int _3463 = S0_ALPHA_ARG2 & 15;
            vec4 _3460;
            if (_3463 == 0)
            {
                _3460 = _2029;
            }
            else
            {
                if (_3463 == 2)
                {
                    _3460 = _2328;
                }
                else
                {
                    if (_3463 == 3)
                    {
                        _3460 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3460 = _2029;
                    }
                }
            }
            vec4 _3477;
            if (S0_ALPHA_OP == 2)
            {
                _3477 = _3443;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3477 = _3460;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3477 = _3443 * _3460;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3477 = (_3443 * _3460) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3477 = _3443 + _3460;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3477 = mix(_3460, _3443, vec4(_2328.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3477 = mix(_3460, _3443, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3477 = mix(_3460, _3443, vec4(_1831.w));
                                        }
                                        else
                                        {
                                            _3477 = _2029;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3323 = vec4(_3394.xyz, _3477.w);
        }
        else
        {
            _3323 = _2029;
        }
        if (STAGES > 1)
        {
            int _3540 = S1_COLOR_ARG1 & 15;
            vec4 _3537;
            if (_3540 == 0)
            {
                _3537 = _2029;
            }
            else
            {
                if (_3540 == 2)
                {
                    _3537 = _2406;
                }
                else
                {
                    if (_3540 == 3)
                    {
                        _3537 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3537 = _3323;
                    }
                }
            }
            int _3557 = S1_COLOR_ARG2 & 15;
            vec4 _3554;
            if (_3557 == 0)
            {
                _3554 = _2029;
            }
            else
            {
                if (_3557 == 2)
                {
                    _3554 = _2406;
                }
                else
                {
                    if (_3557 == 3)
                    {
                        _3554 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3554 = _3323;
                    }
                }
            }
            vec4 _3571;
            if (S1_COLOR_OP == 2)
            {
                _3571 = _3537;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3571 = _3554;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3571 = _3537 * _3554;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3571 = (_3537 * _3554) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3571 = _3537 + _3554;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3571 = mix(_3554, _3537, vec4(_2406.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3571 = mix(_3554, _3537, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3571 = mix(_3554, _3537, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _3571 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3623 = S1_ALPHA_ARG1 & 15;
            vec4 _3620;
            if (_3623 == 0)
            {
                _3620 = _2029;
            }
            else
            {
                if (_3623 == 2)
                {
                    _3620 = _2406;
                }
                else
                {
                    if (_3623 == 3)
                    {
                        _3620 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3620 = _3323;
                    }
                }
            }
            int _3640 = S1_ALPHA_ARG2 & 15;
            vec4 _3637;
            if (_3640 == 0)
            {
                _3637 = _2029;
            }
            else
            {
                if (_3640 == 2)
                {
                    _3637 = _2406;
                }
                else
                {
                    if (_3640 == 3)
                    {
                        _3637 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3637 = _3323;
                    }
                }
            }
            vec4 _3654;
            if (S1_ALPHA_OP == 2)
            {
                _3654 = _3620;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3654 = _3637;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3654 = _3620 * _3637;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3654 = (_3620 * _3637) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3654 = _3620 + _3637;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3654 = mix(_3637, _3620, vec4(_2406.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3654 = mix(_3637, _3620, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3654 = mix(_3637, _3620, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _3654 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3323 = vec4(_3571.xyz, _3654.w);
        }
        if (STAGES > 2)
        {
            int _3717 = S2_COLOR_ARG1 & 15;
            vec4 _3714;
            if (_3717 == 0)
            {
                _3714 = _2029;
            }
            else
            {
                if (_3717 == 2)
                {
                    _3714 = _2484;
                }
                else
                {
                    if (_3717 == 3)
                    {
                        _3714 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3714 = _3323;
                    }
                }
            }
            int _3734 = S2_COLOR_ARG2 & 15;
            vec4 _3731;
            if (_3734 == 0)
            {
                _3731 = _2029;
            }
            else
            {
                if (_3734 == 2)
                {
                    _3731 = _2484;
                }
                else
                {
                    if (_3734 == 3)
                    {
                        _3731 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3731 = _3323;
                    }
                }
            }
            vec4 _3748;
            if (S2_COLOR_OP == 2)
            {
                _3748 = _3714;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3748 = _3731;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3748 = _3714 * _3731;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3748 = (_3714 * _3731) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3748 = _3714 + _3731;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3748 = mix(_3731, _3714, vec4(_2484.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3748 = mix(_3731, _3714, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3748 = mix(_3731, _3714, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _3748 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3800 = S2_ALPHA_ARG1 & 15;
            vec4 _3797;
            if (_3800 == 0)
            {
                _3797 = _2029;
            }
            else
            {
                if (_3800 == 2)
                {
                    _3797 = _2484;
                }
                else
                {
                    if (_3800 == 3)
                    {
                        _3797 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3797 = _3323;
                    }
                }
            }
            int _3817 = S2_ALPHA_ARG2 & 15;
            vec4 _3814;
            if (_3817 == 0)
            {
                _3814 = _2029;
            }
            else
            {
                if (_3817 == 2)
                {
                    _3814 = _2484;
                }
                else
                {
                    if (_3817 == 3)
                    {
                        _3814 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3814 = _3323;
                    }
                }
            }
            vec4 _3831;
            if (S2_ALPHA_OP == 2)
            {
                _3831 = _3797;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3831 = _3814;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3831 = _3797 * _3814;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3831 = (_3797 * _3814) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3831 = _3797 + _3814;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3831 = mix(_3814, _3797, vec4(_2484.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3831 = mix(_3814, _3797, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3831 = mix(_3814, _3797, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _3831 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3323 = vec4(_3748.xyz, _3831.w);
        }
        if (STAGES > 3)
        {
            int _3894 = S3_COLOR_ARG1 & 15;
            vec4 _3891;
            if (_3894 == 0)
            {
                _3891 = _2029;
            }
            else
            {
                if (_3894 == 2)
                {
                    _3891 = _2562;
                }
                else
                {
                    if (_3894 == 3)
                    {
                        _3891 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3891 = _3323;
                    }
                }
            }
            int _3911 = S3_COLOR_ARG2 & 15;
            vec4 _3908;
            if (_3911 == 0)
            {
                _3908 = _2029;
            }
            else
            {
                if (_3911 == 2)
                {
                    _3908 = _2562;
                }
                else
                {
                    if (_3911 == 3)
                    {
                        _3908 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3908 = _3323;
                    }
                }
            }
            vec4 _3925;
            if (S3_COLOR_OP == 2)
            {
                _3925 = _3891;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3925 = _3908;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3925 = _3891 * _3908;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3925 = (_3891 * _3908) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3925 = _3891 + _3908;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3925 = mix(_3908, _3891, vec4(_2562.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3925 = mix(_3908, _3891, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3925 = mix(_3908, _3891, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _3925 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3977 = S3_ALPHA_ARG1 & 15;
            vec4 _3974;
            if (_3977 == 0)
            {
                _3974 = _2029;
            }
            else
            {
                if (_3977 == 2)
                {
                    _3974 = _2562;
                }
                else
                {
                    if (_3977 == 3)
                    {
                        _3974 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3974 = _3323;
                    }
                }
            }
            int _3994 = S3_ALPHA_ARG2 & 15;
            vec4 _3991;
            if (_3994 == 0)
            {
                _3991 = _2029;
            }
            else
            {
                if (_3994 == 2)
                {
                    _3991 = _2562;
                }
                else
                {
                    if (_3994 == 3)
                    {
                        _3991 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3991 = _3323;
                    }
                }
            }
            vec4 _4008;
            if (S3_ALPHA_OP == 2)
            {
                _4008 = _3974;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4008 = _3991;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4008 = _3974 * _3991;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4008 = (_3974 * _3991) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4008 = _3974 + _3991;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4008 = mix(_3991, _3974, vec4(_2562.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4008 = mix(_3991, _3974, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4008 = mix(_3991, _3974, vec4(_3323.w));
                                        }
                                        else
                                        {
                                            _4008 = _3323;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3323 = vec4(_3925.xyz, _4008.w);
        }
        _5973 = _3323;
        vec4 _4058;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _4058 = vec4(clamp(_1831.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1831.w);
                break;
            }
            _4058 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1831.w);
            break;
        } while(false);
        vec4 _4102;
        if (STAGES > 0)
        {
            int _4142 = S0_COLOR_ARG1 & 15;
            vec4 _4139;
            if (_4142 == 0)
            {
                _4139 = _4058;
            }
            else
            {
                if (_4142 == 2)
                {
                    _4139 = _2328;
                }
                else
                {
                    if (_4142 == 3)
                    {
                        _4139 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4139 = _4058;
                    }
                }
            }
            int _4159 = S0_COLOR_ARG2 & 15;
            vec4 _4156;
            if (_4159 == 0)
            {
                _4156 = _4058;
            }
            else
            {
                if (_4159 == 2)
                {
                    _4156 = _2328;
                }
                else
                {
                    if (_4159 == 3)
                    {
                        _4156 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4156 = _4058;
                    }
                }
            }
            vec4 _4173;
            if (S0_COLOR_OP == 2)
            {
                _4173 = _4139;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4173 = _4156;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4173 = _4139 * _4156;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4173 = (_4139 * _4156) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4173 = _4139 + _4156;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4173 = mix(_4156, _4139, vec4(_2328.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4173 = mix(_4156, _4139, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4173 = mix(_4156, _4139, vec4(_4058.w));
                                        }
                                        else
                                        {
                                            _4173 = _4058;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4225 = S0_ALPHA_ARG1 & 15;
            vec4 _4222;
            if (_4225 == 0)
            {
                _4222 = _4058;
            }
            else
            {
                if (_4225 == 2)
                {
                    _4222 = _2328;
                }
                else
                {
                    if (_4225 == 3)
                    {
                        _4222 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4222 = _4058;
                    }
                }
            }
            int _4242 = S0_ALPHA_ARG2 & 15;
            vec4 _4239;
            if (_4242 == 0)
            {
                _4239 = _4058;
            }
            else
            {
                if (_4242 == 2)
                {
                    _4239 = _2328;
                }
                else
                {
                    if (_4242 == 3)
                    {
                        _4239 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4239 = _4058;
                    }
                }
            }
            vec4 _4256;
            if (S0_ALPHA_OP == 2)
            {
                _4256 = _4222;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4256 = _4239;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4256 = _4222 * _4239;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4256 = (_4222 * _4239) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4256 = _4222 + _4239;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4256 = mix(_4239, _4222, vec4(_2328.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4256 = mix(_4239, _4222, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4256 = mix(_4239, _4222, vec4(_4058.w));
                                        }
                                        else
                                        {
                                            _4256 = _4058;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4102 = vec4(_4173.xyz, _4256.w);
        }
        else
        {
            _4102 = _4058;
        }
        if (STAGES > 1)
        {
            int _4319 = S1_COLOR_ARG1 & 15;
            vec4 _4316;
            if (_4319 == 0)
            {
                _4316 = _4058;
            }
            else
            {
                if (_4319 == 2)
                {
                    _4316 = _2406;
                }
                else
                {
                    if (_4319 == 3)
                    {
                        _4316 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4316 = _4102;
                    }
                }
            }
            int _4336 = S1_COLOR_ARG2 & 15;
            vec4 _4333;
            if (_4336 == 0)
            {
                _4333 = _4058;
            }
            else
            {
                if (_4336 == 2)
                {
                    _4333 = _2406;
                }
                else
                {
                    if (_4336 == 3)
                    {
                        _4333 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4333 = _4102;
                    }
                }
            }
            vec4 _4350;
            if (S1_COLOR_OP == 2)
            {
                _4350 = _4316;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4350 = _4333;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4350 = _4316 * _4333;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4350 = (_4316 * _4333) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4350 = _4316 + _4333;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4350 = mix(_4333, _4316, vec4(_2406.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4350 = mix(_4333, _4316, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4350 = mix(_4333, _4316, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4350 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4402 = S1_ALPHA_ARG1 & 15;
            vec4 _4399;
            if (_4402 == 0)
            {
                _4399 = _4058;
            }
            else
            {
                if (_4402 == 2)
                {
                    _4399 = _2406;
                }
                else
                {
                    if (_4402 == 3)
                    {
                        _4399 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4399 = _4102;
                    }
                }
            }
            int _4419 = S1_ALPHA_ARG2 & 15;
            vec4 _4416;
            if (_4419 == 0)
            {
                _4416 = _4058;
            }
            else
            {
                if (_4419 == 2)
                {
                    _4416 = _2406;
                }
                else
                {
                    if (_4419 == 3)
                    {
                        _4416 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4416 = _4102;
                    }
                }
            }
            vec4 _4433;
            if (S1_ALPHA_OP == 2)
            {
                _4433 = _4399;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4433 = _4416;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4433 = _4399 * _4416;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4433 = (_4399 * _4416) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4433 = _4399 + _4416;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4433 = mix(_4416, _4399, vec4(_2406.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4433 = mix(_4416, _4399, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4433 = mix(_4416, _4399, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4433 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4102 = vec4(_4350.xyz, _4433.w);
        }
        if (STAGES > 2)
        {
            int _4496 = S2_COLOR_ARG1 & 15;
            vec4 _4493;
            if (_4496 == 0)
            {
                _4493 = _4058;
            }
            else
            {
                if (_4496 == 2)
                {
                    _4493 = _2484;
                }
                else
                {
                    if (_4496 == 3)
                    {
                        _4493 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4493 = _4102;
                    }
                }
            }
            int _4513 = S2_COLOR_ARG2 & 15;
            vec4 _4510;
            if (_4513 == 0)
            {
                _4510 = _4058;
            }
            else
            {
                if (_4513 == 2)
                {
                    _4510 = _2484;
                }
                else
                {
                    if (_4513 == 3)
                    {
                        _4510 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4510 = _4102;
                    }
                }
            }
            vec4 _4527;
            if (S2_COLOR_OP == 2)
            {
                _4527 = _4493;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4527 = _4510;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4527 = _4493 * _4510;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4527 = (_4493 * _4510) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4527 = _4493 + _4510;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4527 = mix(_4510, _4493, vec4(_2484.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4527 = mix(_4510, _4493, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4527 = mix(_4510, _4493, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4527 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4579 = S2_ALPHA_ARG1 & 15;
            vec4 _4576;
            if (_4579 == 0)
            {
                _4576 = _4058;
            }
            else
            {
                if (_4579 == 2)
                {
                    _4576 = _2484;
                }
                else
                {
                    if (_4579 == 3)
                    {
                        _4576 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4576 = _4102;
                    }
                }
            }
            int _4596 = S2_ALPHA_ARG2 & 15;
            vec4 _4593;
            if (_4596 == 0)
            {
                _4593 = _4058;
            }
            else
            {
                if (_4596 == 2)
                {
                    _4593 = _2484;
                }
                else
                {
                    if (_4596 == 3)
                    {
                        _4593 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4593 = _4102;
                    }
                }
            }
            vec4 _4610;
            if (S2_ALPHA_OP == 2)
            {
                _4610 = _4576;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4610 = _4593;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4610 = _4576 * _4593;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4610 = (_4576 * _4593) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4610 = _4576 + _4593;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4610 = mix(_4593, _4576, vec4(_2484.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4610 = mix(_4593, _4576, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4610 = mix(_4593, _4576, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4610 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4102 = vec4(_4527.xyz, _4610.w);
        }
        if (STAGES > 3)
        {
            int _4673 = S3_COLOR_ARG1 & 15;
            vec4 _4670;
            if (_4673 == 0)
            {
                _4670 = _4058;
            }
            else
            {
                if (_4673 == 2)
                {
                    _4670 = _2562;
                }
                else
                {
                    if (_4673 == 3)
                    {
                        _4670 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4670 = _4102;
                    }
                }
            }
            int _4690 = S3_COLOR_ARG2 & 15;
            vec4 _4687;
            if (_4690 == 0)
            {
                _4687 = _4058;
            }
            else
            {
                if (_4690 == 2)
                {
                    _4687 = _2562;
                }
                else
                {
                    if (_4690 == 3)
                    {
                        _4687 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4687 = _4102;
                    }
                }
            }
            vec4 _4704;
            if (S3_COLOR_OP == 2)
            {
                _4704 = _4670;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4704 = _4687;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4704 = _4670 * _4687;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4704 = (_4670 * _4687) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4704 = _4670 + _4687;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4704 = mix(_4687, _4670, vec4(_2562.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4704 = mix(_4687, _4670, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4704 = mix(_4687, _4670, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4704 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4756 = S3_ALPHA_ARG1 & 15;
            vec4 _4753;
            if (_4756 == 0)
            {
                _4753 = _4058;
            }
            else
            {
                if (_4756 == 2)
                {
                    _4753 = _2562;
                }
                else
                {
                    if (_4756 == 3)
                    {
                        _4753 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4753 = _4102;
                    }
                }
            }
            int _4773 = S3_ALPHA_ARG2 & 15;
            vec4 _4770;
            if (_4773 == 0)
            {
                _4770 = _4058;
            }
            else
            {
                if (_4773 == 2)
                {
                    _4770 = _2562;
                }
                else
                {
                    if (_4773 == 3)
                    {
                        _4770 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4770 = _4102;
                    }
                }
            }
            vec4 _4787;
            if (S3_ALPHA_OP == 2)
            {
                _4787 = _4753;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4787 = _4770;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4787 = _4753 * _4770;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4787 = (_4753 * _4770) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4787 = _4753 + _4770;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4787 = mix(_4770, _4753, vec4(_2562.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4787 = mix(_4770, _4753, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4787 = mix(_4770, _4753, vec4(_4102.w));
                                        }
                                        else
                                        {
                                            _4787 = _4102;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4102 = vec4(_4704.xyz, _4787.w);
        }
        _5974 = _4102;
    }
    if (ALPHA_TEST != 0)
    {
        if (_5972.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5979 = _5972;
    vec4 _5980 = _5973;
    vec4 _5981 = _5974;
    vec3 _4836;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4897 = length(vNormal.xyz);
        vec3 _4894;
        if (_4897 > 9.9999999747524270787835121154785e-07)
        {
            _4894 = vNormal.xyz / vec3(_4897);
        }
        else
        {
            _4894 = vec3(0.0, 0.0, -1.0);
        }
        _4836 = _4894;
    }
    else
    {
        vec3 _4890 = dFdx(vView.xyz);
        vec3 _4893 = dFdy(vView.xyz);
        vec3 _4865 = normalize(cross(_4890, _4893));
        vec3 _4859;
        if (dot(_4865, vView.xyz) > 0.0)
        {
            _4859 = -_4865;
        }
        else
        {
            _4859 = _4865;
        }
        float _4872 = length(vNormal.xyz);
        if (_4872 > 9.9999999747524270787835121154785e-07)
        {
            _4859 = vNormal.xyz / vec3(_4872);
        }
        else
        {
            _4859 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4859, _4859) < (-0.89999997615814208984375))
        {
            _4859 = -_4859;
        }
        _4836 = _4859;
    }
    vec3 _4906;
    if (lit)
    {
        vec3 _5034 = clamp(_5979.xyz, vec3(0.0), vec3(1.0));
        vec3 _5040 = abs(_5034);
        vec3 _5042 = _5040 * vec3(0.077399380505084991455078125);
        vec3 _5047 = pow((_5040 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5035;
        if (_5040.x <= 0.040449999272823333740234375)
        {
            _5035 = _5042.x;
        }
        else
        {
            _5035 = _5047.x;
        }
        float _5036;
        if (_5040.y <= 0.040449999272823333740234375)
        {
            _5036 = _5042.y;
        }
        else
        {
            _5036 = _5047.y;
        }
        float _5037;
        if (_5040.z <= 0.040449999272823333740234375)
        {
            _5037 = _5042.z;
        }
        else
        {
            _5037 = _5047.z;
        }
        vec3 _5079 = clamp(_5980.xyz, vec3(0.0), vec3(1.0));
        vec3 _5085 = abs(_5079);
        vec3 _5087 = _5085 * vec3(0.077399380505084991455078125);
        vec3 _5092 = pow((_5085 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5080;
        if (_5085.x <= 0.040449999272823333740234375)
        {
            _5080 = _5087.x;
        }
        else
        {
            _5080 = _5092.x;
        }
        float _5081;
        if (_5085.y <= 0.040449999272823333740234375)
        {
            _5081 = _5087.y;
        }
        else
        {
            _5081 = _5092.y;
        }
        float _5082;
        if (_5085.z <= 0.040449999272823333740234375)
        {
            _5082 = _5087.z;
        }
        else
        {
            _5082 = _5092.z;
        }
        _4906 = max((vec3(ivec3(sign(_5034))) * vec3(_5035, _5036, _5037)) - (vec3(ivec3(sign(_5079))) * vec3(_5080, _5081, _5082)), vec3(0.0));
    }
    else
    {
        _4906 = vec3(0.0);
    }
    bool _5128 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4907;
    if (lit)
    {
        _4907 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4907 = false;
    }
    float _4908;
    if (_4907)
    {
        _4908 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4908 = 0.0;
    }
    vec3 _4909;
    float _4910;
    if (_5128)
    {
        vec3 _5136 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5173 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5177 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5181 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5182 = cross(_5177, _5181);
        vec2 _4952 = (vec3(dot(_5136, _5182), dot(_5136, cross(_5181, _5173)), _6015) / vec3(dot(_5173, _5182))).xy;
        float _5277;
        do
        {
            if (ScenePuddles_1.gPuddleShape.y >= 1.0)
            {
                _5277 = 0.0;
                break;
            }
            vec2 _5288 = _4952 * ScenePuddles_1.gPuddleShape.x;
            float _5289 = _5288.x;
            float _5291 = _5288.y;
            vec2 _5300 = (vec2((_5289 * 0.800000011920928955078125) - (_5291 * 0.60000002384185791015625), (_5289 * 0.60000002384185791015625) + (_5291 * 0.800000011920928955078125)) * 2.730000019073486328125) + vec2(17.299999237060546875);
            vec2 _5316 = floor(_5288);
            vec2 _5317 = _5288 - _5316;
            vec2 _5322 = (_5317 * _5317) * (vec2(3.0) - (_5317 * 2.0));
            vec3 _5341 = fract(vec3(_5316.xyx) * 0.103100001811981201171875);
            vec3 _5347 = _5341 + vec3(dot(_5341, _5341.yzx + vec3(33.3300018310546875)));
            vec3 _5360 = fract(vec3((_5316 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5366 = _5360 + vec3(dot(_5360, _5360.yzx + vec3(33.3300018310546875)));
            vec3 _5379 = fract(vec3((_5316 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5385 = _5379 + vec3(dot(_5379, _5379.yzx + vec3(33.3300018310546875)));
            vec3 _5398 = fract(vec3((_5316 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5404 = _5398 + vec3(dot(_5398, _5398.yzx + vec3(33.3300018310546875)));
            float _5330 = _5322.x;
            vec2 _5413 = floor(_5300);
            vec2 _5414 = _5300 - _5413;
            vec2 _5419 = (_5414 * _5414) * (vec2(3.0) - (_5414 * 2.0));
            vec3 _5438 = fract(vec3(_5413.xyx) * 0.103100001811981201171875);
            vec3 _5444 = _5438 + vec3(dot(_5438, _5438.yzx + vec3(33.3300018310546875)));
            vec3 _5457 = fract(vec3((_5413 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5463 = _5457 + vec3(dot(_5457, _5457.yzx + vec3(33.3300018310546875)));
            vec3 _5476 = fract(vec3((_5413 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5482 = _5476 + vec3(dot(_5476, _5476.yzx + vec3(33.3300018310546875)));
            vec3 _5495 = fract(vec3((_5413 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5501 = _5495 + vec3(dot(_5495, _5495.yzx + vec3(33.3300018310546875)));
            float _5427 = _5419.x;
            float _5306 = mix(mix(mix(fract((_5347.x + _5347.y) * _5347.z), fract((_5366.x + _5366.y) * _5366.z), _5330), mix(fract((_5385.x + _5385.y) * _5385.z), fract((_5404.x + _5404.y) * _5404.z), _5330), _5322.y), mix(mix(fract((_5444.x + _5444.y) * _5444.z), fract((_5463.x + _5463.y) * _5463.z), _5427), mix(fract((_5482.x + _5482.y) * _5482.z), fract((_5501.x + _5501.y) * _5501.z), _5427), _5419.y), 0.3499999940395355224609375) - ScenePuddles_1.gPuddleShape.y;
            _5277 = clamp(_5306 * ScenePuddles_1.gPuddleShape.z, 0.0, 1.0);
            break;
        } while(false);
        vec3 _4958 = _4906;
        vec3 _5509;
        do
        {
            bool _5510;
            if (ScenePuddles_1.gPuddleRipple.x <= 0.0)
            {
                _5510 = true;
            }
            else
            {
                _5510 = _5277 <= 0.0;
            }
            if (_5510)
            {
                _5509 = _4836;
                break;
            }
            vec2 _5526 = _4952 * ScenePuddles_1.gPuddleRipple.y;
            vec2 _5552;
            do
            {
                vec2 _5557 = floor(_5526);
                vec3 _5611 = fract(vec3(_5557.xyx) * 0.103100001811981201171875);
                vec3 _5617 = _5611 + vec3(dot(_5611, _5611.yzx + vec3(33.3300018310546875)));
                float _5623 = fract((_5617.x + _5617.y) * _5617.z);
                vec3 _5630 = fract(vec3(_5557.yxy) * 0.103100001811981201171875);
                vec3 _5636 = _5630 + vec3(dot(_5630, _5630.yzx + vec3(33.3300018310546875)));
                float _5642 = fract((_5636.x + _5636.y) * _5636.z);
                float _5576 = fract(((SceneFrame_1.gFrameTime.x * ScenePuddles_1.gPuddleRipple.z) + _5623) + _5642);
                vec2 _5577 = (_5526 - _5557) - (vec2(0.300000011920928955078125) + (vec2(_5623, _5642) * 0.39999997615814208984375));
                float _5578 = length(_5577);
                float _5580 = _5578 - (_5576 * 0.300000011920928955078125);
                bool _5553;
                if (abs(_5580 * 16.666667938232421875) >= 1.0)
                {
                    _5553 = true;
                }
                else
                {
                    _5553 = _5578 < 9.9999999747524270787835121154785e-07;
                }
                if (_5553)
                {
                    _5552 = vec2(0.0);
                    break;
                }
                float _5590 = 1.0 - _5576;
                _5552 = (_5577 / vec2(_5578)) * (((_5590 * _5590) * 0.5) * (cos(_5580 * 52.359882354736328125) + cos(_5580 * 104.71976470947265625)));
                break;
            } while(false);
            vec2 _5532 = _5526 + vec2(0.5);
            vec2 _5644;
            do
            {
                vec2 _5649 = floor(_5532);
                vec3 _5703 = fract(vec3((_5649 + vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5709 = _5703 + vec3(dot(_5703, _5703.yzx + vec3(33.3300018310546875)));
                float _5715 = fract((_5709.x + _5709.y) * _5709.z);
                vec3 _5722 = fract(vec3((_5649.yx - vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5728 = _5722 + vec3(dot(_5722, _5722.yzx + vec3(33.3300018310546875)));
                float _5734 = fract((_5728.x + _5728.y) * _5728.z);
                float _5668 = fract((((SceneFrame_1.gFrameTime.x + 0.37000000476837158203125) * ScenePuddles_1.gPuddleRipple.z) + _5715) + _5734);
                vec2 _5669 = (_5532 - _5649) - (vec2(0.300000011920928955078125) + (vec2(_5715, _5734) * 0.39999997615814208984375));
                float _5670 = length(_5669);
                float _5672 = _5670 - (_5668 * 0.300000011920928955078125);
                bool _5645;
                if (abs(_5672 * 16.666667938232421875) >= 1.0)
                {
                    _5645 = true;
                }
                else
                {
                    _5645 = _5670 < 9.9999999747524270787835121154785e-07;
                }
                if (_5645)
                {
                    _5644 = vec2(0.0);
                    break;
                }
                float _5682 = 1.0 - _5668;
                _5644 = (_5669 / vec2(_5670)) * (((_5682 * _5682) * 0.5) * (cos(_5672 * 52.359882354736328125) + cos(_5672 * 104.71976470947265625)));
                break;
            } while(false);
            _5509 = normalize(_4836 - (vec4((_5552 + _5644) * (ScenePuddles_1.gPuddleRipple.x * _5277), 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
            break;
        } while(false);
        _4906 = _5509;
        _4910 = _5277;
        _4909 = _4958 * mix(1.0, ScenePuddles_1.gPuddleShape.w, _5277);
    }
    else
    {
        vec3 _4947 = _4906;
        _4906 = _4836;
        _4910 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
        _4909 = _4947;
    }
    if (_5128)
    {
        _4908 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5945 = vec4(_4909, _4908);
    int _4911;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4911 = 3;
        }
        else
        {
            _4911 = 1;
        }
    }
    else
    {
        _4911 = 0;
    }
    vec3 _5784 = _4906 / vec3((abs(_4906.x) + abs(_4906.y)) + abs(_4906.z));
    vec2 _5770;
    if (_5784.z < 0.0)
    {
        float _5771;
        if (_5784.x >= 0.0)
        {
            _5771 = 1.0;
        }
        else
        {
            _5771 = -1.0;
        }
        float _5772;
        if (_5784.y >= 0.0)
        {
            _5772 = 1.0;
        }
        else
        {
            _5772 = -1.0;
        }
        _5770 = (vec2(1.0) - abs(_5784.yx)) * vec2(_5771, _5772);
    }
    else
    {
        _5770 = _5784.xy;
    }
    if (lit)
    {
        int _4990 = _4911;
        if (_5128)
        {
            _4911 = 1024;
        }
        else
        {
            _4911 = 0;
        }
        _4908 = float((_4990 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4911);
    }
    else
    {
        _4908 = 0.0;
    }
    vec4 _5946 = vec4((_5770 * 0.5) + vec2(0.5), _4910, _4908);
    if (_5128)
    {
        vec3 _5828 = _4906.xzy / vec3((abs(_4906.x) + abs(_4906.y)) + abs(_4906.z));
        vec2 _5813;
        if (_5828.z < 0.0)
        {
            float _5814;
            if (_5828.x >= 0.0)
            {
                _5814 = 1.0;
            }
            else
            {
                _5814 = -1.0;
            }
            float _5815;
            if (_5828.y >= 0.0)
            {
                _5815 = 1.0;
            }
            else
            {
                _5815 = -1.0;
            }
            _5813 = (vec2(1.0) - abs(_5828.yx)) * vec2(_5814, _5815);
        }
        else
        {
            _5813 = _5828.xy;
        }
        vec4 _6009 = _5946;
        _6009.x = _5813.x;
        _6009.y = _5813.y;
        _6009.z = 2.0 + _4910;
        _5946 = _6009;
    }
    float _5854;
    if (vView.w != 0.0)
    {
        _5854 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _5854 = 1.0;
    }
    vec4 _5947 = vec4(SceneEnvironment_1.gFogColor.xyz, _5854);
    vec3 _5879 = clamp(_5981.xyz, vec3(0.0), vec3(1.0));
    vec3 _5885 = abs(_5879);
    vec3 _5887 = _5885 * vec3(0.077399380505084991455078125);
    vec3 _5892 = pow((_5885 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5880;
    if (_5885.x <= 0.040449999272823333740234375)
    {
        _5880 = _5887.x;
    }
    else
    {
        _5880 = _5892.x;
    }
    float _5881;
    if (_5885.y <= 0.040449999272823333740234375)
    {
        _5881 = _5887.y;
    }
    else
    {
        _5881 = _5892.y;
    }
    float _5882;
    if (_5885.z <= 0.040449999272823333740234375)
    {
        _5882 = _5887.z;
    }
    else
    {
        _5882 = _5892.z;
    }
    rhi_FragColor = _5945;
    rhi_FragColor1 = _5946;
    rhi_FragColor2 = _5947;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5879))) * vec3(_5880, _5881, _5882), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

