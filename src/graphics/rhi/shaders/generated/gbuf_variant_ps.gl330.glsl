#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant), не править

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
    vec4 _1521;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1521 = vDiffuse;
    }
    else
    {
        _1521 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1553 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1554 = STAGES > 0;
    vec4 _1539;
    if (_1554)
    {
        if (S0_TEX != 0)
        {
            vec2 _1765;
            if (S0_UV == 1)
            {
                _1765 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1765 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1765 = vUv3;
                    }
                    else
                    {
                        _1765 = vUv0;
                    }
                }
            }
            _1539 = texture(tex0, _1765);
        }
        else
        {
            _1539 = vec4(1.0);
        }
    }
    else
    {
        _1539 = vec4(1.0);
    }
    bool _1566 = STAGES > 1;
    vec4 _1540;
    vec2 _1541;
    if (_1566)
    {
        if (S1_TEX != 0)
        {
            vec2 _1785;
            if (S1_UV == 1)
            {
                _1785 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1785 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1785 = vUv3;
                    }
                    else
                    {
                        _1785 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1805;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1824 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1827 = cos(_1824) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1829 = sin(_1824) * SceneMaterial_1.gStageBump.data[0].x;
                        _1805 = vec4(_1827, _1829, -_1829, _1827);
                    }
                    else
                    {
                        _1805 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1841 = ((_1539.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1843 = _1841.x;
                    float _1846 = _1841.y;
                    _1541 = _1785 + vec2((_1805.x * _1843) + (_1805.z * _1846), (_1805.y * _1843) + (_1805.w * _1846));
                }
                else
                {
                    _1541 = _1785;
                }
            }
            else
            {
                _1541 = _1785;
            }
            _1540 = texture(tex1, _1541);
        }
        else
        {
            _1540 = vec4(1.0);
        }
    }
    else
    {
        _1540 = vec4(1.0);
    }
    bool _1591 = STAGES > 2;
    vec4 _1542;
    if (_1591)
    {
        if (S2_TEX != 0)
        {
            vec2 _1855;
            if (S2_UV == 1)
            {
                _1855 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1855 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1855 = vUv3;
                    }
                    else
                    {
                        _1855 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1875;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1894 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1897 = cos(_1894) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1899 = sin(_1894) * SceneMaterial_1.gStageBump.data[1].x;
                        _1875 = vec4(_1897, _1899, -_1899, _1897);
                    }
                    else
                    {
                        _1875 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1911 = ((_1540.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1913 = _1911.x;
                    float _1916 = _1911.y;
                    _1541 = _1855 + vec2((_1875.x * _1913) + (_1875.z * _1916), (_1875.y * _1913) + (_1875.w * _1916));
                }
                else
                {
                    _1541 = _1855;
                }
            }
            else
            {
                _1541 = _1855;
            }
            _1542 = texture(tex2, _1541);
        }
        else
        {
            _1542 = vec4(1.0);
        }
    }
    else
    {
        _1542 = vec4(1.0);
    }
    bool _1616 = STAGES > 3;
    vec4 _1543;
    if (_1616)
    {
        if (S3_TEX != 0)
        {
            vec2 _1925;
            if (S3_UV == 1)
            {
                _1925 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1925 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1925 = vUv3;
                    }
                    else
                    {
                        _1925 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1945;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1964 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1967 = cos(_1964) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1969 = sin(_1964) * SceneMaterial_1.gStageBump.data[2].x;
                        _1945 = vec4(_1967, _1969, -_1969, _1967);
                    }
                    else
                    {
                        _1945 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1981 = ((_1542.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1983 = _1981.x;
                    float _1986 = _1981.y;
                    _1541 = _1925 + vec2((_1945.x * _1983) + (_1945.z * _1986), (_1945.y * _1983) + (_1945.w * _1986));
                }
                else
                {
                    _1541 = _1925;
                }
            }
            else
            {
                _1541 = _1925;
            }
            _1543 = texture(tex3, _1541);
        }
        else
        {
            _1543 = vec4(1.0);
        }
    }
    else
    {
        _1543 = vec4(1.0);
    }
    if (_1554)
    {
        if (S0_TEX == 2)
        {
            if (_1539.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1566)
    {
        if (S1_TEX == 2)
        {
            if (_1540.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1591)
    {
        if (S2_TEX == 2)
        {
            if (_1542.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1616)
    {
        if (S3_TEX == 2)
        {
            if (_1543.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1544;
    if (_1553)
    {
        _1544 = S0_COLOR_OP != 22;
    }
    else
    {
        _1544 = false;
    }
    vec4 _1995;
    if (_1544)
    {
        vec3 _2044 = clamp(_1539.xyz, vec3(0.0), vec3(1.0));
        vec3 _2012 = _2044 * 12.9200000762939453125;
        vec3 _2016 = (pow(_2044, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2006;
        if (_2044.x <= 0.003130800090730190277099609375)
        {
            _2006 = _2012.x;
        }
        else
        {
            _2006 = _2016.x;
        }
        float _2007;
        if (_2044.y <= 0.003130800090730190277099609375)
        {
            _2007 = _2012.y;
        }
        else
        {
            _2007 = _2016.y;
        }
        float _2008;
        if (_2044.z <= 0.003130800090730190277099609375)
        {
            _2008 = _2012.z;
        }
        else
        {
            _2008 = _2016.z;
        }
        _1995 = vec4(vec3(_2006, _2007, _2008), _1539.w);
    }
    else
    {
        _1995 = _1539;
    }
    bool _2045;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2045 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _2045 = false;
    }
    vec4 _2046;
    if (_2045)
    {
        _2046 = vec4(0.0, 0.0, 0.0, _1995.w);
    }
    else
    {
        _2046 = _1995;
    }
    if (_1553)
    {
        _1544 = S1_COLOR_OP != 22;
    }
    else
    {
        _1544 = false;
    }
    vec4 _2073;
    if (_1544)
    {
        vec3 _2122 = clamp(_1540.xyz, vec3(0.0), vec3(1.0));
        vec3 _2090 = _2122 * 12.9200000762939453125;
        vec3 _2094 = (pow(_2122, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2084;
        if (_2122.x <= 0.003130800090730190277099609375)
        {
            _2084 = _2090.x;
        }
        else
        {
            _2084 = _2094.x;
        }
        float _2085;
        if (_2122.y <= 0.003130800090730190277099609375)
        {
            _2085 = _2090.y;
        }
        else
        {
            _2085 = _2094.y;
        }
        float _2086;
        if (_2122.z <= 0.003130800090730190277099609375)
        {
            _2086 = _2090.z;
        }
        else
        {
            _2086 = _2094.z;
        }
        _2073 = vec4(vec3(_2084, _2085, _2086), _1540.w);
    }
    else
    {
        _2073 = _1540;
    }
    bool _2123;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2123 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2123 = false;
    }
    vec4 _2124;
    if (_2123)
    {
        _2124 = vec4(0.0, 0.0, 0.0, _2073.w);
    }
    else
    {
        _2124 = _2073;
    }
    if (_1553)
    {
        _1544 = S2_COLOR_OP != 22;
    }
    else
    {
        _1544 = false;
    }
    vec4 _2151;
    if (_1544)
    {
        vec3 _2200 = clamp(_1542.xyz, vec3(0.0), vec3(1.0));
        vec3 _2168 = _2200 * 12.9200000762939453125;
        vec3 _2172 = (pow(_2200, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2162;
        if (_2200.x <= 0.003130800090730190277099609375)
        {
            _2162 = _2168.x;
        }
        else
        {
            _2162 = _2172.x;
        }
        float _2163;
        if (_2200.y <= 0.003130800090730190277099609375)
        {
            _2163 = _2168.y;
        }
        else
        {
            _2163 = _2172.y;
        }
        float _2164;
        if (_2200.z <= 0.003130800090730190277099609375)
        {
            _2164 = _2168.z;
        }
        else
        {
            _2164 = _2172.z;
        }
        _2151 = vec4(vec3(_2162, _2163, _2164), _1542.w);
    }
    else
    {
        _2151 = _1542;
    }
    bool _2201;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2201 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2201 = false;
    }
    vec4 _2202;
    if (_2201)
    {
        _2202 = vec4(0.0, 0.0, 0.0, _2151.w);
    }
    else
    {
        _2202 = _2151;
    }
    vec4 _2229;
    if (_1553)
    {
        vec3 _2278 = clamp(_1543.xyz, vec3(0.0), vec3(1.0));
        vec3 _2246 = _2278 * 12.9200000762939453125;
        vec3 _2250 = (pow(_2278, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2240;
        if (_2278.x <= 0.003130800090730190277099609375)
        {
            _2240 = _2246.x;
        }
        else
        {
            _2240 = _2250.x;
        }
        float _2241;
        if (_2278.y <= 0.003130800090730190277099609375)
        {
            _2241 = _2246.y;
        }
        else
        {
            _2241 = _2250.y;
        }
        float _2242;
        if (_2278.z <= 0.003130800090730190277099609375)
        {
            _2242 = _2246.z;
        }
        else
        {
            _2242 = _2250.z;
        }
        _2229 = vec4(vec3(_2240, _2241, _2242), _1543.w);
    }
    else
    {
        _2229 = _1543;
    }
    bool _2279;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2279 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2279 = false;
    }
    vec4 _2280;
    if (_2279)
    {
        _2280 = vec4(0.0, 0.0, 0.0, _2229.w);
    }
    else
    {
        _2280 = _2229;
    }
    if (_1566)
    {
        _1544 = S1_TEX != 0;
    }
    else
    {
        _1544 = false;
    }
    if (_1544)
    {
        _1544 = S1_COLOR_OP != 22;
    }
    else
    {
        _1544 = false;
    }
    if (_1544)
    {
        _1544 = (SceneMaterial_1.gMatFlags.w & 256) != 0;
    }
    else
    {
        _1544 = false;
    }
    vec4 _1545;
    if (_1544)
    {
        vec4 _2308;
        do
        {
            if ((SceneMaterial_1.gMatFlags.w & 256) == 0)
            {
                _2308 = _1540;
                break;
            }
            bool _2320 = _1540.w > 0.5;
            vec3 _2309;
            if (_2320)
            {
                _2309 = vec3(SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w, SceneEnvironment_1.gDialParams.w);
            }
            else
            {
                _2309 = SceneEnvironment_1.gDialTint.xyz * SceneEnvironment_1.gDialParams.z;
            }
            vec3 _2340 = _2309;
            vec3 _2341 = _1540.xyz * _2340;
            float _2347 = max(max(_2341.x, _2341.y), max(_2341.z, 0.001000000047497451305389404296875));
            vec3 _2354 = _2341 * ((0.800000011920928955078125 * (1.0 - exp(_2347 * (-1.25)))) / _2347);
            if (!_2320)
            {
                _2309 = _2354 + (SceneEnvironment_1.gDialTint.xyz * (((SceneEnvironment_1.gDialParams.y * 2.0) * _1540.w) * (1.0 - dot(_2046.xyz, vec3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)))));
            }
            else
            {
                _2309 = _2354;
            }
            _2308 = vec4(_2309 * SceneEnvironment_1.gDialTint.w, _1540.w);
            break;
        } while(false);
        _1545 = _2308;
    }
    else
    {
        _1545 = _2124;
    }
    if (lit)
    {
        _1539 = _1521;
    }
    else
    {
        _1539 = vDiffuse;
    }
    vec4 _2382;
    if (STAGES > 0)
    {
        int _2422 = S0_COLOR_ARG1 & 15;
        vec4 _2419;
        if (_2422 == 0)
        {
            _2419 = _1539;
        }
        else
        {
            if (_2422 == 2)
            {
                _2419 = _2046;
            }
            else
            {
                if (_2422 == 3)
                {
                    _2419 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2419 = _1539;
                }
            }
        }
        int _2439 = S0_COLOR_ARG2 & 15;
        vec4 _2436;
        if (_2439 == 0)
        {
            _2436 = _1539;
        }
        else
        {
            if (_2439 == 2)
            {
                _2436 = _2046;
            }
            else
            {
                if (_2439 == 3)
                {
                    _2436 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2436 = _1539;
                }
            }
        }
        vec4 _2453;
        if (S0_COLOR_OP == 2)
        {
            _2453 = _2419;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2453 = _2436;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2453 = _2419 * _2436;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2453 = (_2419 * _2436) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2453 = _2419 + _2436;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2453 = mix(_2436, _2419, vec4(_2046.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2453 = mix(_2436, _2419, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2453 = mix(_2436, _2419, vec4(_1539.w));
                                    }
                                    else
                                    {
                                        _2453 = _1539;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2505 = S0_ALPHA_ARG1 & 15;
        vec4 _2502;
        if (_2505 == 0)
        {
            _2502 = _1539;
        }
        else
        {
            if (_2505 == 2)
            {
                _2502 = _2046;
            }
            else
            {
                if (_2505 == 3)
                {
                    _2502 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2502 = _1539;
                }
            }
        }
        int _2522 = S0_ALPHA_ARG2 & 15;
        vec4 _2519;
        if (_2522 == 0)
        {
            _2519 = _1539;
        }
        else
        {
            if (_2522 == 2)
            {
                _2519 = _2046;
            }
            else
            {
                if (_2522 == 3)
                {
                    _2519 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2519 = _1539;
                }
            }
        }
        vec4 _2536;
        if (S0_ALPHA_OP == 2)
        {
            _2536 = _2502;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2536 = _2519;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2536 = _2502 * _2519;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2536 = (_2502 * _2519) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2536 = _2502 + _2519;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2536 = mix(_2519, _2502, vec4(_2046.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2536 = mix(_2519, _2502, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2536 = mix(_2519, _2502, vec4(_1539.w));
                                    }
                                    else
                                    {
                                        _2536 = _1539;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2382 = vec4(_2453.xyz, _2536.w);
    }
    else
    {
        _2382 = _1539;
    }
    if (STAGES > 1)
    {
        int _2599 = S1_COLOR_ARG1 & 15;
        vec4 _2596;
        if (_2599 == 0)
        {
            _2596 = _1539;
        }
        else
        {
            if (_2599 == 2)
            {
                _2596 = _1545;
            }
            else
            {
                if (_2599 == 3)
                {
                    _2596 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2596 = _2382;
                }
            }
        }
        int _2616 = S1_COLOR_ARG2 & 15;
        vec4 _2613;
        if (_2616 == 0)
        {
            _2613 = _1539;
        }
        else
        {
            if (_2616 == 2)
            {
                _2613 = _1545;
            }
            else
            {
                if (_2616 == 3)
                {
                    _2613 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2613 = _2382;
                }
            }
        }
        vec4 _2630;
        if (S1_COLOR_OP == 2)
        {
            _2630 = _2596;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2630 = _2613;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2630 = _2596 * _2613;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2630 = (_2596 * _2613) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2630 = _2596 + _2613;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2630 = mix(_2613, _2596, vec4(_1545.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2630 = mix(_2613, _2596, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2630 = mix(_2613, _2596, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _2630 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2682 = S1_ALPHA_ARG1 & 15;
        vec4 _2679;
        if (_2682 == 0)
        {
            _2679 = _1539;
        }
        else
        {
            if (_2682 == 2)
            {
                _2679 = _1545;
            }
            else
            {
                if (_2682 == 3)
                {
                    _2679 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2679 = _2382;
                }
            }
        }
        int _2699 = S1_ALPHA_ARG2 & 15;
        vec4 _2696;
        if (_2699 == 0)
        {
            _2696 = _1539;
        }
        else
        {
            if (_2699 == 2)
            {
                _2696 = _1545;
            }
            else
            {
                if (_2699 == 3)
                {
                    _2696 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2696 = _2382;
                }
            }
        }
        vec4 _2713;
        if (S1_ALPHA_OP == 2)
        {
            _2713 = _2679;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2713 = _2696;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2713 = _2679 * _2696;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2713 = (_2679 * _2696) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2713 = _2679 + _2696;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2713 = mix(_2696, _2679, vec4(_1545.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2713 = mix(_2696, _2679, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2713 = mix(_2696, _2679, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _2713 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2382 = vec4(_2630.xyz, _2713.w);
    }
    if (STAGES > 2)
    {
        int _2776 = S2_COLOR_ARG1 & 15;
        vec4 _2773;
        if (_2776 == 0)
        {
            _2773 = _1539;
        }
        else
        {
            if (_2776 == 2)
            {
                _2773 = _2202;
            }
            else
            {
                if (_2776 == 3)
                {
                    _2773 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2773 = _2382;
                }
            }
        }
        int _2793 = S2_COLOR_ARG2 & 15;
        vec4 _2790;
        if (_2793 == 0)
        {
            _2790 = _1539;
        }
        else
        {
            if (_2793 == 2)
            {
                _2790 = _2202;
            }
            else
            {
                if (_2793 == 3)
                {
                    _2790 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2790 = _2382;
                }
            }
        }
        vec4 _2807;
        if (S2_COLOR_OP == 2)
        {
            _2807 = _2773;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2807 = _2790;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2807 = _2773 * _2790;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2807 = (_2773 * _2790) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2807 = _2773 + _2790;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2807 = mix(_2790, _2773, vec4(_2202.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2807 = mix(_2790, _2773, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2807 = mix(_2790, _2773, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _2807 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2859 = S2_ALPHA_ARG1 & 15;
        vec4 _2856;
        if (_2859 == 0)
        {
            _2856 = _1539;
        }
        else
        {
            if (_2859 == 2)
            {
                _2856 = _2202;
            }
            else
            {
                if (_2859 == 3)
                {
                    _2856 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2856 = _2382;
                }
            }
        }
        int _2876 = S2_ALPHA_ARG2 & 15;
        vec4 _2873;
        if (_2876 == 0)
        {
            _2873 = _1539;
        }
        else
        {
            if (_2876 == 2)
            {
                _2873 = _2202;
            }
            else
            {
                if (_2876 == 3)
                {
                    _2873 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2873 = _2382;
                }
            }
        }
        vec4 _2890;
        if (S2_ALPHA_OP == 2)
        {
            _2890 = _2856;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2890 = _2873;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2890 = _2856 * _2873;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2890 = (_2856 * _2873) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2890 = _2856 + _2873;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2890 = mix(_2873, _2856, vec4(_2202.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2890 = mix(_2873, _2856, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2890 = mix(_2873, _2856, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _2890 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2382 = vec4(_2807.xyz, _2890.w);
    }
    if (STAGES > 3)
    {
        int _2953 = S3_COLOR_ARG1 & 15;
        vec4 _2950;
        if (_2953 == 0)
        {
            _2950 = _1539;
        }
        else
        {
            if (_2953 == 2)
            {
                _2950 = _2280;
            }
            else
            {
                if (_2953 == 3)
                {
                    _2950 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2950 = _2382;
                }
            }
        }
        int _2970 = S3_COLOR_ARG2 & 15;
        vec4 _2967;
        if (_2970 == 0)
        {
            _2967 = _1539;
        }
        else
        {
            if (_2970 == 2)
            {
                _2967 = _2280;
            }
            else
            {
                if (_2970 == 3)
                {
                    _2967 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2967 = _2382;
                }
            }
        }
        vec4 _2984;
        if (S3_COLOR_OP == 2)
        {
            _2984 = _2950;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2984 = _2967;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2984 = _2950 * _2967;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2984 = (_2950 * _2967) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2984 = _2950 + _2967;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2984 = mix(_2967, _2950, vec4(_2280.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2984 = mix(_2967, _2950, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2984 = mix(_2967, _2950, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _2984 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _3036 = S3_ALPHA_ARG1 & 15;
        vec4 _3033;
        if (_3036 == 0)
        {
            _3033 = _1539;
        }
        else
        {
            if (_3036 == 2)
            {
                _3033 = _2280;
            }
            else
            {
                if (_3036 == 3)
                {
                    _3033 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3033 = _2382;
                }
            }
        }
        int _3053 = S3_ALPHA_ARG2 & 15;
        vec4 _3050;
        if (_3053 == 0)
        {
            _3050 = _1539;
        }
        else
        {
            if (_3053 == 2)
            {
                _3050 = _2280;
            }
            else
            {
                if (_3053 == 3)
                {
                    _3050 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _3050 = _2382;
                }
            }
        }
        vec4 _3067;
        if (S3_ALPHA_OP == 2)
        {
            _3067 = _3033;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _3067 = _3050;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _3067 = _3033 * _3050;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _3067 = (_3033 * _3050) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _3067 = _3033 + _3050;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _3067 = mix(_3050, _3033, vec4(_2280.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _3067 = mix(_3050, _3033, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _3067 = mix(_3050, _3033, vec4(_2382.w));
                                    }
                                    else
                                    {
                                        _3067 = _2382;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2382 = vec4(_2984.xyz, _3067.w);
    }
    vec4 _5025 = _2382;
    vec4 _5026 = _2382;
    vec4 _5027 = _2382;
    if (lit)
    {
        vec4 _1745 = vec4(0.0, 0.0, 0.0, _1521.w);
        vec4 _3116;
        if (STAGES > 0)
        {
            int _3156 = S0_COLOR_ARG1 & 15;
            vec4 _3153;
            if (_3156 == 0)
            {
                _3153 = _1745;
            }
            else
            {
                if (_3156 == 2)
                {
                    _3153 = _2046;
                }
                else
                {
                    if (_3156 == 3)
                    {
                        _3153 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3153 = _1745;
                    }
                }
            }
            int _3173 = S0_COLOR_ARG2 & 15;
            vec4 _3170;
            if (_3173 == 0)
            {
                _3170 = _1745;
            }
            else
            {
                if (_3173 == 2)
                {
                    _3170 = _2046;
                }
                else
                {
                    if (_3173 == 3)
                    {
                        _3170 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3170 = _1745;
                    }
                }
            }
            vec4 _3187;
            if (S0_COLOR_OP == 2)
            {
                _3187 = _3153;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3187 = _3170;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3187 = _3153 * _3170;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3187 = (_3153 * _3170) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3187 = _3153 + _3170;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3187 = mix(_3170, _3153, vec4(_2046.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3187 = mix(_3170, _3153, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3187 = mix(_3170, _3153, vec4(_1521.w));
                                        }
                                        else
                                        {
                                            _3187 = _1745;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3239 = S0_ALPHA_ARG1 & 15;
            vec4 _3236;
            if (_3239 == 0)
            {
                _3236 = _1745;
            }
            else
            {
                if (_3239 == 2)
                {
                    _3236 = _2046;
                }
                else
                {
                    if (_3239 == 3)
                    {
                        _3236 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3236 = _1745;
                    }
                }
            }
            int _3256 = S0_ALPHA_ARG2 & 15;
            vec4 _3253;
            if (_3256 == 0)
            {
                _3253 = _1745;
            }
            else
            {
                if (_3256 == 2)
                {
                    _3253 = _2046;
                }
                else
                {
                    if (_3256 == 3)
                    {
                        _3253 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3253 = _1745;
                    }
                }
            }
            vec4 _3270;
            if (S0_ALPHA_OP == 2)
            {
                _3270 = _3236;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3270 = _3253;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3270 = _3236 * _3253;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3270 = (_3236 * _3253) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3270 = _3236 + _3253;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3270 = mix(_3253, _3236, vec4(_2046.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3270 = mix(_3253, _3236, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3270 = mix(_3253, _3236, vec4(_1521.w));
                                        }
                                        else
                                        {
                                            _3270 = _1745;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3116 = vec4(_3187.xyz, _3270.w);
        }
        else
        {
            _3116 = _1745;
        }
        if (STAGES > 1)
        {
            int _3333 = S1_COLOR_ARG1 & 15;
            vec4 _3330;
            if (_3333 == 0)
            {
                _3330 = _1745;
            }
            else
            {
                if (_3333 == 2)
                {
                    _3330 = _1545;
                }
                else
                {
                    if (_3333 == 3)
                    {
                        _3330 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3330 = _3116;
                    }
                }
            }
            int _3350 = S1_COLOR_ARG2 & 15;
            vec4 _3347;
            if (_3350 == 0)
            {
                _3347 = _1745;
            }
            else
            {
                if (_3350 == 2)
                {
                    _3347 = _1545;
                }
                else
                {
                    if (_3350 == 3)
                    {
                        _3347 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3347 = _3116;
                    }
                }
            }
            vec4 _3364;
            if (S1_COLOR_OP == 2)
            {
                _3364 = _3330;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3364 = _3347;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3364 = _3330 * _3347;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3364 = (_3330 * _3347) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3364 = _3330 + _3347;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3364 = mix(_3347, _3330, vec4(_1545.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3364 = mix(_3347, _3330, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3364 = mix(_3347, _3330, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3364 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3416 = S1_ALPHA_ARG1 & 15;
            vec4 _3413;
            if (_3416 == 0)
            {
                _3413 = _1745;
            }
            else
            {
                if (_3416 == 2)
                {
                    _3413 = _1545;
                }
                else
                {
                    if (_3416 == 3)
                    {
                        _3413 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3413 = _3116;
                    }
                }
            }
            int _3433 = S1_ALPHA_ARG2 & 15;
            vec4 _3430;
            if (_3433 == 0)
            {
                _3430 = _1745;
            }
            else
            {
                if (_3433 == 2)
                {
                    _3430 = _1545;
                }
                else
                {
                    if (_3433 == 3)
                    {
                        _3430 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3430 = _3116;
                    }
                }
            }
            vec4 _3447;
            if (S1_ALPHA_OP == 2)
            {
                _3447 = _3413;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3447 = _3430;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3447 = _3413 * _3430;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3447 = (_3413 * _3430) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3447 = _3413 + _3430;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3447 = mix(_3430, _3413, vec4(_1545.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3447 = mix(_3430, _3413, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3447 = mix(_3430, _3413, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3447 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3116 = vec4(_3364.xyz, _3447.w);
        }
        if (STAGES > 2)
        {
            int _3510 = S2_COLOR_ARG1 & 15;
            vec4 _3507;
            if (_3510 == 0)
            {
                _3507 = _1745;
            }
            else
            {
                if (_3510 == 2)
                {
                    _3507 = _2202;
                }
                else
                {
                    if (_3510 == 3)
                    {
                        _3507 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3507 = _3116;
                    }
                }
            }
            int _3527 = S2_COLOR_ARG2 & 15;
            vec4 _3524;
            if (_3527 == 0)
            {
                _3524 = _1745;
            }
            else
            {
                if (_3527 == 2)
                {
                    _3524 = _2202;
                }
                else
                {
                    if (_3527 == 3)
                    {
                        _3524 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3524 = _3116;
                    }
                }
            }
            vec4 _3541;
            if (S2_COLOR_OP == 2)
            {
                _3541 = _3507;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3541 = _3524;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3541 = _3507 * _3524;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3541 = (_3507 * _3524) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3541 = _3507 + _3524;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3541 = mix(_3524, _3507, vec4(_2202.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3541 = mix(_3524, _3507, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3541 = mix(_3524, _3507, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3541 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3593 = S2_ALPHA_ARG1 & 15;
            vec4 _3590;
            if (_3593 == 0)
            {
                _3590 = _1745;
            }
            else
            {
                if (_3593 == 2)
                {
                    _3590 = _2202;
                }
                else
                {
                    if (_3593 == 3)
                    {
                        _3590 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3590 = _3116;
                    }
                }
            }
            int _3610 = S2_ALPHA_ARG2 & 15;
            vec4 _3607;
            if (_3610 == 0)
            {
                _3607 = _1745;
            }
            else
            {
                if (_3610 == 2)
                {
                    _3607 = _2202;
                }
                else
                {
                    if (_3610 == 3)
                    {
                        _3607 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3607 = _3116;
                    }
                }
            }
            vec4 _3624;
            if (S2_ALPHA_OP == 2)
            {
                _3624 = _3590;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3624 = _3607;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3624 = _3590 * _3607;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3624 = (_3590 * _3607) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3624 = _3590 + _3607;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3624 = mix(_3607, _3590, vec4(_2202.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3624 = mix(_3607, _3590, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3624 = mix(_3607, _3590, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3624 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3116 = vec4(_3541.xyz, _3624.w);
        }
        if (STAGES > 3)
        {
            int _3687 = S3_COLOR_ARG1 & 15;
            vec4 _3684;
            if (_3687 == 0)
            {
                _3684 = _1745;
            }
            else
            {
                if (_3687 == 2)
                {
                    _3684 = _2280;
                }
                else
                {
                    if (_3687 == 3)
                    {
                        _3684 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3684 = _3116;
                    }
                }
            }
            int _3704 = S3_COLOR_ARG2 & 15;
            vec4 _3701;
            if (_3704 == 0)
            {
                _3701 = _1745;
            }
            else
            {
                if (_3704 == 2)
                {
                    _3701 = _2280;
                }
                else
                {
                    if (_3704 == 3)
                    {
                        _3701 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3701 = _3116;
                    }
                }
            }
            vec4 _3718;
            if (S3_COLOR_OP == 2)
            {
                _3718 = _3684;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3718 = _3701;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3718 = _3684 * _3701;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3718 = (_3684 * _3701) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3718 = _3684 + _3701;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3718 = mix(_3701, _3684, vec4(_2280.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3718 = mix(_3701, _3684, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3718 = mix(_3701, _3684, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3718 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3770 = S3_ALPHA_ARG1 & 15;
            vec4 _3767;
            if (_3770 == 0)
            {
                _3767 = _1745;
            }
            else
            {
                if (_3770 == 2)
                {
                    _3767 = _2280;
                }
                else
                {
                    if (_3770 == 3)
                    {
                        _3767 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3767 = _3116;
                    }
                }
            }
            int _3787 = S3_ALPHA_ARG2 & 15;
            vec4 _3784;
            if (_3787 == 0)
            {
                _3784 = _1745;
            }
            else
            {
                if (_3787 == 2)
                {
                    _3784 = _2280;
                }
                else
                {
                    if (_3787 == 3)
                    {
                        _3784 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3784 = _3116;
                    }
                }
            }
            vec4 _3801;
            if (S3_ALPHA_OP == 2)
            {
                _3801 = _3767;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3801 = _3784;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3801 = _3767 * _3784;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3801 = (_3767 * _3784) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3801 = _3767 + _3784;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3801 = mix(_3784, _3767, vec4(_2280.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3801 = mix(_3784, _3767, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3801 = mix(_3784, _3767, vec4(_3116.w));
                                        }
                                        else
                                        {
                                            _3801 = _3116;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3116 = vec4(_3718.xyz, _3801.w);
        }
        _5026 = _3116;
        vec4 _3851;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3851 = vec4(clamp(_1521.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1521.w);
                break;
            }
            _3851 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1521.w);
            break;
        } while(false);
        vec4 _3895;
        if (STAGES > 0)
        {
            int _3935 = S0_COLOR_ARG1 & 15;
            vec4 _3932;
            if (_3935 == 0)
            {
                _3932 = _3851;
            }
            else
            {
                if (_3935 == 2)
                {
                    _3932 = _2046;
                }
                else
                {
                    if (_3935 == 3)
                    {
                        _3932 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3932 = _3851;
                    }
                }
            }
            int _3952 = S0_COLOR_ARG2 & 15;
            vec4 _3949;
            if (_3952 == 0)
            {
                _3949 = _3851;
            }
            else
            {
                if (_3952 == 2)
                {
                    _3949 = _2046;
                }
                else
                {
                    if (_3952 == 3)
                    {
                        _3949 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3949 = _3851;
                    }
                }
            }
            vec4 _3966;
            if (S0_COLOR_OP == 2)
            {
                _3966 = _3932;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3966 = _3949;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3966 = _3932 * _3949;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3966 = (_3932 * _3949) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3966 = _3932 + _3949;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3966 = mix(_3949, _3932, vec4(_2046.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3966 = mix(_3949, _3932, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3966 = mix(_3949, _3932, vec4(_3851.w));
                                        }
                                        else
                                        {
                                            _3966 = _3851;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4018 = S0_ALPHA_ARG1 & 15;
            vec4 _4015;
            if (_4018 == 0)
            {
                _4015 = _3851;
            }
            else
            {
                if (_4018 == 2)
                {
                    _4015 = _2046;
                }
                else
                {
                    if (_4018 == 3)
                    {
                        _4015 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4015 = _3851;
                    }
                }
            }
            int _4035 = S0_ALPHA_ARG2 & 15;
            vec4 _4032;
            if (_4035 == 0)
            {
                _4032 = _3851;
            }
            else
            {
                if (_4035 == 2)
                {
                    _4032 = _2046;
                }
                else
                {
                    if (_4035 == 3)
                    {
                        _4032 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4032 = _3851;
                    }
                }
            }
            vec4 _4049;
            if (S0_ALPHA_OP == 2)
            {
                _4049 = _4015;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _4049 = _4032;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _4049 = _4015 * _4032;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _4049 = (_4015 * _4032) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _4049 = _4015 + _4032;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _4049 = mix(_4032, _4015, vec4(_2046.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _4049 = mix(_4032, _4015, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _4049 = mix(_4032, _4015, vec4(_3851.w));
                                        }
                                        else
                                        {
                                            _4049 = _3851;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3895 = vec4(_3966.xyz, _4049.w);
        }
        else
        {
            _3895 = _3851;
        }
        if (STAGES > 1)
        {
            int _4112 = S1_COLOR_ARG1 & 15;
            vec4 _4109;
            if (_4112 == 0)
            {
                _4109 = _3851;
            }
            else
            {
                if (_4112 == 2)
                {
                    _4109 = _1545;
                }
                else
                {
                    if (_4112 == 3)
                    {
                        _4109 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4109 = _3895;
                    }
                }
            }
            int _4129 = S1_COLOR_ARG2 & 15;
            vec4 _4126;
            if (_4129 == 0)
            {
                _4126 = _3851;
            }
            else
            {
                if (_4129 == 2)
                {
                    _4126 = _1545;
                }
                else
                {
                    if (_4129 == 3)
                    {
                        _4126 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4126 = _3895;
                    }
                }
            }
            vec4 _4143;
            if (S1_COLOR_OP == 2)
            {
                _4143 = _4109;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _4143 = _4126;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _4143 = _4109 * _4126;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _4143 = (_4109 * _4126) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _4143 = _4109 + _4126;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _4143 = mix(_4126, _4109, vec4(_1545.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _4143 = mix(_4126, _4109, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _4143 = mix(_4126, _4109, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4143 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4195 = S1_ALPHA_ARG1 & 15;
            vec4 _4192;
            if (_4195 == 0)
            {
                _4192 = _3851;
            }
            else
            {
                if (_4195 == 2)
                {
                    _4192 = _1545;
                }
                else
                {
                    if (_4195 == 3)
                    {
                        _4192 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4192 = _3895;
                    }
                }
            }
            int _4212 = S1_ALPHA_ARG2 & 15;
            vec4 _4209;
            if (_4212 == 0)
            {
                _4209 = _3851;
            }
            else
            {
                if (_4212 == 2)
                {
                    _4209 = _1545;
                }
                else
                {
                    if (_4212 == 3)
                    {
                        _4209 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4209 = _3895;
                    }
                }
            }
            vec4 _4226;
            if (S1_ALPHA_OP == 2)
            {
                _4226 = _4192;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4226 = _4209;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4226 = _4192 * _4209;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4226 = (_4192 * _4209) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4226 = _4192 + _4209;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4226 = mix(_4209, _4192, vec4(_1545.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4226 = mix(_4209, _4192, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4226 = mix(_4209, _4192, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4226 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3895 = vec4(_4143.xyz, _4226.w);
        }
        if (STAGES > 2)
        {
            int _4289 = S2_COLOR_ARG1 & 15;
            vec4 _4286;
            if (_4289 == 0)
            {
                _4286 = _3851;
            }
            else
            {
                if (_4289 == 2)
                {
                    _4286 = _2202;
                }
                else
                {
                    if (_4289 == 3)
                    {
                        _4286 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4286 = _3895;
                    }
                }
            }
            int _4306 = S2_COLOR_ARG2 & 15;
            vec4 _4303;
            if (_4306 == 0)
            {
                _4303 = _3851;
            }
            else
            {
                if (_4306 == 2)
                {
                    _4303 = _2202;
                }
                else
                {
                    if (_4306 == 3)
                    {
                        _4303 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4303 = _3895;
                    }
                }
            }
            vec4 _4320;
            if (S2_COLOR_OP == 2)
            {
                _4320 = _4286;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4320 = _4303;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4320 = _4286 * _4303;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4320 = (_4286 * _4303) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4320 = _4286 + _4303;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4320 = mix(_4303, _4286, vec4(_2202.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4320 = mix(_4303, _4286, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4320 = mix(_4303, _4286, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4320 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4372 = S2_ALPHA_ARG1 & 15;
            vec4 _4369;
            if (_4372 == 0)
            {
                _4369 = _3851;
            }
            else
            {
                if (_4372 == 2)
                {
                    _4369 = _2202;
                }
                else
                {
                    if (_4372 == 3)
                    {
                        _4369 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4369 = _3895;
                    }
                }
            }
            int _4389 = S2_ALPHA_ARG2 & 15;
            vec4 _4386;
            if (_4389 == 0)
            {
                _4386 = _3851;
            }
            else
            {
                if (_4389 == 2)
                {
                    _4386 = _2202;
                }
                else
                {
                    if (_4389 == 3)
                    {
                        _4386 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4386 = _3895;
                    }
                }
            }
            vec4 _4403;
            if (S2_ALPHA_OP == 2)
            {
                _4403 = _4369;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4403 = _4386;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4403 = _4369 * _4386;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4403 = (_4369 * _4386) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4403 = _4369 + _4386;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4403 = mix(_4386, _4369, vec4(_2202.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4403 = mix(_4386, _4369, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4403 = mix(_4386, _4369, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4403 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3895 = vec4(_4320.xyz, _4403.w);
        }
        if (STAGES > 3)
        {
            int _4466 = S3_COLOR_ARG1 & 15;
            vec4 _4463;
            if (_4466 == 0)
            {
                _4463 = _3851;
            }
            else
            {
                if (_4466 == 2)
                {
                    _4463 = _2280;
                }
                else
                {
                    if (_4466 == 3)
                    {
                        _4463 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4463 = _3895;
                    }
                }
            }
            int _4483 = S3_COLOR_ARG2 & 15;
            vec4 _4480;
            if (_4483 == 0)
            {
                _4480 = _3851;
            }
            else
            {
                if (_4483 == 2)
                {
                    _4480 = _2280;
                }
                else
                {
                    if (_4483 == 3)
                    {
                        _4480 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4480 = _3895;
                    }
                }
            }
            vec4 _4497;
            if (S3_COLOR_OP == 2)
            {
                _4497 = _4463;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4497 = _4480;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4497 = _4463 * _4480;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4497 = (_4463 * _4480) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4497 = _4463 + _4480;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4497 = mix(_4480, _4463, vec4(_2280.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4497 = mix(_4480, _4463, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4497 = mix(_4480, _4463, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4497 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4549 = S3_ALPHA_ARG1 & 15;
            vec4 _4546;
            if (_4549 == 0)
            {
                _4546 = _3851;
            }
            else
            {
                if (_4549 == 2)
                {
                    _4546 = _2280;
                }
                else
                {
                    if (_4549 == 3)
                    {
                        _4546 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4546 = _3895;
                    }
                }
            }
            int _4566 = S3_ALPHA_ARG2 & 15;
            vec4 _4563;
            if (_4566 == 0)
            {
                _4563 = _3851;
            }
            else
            {
                if (_4566 == 2)
                {
                    _4563 = _2280;
                }
                else
                {
                    if (_4566 == 3)
                    {
                        _4563 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4563 = _3895;
                    }
                }
            }
            vec4 _4580;
            if (S3_ALPHA_OP == 2)
            {
                _4580 = _4546;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4580 = _4563;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4580 = _4546 * _4563;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4580 = (_4546 * _4563) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4580 = _4546 + _4563;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4580 = mix(_4563, _4546, vec4(_2280.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4580 = mix(_4563, _4546, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4580 = mix(_4563, _4546, vec4(_3895.w));
                                        }
                                        else
                                        {
                                            _4580 = _3895;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3895 = vec4(_4497.xyz, _4580.w);
        }
        _5027 = _3895;
    }
    if (ALPHA_TEST != 0)
    {
        if (_5025.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5032 = _5025;
    vec4 _5033 = _5026;
    vec4 _5034 = _5027;
    vec3 _4629;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4690 = length(vNormal.xyz);
        vec3 _4687;
        if (_4690 > 9.9999999747524270787835121154785e-07)
        {
            _4687 = vNormal.xyz / vec3(_4690);
        }
        else
        {
            _4687 = vec3(0.0, 0.0, -1.0);
        }
        _4629 = _4687;
    }
    else
    {
        vec3 _4683 = dFdx(vView.xyz);
        vec3 _4686 = dFdy(vView.xyz);
        vec3 _4658 = normalize(cross(_4683, _4686));
        vec3 _4652;
        if (dot(_4658, vView.xyz) > 0.0)
        {
            _4652 = -_4658;
        }
        else
        {
            _4652 = _4658;
        }
        float _4665 = length(vNormal.xyz);
        if (_4665 > 9.9999999747524270787835121154785e-07)
        {
            _4652 = vNormal.xyz / vec3(_4665);
        }
        else
        {
            _4652 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4652, _4652) < (-0.89999997615814208984375))
        {
            _4652 = -_4652;
        }
        _4629 = _4652;
    }
    vec3 _4699;
    if (lit)
    {
        vec3 _4790 = clamp(_5032.xyz, vec3(0.0), vec3(1.0));
        vec3 _4796 = abs(_4790);
        vec3 _4798 = _4796 * vec3(0.077399380505084991455078125);
        vec3 _4803 = pow((_4796 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4791;
        if (_4796.x <= 0.040449999272823333740234375)
        {
            _4791 = _4798.x;
        }
        else
        {
            _4791 = _4803.x;
        }
        float _4792;
        if (_4796.y <= 0.040449999272823333740234375)
        {
            _4792 = _4798.y;
        }
        else
        {
            _4792 = _4803.y;
        }
        float _4793;
        if (_4796.z <= 0.040449999272823333740234375)
        {
            _4793 = _4798.z;
        }
        else
        {
            _4793 = _4803.z;
        }
        vec3 _4835 = clamp(_5033.xyz, vec3(0.0), vec3(1.0));
        vec3 _4841 = abs(_4835);
        vec3 _4843 = _4841 * vec3(0.077399380505084991455078125);
        vec3 _4848 = pow((_4841 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4836;
        if (_4841.x <= 0.040449999272823333740234375)
        {
            _4836 = _4843.x;
        }
        else
        {
            _4836 = _4848.x;
        }
        float _4837;
        if (_4841.y <= 0.040449999272823333740234375)
        {
            _4837 = _4843.y;
        }
        else
        {
            _4837 = _4848.y;
        }
        float _4838;
        if (_4841.z <= 0.040449999272823333740234375)
        {
            _4838 = _4843.z;
        }
        else
        {
            _4838 = _4848.z;
        }
        _4699 = max((vec3(ivec3(sign(_4790))) * vec3(_4791, _4792, _4793)) - (vec3(ivec3(sign(_4835))) * vec3(_4836, _4837, _4838)), vec3(0.0));
    }
    else
    {
        _4699 = vec3(0.0);
    }
    bool _4884 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4700;
    if (lit)
    {
        _4700 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4700 = false;
    }
    float _4701;
    if (_4700)
    {
        _4701 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4701 = 0.0;
    }
    if (_4884)
    {
        _4701 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5003 = vec4(_4699, _4701);
    int _4702;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4702 = 3;
        }
        else
        {
            _4702 = 1;
        }
    }
    else
    {
        _4702 = 0;
    }
    vec3 _4906 = _4629 / vec3((abs(_4629.x) + abs(_4629.y)) + abs(_4629.z));
    vec2 _4892;
    if (_4906.z < 0.0)
    {
        float _4893;
        if (_4906.x >= 0.0)
        {
            _4893 = 1.0;
        }
        else
        {
            _4893 = -1.0;
        }
        float _4894;
        if (_4906.y >= 0.0)
        {
            _4894 = 1.0;
        }
        else
        {
            _4894 = -1.0;
        }
        _4892 = (vec2(1.0) - abs(_4906.yx)) * vec2(_4893, _4894);
    }
    else
    {
        _4892 = _4906.xy;
    }
    if (lit)
    {
        int _4764 = _4702;
        if (_4884)
        {
            _4702 = 1024;
        }
        else
        {
            _4702 = 0;
        }
        _4701 = float((_4764 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4702);
    }
    else
    {
        _4701 = 0.0;
    }
    vec4 _5004 = vec4((_4892 * 0.5) + vec2(0.5), clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _4701);
    float _4935;
    if (vView.w != 0.0)
    {
        _4935 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _4935 = 1.0;
    }
    vec4 _5005 = vec4(SceneEnvironment_1.gFogColor.xyz, _4935);
    vec3 _4960 = clamp(_5034.xyz, vec3(0.0), vec3(1.0));
    vec3 _4966 = abs(_4960);
    vec3 _4968 = _4966 * vec3(0.077399380505084991455078125);
    vec3 _4973 = pow((_4966 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _4961;
    if (_4966.x <= 0.040449999272823333740234375)
    {
        _4961 = _4968.x;
    }
    else
    {
        _4961 = _4973.x;
    }
    float _4962;
    if (_4966.y <= 0.040449999272823333740234375)
    {
        _4962 = _4968.y;
    }
    else
    {
        _4962 = _4973.y;
    }
    float _4963;
    if (_4966.z <= 0.040449999272823333740234375)
    {
        _4963 = _4968.z;
    }
    else
    {
        _4963 = _4973.z;
    }
    rhi_FragColor = _5003;
    rhi_FragColor1 = _5004;
    rhi_FragColor2 = _5005;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_4960))) * vec3(_4961, _4962, _4963), 1.0);
}

