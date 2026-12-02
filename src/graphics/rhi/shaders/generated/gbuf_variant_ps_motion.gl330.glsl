#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_MOTION=1), не править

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
    vec4 _1566;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1566 = vDiffuse;
    }
    else
    {
        _1566 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1598 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1599 = STAGES > 0;
    vec4 _1584;
    if (_1599)
    {
        if (S0_TEX != 0)
        {
            vec2 _1810;
            if (S0_UV == 1)
            {
                _1810 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1810 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1810 = vUv3;
                    }
                    else
                    {
                        _1810 = vUv0;
                    }
                }
            }
            _1584 = texture(tex0, _1810);
        }
        else
        {
            _1584 = vec4(1.0);
        }
    }
    else
    {
        _1584 = vec4(1.0);
    }
    bool _1611 = STAGES > 1;
    vec4 _1585;
    vec2 _1586;
    if (_1611)
    {
        if (S1_TEX != 0)
        {
            vec2 _1830;
            if (S1_UV == 1)
            {
                _1830 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1830 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1830 = vUv3;
                    }
                    else
                    {
                        _1830 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1850;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1869 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1872 = cos(_1869) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1874 = sin(_1869) * SceneMaterial_1.gStageBump.data[0].x;
                        _1850 = vec4(_1872, _1874, -_1874, _1872);
                    }
                    else
                    {
                        _1850 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1886 = ((_1584.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1888 = _1886.x;
                    float _1891 = _1886.y;
                    _1586 = _1830 + vec2((_1850.x * _1888) + (_1850.z * _1891), (_1850.y * _1888) + (_1850.w * _1891));
                }
                else
                {
                    _1586 = _1830;
                }
            }
            else
            {
                _1586 = _1830;
            }
            _1585 = texture(tex1, _1586);
        }
        else
        {
            _1585 = vec4(1.0);
        }
    }
    else
    {
        _1585 = vec4(1.0);
    }
    bool _1636 = STAGES > 2;
    vec4 _1587;
    if (_1636)
    {
        if (S2_TEX != 0)
        {
            vec2 _1900;
            if (S2_UV == 1)
            {
                _1900 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1900 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1900 = vUv3;
                    }
                    else
                    {
                        _1900 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1920;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1939 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1942 = cos(_1939) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1944 = sin(_1939) * SceneMaterial_1.gStageBump.data[1].x;
                        _1920 = vec4(_1942, _1944, -_1944, _1942);
                    }
                    else
                    {
                        _1920 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1956 = ((_1585.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1958 = _1956.x;
                    float _1961 = _1956.y;
                    _1586 = _1900 + vec2((_1920.x * _1958) + (_1920.z * _1961), (_1920.y * _1958) + (_1920.w * _1961));
                }
                else
                {
                    _1586 = _1900;
                }
            }
            else
            {
                _1586 = _1900;
            }
            _1587 = texture(tex2, _1586);
        }
        else
        {
            _1587 = vec4(1.0);
        }
    }
    else
    {
        _1587 = vec4(1.0);
    }
    bool _1661 = STAGES > 3;
    vec4 _1588;
    if (_1661)
    {
        if (S3_TEX != 0)
        {
            vec2 _1970;
            if (S3_UV == 1)
            {
                _1970 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1970 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1970 = vUv3;
                    }
                    else
                    {
                        _1970 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1990;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _2009 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _2012 = cos(_2009) * SceneMaterial_1.gStageBump.data[2].x;
                        float _2014 = sin(_2009) * SceneMaterial_1.gStageBump.data[2].x;
                        _1990 = vec4(_2012, _2014, -_2014, _2012);
                    }
                    else
                    {
                        _1990 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _2026 = ((_1587.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _2028 = _2026.x;
                    float _2031 = _2026.y;
                    _1586 = _1970 + vec2((_1990.x * _2028) + (_1990.z * _2031), (_1990.y * _2028) + (_1990.w * _2031));
                }
                else
                {
                    _1586 = _1970;
                }
            }
            else
            {
                _1586 = _1970;
            }
            _1588 = texture(tex3, _1586);
        }
        else
        {
            _1588 = vec4(1.0);
        }
    }
    else
    {
        _1588 = vec4(1.0);
    }
    if (_1599)
    {
        if (S0_TEX == 2)
        {
            if (_1584.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1611)
    {
        if (S1_TEX == 2)
        {
            if (_1585.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1636)
    {
        if (S2_TEX == 2)
        {
            if (_1587.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1661)
    {
        if (S3_TEX == 2)
        {
            if (_1588.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1589;
    if (_1598)
    {
        _1589 = S0_COLOR_OP != 22;
    }
    else
    {
        _1589 = false;
    }
    vec4 _2040;
    if (_1589)
    {
        vec3 _2089 = clamp(_1584.xyz, vec3(0.0), vec3(1.0));
        vec3 _2057 = _2089 * 12.9200000762939453125;
        vec3 _2061 = (pow(_2089, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2051;
        if (_2089.x <= 0.003130800090730190277099609375)
        {
            _2051 = _2057.x;
        }
        else
        {
            _2051 = _2061.x;
        }
        float _2052;
        if (_2089.y <= 0.003130800090730190277099609375)
        {
            _2052 = _2057.y;
        }
        else
        {
            _2052 = _2061.y;
        }
        float _2053;
        if (_2089.z <= 0.003130800090730190277099609375)
        {
            _2053 = _2057.z;
        }
        else
        {
            _2053 = _2061.z;
        }
        _2040 = vec4(vec3(_2051, _2052, _2053), _1584.w);
    }
    else
    {
        _2040 = _1584;
    }
    bool _2090;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2090 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2090 = false;
    }
    vec4 _2091;
    if (_2090)
    {
        _2091 = vec4(0.0, 0.0, 0.0, _2040.w);
    }
    else
    {
        _2091 = _2040;
    }
    if (_1598)
    {
        _1589 = S1_COLOR_OP != 22;
    }
    else
    {
        _1589 = false;
    }
    vec4 _2118;
    if (_1589)
    {
        vec3 _2167 = clamp(_1585.xyz, vec3(0.0), vec3(1.0));
        vec3 _2135 = _2167 * 12.9200000762939453125;
        vec3 _2139 = (pow(_2167, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2129;
        if (_2167.x <= 0.003130800090730190277099609375)
        {
            _2129 = _2135.x;
        }
        else
        {
            _2129 = _2139.x;
        }
        float _2130;
        if (_2167.y <= 0.003130800090730190277099609375)
        {
            _2130 = _2135.y;
        }
        else
        {
            _2130 = _2139.y;
        }
        float _2131;
        if (_2167.z <= 0.003130800090730190277099609375)
        {
            _2131 = _2135.z;
        }
        else
        {
            _2131 = _2139.z;
        }
        _2118 = vec4(vec3(_2129, _2130, _2131), _1585.w);
    }
    else
    {
        _2118 = _1585;
    }
    bool _2168;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2168 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2168 = false;
    }
    vec4 _2169;
    if (_2168)
    {
        _2169 = vec4(0.0, 0.0, 0.0, _2118.w);
    }
    else
    {
        _2169 = _2118;
    }
    if (_1598)
    {
        _1589 = S2_COLOR_OP != 22;
    }
    else
    {
        _1589 = false;
    }
    vec4 _2196;
    if (_1589)
    {
        vec3 _2245 = clamp(_1587.xyz, vec3(0.0), vec3(1.0));
        vec3 _2213 = _2245 * 12.9200000762939453125;
        vec3 _2217 = (pow(_2245, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2207;
        if (_2245.x <= 0.003130800090730190277099609375)
        {
            _2207 = _2213.x;
        }
        else
        {
            _2207 = _2217.x;
        }
        float _2208;
        if (_2245.y <= 0.003130800090730190277099609375)
        {
            _2208 = _2213.y;
        }
        else
        {
            _2208 = _2217.y;
        }
        float _2209;
        if (_2245.z <= 0.003130800090730190277099609375)
        {
            _2209 = _2213.z;
        }
        else
        {
            _2209 = _2217.z;
        }
        _2196 = vec4(vec3(_2207, _2208, _2209), _1587.w);
    }
    else
    {
        _2196 = _1587;
    }
    bool _2246;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2246 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2246 = false;
    }
    vec4 _2247;
    if (_2246)
    {
        _2247 = vec4(0.0, 0.0, 0.0, _2196.w);
    }
    else
    {
        _2247 = _2196;
    }
    vec4 _2274;
    if (_1598)
    {
        vec3 _2323 = clamp(_1588.xyz, vec3(0.0), vec3(1.0));
        vec3 _2291 = _2323 * 12.9200000762939453125;
        vec3 _2295 = (pow(_2323, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2285;
        if (_2323.x <= 0.003130800090730190277099609375)
        {
            _2285 = _2291.x;
        }
        else
        {
            _2285 = _2295.x;
        }
        float _2286;
        if (_2323.y <= 0.003130800090730190277099609375)
        {
            _2286 = _2291.y;
        }
        else
        {
            _2286 = _2295.y;
        }
        float _2287;
        if (_2323.z <= 0.003130800090730190277099609375)
        {
            _2287 = _2291.z;
        }
        else
        {
            _2287 = _2295.z;
        }
        _2274 = vec4(vec3(_2285, _2286, _2287), _1588.w);
    }
    else
    {
        _2274 = _1588;
    }
    bool _2324;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2324 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2324 = false;
    }
    vec4 _2325;
    if (_2324)
    {
        _2325 = vec4(0.0, 0.0, 0.0, _2274.w);
    }
    else
    {
        _2325 = _2274;
    }
    if (_1611)
    {
        _1589 = S1_TEX != 0;
    }
    else
    {
        _1589 = false;
    }
    if (_1589)
    {
        _1589 = S1_COLOR_OP != 22;
    }
    else
    {
        _1589 = false;
    }
    if (_1589)
    {
        _1589 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _1589 = false;
    }
    vec4 _1590;
    if (_1589)
    {
        vec4 _2353;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _2353 = _1585;
                break;
            }
            bool _2365 = _1585.w > 0.5;
            vec3 _2354;
            if (_2365)
            {
                _2354 = vec3(SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z, SceneEnvironment_1.gDialParams.z);
            }
            else
            {
                _2354 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.y;
            }
            vec3 _2385 = _2354;
            vec3 _2386 = _1585.xyz * _2385;
            float _2392 = max(max(_2386.x, _2386.y), max(_2386.z, 0.001000000047497451305389404296875));
            vec3 _2399 = _2386 * ((0.800000011920928955078125 * (1.0 - exp(_2392 * (-1.25)))) / _2392);
            if (!_2365)
            {
                _2354 = _2399 + (SceneEnvironment_1.gDialTint.xyz * ((SceneEnvironment_1.gDialParams.x * _1585.w) * (1.0 - dot(_2091.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _2354 = _2399;
            }
            _2353 = vec4(_2354 * SceneEnvironment_1.gDialTint.w, _1585.w);
            break;
        } while(false);
        _1590 = _2353;
    }
    else
    {
        _1590 = _2169;
    }
    if (lit)
    {
        _1584 = _1566;
    }
    else
    {
        _1584 = vDiffuse;
    }
    vec4 _2426;
    if (STAGES > 0)
    {
        int _2466 = S0_COLOR_ARG1 & 15;
        vec4 _2463;
        if (_2466 == 0)
        {
            _2463 = _1584;
        }
        else
        {
            if (_2466 == 2)
            {
                _2463 = _2091;
            }
            else
            {
                if (_2466 == 3)
                {
                    _2463 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2463 = _1584;
                }
            }
        }
        int _2483 = S0_COLOR_ARG2 & 15;
        vec4 _2480;
        if (_2483 == 0)
        {
            _2480 = _1584;
        }
        else
        {
            if (_2483 == 2)
            {
                _2480 = _2091;
            }
            else
            {
                if (_2483 == 3)
                {
                    _2480 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2480 = _1584;
                }
            }
        }
        vec4 _2497;
        if (S0_COLOR_OP == 2)
        {
            _2497 = _2463;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2497 = _2480;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2497 = _2463 * _2480;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2497 = (_2463 * _2480) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2497 = _2463 + _2480;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2497 = mix(_2480, _2463, vec4(_2091.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2497 = mix(_2480, _2463, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2497 = mix(_2480, _2463, vec4(_1584.w));
                                    }
                                    else
                                    {
                                        _2497 = _1584;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2549 = S0_ALPHA_ARG1 & 15;
        vec4 _2546;
        if (_2549 == 0)
        {
            _2546 = _1584;
        }
        else
        {
            if (_2549 == 2)
            {
                _2546 = _2091;
            }
            else
            {
                if (_2549 == 3)
                {
                    _2546 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2546 = _1584;
                }
            }
        }
        int _2566 = S0_ALPHA_ARG2 & 15;
        vec4 _2563;
        if (_2566 == 0)
        {
            _2563 = _1584;
        }
        else
        {
            if (_2566 == 2)
            {
                _2563 = _2091;
            }
            else
            {
                if (_2566 == 3)
                {
                    _2563 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2563 = _1584;
                }
            }
        }
        vec4 _2580;
        if (S0_ALPHA_OP == 2)
        {
            _2580 = _2546;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2580 = _2563;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2580 = _2546 * _2563;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2580 = (_2546 * _2563) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2580 = _2546 + _2563;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2580 = mix(_2563, _2546, vec4(_2091.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2580 = mix(_2563, _2546, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2580 = mix(_2563, _2546, vec4(_1584.w));
                                    }
                                    else
                                    {
                                        _2580 = _1584;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2426 = vec4(_2497.xyz, _2580.w);
    }
    else
    {
        _2426 = _1584;
    }
    if (STAGES > 1)
    {
        int _2643 = S1_COLOR_ARG1 & 15;
        vec4 _2640;
        if (_2643 == 0)
        {
            _2640 = _1584;
        }
        else
        {
            if (_2643 == 2)
            {
                _2640 = _1590;
            }
            else
            {
                if (_2643 == 3)
                {
                    _2640 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2640 = _2426;
                }
            }
        }
        int _2660 = S1_COLOR_ARG2 & 15;
        vec4 _2657;
        if (_2660 == 0)
        {
            _2657 = _1584;
        }
        else
        {
            if (_2660 == 2)
            {
                _2657 = _1590;
            }
            else
            {
                if (_2660 == 3)
                {
                    _2657 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2657 = _2426;
                }
            }
        }
        vec4 _2674;
        if (S1_COLOR_OP == 2)
        {
            _2674 = _2640;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2674 = _2657;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2674 = _2640 * _2657;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2674 = (_2640 * _2657) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2674 = _2640 + _2657;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2674 = mix(_2657, _2640, vec4(_1590.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2674 = mix(_2657, _2640, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2674 = mix(_2657, _2640, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _2674 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2726 = S1_ALPHA_ARG1 & 15;
        vec4 _2723;
        if (_2726 == 0)
        {
            _2723 = _1584;
        }
        else
        {
            if (_2726 == 2)
            {
                _2723 = _1590;
            }
            else
            {
                if (_2726 == 3)
                {
                    _2723 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2723 = _2426;
                }
            }
        }
        int _2743 = S1_ALPHA_ARG2 & 15;
        vec4 _2740;
        if (_2743 == 0)
        {
            _2740 = _1584;
        }
        else
        {
            if (_2743 == 2)
            {
                _2740 = _1590;
            }
            else
            {
                if (_2743 == 3)
                {
                    _2740 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2740 = _2426;
                }
            }
        }
        vec4 _2757;
        if (S1_ALPHA_OP == 2)
        {
            _2757 = _2723;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2757 = _2740;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2757 = _2723 * _2740;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2757 = (_2723 * _2740) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2757 = _2723 + _2740;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2757 = mix(_2740, _2723, vec4(_1590.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2757 = mix(_2740, _2723, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2757 = mix(_2740, _2723, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _2757 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2426 = vec4(_2674.xyz, _2757.w);
    }
    if (STAGES > 2)
    {
        int _2820 = S2_COLOR_ARG1 & 15;
        vec4 _2817;
        if (_2820 == 0)
        {
            _2817 = _1584;
        }
        else
        {
            if (_2820 == 2)
            {
                _2817 = _2247;
            }
            else
            {
                if (_2820 == 3)
                {
                    _2817 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2817 = _2426;
                }
            }
        }
        int _2837 = S2_COLOR_ARG2 & 15;
        vec4 _2834;
        if (_2837 == 0)
        {
            _2834 = _1584;
        }
        else
        {
            if (_2837 == 2)
            {
                _2834 = _2247;
            }
            else
            {
                if (_2837 == 3)
                {
                    _2834 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2834 = _2426;
                }
            }
        }
        vec4 _2851;
        if (S2_COLOR_OP == 2)
        {
            _2851 = _2817;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2851 = _2834;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2851 = _2817 * _2834;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2851 = (_2817 * _2834) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2851 = _2817 + _2834;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2851 = mix(_2834, _2817, vec4(_2247.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2851 = mix(_2834, _2817, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2851 = mix(_2834, _2817, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _2851 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2903 = S2_ALPHA_ARG1 & 15;
        vec4 _2900;
        if (_2903 == 0)
        {
            _2900 = _1584;
        }
        else
        {
            if (_2903 == 2)
            {
                _2900 = _2247;
            }
            else
            {
                if (_2903 == 3)
                {
                    _2900 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2900 = _2426;
                }
            }
        }
        int _2920 = S2_ALPHA_ARG2 & 15;
        vec4 _2917;
        if (_2920 == 0)
        {
            _2917 = _1584;
        }
        else
        {
            if (_2920 == 2)
            {
                _2917 = _2247;
            }
            else
            {
                if (_2920 == 3)
                {
                    _2917 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2917 = _2426;
                }
            }
        }
        vec4 _2934;
        if (S2_ALPHA_OP == 2)
        {
            _2934 = _2900;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2934 = _2917;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2934 = _2900 * _2917;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2934 = (_2900 * _2917) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2934 = _2900 + _2917;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2934 = mix(_2917, _2900, vec4(_2247.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2934 = mix(_2917, _2900, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2934 = mix(_2917, _2900, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _2934 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2426 = vec4(_2851.xyz, _2934.w);
    }
    if (STAGES > 3)
    {
        int _2997 = S3_COLOR_ARG1 & 15;
        vec4 _2994;
        if (_2997 == 0)
        {
            _2994 = _1584;
        }
        else
        {
            if (_2997 == 2)
            {
                _2994 = _2325;
            }
            else
            {
                if (_2997 == 3)
                {
                    _2994 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2994 = _2426;
                }
            }
        }
        int _3014 = S3_COLOR_ARG2 & 15;
        vec4 _3011;
        if (_3014 == 0)
        {
            _3011 = _1584;
        }
        else
        {
            if (_3014 == 2)
            {
                _3011 = _2325;
            }
            else
            {
                if (_3014 == 3)
                {
                    _3011 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3011 = _2426;
                }
            }
        }
        vec4 _3028;
        if (S3_COLOR_OP == 2)
        {
            _3028 = _2994;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _3028 = _3011;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _3028 = _2994 * _3011;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _3028 = (_2994 * _3011) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _3028 = _2994 + _3011;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _3028 = mix(_3011, _2994, vec4(_2325.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _3028 = mix(_3011, _2994, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _3028 = mix(_3011, _2994, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _3028 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3080 = S3_ALPHA_ARG1 & 15;
        vec4 _3077;
        if (_3080 == 0)
        {
            _3077 = _1584;
        }
        else
        {
            if (_3080 == 2)
            {
                _3077 = _2325;
            }
            else
            {
                if (_3080 == 3)
                {
                    _3077 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3077 = _2426;
                }
            }
        }
        int _3097 = S3_ALPHA_ARG2 & 15;
        vec4 _3094;
        if (_3097 == 0)
        {
            _3094 = _1584;
        }
        else
        {
            if (_3097 == 2)
            {
                _3094 = _2325;
            }
            else
            {
                if (_3097 == 3)
                {
                    _3094 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3094 = _2426;
                }
            }
        }
        vec4 _3111;
        if (S3_ALPHA_OP == 2)
        {
            _3111 = _3077;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3111 = _3094;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3111 = _3077 * _3094;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3111 = (_3077 * _3094) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3111 = _3077 + _3094;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3111 = mix(_3094, _3077, vec4(_2325.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3111 = mix(_3094, _3077, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3111 = mix(_3094, _3077, vec4(_2426.w));
                                    }
                                    else
                                    {
                                        _3111 = _2426;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2426 = vec4(_3028.xyz, _3111.w);
    }
    vec4 _5101 = _2426;
    vec4 _5102 = _2426;
    vec4 _5103 = _2426;
    if (lit)
    {
        vec4 _1790 = vec4(0.0, 0.0, 0.0, _1566.w);
        vec4 _3160;
        if (STAGES > 0)
        {
            int _3200 = S0_COLOR_ARG1 & 15;
            vec4 _3197;
            if (_3200 == 0)
            {
                _3197 = _1790;
            }
            else
            {
                if (_3200 == 2)
                {
                    _3197 = _2091;
                }
                else
                {
                    if (_3200 == 3)
                    {
                        _3197 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3197 = _1790;
                    }
                }
            }
            int _3217 = S0_COLOR_ARG2 & 15;
            vec4 _3214;
            if (_3217 == 0)
            {
                _3214 = _1790;
            }
            else
            {
                if (_3217 == 2)
                {
                    _3214 = _2091;
                }
                else
                {
                    if (_3217 == 3)
                    {
                        _3214 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3214 = _1790;
                    }
                }
            }
            vec4 _3231;
            if (S0_COLOR_OP == 2)
            {
                _3231 = _3197;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3231 = _3214;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3231 = _3197 * _3214;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3231 = (_3197 * _3214) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3231 = _3197 + _3214;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3231 = mix(_3214, _3197, vec4(_2091.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3231 = mix(_3214, _3197, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3231 = mix(_3214, _3197, vec4(_1566.w));
                                        }
                                        else
                                        {
                                            _3231 = _1790;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3283 = S0_ALPHA_ARG1 & 15;
            vec4 _3280;
            if (_3283 == 0)
            {
                _3280 = _1790;
            }
            else
            {
                if (_3283 == 2)
                {
                    _3280 = _2091;
                }
                else
                {
                    if (_3283 == 3)
                    {
                        _3280 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3280 = _1790;
                    }
                }
            }
            int _3300 = S0_ALPHA_ARG2 & 15;
            vec4 _3297;
            if (_3300 == 0)
            {
                _3297 = _1790;
            }
            else
            {
                if (_3300 == 2)
                {
                    _3297 = _2091;
                }
                else
                {
                    if (_3300 == 3)
                    {
                        _3297 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3297 = _1790;
                    }
                }
            }
            vec4 _3314;
            if (S0_ALPHA_OP == 2)
            {
                _3314 = _3280;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3314 = _3297;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3314 = _3280 * _3297;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3314 = (_3280 * _3297) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3314 = _3280 + _3297;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3314 = mix(_3297, _3280, vec4(_2091.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3314 = mix(_3297, _3280, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3314 = mix(_3297, _3280, vec4(_1566.w));
                                        }
                                        else
                                        {
                                            _3314 = _1790;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3160 = vec4(_3231.xyz, _3314.w);
        }
        else
        {
            _3160 = _1790;
        }
        if (STAGES > 1)
        {
            int _3377 = S1_COLOR_ARG1 & 15;
            vec4 _3374;
            if (_3377 == 0)
            {
                _3374 = _1790;
            }
            else
            {
                if (_3377 == 2)
                {
                    _3374 = _1590;
                }
                else
                {
                    if (_3377 == 3)
                    {
                        _3374 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3374 = _3160;
                    }
                }
            }
            int _3394 = S1_COLOR_ARG2 & 15;
            vec4 _3391;
            if (_3394 == 0)
            {
                _3391 = _1790;
            }
            else
            {
                if (_3394 == 2)
                {
                    _3391 = _1590;
                }
                else
                {
                    if (_3394 == 3)
                    {
                        _3391 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3391 = _3160;
                    }
                }
            }
            vec4 _3408;
            if (S1_COLOR_OP == 2)
            {
                _3408 = _3374;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3408 = _3391;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3408 = _3374 * _3391;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3408 = (_3374 * _3391) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3408 = _3374 + _3391;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3408 = mix(_3391, _3374, vec4(_1590.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3408 = mix(_3391, _3374, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3408 = mix(_3391, _3374, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3408 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3460 = S1_ALPHA_ARG1 & 15;
            vec4 _3457;
            if (_3460 == 0)
            {
                _3457 = _1790;
            }
            else
            {
                if (_3460 == 2)
                {
                    _3457 = _1590;
                }
                else
                {
                    if (_3460 == 3)
                    {
                        _3457 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3457 = _3160;
                    }
                }
            }
            int _3477 = S1_ALPHA_ARG2 & 15;
            vec4 _3474;
            if (_3477 == 0)
            {
                _3474 = _1790;
            }
            else
            {
                if (_3477 == 2)
                {
                    _3474 = _1590;
                }
                else
                {
                    if (_3477 == 3)
                    {
                        _3474 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3474 = _3160;
                    }
                }
            }
            vec4 _3491;
            if (S1_ALPHA_OP == 2)
            {
                _3491 = _3457;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3491 = _3474;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3491 = _3457 * _3474;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3491 = (_3457 * _3474) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3491 = _3457 + _3474;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3491 = mix(_3474, _3457, vec4(_1590.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3491 = mix(_3474, _3457, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3491 = mix(_3474, _3457, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3491 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3160 = vec4(_3408.xyz, _3491.w);
        }
        if (STAGES > 2)
        {
            int _3554 = S2_COLOR_ARG1 & 15;
            vec4 _3551;
            if (_3554 == 0)
            {
                _3551 = _1790;
            }
            else
            {
                if (_3554 == 2)
                {
                    _3551 = _2247;
                }
                else
                {
                    if (_3554 == 3)
                    {
                        _3551 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3551 = _3160;
                    }
                }
            }
            int _3571 = S2_COLOR_ARG2 & 15;
            vec4 _3568;
            if (_3571 == 0)
            {
                _3568 = _1790;
            }
            else
            {
                if (_3571 == 2)
                {
                    _3568 = _2247;
                }
                else
                {
                    if (_3571 == 3)
                    {
                        _3568 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3568 = _3160;
                    }
                }
            }
            vec4 _3585;
            if (S2_COLOR_OP == 2)
            {
                _3585 = _3551;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3585 = _3568;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3585 = _3551 * _3568;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3585 = (_3551 * _3568) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3585 = _3551 + _3568;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3585 = mix(_3568, _3551, vec4(_2247.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3585 = mix(_3568, _3551, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3585 = mix(_3568, _3551, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3585 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3637 = S2_ALPHA_ARG1 & 15;
            vec4 _3634;
            if (_3637 == 0)
            {
                _3634 = _1790;
            }
            else
            {
                if (_3637 == 2)
                {
                    _3634 = _2247;
                }
                else
                {
                    if (_3637 == 3)
                    {
                        _3634 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3634 = _3160;
                    }
                }
            }
            int _3654 = S2_ALPHA_ARG2 & 15;
            vec4 _3651;
            if (_3654 == 0)
            {
                _3651 = _1790;
            }
            else
            {
                if (_3654 == 2)
                {
                    _3651 = _2247;
                }
                else
                {
                    if (_3654 == 3)
                    {
                        _3651 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3651 = _3160;
                    }
                }
            }
            vec4 _3668;
            if (S2_ALPHA_OP == 2)
            {
                _3668 = _3634;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3668 = _3651;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3668 = _3634 * _3651;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3668 = (_3634 * _3651) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3668 = _3634 + _3651;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3668 = mix(_3651, _3634, vec4(_2247.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3668 = mix(_3651, _3634, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3668 = mix(_3651, _3634, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3668 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3160 = vec4(_3585.xyz, _3668.w);
        }
        if (STAGES > 3)
        {
            int _3731 = S3_COLOR_ARG1 & 15;
            vec4 _3728;
            if (_3731 == 0)
            {
                _3728 = _1790;
            }
            else
            {
                if (_3731 == 2)
                {
                    _3728 = _2325;
                }
                else
                {
                    if (_3731 == 3)
                    {
                        _3728 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3728 = _3160;
                    }
                }
            }
            int _3748 = S3_COLOR_ARG2 & 15;
            vec4 _3745;
            if (_3748 == 0)
            {
                _3745 = _1790;
            }
            else
            {
                if (_3748 == 2)
                {
                    _3745 = _2325;
                }
                else
                {
                    if (_3748 == 3)
                    {
                        _3745 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3745 = _3160;
                    }
                }
            }
            vec4 _3762;
            if (S3_COLOR_OP == 2)
            {
                _3762 = _3728;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3762 = _3745;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3762 = _3728 * _3745;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3762 = (_3728 * _3745) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3762 = _3728 + _3745;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3762 = mix(_3745, _3728, vec4(_2325.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3762 = mix(_3745, _3728, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3762 = mix(_3745, _3728, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3762 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3814 = S3_ALPHA_ARG1 & 15;
            vec4 _3811;
            if (_3814 == 0)
            {
                _3811 = _1790;
            }
            else
            {
                if (_3814 == 2)
                {
                    _3811 = _2325;
                }
                else
                {
                    if (_3814 == 3)
                    {
                        _3811 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3811 = _3160;
                    }
                }
            }
            int _3831 = S3_ALPHA_ARG2 & 15;
            vec4 _3828;
            if (_3831 == 0)
            {
                _3828 = _1790;
            }
            else
            {
                if (_3831 == 2)
                {
                    _3828 = _2325;
                }
                else
                {
                    if (_3831 == 3)
                    {
                        _3828 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3828 = _3160;
                    }
                }
            }
            vec4 _3845;
            if (S3_ALPHA_OP == 2)
            {
                _3845 = _3811;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3845 = _3828;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3845 = _3811 * _3828;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3845 = (_3811 * _3828) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3845 = _3811 + _3828;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3845 = mix(_3828, _3811, vec4(_2325.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3845 = mix(_3828, _3811, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3845 = mix(_3828, _3811, vec4(_3160.w));
                                        }
                                        else
                                        {
                                            _3845 = _3160;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3160 = vec4(_3762.xyz, _3845.w);
        }
        _5102 = _3160;
        vec4 _3895;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3895 = vec4(clamp(_1566.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1566.w);
                break;
            }
            _3895 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1566.w);
            break;
        } while(false);
        vec4 _3939;
        if (STAGES > 0)
        {
            int _3979 = S0_COLOR_ARG1 & 15;
            vec4 _3976;
            if (_3979 == 0)
            {
                _3976 = _3895;
            }
            else
            {
                if (_3979 == 2)
                {
                    _3976 = _2091;
                }
                else
                {
                    if (_3979 == 3)
                    {
                        _3976 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3976 = _3895;
                    }
                }
            }
            int _3996 = S0_COLOR_ARG2 & 15;
            vec4 _3993;
            if (_3996 == 0)
            {
                _3993 = _3895;
            }
            else
            {
                if (_3996 == 2)
                {
                    _3993 = _2091;
                }
                else
                {
                    if (_3996 == 3)
                    {
                        _3993 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3993 = _3895;
                    }
                }
            }
            vec4 _4010;
            if (S0_COLOR_OP == 2)
            {
                _4010 = _3976;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _4010 = _3993;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _4010 = _3976 * _3993;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _4010 = (_3976 * _3993) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _4010 = _3976 + _3993;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _4010 = mix(_3993, _3976, vec4(_2091.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _4010 = mix(_3993, _3976, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _4010 = mix(_3993, _3976, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4010 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4062 = S0_ALPHA_ARG1 & 15;
            vec4 _4059;
            if (_4062 == 0)
            {
                _4059 = _3895;
            }
            else
            {
                if (_4062 == 2)
                {
                    _4059 = _2091;
                }
                else
                {
                    if (_4062 == 3)
                    {
                        _4059 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4059 = _3895;
                    }
                }
            }
            int _4079 = S0_ALPHA_ARG2 & 15;
            vec4 _4076;
            if (_4079 == 0)
            {
                _4076 = _3895;
            }
            else
            {
                if (_4079 == 2)
                {
                    _4076 = _2091;
                }
                else
                {
                    if (_4079 == 3)
                    {
                        _4076 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4076 = _3895;
                    }
                }
            }
            vec4 _4093;
            if (S0_ALPHA_OP == 2)
            {
                _4093 = _4059;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4093 = _4076;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4093 = _4059 * _4076;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4093 = (_4059 * _4076) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4093 = _4059 + _4076;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4093 = mix(_4076, _4059, vec4(_2091.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4093 = mix(_4076, _4059, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4093 = mix(_4076, _4059, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4093 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3939 = vec4(_4010.xyz, _4093.w);
        }
        else
        {
            _3939 = _3895;
        }
        if (STAGES > 1)
        {
            int _4156 = S1_COLOR_ARG1 & 15;
            vec4 _4153;
            if (_4156 == 0)
            {
                _4153 = _3895;
            }
            else
            {
                if (_4156 == 2)
                {
                    _4153 = _1590;
                }
                else
                {
                    if (_4156 == 3)
                    {
                        _4153 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4153 = _3939;
                    }
                }
            }
            int _4173 = S1_COLOR_ARG2 & 15;
            vec4 _4170;
            if (_4173 == 0)
            {
                _4170 = _3895;
            }
            else
            {
                if (_4173 == 2)
                {
                    _4170 = _1590;
                }
                else
                {
                    if (_4173 == 3)
                    {
                        _4170 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4170 = _3939;
                    }
                }
            }
            vec4 _4187;
            if (S1_COLOR_OP == 2)
            {
                _4187 = _4153;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4187 = _4170;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4187 = _4153 * _4170;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4187 = (_4153 * _4170) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4187 = _4153 + _4170;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4187 = mix(_4170, _4153, vec4(_1590.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4187 = mix(_4170, _4153, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4187 = mix(_4170, _4153, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4187 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4239 = S1_ALPHA_ARG1 & 15;
            vec4 _4236;
            if (_4239 == 0)
            {
                _4236 = _3895;
            }
            else
            {
                if (_4239 == 2)
                {
                    _4236 = _1590;
                }
                else
                {
                    if (_4239 == 3)
                    {
                        _4236 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4236 = _3939;
                    }
                }
            }
            int _4256 = S1_ALPHA_ARG2 & 15;
            vec4 _4253;
            if (_4256 == 0)
            {
                _4253 = _3895;
            }
            else
            {
                if (_4256 == 2)
                {
                    _4253 = _1590;
                }
                else
                {
                    if (_4256 == 3)
                    {
                        _4253 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4253 = _3939;
                    }
                }
            }
            vec4 _4270;
            if (S1_ALPHA_OP == 2)
            {
                _4270 = _4236;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4270 = _4253;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4270 = _4236 * _4253;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4270 = (_4236 * _4253) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4270 = _4236 + _4253;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4270 = mix(_4253, _4236, vec4(_1590.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4270 = mix(_4253, _4236, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4270 = mix(_4253, _4236, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4270 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3939 = vec4(_4187.xyz, _4270.w);
        }
        if (STAGES > 2)
        {
            int _4333 = S2_COLOR_ARG1 & 15;
            vec4 _4330;
            if (_4333 == 0)
            {
                _4330 = _3895;
            }
            else
            {
                if (_4333 == 2)
                {
                    _4330 = _2247;
                }
                else
                {
                    if (_4333 == 3)
                    {
                        _4330 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4330 = _3939;
                    }
                }
            }
            int _4350 = S2_COLOR_ARG2 & 15;
            vec4 _4347;
            if (_4350 == 0)
            {
                _4347 = _3895;
            }
            else
            {
                if (_4350 == 2)
                {
                    _4347 = _2247;
                }
                else
                {
                    if (_4350 == 3)
                    {
                        _4347 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4347 = _3939;
                    }
                }
            }
            vec4 _4364;
            if (S2_COLOR_OP == 2)
            {
                _4364 = _4330;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4364 = _4347;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4364 = _4330 * _4347;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4364 = (_4330 * _4347) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4364 = _4330 + _4347;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4364 = mix(_4347, _4330, vec4(_2247.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4364 = mix(_4347, _4330, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4364 = mix(_4347, _4330, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4364 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4416 = S2_ALPHA_ARG1 & 15;
            vec4 _4413;
            if (_4416 == 0)
            {
                _4413 = _3895;
            }
            else
            {
                if (_4416 == 2)
                {
                    _4413 = _2247;
                }
                else
                {
                    if (_4416 == 3)
                    {
                        _4413 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4413 = _3939;
                    }
                }
            }
            int _4433 = S2_ALPHA_ARG2 & 15;
            vec4 _4430;
            if (_4433 == 0)
            {
                _4430 = _3895;
            }
            else
            {
                if (_4433 == 2)
                {
                    _4430 = _2247;
                }
                else
                {
                    if (_4433 == 3)
                    {
                        _4430 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4430 = _3939;
                    }
                }
            }
            vec4 _4447;
            if (S2_ALPHA_OP == 2)
            {
                _4447 = _4413;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4447 = _4430;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4447 = _4413 * _4430;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4447 = (_4413 * _4430) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4447 = _4413 + _4430;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4447 = mix(_4430, _4413, vec4(_2247.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4447 = mix(_4430, _4413, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4447 = mix(_4430, _4413, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4447 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3939 = vec4(_4364.xyz, _4447.w);
        }
        if (STAGES > 3)
        {
            int _4510 = S3_COLOR_ARG1 & 15;
            vec4 _4507;
            if (_4510 == 0)
            {
                _4507 = _3895;
            }
            else
            {
                if (_4510 == 2)
                {
                    _4507 = _2325;
                }
                else
                {
                    if (_4510 == 3)
                    {
                        _4507 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4507 = _3939;
                    }
                }
            }
            int _4527 = S3_COLOR_ARG2 & 15;
            vec4 _4524;
            if (_4527 == 0)
            {
                _4524 = _3895;
            }
            else
            {
                if (_4527 == 2)
                {
                    _4524 = _2325;
                }
                else
                {
                    if (_4527 == 3)
                    {
                        _4524 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4524 = _3939;
                    }
                }
            }
            vec4 _4541;
            if (S3_COLOR_OP == 2)
            {
                _4541 = _4507;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4541 = _4524;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4541 = _4507 * _4524;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4541 = (_4507 * _4524) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4541 = _4507 + _4524;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4541 = mix(_4524, _4507, vec4(_2325.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4541 = mix(_4524, _4507, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4541 = mix(_4524, _4507, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4541 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4593 = S3_ALPHA_ARG1 & 15;
            vec4 _4590;
            if (_4593 == 0)
            {
                _4590 = _3895;
            }
            else
            {
                if (_4593 == 2)
                {
                    _4590 = _2325;
                }
                else
                {
                    if (_4593 == 3)
                    {
                        _4590 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4590 = _3939;
                    }
                }
            }
            int _4610 = S3_ALPHA_ARG2 & 15;
            vec4 _4607;
            if (_4610 == 0)
            {
                _4607 = _3895;
            }
            else
            {
                if (_4610 == 2)
                {
                    _4607 = _2325;
                }
                else
                {
                    if (_4610 == 3)
                    {
                        _4607 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4607 = _3939;
                    }
                }
            }
            vec4 _4624;
            if (S3_ALPHA_OP == 2)
            {
                _4624 = _4590;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4624 = _4607;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4624 = _4590 * _4607;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4624 = (_4590 * _4607) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4624 = _4590 + _4607;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4624 = mix(_4607, _4590, vec4(_2325.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4624 = mix(_4607, _4590, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4624 = mix(_4607, _4590, vec4(_3939.w));
                                        }
                                        else
                                        {
                                            _4624 = _3939;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3939 = vec4(_4541.xyz, _4624.w);
        }
        _5103 = _3939;
    }
    if (ALPHA_TEST != 0)
    {
        if (_5101.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5108 = _5101;
    vec4 _5109 = _5102;
    vec4 _5110 = _5103;
    vec3 _4673;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4734 = length(vNormal.xyz);
        vec3 _4731;
        if (_4734 > 9.9999999747524270787835121154785e-07)
        {
            _4731 = vNormal.xyz / vec3(_4734);
        }
        else
        {
            _4731 = vec3(0.0, 0.0, -1.0);
        }
        _4673 = _4731;
    }
    else
    {
        vec3 _4727 = dFdx(vView.xyz);
        vec3 _4730 = dFdy(vView.xyz);
        vec3 _4702 = normalize(cross(_4727, _4730));
        vec3 _4696;
        if (dot(_4702, vView.xyz) > 0.0)
        {
            _4696 = -_4702;
        }
        else
        {
            _4696 = _4702;
        }
        float _4709 = length(vNormal.xyz);
        if (_4709 > 9.9999999747524270787835121154785e-07)
        {
            _4696 = vNormal.xyz / vec3(_4709);
        }
        else
        {
            _4696 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4696, _4696) < (-0.89999997615814208984375))
        {
            _4696 = -_4696;
        }
        _4673 = _4696;
    }
    vec3 _4743;
    if (lit)
    {
        vec3 _4838 = clamp(_5108.xyz, vec3(0.0), vec3(1.0));
        vec3 _4844 = abs(_4838);
        vec3 _4846 = _4844 * vec3(0.077399380505084991455078125);
        vec3 _4851 = pow((_4844 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4839;
        if (_4844.x <= 0.040449999272823333740234375)
        {
            _4839 = _4846.x;
        }
        else
        {
            _4839 = _4851.x;
        }
        float _4840;
        if (_4844.y <= 0.040449999272823333740234375)
        {
            _4840 = _4846.y;
        }
        else
        {
            _4840 = _4851.y;
        }
        float _4841;
        if (_4844.z <= 0.040449999272823333740234375)
        {
            _4841 = _4846.z;
        }
        else
        {
            _4841 = _4851.z;
        }
        vec3 _4883 = clamp(_5109.xyz, vec3(0.0), vec3(1.0));
        vec3 _4889 = abs(_4883);
        vec3 _4891 = _4889 * vec3(0.077399380505084991455078125);
        vec3 _4896 = pow((_4889 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4884;
        if (_4889.x <= 0.040449999272823333740234375)
        {
            _4884 = _4891.x;
        }
        else
        {
            _4884 = _4896.x;
        }
        float _4885;
        if (_4889.y <= 0.040449999272823333740234375)
        {
            _4885 = _4891.y;
        }
        else
        {
            _4885 = _4896.y;
        }
        float _4886;
        if (_4889.z <= 0.040449999272823333740234375)
        {
            _4886 = _4891.z;
        }
        else
        {
            _4886 = _4896.z;
        }
        _4743 = max((vec3(ivec3(sign(_4838))) * vec3(_4839, _4840, _4841)) - (vec3(ivec3(sign(_4883))) * vec3(_4884, _4885, _4886)), vec3(0.0));
    }
    else
    {
        _4743 = vec3(0.0);
    }
    bool _4932 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4744;
    if (lit)
    {
        _4744 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4744 = false;
    }
    float _4745;
    if (_4744)
    {
        _4745 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4745 = 0.0;
    }
    if (_4932)
    {
        _4745 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5074 = vec4(_4743, _4745);
    int _4746;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4746 = 3;
        }
        else
        {
            _4746 = 1;
        }
    }
    else
    {
        _4746 = 0;
    }
    vec3 _4954 = _4673 / vec3((abs(_4673.x) + abs(_4673.y)) + abs(_4673.z));
    vec2 _4940;
    if (_4954.z < 0.0)
    {
        float _4941;
        if (_4954.x >= 0.0)
        {
            _4941 = 1.0;
        }
        else
        {
            _4941 = -1.0;
        }
        float _4942;
        if (_4954.y >= 0.0)
        {
            _4942 = 1.0;
        }
        else
        {
            _4942 = -1.0;
        }
        _4940 = (vec2(1.0) - abs(_4954.yx)) * vec2(_4941, _4942);
    }
    else
    {
        _4940 = _4954.xy;
    }
    if (lit)
    {
        int _4808 = _4746;
        if (_4932)
        {
            _4746 = 1024;
        }
        else
        {
            _4746 = 0;
        }
        _4745 = float((_4808 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4746);
    }
    else
    {
        _4745 = 0.0;
    }
    vec4 _5075 = vec4((_4940 * 0.5) + vec2(0.5), clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _4745);
    float _4983;
    if (vView.w != 0.0)
    {
        _4983 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _4983 = 1.0;
    }
    vec4 _5076 = vec4(SceneEnvironment_1.gFogColor.xyz, _4983);
    vec3 _5008 = clamp(_5110.xyz, vec3(0.0), vec3(1.0));
    vec3 _5014 = abs(_5008);
    vec3 _5016 = _5014 * vec3(0.077399380505084991455078125);
    vec3 _5021 = pow((_5014 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5009;
    if (_5014.x <= 0.040449999272823333740234375)
    {
        _5009 = _5016.x;
    }
    else
    {
        _5009 = _5021.x;
    }
    float _5010;
    if (_5014.y <= 0.040449999272823333740234375)
    {
        _5010 = _5016.y;
    }
    else
    {
        _5010 = _5021.y;
    }
    float _5011;
    if (_5014.z <= 0.040449999272823333740234375)
    {
        _5011 = _5016.z;
    }
    else
    {
        _5011 = _5021.z;
    }
    rhi_FragColor = _5074;
    rhi_FragColor1 = _5075;
    rhi_FragColor2 = _5076;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5008))) * vec3(_5009, _5010, _5011), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

