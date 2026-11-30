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
float _5940;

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
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;
layout(location = 2) out vec4 rhi_FragColor2;
layout(location = 3) out vec4 rhi_FragColor3;

void main()
{
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    vec4 _1788;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1788 = vDiffuse;
    }
    else
    {
        _1788 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1819 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1820 = STAGES > 0;
    vec4 _1806;
    if (_1820)
    {
        if (S0_TEX != 0)
        {
            vec2 _2004;
            if (S0_UV == 1)
            {
                _2004 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _2004 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _2004 = vUv3;
                    }
                    else
                    {
                        _2004 = vUv0;
                    }
                }
            }
            _1806 = texture(tex0, _2004);
        }
        else
        {
            _1806 = vec4(1.0);
        }
    }
    else
    {
        _1806 = vec4(1.0);
    }
    bool _1832 = STAGES > 1;
    vec4 _1807;
    vec2 _1808;
    if (_1832)
    {
        if (S1_TEX != 0)
        {
            vec2 _2024;
            if (S1_UV == 1)
            {
                _2024 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _2024 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _2024 = vUv3;
                    }
                    else
                    {
                        _2024 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _2044;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _2063 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _2066 = cos(_2063) * SceneMaterial_1.gStageBump.data[0].x;
                        float _2068 = sin(_2063) * SceneMaterial_1.gStageBump.data[0].x;
                        _2044 = vec4(_2066, _2068, -_2068, _2066);
                    }
                    else
                    {
                        _2044 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _2080 = ((_1806.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2082 = _2080.x;
                    float _2085 = _2080.y;
                    _1808 = _2024 + vec2((_2044.x * _2082) + (_2044.z * _2085), (_2044.y * _2082) + (_2044.w * _2085));
                }
                else
                {
                    _1808 = _2024;
                }
            }
            else
            {
                _1808 = _2024;
            }
            _1807 = texture(tex1, _1808);
        }
        else
        {
            _1807 = vec4(1.0);
        }
    }
    else
    {
        _1807 = vec4(1.0);
    }
    bool _1857 = STAGES > 2;
    vec4 _1809;
    if (_1857)
    {
        if (S2_TEX != 0)
        {
            vec2 _2094;
            if (S2_UV == 1)
            {
                _2094 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _2094 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _2094 = vUv3;
                    }
                    else
                    {
                        _2094 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _2114;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _2133 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _2136 = cos(_2133) * SceneMaterial_1.gStageBump.data[1].x;
                        float _2138 = sin(_2133) * SceneMaterial_1.gStageBump.data[1].x;
                        _2114 = vec4(_2136, _2138, -_2138, _2136);
                    }
                    else
                    {
                        _2114 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _2150 = ((_1807.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2152 = _2150.x;
                    float _2155 = _2150.y;
                    _1808 = _2094 + vec2((_2114.x * _2152) + (_2114.z * _2155), (_2114.y * _2152) + (_2114.w * _2155));
                }
                else
                {
                    _1808 = _2094;
                }
            }
            else
            {
                _1808 = _2094;
            }
            _1809 = texture(tex2, _1808);
        }
        else
        {
            _1809 = vec4(1.0);
        }
    }
    else
    {
        _1809 = vec4(1.0);
    }
    bool _1882 = STAGES > 3;
    vec4 _1810;
    if (_1882)
    {
        if (S3_TEX != 0)
        {
            vec2 _2164;
            if (S3_UV == 1)
            {
                _2164 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _2164 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _2164 = vUv3;
                    }
                    else
                    {
                        _2164 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _2184;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2203 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2206 = cos(_2203) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2208 = sin(_2203) * SceneMaterial_1.gStageBump.data[2].x;
                        _2184 = vec4(_2206, _2208, -_2208, _2206);
                    }
                    else
                    {
                        _2184 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2220 = ((_1809.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2222 = _2220.x;
                    float _2225 = _2220.y;
                    _1808 = _2164 + vec2((_2184.x * _2222) + (_2184.z * _2225), (_2184.y * _2222) + (_2184.w * _2225));
                }
                else
                {
                    _1808 = _2164;
                }
            }
            else
            {
                _1808 = _2164;
            }
            _1810 = texture(tex3, _1808);
        }
        else
        {
            _1810 = vec4(1.0);
        }
    }
    else
    {
        _1810 = vec4(1.0);
    }
    if (_1820)
    {
        if (S0_TEX == 2)
        {
            if (_1806.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1832)
    {
        if (S1_TEX == 2)
        {
            if (_1807.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1857)
    {
        if (S2_TEX == 2)
        {
            if (_1809.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1882)
    {
        if (S3_TEX == 2)
        {
            if (_1810.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1811;
    if (_1819)
    {
        _1811 = S0_COLOR_OP != 22;
    }
    else
    {
        _1811 = false;
    }
    vec4 _2234;
    if (_1811)
    {
        vec3 _2283 = clamp(_1806.xyz, vec3(0.0), vec3(1.0));
        vec3 _2251 = _2283 * 12.9200000762939453125;
        vec3 _2255 = (pow(_2283, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2245;
        if (_2283.x <= 0.003130800090730190277099609375)
        {
            _2245 = _2251.x;
        }
        else
        {
            _2245 = _2255.x;
        }
        float _2246;
        if (_2283.y <= 0.003130800090730190277099609375)
        {
            _2246 = _2251.y;
        }
        else
        {
            _2246 = _2255.y;
        }
        float _2247;
        if (_2283.z <= 0.003130800090730190277099609375)
        {
            _2247 = _2251.z;
        }
        else
        {
            _2247 = _2255.z;
        }
        _2234 = vec4(vec3(_2245, _2246, _2247), _1806.w);
    }
    else
    {
        _2234 = _1806;
    }
    bool _2284;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2284 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2284 = false;
    }
    vec4 _2285;
    if (_2284)
    {
        _2285 = vec4(0.0, 0.0, 0.0, _2234.w);
    }
    else
    {
        _2285 = _2234;
    }
    if (_1819)
    {
        _1811 = S1_COLOR_OP != 22;
    }
    else
    {
        _1811 = false;
    }
    vec4 _2312;
    if (_1811)
    {
        vec3 _2361 = clamp(_1807.xyz, vec3(0.0), vec3(1.0));
        vec3 _2329 = _2361 * 12.9200000762939453125;
        vec3 _2333 = (pow(_2361, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2323;
        if (_2361.x <= 0.003130800090730190277099609375)
        {
            _2323 = _2329.x;
        }
        else
        {
            _2323 = _2333.x;
        }
        float _2324;
        if (_2361.y <= 0.003130800090730190277099609375)
        {
            _2324 = _2329.y;
        }
        else
        {
            _2324 = _2333.y;
        }
        float _2325;
        if (_2361.z <= 0.003130800090730190277099609375)
        {
            _2325 = _2329.z;
        }
        else
        {
            _2325 = _2333.z;
        }
        _2312 = vec4(vec3(_2323, _2324, _2325), _1807.w);
    }
    else
    {
        _2312 = _1807;
    }
    bool _2362;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2362 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2362 = false;
    }
    vec4 _2363;
    if (_2362)
    {
        _2363 = vec4(0.0, 0.0, 0.0, _2312.w);
    }
    else
    {
        _2363 = _2312;
    }
    if (_1819)
    {
        _1811 = S2_COLOR_OP != 22;
    }
    else
    {
        _1811 = false;
    }
    vec4 _2390;
    if (_1811)
    {
        vec3 _2439 = clamp(_1809.xyz, vec3(0.0), vec3(1.0));
        vec3 _2407 = _2439 * 12.9200000762939453125;
        vec3 _2411 = (pow(_2439, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2401;
        if (_2439.x <= 0.003130800090730190277099609375)
        {
            _2401 = _2407.x;
        }
        else
        {
            _2401 = _2411.x;
        }
        float _2402;
        if (_2439.y <= 0.003130800090730190277099609375)
        {
            _2402 = _2407.y;
        }
        else
        {
            _2402 = _2411.y;
        }
        float _2403;
        if (_2439.z <= 0.003130800090730190277099609375)
        {
            _2403 = _2407.z;
        }
        else
        {
            _2403 = _2411.z;
        }
        _2390 = vec4(vec3(_2401, _2402, _2403), _1809.w);
    }
    else
    {
        _2390 = _1809;
    }
    bool _2440;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2440 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2440 = false;
    }
    vec4 _2441;
    if (_2440)
    {
        _2441 = vec4(0.0, 0.0, 0.0, _2390.w);
    }
    else
    {
        _2441 = _2390;
    }
    vec4 _2468;
    if (_1819)
    {
        vec3 _2517 = clamp(_1810.xyz, vec3(0.0), vec3(1.0));
        vec3 _2485 = _2517 * 12.9200000762939453125;
        vec3 _2489 = (pow(_2517, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2479;
        if (_2517.x <= 0.003130800090730190277099609375)
        {
            _2479 = _2485.x;
        }
        else
        {
            _2479 = _2489.x;
        }
        float _2480;
        if (_2517.y <= 0.003130800090730190277099609375)
        {
            _2480 = _2485.y;
        }
        else
        {
            _2480 = _2489.y;
        }
        float _2481;
        if (_2517.z <= 0.003130800090730190277099609375)
        {
            _2481 = _2485.z;
        }
        else
        {
            _2481 = _2489.z;
        }
        _2468 = vec4(vec3(_2479, _2480, _2481), _1810.w);
    }
    else
    {
        _2468 = _1810;
    }
    bool _2518;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2518 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2518 = false;
    }
    vec4 _2519;
    if (_2518)
    {
        _2519 = vec4(0.0, 0.0, 0.0, _2468.w);
    }
    else
    {
        _2519 = _2468;
    }
    if (lit)
    {
        _1806 = _1788;
    }
    else
    {
        _1806 = vDiffuse;
    }
    vec4 _2546;
    if (STAGES > 0)
    {
        int _2586 = S0_COLOR_ARG1 & 15;
        vec4 _2583;
        if (_2586 == 0)
        {
            _2583 = _1806;
        }
        else
        {
            if (_2586 == 2)
            {
                _2583 = _2285;
            }
            else
            {
                if (_2586 == 3)
                {
                    _2583 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2583 = _1806;
                }
            }
        }
        int _2603 = S0_COLOR_ARG2 & 15;
        vec4 _2600;
        if (_2603 == 0)
        {
            _2600 = _1806;
        }
        else
        {
            if (_2603 == 2)
            {
                _2600 = _2285;
            }
            else
            {
                if (_2603 == 3)
                {
                    _2600 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2600 = _1806;
                }
            }
        }
        vec4 _2617;
        if (S0_COLOR_OP == 2)
        {
            _2617 = _2583;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2617 = _2600;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2617 = _2583 * _2600;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2617 = (_2583 * _2600) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2617 = _2583 + _2600;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2617 = mix(_2600, _2583, vec4(_2285.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2617 = mix(_2600, _2583, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2617 = mix(_2600, _2583, vec4(_1806.w));
                                    }
                                    else
                                    {
                                        _2617 = _1806;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2669 = S0_ALPHA_ARG1 & 15;
        vec4 _2666;
        if (_2669 == 0)
        {
            _2666 = _1806;
        }
        else
        {
            if (_2669 == 2)
            {
                _2666 = _2285;
            }
            else
            {
                if (_2669 == 3)
                {
                    _2666 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2666 = _1806;
                }
            }
        }
        int _2686 = S0_ALPHA_ARG2 & 15;
        vec4 _2683;
        if (_2686 == 0)
        {
            _2683 = _1806;
        }
        else
        {
            if (_2686 == 2)
            {
                _2683 = _2285;
            }
            else
            {
                if (_2686 == 3)
                {
                    _2683 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2683 = _1806;
                }
            }
        }
        vec4 _2700;
        if (S0_ALPHA_OP == 2)
        {
            _2700 = _2666;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2700 = _2683;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2700 = _2666 * _2683;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2700 = (_2666 * _2683) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2700 = _2666 + _2683;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2700 = mix(_2683, _2666, vec4(_2285.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2700 = mix(_2683, _2666, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2700 = mix(_2683, _2666, vec4(_1806.w));
                                    }
                                    else
                                    {
                                        _2700 = _1806;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2546 = vec4(_2617.xyz, _2700.w);
    }
    else
    {
        _2546 = _1806;
    }
    if (STAGES > 1)
    {
        int _2763 = S1_COLOR_ARG1 & 15;
        vec4 _2760;
        if (_2763 == 0)
        {
            _2760 = _1806;
        }
        else
        {
            if (_2763 == 2)
            {
                _2760 = _2363;
            }
            else
            {
                if (_2763 == 3)
                {
                    _2760 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2760 = _2546;
                }
            }
        }
        int _2780 = S1_COLOR_ARG2 & 15;
        vec4 _2777;
        if (_2780 == 0)
        {
            _2777 = _1806;
        }
        else
        {
            if (_2780 == 2)
            {
                _2777 = _2363;
            }
            else
            {
                if (_2780 == 3)
                {
                    _2777 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2777 = _2546;
                }
            }
        }
        vec4 _2794;
        if (S1_COLOR_OP == 2)
        {
            _2794 = _2760;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2794 = _2777;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2794 = _2760 * _2777;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2794 = (_2760 * _2777) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2794 = _2760 + _2777;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2794 = mix(_2777, _2760, vec4(_2363.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2794 = mix(_2777, _2760, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2794 = mix(_2777, _2760, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _2794 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2846 = S1_ALPHA_ARG1 & 15;
        vec4 _2843;
        if (_2846 == 0)
        {
            _2843 = _1806;
        }
        else
        {
            if (_2846 == 2)
            {
                _2843 = _2363;
            }
            else
            {
                if (_2846 == 3)
                {
                    _2843 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2843 = _2546;
                }
            }
        }
        int _2863 = S1_ALPHA_ARG2 & 15;
        vec4 _2860;
        if (_2863 == 0)
        {
            _2860 = _1806;
        }
        else
        {
            if (_2863 == 2)
            {
                _2860 = _2363;
            }
            else
            {
                if (_2863 == 3)
                {
                    _2860 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2860 = _2546;
                }
            }
        }
        vec4 _2877;
        if (S1_ALPHA_OP == 2)
        {
            _2877 = _2843;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2877 = _2860;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2877 = _2843 * _2860;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2877 = (_2843 * _2860) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2877 = _2843 + _2860;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2877 = mix(_2860, _2843, vec4(_2363.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2877 = mix(_2860, _2843, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2877 = mix(_2860, _2843, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _2877 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2546 = vec4(_2794.xyz, _2877.w);
    }
    if (STAGES > 2)
    {
        int _2940 = S2_COLOR_ARG1 & 15;
        vec4 _2937;
        if (_2940 == 0)
        {
            _2937 = _1806;
        }
        else
        {
            if (_2940 == 2)
            {
                _2937 = _2441;
            }
            else
            {
                if (_2940 == 3)
                {
                    _2937 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2937 = _2546;
                }
            }
        }
        int _2957 = S2_COLOR_ARG2 & 15;
        vec4 _2954;
        if (_2957 == 0)
        {
            _2954 = _1806;
        }
        else
        {
            if (_2957 == 2)
            {
                _2954 = _2441;
            }
            else
            {
                if (_2957 == 3)
                {
                    _2954 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2954 = _2546;
                }
            }
        }
        vec4 _2971;
        if (S2_COLOR_OP == 2)
        {
            _2971 = _2937;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2971 = _2954;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2971 = _2937 * _2954;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2971 = (_2937 * _2954) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2971 = _2937 + _2954;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2971 = mix(_2954, _2937, vec4(_2441.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2971 = mix(_2954, _2937, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2971 = mix(_2954, _2937, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _2971 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3023 = S2_ALPHA_ARG1 & 15;
        vec4 _3020;
        if (_3023 == 0)
        {
            _3020 = _1806;
        }
        else
        {
            if (_3023 == 2)
            {
                _3020 = _2441;
            }
            else
            {
                if (_3023 == 3)
                {
                    _3020 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3020 = _2546;
                }
            }
        }
        int _3040 = S2_ALPHA_ARG2 & 15;
        vec4 _3037;
        if (_3040 == 0)
        {
            _3037 = _1806;
        }
        else
        {
            if (_3040 == 2)
            {
                _3037 = _2441;
            }
            else
            {
                if (_3040 == 3)
                {
                    _3037 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3037 = _2546;
                }
            }
        }
        vec4 _3054;
        if (S2_ALPHA_OP == 2)
        {
            _3054 = _3020;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _3054 = _3037;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _3054 = _3020 * _3037;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _3054 = (_3020 * _3037) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _3054 = _3020 + _3037;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _3054 = mix(_3037, _3020, vec4(_2441.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _3054 = mix(_3037, _3020, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _3054 = mix(_3037, _3020, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _3054 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2546 = vec4(_2971.xyz, _3054.w);
    }
    if (STAGES > 3)
    {
        int _3117 = S3_COLOR_ARG1 & 15;
        vec4 _3114;
        if (_3117 == 0)
        {
            _3114 = _1806;
        }
        else
        {
            if (_3117 == 2)
            {
                _3114 = _2519;
            }
            else
            {
                if (_3117 == 3)
                {
                    _3114 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3114 = _2546;
                }
            }
        }
        int _3134 = S3_COLOR_ARG2 & 15;
        vec4 _3131;
        if (_3134 == 0)
        {
            _3131 = _1806;
        }
        else
        {
            if (_3134 == 2)
            {
                _3131 = _2519;
            }
            else
            {
                if (_3134 == 3)
                {
                    _3131 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3131 = _2546;
                }
            }
        }
        vec4 _3148;
        if (S3_COLOR_OP == 2)
        {
            _3148 = _3114;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3148 = _3131;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3148 = _3114 * _3131;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3148 = (_3114 * _3131) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3148 = _3114 + _3131;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3148 = mix(_3131, _3114, vec4(_2519.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3148 = mix(_3131, _3114, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3148 = mix(_3131, _3114, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _3148 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3200 = S3_ALPHA_ARG1 & 15;
        vec4 _3197;
        if (_3200 == 0)
        {
            _3197 = _1806;
        }
        else
        {
            if (_3200 == 2)
            {
                _3197 = _2519;
            }
            else
            {
                if (_3200 == 3)
                {
                    _3197 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3197 = _2546;
                }
            }
        }
        int _3217 = S3_ALPHA_ARG2 & 15;
        vec4 _3214;
        if (_3217 == 0)
        {
            _3214 = _1806;
        }
        else
        {
            if (_3217 == 2)
            {
                _3214 = _2519;
            }
            else
            {
                if (_3217 == 3)
                {
                    _3214 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3214 = _2546;
                }
            }
        }
        vec4 _3231;
        if (S3_ALPHA_OP == 2)
        {
            _3231 = _3197;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3231 = _3214;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3231 = _3197 * _3214;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3231 = (_3197 * _3214) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3231 = _3197 + _3214;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3231 = mix(_3214, _3197, vec4(_2519.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3231 = mix(_3214, _3197, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3231 = mix(_3214, _3197, vec4(_2546.w));
                                    }
                                    else
                                    {
                                        _3231 = _2546;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2546 = vec4(_3148.xyz, _3231.w);
    }
    vec4 _5897 = _2546;
    vec4 _5898 = _2546;
    vec4 _5899 = _2546;
    if (lit)
    {
        vec4 _1986 = vec4(0.0, 0.0, 0.0, _1788.w);
        vec4 _3280;
        if (STAGES > 0)
        {
            int _3320 = S0_COLOR_ARG1 & 15;
            vec4 _3317;
            if (_3320 == 0)
            {
                _3317 = _1986;
            }
            else
            {
                if (_3320 == 2)
                {
                    _3317 = _2285;
                }
                else
                {
                    if (_3320 == 3)
                    {
                        _3317 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3317 = _1986;
                    }
                }
            }
            int _3337 = S0_COLOR_ARG2 & 15;
            vec4 _3334;
            if (_3337 == 0)
            {
                _3334 = _1986;
            }
            else
            {
                if (_3337 == 2)
                {
                    _3334 = _2285;
                }
                else
                {
                    if (_3337 == 3)
                    {
                        _3334 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3334 = _1986;
                    }
                }
            }
            vec4 _3351;
            if (S0_COLOR_OP == 2)
            {
                _3351 = _3317;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3351 = _3334;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3351 = _3317 * _3334;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3351 = (_3317 * _3334) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3351 = _3317 + _3334;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3351 = mix(_3334, _3317, vec4(_2285.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3351 = mix(_3334, _3317, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3351 = mix(_3334, _3317, vec4(_1788.w));
                                        }
                                        else
                                        {
                                            _3351 = _1986;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3403 = S0_ALPHA_ARG1 & 15;
            vec4 _3400;
            if (_3403 == 0)
            {
                _3400 = _1986;
            }
            else
            {
                if (_3403 == 2)
                {
                    _3400 = _2285;
                }
                else
                {
                    if (_3403 == 3)
                    {
                        _3400 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3400 = _1986;
                    }
                }
            }
            int _3420 = S0_ALPHA_ARG2 & 15;
            vec4 _3417;
            if (_3420 == 0)
            {
                _3417 = _1986;
            }
            else
            {
                if (_3420 == 2)
                {
                    _3417 = _2285;
                }
                else
                {
                    if (_3420 == 3)
                    {
                        _3417 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3417 = _1986;
                    }
                }
            }
            vec4 _3434;
            if (S0_ALPHA_OP == 2)
            {
                _3434 = _3400;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3434 = _3417;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3434 = _3400 * _3417;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3434 = (_3400 * _3417) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3434 = _3400 + _3417;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3434 = mix(_3417, _3400, vec4(_2285.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3434 = mix(_3417, _3400, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3434 = mix(_3417, _3400, vec4(_1788.w));
                                        }
                                        else
                                        {
                                            _3434 = _1986;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3280 = vec4(_3351.xyz, _3434.w);
        }
        else
        {
            _3280 = _1986;
        }
        if (STAGES > 1)
        {
            int _3497 = S1_COLOR_ARG1 & 15;
            vec4 _3494;
            if (_3497 == 0)
            {
                _3494 = _1986;
            }
            else
            {
                if (_3497 == 2)
                {
                    _3494 = _2363;
                }
                else
                {
                    if (_3497 == 3)
                    {
                        _3494 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3494 = _3280;
                    }
                }
            }
            int _3514 = S1_COLOR_ARG2 & 15;
            vec4 _3511;
            if (_3514 == 0)
            {
                _3511 = _1986;
            }
            else
            {
                if (_3514 == 2)
                {
                    _3511 = _2363;
                }
                else
                {
                    if (_3514 == 3)
                    {
                        _3511 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3511 = _3280;
                    }
                }
            }
            vec4 _3528;
            if (S1_COLOR_OP == 2)
            {
                _3528 = _3494;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3528 = _3511;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3528 = _3494 * _3511;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3528 = (_3494 * _3511) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3528 = _3494 + _3511;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3528 = mix(_3511, _3494, vec4(_2363.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3528 = mix(_3511, _3494, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3528 = mix(_3511, _3494, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3528 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3580 = S1_ALPHA_ARG1 & 15;
            vec4 _3577;
            if (_3580 == 0)
            {
                _3577 = _1986;
            }
            else
            {
                if (_3580 == 2)
                {
                    _3577 = _2363;
                }
                else
                {
                    if (_3580 == 3)
                    {
                        _3577 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3577 = _3280;
                    }
                }
            }
            int _3597 = S1_ALPHA_ARG2 & 15;
            vec4 _3594;
            if (_3597 == 0)
            {
                _3594 = _1986;
            }
            else
            {
                if (_3597 == 2)
                {
                    _3594 = _2363;
                }
                else
                {
                    if (_3597 == 3)
                    {
                        _3594 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3594 = _3280;
                    }
                }
            }
            vec4 _3611;
            if (S1_ALPHA_OP == 2)
            {
                _3611 = _3577;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3611 = _3594;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3611 = _3577 * _3594;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3611 = (_3577 * _3594) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3611 = _3577 + _3594;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3611 = mix(_3594, _3577, vec4(_2363.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3611 = mix(_3594, _3577, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3611 = mix(_3594, _3577, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3611 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3280 = vec4(_3528.xyz, _3611.w);
        }
        if (STAGES > 2)
        {
            int _3674 = S2_COLOR_ARG1 & 15;
            vec4 _3671;
            if (_3674 == 0)
            {
                _3671 = _1986;
            }
            else
            {
                if (_3674 == 2)
                {
                    _3671 = _2441;
                }
                else
                {
                    if (_3674 == 3)
                    {
                        _3671 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3671 = _3280;
                    }
                }
            }
            int _3691 = S2_COLOR_ARG2 & 15;
            vec4 _3688;
            if (_3691 == 0)
            {
                _3688 = _1986;
            }
            else
            {
                if (_3691 == 2)
                {
                    _3688 = _2441;
                }
                else
                {
                    if (_3691 == 3)
                    {
                        _3688 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3688 = _3280;
                    }
                }
            }
            vec4 _3705;
            if (S2_COLOR_OP == 2)
            {
                _3705 = _3671;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3705 = _3688;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3705 = _3671 * _3688;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3705 = (_3671 * _3688) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3705 = _3671 + _3688;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3705 = mix(_3688, _3671, vec4(_2441.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3705 = mix(_3688, _3671, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3705 = mix(_3688, _3671, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3705 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3757 = S2_ALPHA_ARG1 & 15;
            vec4 _3754;
            if (_3757 == 0)
            {
                _3754 = _1986;
            }
            else
            {
                if (_3757 == 2)
                {
                    _3754 = _2441;
                }
                else
                {
                    if (_3757 == 3)
                    {
                        _3754 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3754 = _3280;
                    }
                }
            }
            int _3774 = S2_ALPHA_ARG2 & 15;
            vec4 _3771;
            if (_3774 == 0)
            {
                _3771 = _1986;
            }
            else
            {
                if (_3774 == 2)
                {
                    _3771 = _2441;
                }
                else
                {
                    if (_3774 == 3)
                    {
                        _3771 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3771 = _3280;
                    }
                }
            }
            vec4 _3788;
            if (S2_ALPHA_OP == 2)
            {
                _3788 = _3754;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3788 = _3771;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3788 = _3754 * _3771;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3788 = (_3754 * _3771) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3788 = _3754 + _3771;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3788 = mix(_3771, _3754, vec4(_2441.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3788 = mix(_3771, _3754, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3788 = mix(_3771, _3754, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3788 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3280 = vec4(_3705.xyz, _3788.w);
        }
        if (STAGES > 3)
        {
            int _3851 = S3_COLOR_ARG1 & 15;
            vec4 _3848;
            if (_3851 == 0)
            {
                _3848 = _1986;
            }
            else
            {
                if (_3851 == 2)
                {
                    _3848 = _2519;
                }
                else
                {
                    if (_3851 == 3)
                    {
                        _3848 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3848 = _3280;
                    }
                }
            }
            int _3868 = S3_COLOR_ARG2 & 15;
            vec4 _3865;
            if (_3868 == 0)
            {
                _3865 = _1986;
            }
            else
            {
                if (_3868 == 2)
                {
                    _3865 = _2519;
                }
                else
                {
                    if (_3868 == 3)
                    {
                        _3865 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3865 = _3280;
                    }
                }
            }
            vec4 _3882;
            if (S3_COLOR_OP == 2)
            {
                _3882 = _3848;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3882 = _3865;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3882 = _3848 * _3865;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3882 = (_3848 * _3865) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3882 = _3848 + _3865;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3882 = mix(_3865, _3848, vec4(_2519.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3882 = mix(_3865, _3848, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3882 = mix(_3865, _3848, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3882 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3934 = S3_ALPHA_ARG1 & 15;
            vec4 _3931;
            if (_3934 == 0)
            {
                _3931 = _1986;
            }
            else
            {
                if (_3934 == 2)
                {
                    _3931 = _2519;
                }
                else
                {
                    if (_3934 == 3)
                    {
                        _3931 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3931 = _3280;
                    }
                }
            }
            int _3951 = S3_ALPHA_ARG2 & 15;
            vec4 _3948;
            if (_3951 == 0)
            {
                _3948 = _1986;
            }
            else
            {
                if (_3951 == 2)
                {
                    _3948 = _2519;
                }
                else
                {
                    if (_3951 == 3)
                    {
                        _3948 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3948 = _3280;
                    }
                }
            }
            vec4 _3965;
            if (S3_ALPHA_OP == 2)
            {
                _3965 = _3931;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3965 = _3948;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3965 = _3931 * _3948;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3965 = (_3931 * _3948) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3965 = _3931 + _3948;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3965 = mix(_3948, _3931, vec4(_2519.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3965 = mix(_3948, _3931, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3965 = mix(_3948, _3931, vec4(_3280.w));
                                        }
                                        else
                                        {
                                            _3965 = _3280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3280 = vec4(_3882.xyz, _3965.w);
        }
        _5898 = _3280;
        vec4 _4015;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _4015 = vec4(clamp(_1788.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1788.w);
                break;
            }
            _4015 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1788.w);
            break;
        } while(false);
        vec4 _4059;
        if (STAGES > 0)
        {
            int _4099 = S0_COLOR_ARG1 & 15;
            vec4 _4096;
            if (_4099 == 0)
            {
                _4096 = _4015;
            }
            else
            {
                if (_4099 == 2)
                {
                    _4096 = _2285;
                }
                else
                {
                    if (_4099 == 3)
                    {
                        _4096 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4096 = _4015;
                    }
                }
            }
            int _4116 = S0_COLOR_ARG2 & 15;
            vec4 _4113;
            if (_4116 == 0)
            {
                _4113 = _4015;
            }
            else
            {
                if (_4116 == 2)
                {
                    _4113 = _2285;
                }
                else
                {
                    if (_4116 == 3)
                    {
                        _4113 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4113 = _4015;
                    }
                }
            }
            vec4 _4130;
            if (S0_COLOR_OP == 2)
            {
                _4130 = _4096;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4130 = _4113;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4130 = _4096 * _4113;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4130 = (_4096 * _4113) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4130 = _4096 + _4113;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4130 = mix(_4113, _4096, vec4(_2285.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4130 = mix(_4113, _4096, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4130 = mix(_4113, _4096, vec4(_4015.w));
                                        }
                                        else
                                        {
                                            _4130 = _4015;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4182 = S0_ALPHA_ARG1 & 15;
            vec4 _4179;
            if (_4182 == 0)
            {
                _4179 = _4015;
            }
            else
            {
                if (_4182 == 2)
                {
                    _4179 = _2285;
                }
                else
                {
                    if (_4182 == 3)
                    {
                        _4179 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4179 = _4015;
                    }
                }
            }
            int _4199 = S0_ALPHA_ARG2 & 15;
            vec4 _4196;
            if (_4199 == 0)
            {
                _4196 = _4015;
            }
            else
            {
                if (_4199 == 2)
                {
                    _4196 = _2285;
                }
                else
                {
                    if (_4199 == 3)
                    {
                        _4196 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4196 = _4015;
                    }
                }
            }
            vec4 _4213;
            if (S0_ALPHA_OP == 2)
            {
                _4213 = _4179;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4213 = _4196;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4213 = _4179 * _4196;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4213 = (_4179 * _4196) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4213 = _4179 + _4196;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4213 = mix(_4196, _4179, vec4(_2285.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4213 = mix(_4196, _4179, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4213 = mix(_4196, _4179, vec4(_4015.w));
                                        }
                                        else
                                        {
                                            _4213 = _4015;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4059 = vec4(_4130.xyz, _4213.w);
        }
        else
        {
            _4059 = _4015;
        }
        if (STAGES > 1)
        {
            int _4276 = S1_COLOR_ARG1 & 15;
            vec4 _4273;
            if (_4276 == 0)
            {
                _4273 = _4015;
            }
            else
            {
                if (_4276 == 2)
                {
                    _4273 = _2363;
                }
                else
                {
                    if (_4276 == 3)
                    {
                        _4273 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4273 = _4059;
                    }
                }
            }
            int _4293 = S1_COLOR_ARG2 & 15;
            vec4 _4290;
            if (_4293 == 0)
            {
                _4290 = _4015;
            }
            else
            {
                if (_4293 == 2)
                {
                    _4290 = _2363;
                }
                else
                {
                    if (_4293 == 3)
                    {
                        _4290 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4290 = _4059;
                    }
                }
            }
            vec4 _4307;
            if (S1_COLOR_OP == 2)
            {
                _4307 = _4273;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4307 = _4290;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4307 = _4273 * _4290;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4307 = (_4273 * _4290) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4307 = _4273 + _4290;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4307 = mix(_4290, _4273, vec4(_2363.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4307 = mix(_4290, _4273, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4307 = mix(_4290, _4273, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4307 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4359 = S1_ALPHA_ARG1 & 15;
            vec4 _4356;
            if (_4359 == 0)
            {
                _4356 = _4015;
            }
            else
            {
                if (_4359 == 2)
                {
                    _4356 = _2363;
                }
                else
                {
                    if (_4359 == 3)
                    {
                        _4356 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4356 = _4059;
                    }
                }
            }
            int _4376 = S1_ALPHA_ARG2 & 15;
            vec4 _4373;
            if (_4376 == 0)
            {
                _4373 = _4015;
            }
            else
            {
                if (_4376 == 2)
                {
                    _4373 = _2363;
                }
                else
                {
                    if (_4376 == 3)
                    {
                        _4373 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4373 = _4059;
                    }
                }
            }
            vec4 _4390;
            if (S1_ALPHA_OP == 2)
            {
                _4390 = _4356;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4390 = _4373;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4390 = _4356 * _4373;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4390 = (_4356 * _4373) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4390 = _4356 + _4373;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4390 = mix(_4373, _4356, vec4(_2363.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4390 = mix(_4373, _4356, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4390 = mix(_4373, _4356, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4390 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4059 = vec4(_4307.xyz, _4390.w);
        }
        if (STAGES > 2)
        {
            int _4453 = S2_COLOR_ARG1 & 15;
            vec4 _4450;
            if (_4453 == 0)
            {
                _4450 = _4015;
            }
            else
            {
                if (_4453 == 2)
                {
                    _4450 = _2441;
                }
                else
                {
                    if (_4453 == 3)
                    {
                        _4450 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4450 = _4059;
                    }
                }
            }
            int _4470 = S2_COLOR_ARG2 & 15;
            vec4 _4467;
            if (_4470 == 0)
            {
                _4467 = _4015;
            }
            else
            {
                if (_4470 == 2)
                {
                    _4467 = _2441;
                }
                else
                {
                    if (_4470 == 3)
                    {
                        _4467 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4467 = _4059;
                    }
                }
            }
            vec4 _4484;
            if (S2_COLOR_OP == 2)
            {
                _4484 = _4450;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4484 = _4467;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4484 = _4450 * _4467;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4484 = (_4450 * _4467) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4484 = _4450 + _4467;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4484 = mix(_4467, _4450, vec4(_2441.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4484 = mix(_4467, _4450, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4484 = mix(_4467, _4450, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4484 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4536 = S2_ALPHA_ARG1 & 15;
            vec4 _4533;
            if (_4536 == 0)
            {
                _4533 = _4015;
            }
            else
            {
                if (_4536 == 2)
                {
                    _4533 = _2441;
                }
                else
                {
                    if (_4536 == 3)
                    {
                        _4533 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4533 = _4059;
                    }
                }
            }
            int _4553 = S2_ALPHA_ARG2 & 15;
            vec4 _4550;
            if (_4553 == 0)
            {
                _4550 = _4015;
            }
            else
            {
                if (_4553 == 2)
                {
                    _4550 = _2441;
                }
                else
                {
                    if (_4553 == 3)
                    {
                        _4550 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4550 = _4059;
                    }
                }
            }
            vec4 _4567;
            if (S2_ALPHA_OP == 2)
            {
                _4567 = _4533;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4567 = _4550;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4567 = _4533 * _4550;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4567 = (_4533 * _4550) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4567 = _4533 + _4550;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4567 = mix(_4550, _4533, vec4(_2441.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4567 = mix(_4550, _4533, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4567 = mix(_4550, _4533, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4567 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4059 = vec4(_4484.xyz, _4567.w);
        }
        if (STAGES > 3)
        {
            int _4630 = S3_COLOR_ARG1 & 15;
            vec4 _4627;
            if (_4630 == 0)
            {
                _4627 = _4015;
            }
            else
            {
                if (_4630 == 2)
                {
                    _4627 = _2519;
                }
                else
                {
                    if (_4630 == 3)
                    {
                        _4627 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4627 = _4059;
                    }
                }
            }
            int _4647 = S3_COLOR_ARG2 & 15;
            vec4 _4644;
            if (_4647 == 0)
            {
                _4644 = _4015;
            }
            else
            {
                if (_4647 == 2)
                {
                    _4644 = _2519;
                }
                else
                {
                    if (_4647 == 3)
                    {
                        _4644 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4644 = _4059;
                    }
                }
            }
            vec4 _4661;
            if (S3_COLOR_OP == 2)
            {
                _4661 = _4627;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4661 = _4644;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4661 = _4627 * _4644;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4661 = (_4627 * _4644) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4661 = _4627 + _4644;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4661 = mix(_4644, _4627, vec4(_2519.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4661 = mix(_4644, _4627, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4661 = mix(_4644, _4627, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4661 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4713 = S3_ALPHA_ARG1 & 15;
            vec4 _4710;
            if (_4713 == 0)
            {
                _4710 = _4015;
            }
            else
            {
                if (_4713 == 2)
                {
                    _4710 = _2519;
                }
                else
                {
                    if (_4713 == 3)
                    {
                        _4710 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4710 = _4059;
                    }
                }
            }
            int _4730 = S3_ALPHA_ARG2 & 15;
            vec4 _4727;
            if (_4730 == 0)
            {
                _4727 = _4015;
            }
            else
            {
                if (_4730 == 2)
                {
                    _4727 = _2519;
                }
                else
                {
                    if (_4730 == 3)
                    {
                        _4727 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4727 = _4059;
                    }
                }
            }
            vec4 _4744;
            if (S3_ALPHA_OP == 2)
            {
                _4744 = _4710;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4744 = _4727;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4744 = _4710 * _4727;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4744 = (_4710 * _4727) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4744 = _4710 + _4727;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4744 = mix(_4727, _4710, vec4(_2519.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4744 = mix(_4727, _4710, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4744 = mix(_4727, _4710, vec4(_4059.w));
                                        }
                                        else
                                        {
                                            _4744 = _4059;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _4059 = vec4(_4661.xyz, _4744.w);
        }
        _5899 = _4059;
    }
    if (ALPHA_TEST != 0)
    {
        if (_5897.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5904 = _5897;
    vec4 _5905 = _5898;
    vec4 _5906 = _5899;
    vec3 _4793;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4854 = length(vNormal.xyz);
        vec3 _4851;
        if (_4854 > 9.9999999747524270787835121154785e-07)
        {
            _4851 = vNormal.xyz / vec3(_4854);
        }
        else
        {
            _4851 = vec3(0.0, 0.0, -1.0);
        }
        _4793 = _4851;
    }
    else
    {
        vec3 _4847 = dFdx(vView.xyz);
        vec3 _4850 = dFdy(vView.xyz);
        vec3 _4822 = normalize(cross(_4847, _4850));
        vec3 _4816;
        if (dot(_4822, vView.xyz) > 0.0)
        {
            _4816 = -_4822;
        }
        else
        {
            _4816 = _4822;
        }
        float _4829 = length(vNormal.xyz);
        if (_4829 > 9.9999999747524270787835121154785e-07)
        {
            _4816 = vNormal.xyz / vec3(_4829);
        }
        else
        {
            _4816 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4816, _4816) < (-0.89999997615814208984375))
        {
            _4816 = -_4816;
        }
        _4793 = _4816;
    }
    vec3 _4863;
    if (lit)
    {
        vec3 _4987 = clamp(_5904.xyz, vec3(0.0), vec3(1.0));
        vec3 _4993 = abs(_4987);
        vec3 _4995 = _4993 * vec3(0.077399380505084991455078125);
        vec3 _5000 = pow((_4993 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4988;
        if (_4993.x <= 0.040449999272823333740234375)
        {
            _4988 = _4995.x;
        }
        else
        {
            _4988 = _5000.x;
        }
        float _4989;
        if (_4993.y <= 0.040449999272823333740234375)
        {
            _4989 = _4995.y;
        }
        else
        {
            _4989 = _5000.y;
        }
        float _4990;
        if (_4993.z <= 0.040449999272823333740234375)
        {
            _4990 = _4995.z;
        }
        else
        {
            _4990 = _5000.z;
        }
        vec3 _5032 = clamp(_5905.xyz, vec3(0.0), vec3(1.0));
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
        _4863 = max((vec3(ivec3(sign(_4987))) * vec3(_4988, _4989, _4990)) - (vec3(ivec3(sign(_5032))) * vec3(_5033, _5034, _5035)), vec3(0.0));
    }
    else
    {
        _4863 = vec3(0.0);
    }
    bool _5081 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4864;
    if (lit)
    {
        _4864 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4864 = false;
    }
    float _4865;
    if (_4864)
    {
        _4865 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4865 = 0.0;
    }
    vec3 _4866;
    float _4867;
    if (_5081)
    {
        vec3 _5089 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5126 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5130 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5134 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
        vec3 _5135 = cross(_5130, _5134);
        vec2 _4909 = (vec3(dot(_5089, _5135), dot(_5089, cross(_5134, _5126)), _5940) / vec3(dot(_5126, _5135))).xy;
        float _5230;
        do
        {
            if (ScenePuddles_1.gPuddleShape.y >= 1.0)
            {
                _5230 = 0.0;
                break;
            }
            vec2 _5241 = _4909 * ScenePuddles_1.gPuddleShape.x;
            float _5242 = _5241.x;
            float _5244 = _5241.y;
            vec2 _5253 = (vec2((_5242 * 0.800000011920928955078125) - (_5244 * 0.60000002384185791015625), (_5242 * 0.60000002384185791015625) + (_5244 * 0.800000011920928955078125)) * 2.730000019073486328125) + vec2(17.299999237060546875);
            vec2 _5269 = floor(_5241);
            vec2 _5270 = _5241 - _5269;
            vec2 _5275 = (_5270 * _5270) * (vec2(3.0) - (_5270 * 2.0));
            vec3 _5294 = fract(vec3(_5269.xyx) * 0.103100001811981201171875);
            vec3 _5300 = _5294 + vec3(dot(_5294, _5294.yzx + vec3(33.3300018310546875)));
            vec3 _5313 = fract(vec3((_5269 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5319 = _5313 + vec3(dot(_5313, _5313.yzx + vec3(33.3300018310546875)));
            vec3 _5332 = fract(vec3((_5269 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5338 = _5332 + vec3(dot(_5332, _5332.yzx + vec3(33.3300018310546875)));
            vec3 _5351 = fract(vec3((_5269 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5357 = _5351 + vec3(dot(_5351, _5351.yzx + vec3(33.3300018310546875)));
            float _5283 = _5275.x;
            vec2 _5366 = floor(_5253);
            vec2 _5367 = _5253 - _5366;
            vec2 _5372 = (_5367 * _5367) * (vec2(3.0) - (_5367 * 2.0));
            vec3 _5391 = fract(vec3(_5366.xyx) * 0.103100001811981201171875);
            vec3 _5397 = _5391 + vec3(dot(_5391, _5391.yzx + vec3(33.3300018310546875)));
            vec3 _5410 = fract(vec3((_5366 + vec2(1.0, 0.0)).xyx) * 0.103100001811981201171875);
            vec3 _5416 = _5410 + vec3(dot(_5410, _5410.yzx + vec3(33.3300018310546875)));
            vec3 _5429 = fract(vec3((_5366 + vec2(0.0, 1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5435 = _5429 + vec3(dot(_5429, _5429.yzx + vec3(33.3300018310546875)));
            vec3 _5448 = fract(vec3((_5366 + vec2(1.0)).xyx) * 0.103100001811981201171875);
            vec3 _5454 = _5448 + vec3(dot(_5448, _5448.yzx + vec3(33.3300018310546875)));
            float _5380 = _5372.x;
            float _5259 = mix(mix(mix(fract((_5300.x + _5300.y) * _5300.z), fract((_5319.x + _5319.y) * _5319.z), _5283), mix(fract((_5338.x + _5338.y) * _5338.z), fract((_5357.x + _5357.y) * _5357.z), _5283), _5275.y), mix(mix(fract((_5397.x + _5397.y) * _5397.z), fract((_5416.x + _5416.y) * _5416.z), _5380), mix(fract((_5435.x + _5435.y) * _5435.z), fract((_5454.x + _5454.y) * _5454.z), _5380), _5372.y), 0.3499999940395355224609375) - ScenePuddles_1.gPuddleShape.y;
            _5230 = clamp(_5259 * ScenePuddles_1.gPuddleShape.z, 0.0, 1.0);
            break;
        } while(false);
        vec3 _4915 = _4863;
        vec3 _5462;
        do
        {
            bool _5463;
            if (ScenePuddles_1.gPuddleRipple.x <= 0.0)
            {
                _5463 = true;
            }
            else
            {
                _5463 = _5230 <= 0.0;
            }
            if (_5463)
            {
                _5462 = _4793;
                break;
            }
            vec2 _5479 = _4909 * ScenePuddles_1.gPuddleRipple.y;
            vec2 _5505;
            do
            {
                vec2 _5510 = floor(_5479);
                vec3 _5564 = fract(vec3(_5510.xyx) * 0.103100001811981201171875);
                vec3 _5570 = _5564 + vec3(dot(_5564, _5564.yzx + vec3(33.3300018310546875)));
                float _5576 = fract((_5570.x + _5570.y) * _5570.z);
                vec3 _5583 = fract(vec3(_5510.yxy) * 0.103100001811981201171875);
                vec3 _5589 = _5583 + vec3(dot(_5583, _5583.yzx + vec3(33.3300018310546875)));
                float _5595 = fract((_5589.x + _5589.y) * _5589.z);
                float _5529 = fract(((SceneFrame_1.gFrameTime.x * ScenePuddles_1.gPuddleRipple.z) + _5576) + _5595);
                vec2 _5530 = (_5479 - _5510) - (vec2(0.300000011920928955078125) + (vec2(_5576, _5595) * 0.39999997615814208984375));
                float _5531 = length(_5530);
                float _5533 = _5531 - (_5529 * 0.300000011920928955078125);
                bool _5506;
                if (abs(_5533 * 16.666667938232421875) >= 1.0)
                {
                    _5506 = true;
                }
                else
                {
                    _5506 = _5531 < 9.9999999747524270787835121154785e-07;
                }
                if (_5506)
                {
                    _5505 = vec2(0.0);
                    break;
                }
                float _5543 = 1.0 - _5529;
                _5505 = (_5530 / vec2(_5531)) * (((_5543 * _5543) * 0.5) * (cos(_5533 * 52.359882354736328125) + cos(_5533 * 104.71976470947265625)));
                break;
            } while(false);
            vec2 _5485 = _5479 + vec2(0.5);
            vec2 _5597;
            do
            {
                vec2 _5602 = floor(_5485);
                vec3 _5656 = fract(vec3((_5602 + vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5662 = _5656 + vec3(dot(_5656, _5656.yzx + vec3(33.3300018310546875)));
                float _5668 = fract((_5662.x + _5662.y) * _5662.z);
                vec3 _5675 = fract(vec3((_5602.yx - vec2(41.0)).xyx) * 0.103100001811981201171875);
                vec3 _5681 = _5675 + vec3(dot(_5675, _5675.yzx + vec3(33.3300018310546875)));
                float _5687 = fract((_5681.x + _5681.y) * _5681.z);
                float _5621 = fract((((SceneFrame_1.gFrameTime.x + 0.37000000476837158203125) * ScenePuddles_1.gPuddleRipple.z) + _5668) + _5687);
                vec2 _5622 = (_5485 - _5602) - (vec2(0.300000011920928955078125) + (vec2(_5668, _5687) * 0.39999997615814208984375));
                float _5623 = length(_5622);
                float _5625 = _5623 - (_5621 * 0.300000011920928955078125);
                bool _5598;
                if (abs(_5625 * 16.666667938232421875) >= 1.0)
                {
                    _5598 = true;
                }
                else
                {
                    _5598 = _5623 < 9.9999999747524270787835121154785e-07;
                }
                if (_5598)
                {
                    _5597 = vec2(0.0);
                    break;
                }
                float _5635 = 1.0 - _5621;
                _5597 = (_5622 / vec2(_5623)) * (((_5635 * _5635) * 0.5) * (cos(_5625 * 52.359882354736328125) + cos(_5625 * 104.71976470947265625)));
                break;
            } while(false);
            _5462 = normalize(_4793 - (vec4((_5505 + _5597) * (ScenePuddles_1.gPuddleRipple.x * _5230), 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz);
            break;
        } while(false);
        _4863 = _5462;
        _4867 = _5230;
        _4866 = _4915 * mix(1.0, ScenePuddles_1.gPuddleShape.w, _5230);
    }
    else
    {
        vec3 _4904 = _4863;
        _4863 = _4793;
        _4867 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
        _4866 = _4904;
    }
    if (_5081)
    {
        _4865 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5875 = vec4(_4866, _4865);
    int _4868;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4868 = 3;
        }
        else
        {
            _4868 = 1;
        }
    }
    else
    {
        _4868 = 0;
    }
    vec3 _5737 = _4863 / vec3((abs(_4863.x) + abs(_4863.y)) + abs(_4863.z));
    vec2 _5723;
    if (_5737.z < 0.0)
    {
        float _5724;
        if (_5737.x >= 0.0)
        {
            _5724 = 1.0;
        }
        else
        {
            _5724 = -1.0;
        }
        float _5725;
        if (_5737.y >= 0.0)
        {
            _5725 = 1.0;
        }
        else
        {
            _5725 = -1.0;
        }
        _5723 = (vec2(1.0) - abs(_5737.yx)) * vec2(_5724, _5725);
    }
    else
    {
        _5723 = _5737.xy;
    }
    if (lit)
    {
        int _4947 = _4868;
        if (_5081)
        {
            _4868 = 1024;
        }
        else
        {
            _4868 = 0;
        }
        _4865 = float((_4947 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4868);
    }
    else
    {
        _4865 = 0.0;
    }
    vec4 _5876 = vec4((_5723 * 0.5) + vec2(0.5), _4867, _4865);
    if (_5081)
    {
        vec3 _5781 = _4863.xzy / vec3((abs(_4863.x) + abs(_4863.y)) + abs(_4863.z));
        vec2 _5766;
        if (_5781.z < 0.0)
        {
            float _5767;
            if (_5781.x >= 0.0)
            {
                _5767 = 1.0;
            }
            else
            {
                _5767 = -1.0;
            }
            float _5768;
            if (_5781.y >= 0.0)
            {
                _5768 = 1.0;
            }
            else
            {
                _5768 = -1.0;
            }
            _5766 = (vec2(1.0) - abs(_5781.yx)) * vec2(_5767, _5768);
        }
        else
        {
            _5766 = _5781.xy;
        }
        vec4 _5934 = _5876;
        _5934.x = _5766.x;
        _5934.y = _5766.y;
        _5934.z = 2.0 + _4867;
        _5876 = _5934;
    }
    float _5807;
    if (vView.w != 0.0)
    {
        _5807 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _5807 = 1.0;
    }
    vec4 _5877 = vec4(SceneEnvironment_1.gFogColor.xyz, _5807);
    vec3 _5832 = clamp(_5906.xyz, vec3(0.0), vec3(1.0));
    vec3 _5838 = abs(_5832);
    vec3 _5840 = _5838 * vec3(0.077399380505084991455078125);
    vec3 _5845 = pow((_5838 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5833;
    if (_5838.x <= 0.040449999272823333740234375)
    {
        _5833 = _5840.x;
    }
    else
    {
        _5833 = _5845.x;
    }
    float _5834;
    if (_5838.y <= 0.040449999272823333740234375)
    {
        _5834 = _5840.y;
    }
    else
    {
        _5834 = _5845.y;
    }
    float _5835;
    if (_5838.z <= 0.040449999272823333740234375)
    {
        _5835 = _5840.z;
    }
    else
    {
        _5835 = _5845.z;
    }
    rhi_FragColor = _5875;
    rhi_FragColor1 = _5876;
    rhi_FragColor2 = _5877;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5832))) * vec3(_5833, _5834, _5835), 1.0);
}

