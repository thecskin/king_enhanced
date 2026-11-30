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
    vec4 _1377;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1377 = vDiffuse;
    }
    else
    {
        _1377 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1408 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1409 = STAGES > 0;
    vec4 _1395;
    if (_1409)
    {
        if (S0_TEX != 0)
        {
            vec2 _1593;
            if (S0_UV == 1)
            {
                _1593 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1593 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1593 = vUv3;
                    }
                    else
                    {
                        _1593 = vUv0;
                    }
                }
            }
            _1395 = texture(tex0, _1593);
        }
        else
        {
            _1395 = vec4(1.0);
        }
    }
    else
    {
        _1395 = vec4(1.0);
    }
    bool _1421 = STAGES > 1;
    vec4 _1396;
    vec2 _1397;
    if (_1421)
    {
        if (S1_TEX != 0)
        {
            vec2 _1613;
            if (S1_UV == 1)
            {
                _1613 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1613 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1613 = vUv3;
                    }
                    else
                    {
                        _1613 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1633;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1652 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1655 = cos(_1652) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1657 = sin(_1652) * SceneMaterial_1.gStageBump.data[0].x;
                        _1633 = vec4(_1655, _1657, -_1657, _1655);
                    }
                    else
                    {
                        _1633 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1669 = ((_1395.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1671 = _1669.x;
                    float _1674 = _1669.y;
                    _1397 = _1613 + vec2((_1633.x * _1671) + (_1633.z * _1674), (_1633.y * _1671) + (_1633.w * _1674));
                }
                else
                {
                    _1397 = _1613;
                }
            }
            else
            {
                _1397 = _1613;
            }
            _1396 = texture(tex1, _1397);
        }
        else
        {
            _1396 = vec4(1.0);
        }
    }
    else
    {
        _1396 = vec4(1.0);
    }
    bool _1446 = STAGES > 2;
    vec4 _1398;
    if (_1446)
    {
        if (S2_TEX != 0)
        {
            vec2 _1683;
            if (S2_UV == 1)
            {
                _1683 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1683 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1683 = vUv3;
                    }
                    else
                    {
                        _1683 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1703;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1722 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1725 = cos(_1722) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1727 = sin(_1722) * SceneMaterial_1.gStageBump.data[1].x;
                        _1703 = vec4(_1725, _1727, -_1727, _1725);
                    }
                    else
                    {
                        _1703 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1739 = ((_1396.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1741 = _1739.x;
                    float _1744 = _1739.y;
                    _1397 = _1683 + vec2((_1703.x * _1741) + (_1703.z * _1744), (_1703.y * _1741) + (_1703.w * _1744));
                }
                else
                {
                    _1397 = _1683;
                }
            }
            else
            {
                _1397 = _1683;
            }
            _1398 = texture(tex2, _1397);
        }
        else
        {
            _1398 = vec4(1.0);
        }
    }
    else
    {
        _1398 = vec4(1.0);
    }
    bool _1471 = STAGES > 3;
    vec4 _1399;
    if (_1471)
    {
        if (S3_TEX != 0)
        {
            vec2 _1753;
            if (S3_UV == 1)
            {
                _1753 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1753 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1753 = vUv3;
                    }
                    else
                    {
                        _1753 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1773;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1792 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1795 = cos(_1792) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1797 = sin(_1792) * SceneMaterial_1.gStageBump.data[2].x;
                        _1773 = vec4(_1795, _1797, -_1797, _1795);
                    }
                    else
                    {
                        _1773 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1809 = ((_1398.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1811 = _1809.x;
                    float _1814 = _1809.y;
                    _1397 = _1753 + vec2((_1773.x * _1811) + (_1773.z * _1814), (_1773.y * _1811) + (_1773.w * _1814));
                }
                else
                {
                    _1397 = _1753;
                }
            }
            else
            {
                _1397 = _1753;
            }
            _1399 = texture(tex3, _1397);
        }
        else
        {
            _1399 = vec4(1.0);
        }
    }
    else
    {
        _1399 = vec4(1.0);
    }
    if (_1409)
    {
        if (S0_TEX == 2)
        {
            if (_1395.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1421)
    {
        if (S1_TEX == 2)
        {
            if (_1396.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1446)
    {
        if (S2_TEX == 2)
        {
            if (_1398.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1471)
    {
        if (S3_TEX == 2)
        {
            if (_1399.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1400;
    if (_1408)
    {
        _1400 = S0_COLOR_OP != 22;
    }
    else
    {
        _1400 = false;
    }
    vec4 _1823;
    if (_1400)
    {
        vec3 _1872 = clamp(_1395.xyz, vec3(0.0), vec3(1.0));
        vec3 _1840 = _1872 * 12.9200000762939453125;
        vec3 _1844 = (pow(_1872, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1834;
        if (_1872.x <= 0.003130800090730190277099609375)
        {
            _1834 = _1840.x;
        }
        else
        {
            _1834 = _1844.x;
        }
        float _1835;
        if (_1872.y <= 0.003130800090730190277099609375)
        {
            _1835 = _1840.y;
        }
        else
        {
            _1835 = _1844.y;
        }
        float _1836;
        if (_1872.z <= 0.003130800090730190277099609375)
        {
            _1836 = _1840.z;
        }
        else
        {
            _1836 = _1844.z;
        }
        _1823 = vec4(vec3(_1834, _1835, _1836), _1395.w);
    }
    else
    {
        _1823 = _1395;
    }
    bool _1873;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1873 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _1873 = false;
    }
    vec4 _1874;
    if (_1873)
    {
        _1874 = vec4(0.0, 0.0, 0.0, _1823.w);
    }
    else
    {
        _1874 = _1823;
    }
    if (_1408)
    {
        _1400 = S1_COLOR_OP != 22;
    }
    else
    {
        _1400 = false;
    }
    vec4 _1901;
    if (_1400)
    {
        vec3 _1950 = clamp(_1396.xyz, vec3(0.0), vec3(1.0));
        vec3 _1918 = _1950 * 12.9200000762939453125;
        vec3 _1922 = (pow(_1950, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1912;
        if (_1950.x <= 0.003130800090730190277099609375)
        {
            _1912 = _1918.x;
        }
        else
        {
            _1912 = _1922.x;
        }
        float _1913;
        if (_1950.y <= 0.003130800090730190277099609375)
        {
            _1913 = _1918.y;
        }
        else
        {
            _1913 = _1922.y;
        }
        float _1914;
        if (_1950.z <= 0.003130800090730190277099609375)
        {
            _1914 = _1918.z;
        }
        else
        {
            _1914 = _1922.z;
        }
        _1901 = vec4(vec3(_1912, _1913, _1914), _1396.w);
    }
    else
    {
        _1901 = _1396;
    }
    bool _1951;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1951 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _1951 = false;
    }
    vec4 _1952;
    if (_1951)
    {
        _1952 = vec4(0.0, 0.0, 0.0, _1901.w);
    }
    else
    {
        _1952 = _1901;
    }
    if (_1408)
    {
        _1400 = S2_COLOR_OP != 22;
    }
    else
    {
        _1400 = false;
    }
    vec4 _1979;
    if (_1400)
    {
        vec3 _2028 = clamp(_1398.xyz, vec3(0.0), vec3(1.0));
        vec3 _1996 = _2028 * 12.9200000762939453125;
        vec3 _2000 = (pow(_2028, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1990;
        if (_2028.x <= 0.003130800090730190277099609375)
        {
            _1990 = _1996.x;
        }
        else
        {
            _1990 = _2000.x;
        }
        float _1991;
        if (_2028.y <= 0.003130800090730190277099609375)
        {
            _1991 = _1996.y;
        }
        else
        {
            _1991 = _2000.y;
        }
        float _1992;
        if (_2028.z <= 0.003130800090730190277099609375)
        {
            _1992 = _1996.z;
        }
        else
        {
            _1992 = _2000.z;
        }
        _1979 = vec4(vec3(_1990, _1991, _1992), _1398.w);
    }
    else
    {
        _1979 = _1398;
    }
    bool _2029;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2029 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2029 = false;
    }
    vec4 _2030;
    if (_2029)
    {
        _2030 = vec4(0.0, 0.0, 0.0, _1979.w);
    }
    else
    {
        _2030 = _1979;
    }
    vec4 _2057;
    if (_1408)
    {
        vec3 _2106 = clamp(_1399.xyz, vec3(0.0), vec3(1.0));
        vec3 _2074 = _2106 * 12.9200000762939453125;
        vec3 _2078 = (pow(_2106, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2068;
        if (_2106.x <= 0.003130800090730190277099609375)
        {
            _2068 = _2074.x;
        }
        else
        {
            _2068 = _2078.x;
        }
        float _2069;
        if (_2106.y <= 0.003130800090730190277099609375)
        {
            _2069 = _2074.y;
        }
        else
        {
            _2069 = _2078.y;
        }
        float _2070;
        if (_2106.z <= 0.003130800090730190277099609375)
        {
            _2070 = _2074.z;
        }
        else
        {
            _2070 = _2078.z;
        }
        _2057 = vec4(vec3(_2068, _2069, _2070), _1399.w);
    }
    else
    {
        _2057 = _1399;
    }
    bool _2107;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2107 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2107 = false;
    }
    vec4 _2108;
    if (_2107)
    {
        _2108 = vec4(0.0, 0.0, 0.0, _2057.w);
    }
    else
    {
        _2108 = _2057;
    }
    if (lit)
    {
        _1395 = _1377;
    }
    else
    {
        _1395 = vDiffuse;
    }
    vec4 _2135;
    if (STAGES > 0)
    {
        int _2175 = S0_COLOR_ARG1 & 15;
        vec4 _2172;
        if (_2175 == 0)
        {
            _2172 = _1395;
        }
        else
        {
            if (_2175 == 2)
            {
                _2172 = _1874;
            }
            else
            {
                if (_2175 == 3)
                {
                    _2172 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2172 = _1395;
                }
            }
        }
        int _2192 = S0_COLOR_ARG2 & 15;
        vec4 _2189;
        if (_2192 == 0)
        {
            _2189 = _1395;
        }
        else
        {
            if (_2192 == 2)
            {
                _2189 = _1874;
            }
            else
            {
                if (_2192 == 3)
                {
                    _2189 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2189 = _1395;
                }
            }
        }
        vec4 _2206;
        if (S0_COLOR_OP == 2)
        {
            _2206 = _2172;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2206 = _2189;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2206 = _2172 * _2189;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2206 = (_2172 * _2189) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2206 = _2172 + _2189;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2206 = mix(_2189, _2172, vec4(_1874.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2206 = mix(_2189, _2172, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2206 = mix(_2189, _2172, vec4(_1395.w));
                                    }
                                    else
                                    {
                                        _2206 = _1395;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2258 = S0_ALPHA_ARG1 & 15;
        vec4 _2255;
        if (_2258 == 0)
        {
            _2255 = _1395;
        }
        else
        {
            if (_2258 == 2)
            {
                _2255 = _1874;
            }
            else
            {
                if (_2258 == 3)
                {
                    _2255 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2255 = _1395;
                }
            }
        }
        int _2275 = S0_ALPHA_ARG2 & 15;
        vec4 _2272;
        if (_2275 == 0)
        {
            _2272 = _1395;
        }
        else
        {
            if (_2275 == 2)
            {
                _2272 = _1874;
            }
            else
            {
                if (_2275 == 3)
                {
                    _2272 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2272 = _1395;
                }
            }
        }
        vec4 _2289;
        if (S0_ALPHA_OP == 2)
        {
            _2289 = _2255;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2289 = _2272;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2289 = _2255 * _2272;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2289 = (_2255 * _2272) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2289 = _2255 + _2272;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2289 = mix(_2272, _2255, vec4(_1874.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2289 = mix(_2272, _2255, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2289 = mix(_2272, _2255, vec4(_1395.w));
                                    }
                                    else
                                    {
                                        _2289 = _1395;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2135 = vec4(_2206.xyz, _2289.w);
    }
    else
    {
        _2135 = _1395;
    }
    if (STAGES > 1)
    {
        int _2352 = S1_COLOR_ARG1 & 15;
        vec4 _2349;
        if (_2352 == 0)
        {
            _2349 = _1395;
        }
        else
        {
            if (_2352 == 2)
            {
                _2349 = _1952;
            }
            else
            {
                if (_2352 == 3)
                {
                    _2349 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2349 = _2135;
                }
            }
        }
        int _2369 = S1_COLOR_ARG2 & 15;
        vec4 _2366;
        if (_2369 == 0)
        {
            _2366 = _1395;
        }
        else
        {
            if (_2369 == 2)
            {
                _2366 = _1952;
            }
            else
            {
                if (_2369 == 3)
                {
                    _2366 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2366 = _2135;
                }
            }
        }
        vec4 _2383;
        if (S1_COLOR_OP == 2)
        {
            _2383 = _2349;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2383 = _2366;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2383 = _2349 * _2366;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2383 = (_2349 * _2366) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2383 = _2349 + _2366;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2383 = mix(_2366, _2349, vec4(_1952.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2383 = mix(_2366, _2349, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2383 = mix(_2366, _2349, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2383 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2435 = S1_ALPHA_ARG1 & 15;
        vec4 _2432;
        if (_2435 == 0)
        {
            _2432 = _1395;
        }
        else
        {
            if (_2435 == 2)
            {
                _2432 = _1952;
            }
            else
            {
                if (_2435 == 3)
                {
                    _2432 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2432 = _2135;
                }
            }
        }
        int _2452 = S1_ALPHA_ARG2 & 15;
        vec4 _2449;
        if (_2452 == 0)
        {
            _2449 = _1395;
        }
        else
        {
            if (_2452 == 2)
            {
                _2449 = _1952;
            }
            else
            {
                if (_2452 == 3)
                {
                    _2449 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2449 = _2135;
                }
            }
        }
        vec4 _2466;
        if (S1_ALPHA_OP == 2)
        {
            _2466 = _2432;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2466 = _2449;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2466 = _2432 * _2449;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2466 = (_2432 * _2449) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2466 = _2432 + _2449;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2466 = mix(_2449, _2432, vec4(_1952.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2466 = mix(_2449, _2432, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2466 = mix(_2449, _2432, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2466 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2135 = vec4(_2383.xyz, _2466.w);
    }
    if (STAGES > 2)
    {
        int _2529 = S2_COLOR_ARG1 & 15;
        vec4 _2526;
        if (_2529 == 0)
        {
            _2526 = _1395;
        }
        else
        {
            if (_2529 == 2)
            {
                _2526 = _2030;
            }
            else
            {
                if (_2529 == 3)
                {
                    _2526 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2526 = _2135;
                }
            }
        }
        int _2546 = S2_COLOR_ARG2 & 15;
        vec4 _2543;
        if (_2546 == 0)
        {
            _2543 = _1395;
        }
        else
        {
            if (_2546 == 2)
            {
                _2543 = _2030;
            }
            else
            {
                if (_2546 == 3)
                {
                    _2543 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2543 = _2135;
                }
            }
        }
        vec4 _2560;
        if (S2_COLOR_OP == 2)
        {
            _2560 = _2526;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2560 = _2543;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2560 = _2526 * _2543;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2560 = (_2526 * _2543) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2560 = _2526 + _2543;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2560 = mix(_2543, _2526, vec4(_2030.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2560 = mix(_2543, _2526, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2560 = mix(_2543, _2526, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2560 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2612 = S2_ALPHA_ARG1 & 15;
        vec4 _2609;
        if (_2612 == 0)
        {
            _2609 = _1395;
        }
        else
        {
            if (_2612 == 2)
            {
                _2609 = _2030;
            }
            else
            {
                if (_2612 == 3)
                {
                    _2609 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2609 = _2135;
                }
            }
        }
        int _2629 = S2_ALPHA_ARG2 & 15;
        vec4 _2626;
        if (_2629 == 0)
        {
            _2626 = _1395;
        }
        else
        {
            if (_2629 == 2)
            {
                _2626 = _2030;
            }
            else
            {
                if (_2629 == 3)
                {
                    _2626 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2626 = _2135;
                }
            }
        }
        vec4 _2643;
        if (S2_ALPHA_OP == 2)
        {
            _2643 = _2609;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2643 = _2626;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2643 = _2609 * _2626;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2643 = (_2609 * _2626) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2643 = _2609 + _2626;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2643 = mix(_2626, _2609, vec4(_2030.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2643 = mix(_2626, _2609, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2643 = mix(_2626, _2609, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2643 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2135 = vec4(_2560.xyz, _2643.w);
    }
    if (STAGES > 3)
    {
        int _2706 = S3_COLOR_ARG1 & 15;
        vec4 _2703;
        if (_2706 == 0)
        {
            _2703 = _1395;
        }
        else
        {
            if (_2706 == 2)
            {
                _2703 = _2108;
            }
            else
            {
                if (_2706 == 3)
                {
                    _2703 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2703 = _2135;
                }
            }
        }
        int _2723 = S3_COLOR_ARG2 & 15;
        vec4 _2720;
        if (_2723 == 0)
        {
            _2720 = _1395;
        }
        else
        {
            if (_2723 == 2)
            {
                _2720 = _2108;
            }
            else
            {
                if (_2723 == 3)
                {
                    _2720 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2720 = _2135;
                }
            }
        }
        vec4 _2737;
        if (S3_COLOR_OP == 2)
        {
            _2737 = _2703;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2737 = _2720;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2737 = _2703 * _2720;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2737 = (_2703 * _2720) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2737 = _2703 + _2720;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2737 = mix(_2720, _2703, vec4(_2108.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2737 = mix(_2720, _2703, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2737 = mix(_2720, _2703, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2737 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2789 = S3_ALPHA_ARG1 & 15;
        vec4 _2786;
        if (_2789 == 0)
        {
            _2786 = _1395;
        }
        else
        {
            if (_2789 == 2)
            {
                _2786 = _2108;
            }
            else
            {
                if (_2789 == 3)
                {
                    _2786 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2786 = _2135;
                }
            }
        }
        int _2806 = S3_ALPHA_ARG2 & 15;
        vec4 _2803;
        if (_2806 == 0)
        {
            _2803 = _1395;
        }
        else
        {
            if (_2806 == 2)
            {
                _2803 = _2108;
            }
            else
            {
                if (_2806 == 3)
                {
                    _2803 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2803 = _2135;
                }
            }
        }
        vec4 _2820;
        if (S3_ALPHA_OP == 2)
        {
            _2820 = _2786;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2820 = _2803;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2820 = _2786 * _2803;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2820 = (_2786 * _2803) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2820 = _2786 + _2803;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2820 = mix(_2803, _2786, vec4(_2108.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2820 = mix(_2803, _2786, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2820 = mix(_2803, _2786, vec4(_2135.w));
                                    }
                                    else
                                    {
                                        _2820 = _2135;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2135 = vec4(_2737.xyz, _2820.w);
    }
    vec4 _4778 = _2135;
    vec4 _4779 = _2135;
    vec4 _4780 = _2135;
    if (lit)
    {
        vec4 _1575 = vec4(0.0, 0.0, 0.0, _1377.w);
        vec4 _2869;
        if (STAGES > 0)
        {
            int _2909 = S0_COLOR_ARG1 & 15;
            vec4 _2906;
            if (_2909 == 0)
            {
                _2906 = _1575;
            }
            else
            {
                if (_2909 == 2)
                {
                    _2906 = _1874;
                }
                else
                {
                    if (_2909 == 3)
                    {
                        _2906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2906 = _1575;
                    }
                }
            }
            int _2926 = S0_COLOR_ARG2 & 15;
            vec4 _2923;
            if (_2926 == 0)
            {
                _2923 = _1575;
            }
            else
            {
                if (_2926 == 2)
                {
                    _2923 = _1874;
                }
                else
                {
                    if (_2926 == 3)
                    {
                        _2923 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2923 = _1575;
                    }
                }
            }
            vec4 _2940;
            if (S0_COLOR_OP == 2)
            {
                _2940 = _2906;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _2940 = _2923;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _2940 = _2906 * _2923;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _2940 = (_2906 * _2923) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _2940 = _2906 + _2923;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _2940 = mix(_2923, _2906, vec4(_1874.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _2940 = mix(_2923, _2906, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _2940 = mix(_2923, _2906, vec4(_1377.w));
                                        }
                                        else
                                        {
                                            _2940 = _1575;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _2992 = S0_ALPHA_ARG1 & 15;
            vec4 _2989;
            if (_2992 == 0)
            {
                _2989 = _1575;
            }
            else
            {
                if (_2992 == 2)
                {
                    _2989 = _1874;
                }
                else
                {
                    if (_2992 == 3)
                    {
                        _2989 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2989 = _1575;
                    }
                }
            }
            int _3009 = S0_ALPHA_ARG2 & 15;
            vec4 _3006;
            if (_3009 == 0)
            {
                _3006 = _1575;
            }
            else
            {
                if (_3009 == 2)
                {
                    _3006 = _1874;
                }
                else
                {
                    if (_3009 == 3)
                    {
                        _3006 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3006 = _1575;
                    }
                }
            }
            vec4 _3023;
            if (S0_ALPHA_OP == 2)
            {
                _3023 = _2989;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3023 = _3006;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3023 = _2989 * _3006;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3023 = (_2989 * _3006) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3023 = _2989 + _3006;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3023 = mix(_3006, _2989, vec4(_1874.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3023 = mix(_3006, _2989, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3023 = mix(_3006, _2989, vec4(_1377.w));
                                        }
                                        else
                                        {
                                            _3023 = _1575;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2869 = vec4(_2940.xyz, _3023.w);
        }
        else
        {
            _2869 = _1575;
        }
        if (STAGES > 1)
        {
            int _3086 = S1_COLOR_ARG1 & 15;
            vec4 _3083;
            if (_3086 == 0)
            {
                _3083 = _1575;
            }
            else
            {
                if (_3086 == 2)
                {
                    _3083 = _1952;
                }
                else
                {
                    if (_3086 == 3)
                    {
                        _3083 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3083 = _2869;
                    }
                }
            }
            int _3103 = S1_COLOR_ARG2 & 15;
            vec4 _3100;
            if (_3103 == 0)
            {
                _3100 = _1575;
            }
            else
            {
                if (_3103 == 2)
                {
                    _3100 = _1952;
                }
                else
                {
                    if (_3103 == 3)
                    {
                        _3100 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3100 = _2869;
                    }
                }
            }
            vec4 _3117;
            if (S1_COLOR_OP == 2)
            {
                _3117 = _3083;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3117 = _3100;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3117 = _3083 * _3100;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3117 = (_3083 * _3100) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3117 = _3083 + _3100;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3117 = mix(_3100, _3083, vec4(_1952.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3117 = mix(_3100, _3083, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3117 = mix(_3100, _3083, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3117 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3169 = S1_ALPHA_ARG1 & 15;
            vec4 _3166;
            if (_3169 == 0)
            {
                _3166 = _1575;
            }
            else
            {
                if (_3169 == 2)
                {
                    _3166 = _1952;
                }
                else
                {
                    if (_3169 == 3)
                    {
                        _3166 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3166 = _2869;
                    }
                }
            }
            int _3186 = S1_ALPHA_ARG2 & 15;
            vec4 _3183;
            if (_3186 == 0)
            {
                _3183 = _1575;
            }
            else
            {
                if (_3186 == 2)
                {
                    _3183 = _1952;
                }
                else
                {
                    if (_3186 == 3)
                    {
                        _3183 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3183 = _2869;
                    }
                }
            }
            vec4 _3200;
            if (S1_ALPHA_OP == 2)
            {
                _3200 = _3166;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3200 = _3183;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3200 = _3166 * _3183;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3200 = (_3166 * _3183) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3200 = _3166 + _3183;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3200 = mix(_3183, _3166, vec4(_1952.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3200 = mix(_3183, _3166, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3200 = mix(_3183, _3166, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3200 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2869 = vec4(_3117.xyz, _3200.w);
        }
        if (STAGES > 2)
        {
            int _3263 = S2_COLOR_ARG1 & 15;
            vec4 _3260;
            if (_3263 == 0)
            {
                _3260 = _1575;
            }
            else
            {
                if (_3263 == 2)
                {
                    _3260 = _2030;
                }
                else
                {
                    if (_3263 == 3)
                    {
                        _3260 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3260 = _2869;
                    }
                }
            }
            int _3280 = S2_COLOR_ARG2 & 15;
            vec4 _3277;
            if (_3280 == 0)
            {
                _3277 = _1575;
            }
            else
            {
                if (_3280 == 2)
                {
                    _3277 = _2030;
                }
                else
                {
                    if (_3280 == 3)
                    {
                        _3277 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3277 = _2869;
                    }
                }
            }
            vec4 _3294;
            if (S2_COLOR_OP == 2)
            {
                _3294 = _3260;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3294 = _3277;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3294 = _3260 * _3277;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3294 = (_3260 * _3277) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3294 = _3260 + _3277;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3294 = mix(_3277, _3260, vec4(_2030.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3294 = mix(_3277, _3260, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3294 = mix(_3277, _3260, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3294 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3346 = S2_ALPHA_ARG1 & 15;
            vec4 _3343;
            if (_3346 == 0)
            {
                _3343 = _1575;
            }
            else
            {
                if (_3346 == 2)
                {
                    _3343 = _2030;
                }
                else
                {
                    if (_3346 == 3)
                    {
                        _3343 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3343 = _2869;
                    }
                }
            }
            int _3363 = S2_ALPHA_ARG2 & 15;
            vec4 _3360;
            if (_3363 == 0)
            {
                _3360 = _1575;
            }
            else
            {
                if (_3363 == 2)
                {
                    _3360 = _2030;
                }
                else
                {
                    if (_3363 == 3)
                    {
                        _3360 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3360 = _2869;
                    }
                }
            }
            vec4 _3377;
            if (S2_ALPHA_OP == 2)
            {
                _3377 = _3343;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3377 = _3360;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3377 = _3343 * _3360;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3377 = (_3343 * _3360) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3377 = _3343 + _3360;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3377 = mix(_3360, _3343, vec4(_2030.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3377 = mix(_3360, _3343, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3377 = mix(_3360, _3343, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3377 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2869 = vec4(_3294.xyz, _3377.w);
        }
        if (STAGES > 3)
        {
            int _3440 = S3_COLOR_ARG1 & 15;
            vec4 _3437;
            if (_3440 == 0)
            {
                _3437 = _1575;
            }
            else
            {
                if (_3440 == 2)
                {
                    _3437 = _2108;
                }
                else
                {
                    if (_3440 == 3)
                    {
                        _3437 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3437 = _2869;
                    }
                }
            }
            int _3457 = S3_COLOR_ARG2 & 15;
            vec4 _3454;
            if (_3457 == 0)
            {
                _3454 = _1575;
            }
            else
            {
                if (_3457 == 2)
                {
                    _3454 = _2108;
                }
                else
                {
                    if (_3457 == 3)
                    {
                        _3454 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3454 = _2869;
                    }
                }
            }
            vec4 _3471;
            if (S3_COLOR_OP == 2)
            {
                _3471 = _3437;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3471 = _3454;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3471 = _3437 * _3454;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3471 = (_3437 * _3454) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3471 = _3437 + _3454;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3471 = mix(_3454, _3437, vec4(_2108.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3471 = mix(_3454, _3437, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3471 = mix(_3454, _3437, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3471 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3523 = S3_ALPHA_ARG1 & 15;
            vec4 _3520;
            if (_3523 == 0)
            {
                _3520 = _1575;
            }
            else
            {
                if (_3523 == 2)
                {
                    _3520 = _2108;
                }
                else
                {
                    if (_3523 == 3)
                    {
                        _3520 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3520 = _2869;
                    }
                }
            }
            int _3540 = S3_ALPHA_ARG2 & 15;
            vec4 _3537;
            if (_3540 == 0)
            {
                _3537 = _1575;
            }
            else
            {
                if (_3540 == 2)
                {
                    _3537 = _2108;
                }
                else
                {
                    if (_3540 == 3)
                    {
                        _3537 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3537 = _2869;
                    }
                }
            }
            vec4 _3554;
            if (S3_ALPHA_OP == 2)
            {
                _3554 = _3520;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3554 = _3537;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3554 = _3520 * _3537;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3554 = (_3520 * _3537) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3554 = _3520 + _3537;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3554 = mix(_3537, _3520, vec4(_2108.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3554 = mix(_3537, _3520, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3554 = mix(_3537, _3520, vec4(_2869.w));
                                        }
                                        else
                                        {
                                            _3554 = _2869;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2869 = vec4(_3471.xyz, _3554.w);
        }
        _4779 = _2869;
        vec4 _3604;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3604 = vec4(clamp(_1377.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1377.w);
                break;
            }
            _3604 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1377.w);
            break;
        } while(false);
        vec4 _3648;
        if (STAGES > 0)
        {
            int _3688 = S0_COLOR_ARG1 & 15;
            vec4 _3685;
            if (_3688 == 0)
            {
                _3685 = _3604;
            }
            else
            {
                if (_3688 == 2)
                {
                    _3685 = _1874;
                }
                else
                {
                    if (_3688 == 3)
                    {
                        _3685 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3685 = _3604;
                    }
                }
            }
            int _3705 = S0_COLOR_ARG2 & 15;
            vec4 _3702;
            if (_3705 == 0)
            {
                _3702 = _3604;
            }
            else
            {
                if (_3705 == 2)
                {
                    _3702 = _1874;
                }
                else
                {
                    if (_3705 == 3)
                    {
                        _3702 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3702 = _3604;
                    }
                }
            }
            vec4 _3719;
            if (S0_COLOR_OP == 2)
            {
                _3719 = _3685;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3719 = _3702;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3719 = _3685 * _3702;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3719 = (_3685 * _3702) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3719 = _3685 + _3702;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3719 = mix(_3702, _3685, vec4(_1874.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3719 = mix(_3702, _3685, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3719 = mix(_3702, _3685, vec4(_3604.w));
                                        }
                                        else
                                        {
                                            _3719 = _3604;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3771 = S0_ALPHA_ARG1 & 15;
            vec4 _3768;
            if (_3771 == 0)
            {
                _3768 = _3604;
            }
            else
            {
                if (_3771 == 2)
                {
                    _3768 = _1874;
                }
                else
                {
                    if (_3771 == 3)
                    {
                        _3768 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3768 = _3604;
                    }
                }
            }
            int _3788 = S0_ALPHA_ARG2 & 15;
            vec4 _3785;
            if (_3788 == 0)
            {
                _3785 = _3604;
            }
            else
            {
                if (_3788 == 2)
                {
                    _3785 = _1874;
                }
                else
                {
                    if (_3788 == 3)
                    {
                        _3785 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3785 = _3604;
                    }
                }
            }
            vec4 _3802;
            if (S0_ALPHA_OP == 2)
            {
                _3802 = _3768;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3802 = _3785;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3802 = _3768 * _3785;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3802 = (_3768 * _3785) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3802 = _3768 + _3785;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3802 = mix(_3785, _3768, vec4(_1874.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3802 = mix(_3785, _3768, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3802 = mix(_3785, _3768, vec4(_3604.w));
                                        }
                                        else
                                        {
                                            _3802 = _3604;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3648 = vec4(_3719.xyz, _3802.w);
        }
        else
        {
            _3648 = _3604;
        }
        if (STAGES > 1)
        {
            int _3865 = S1_COLOR_ARG1 & 15;
            vec4 _3862;
            if (_3865 == 0)
            {
                _3862 = _3604;
            }
            else
            {
                if (_3865 == 2)
                {
                    _3862 = _1952;
                }
                else
                {
                    if (_3865 == 3)
                    {
                        _3862 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3862 = _3648;
                    }
                }
            }
            int _3882 = S1_COLOR_ARG2 & 15;
            vec4 _3879;
            if (_3882 == 0)
            {
                _3879 = _3604;
            }
            else
            {
                if (_3882 == 2)
                {
                    _3879 = _1952;
                }
                else
                {
                    if (_3882 == 3)
                    {
                        _3879 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3879 = _3648;
                    }
                }
            }
            vec4 _3896;
            if (S1_COLOR_OP == 2)
            {
                _3896 = _3862;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3896 = _3879;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3896 = _3862 * _3879;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3896 = (_3862 * _3879) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3896 = _3862 + _3879;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3896 = mix(_3879, _3862, vec4(_1952.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3896 = mix(_3879, _3862, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3896 = mix(_3879, _3862, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _3896 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3948 = S1_ALPHA_ARG1 & 15;
            vec4 _3945;
            if (_3948 == 0)
            {
                _3945 = _3604;
            }
            else
            {
                if (_3948 == 2)
                {
                    _3945 = _1952;
                }
                else
                {
                    if (_3948 == 3)
                    {
                        _3945 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3945 = _3648;
                    }
                }
            }
            int _3965 = S1_ALPHA_ARG2 & 15;
            vec4 _3962;
            if (_3965 == 0)
            {
                _3962 = _3604;
            }
            else
            {
                if (_3965 == 2)
                {
                    _3962 = _1952;
                }
                else
                {
                    if (_3965 == 3)
                    {
                        _3962 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3962 = _3648;
                    }
                }
            }
            vec4 _3979;
            if (S1_ALPHA_OP == 2)
            {
                _3979 = _3945;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3979 = _3962;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3979 = _3945 * _3962;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3979 = (_3945 * _3962) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3979 = _3945 + _3962;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3979 = mix(_3962, _3945, vec4(_1952.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3979 = mix(_3962, _3945, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3979 = mix(_3962, _3945, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _3979 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3648 = vec4(_3896.xyz, _3979.w);
        }
        if (STAGES > 2)
        {
            int _4042 = S2_COLOR_ARG1 & 15;
            vec4 _4039;
            if (_4042 == 0)
            {
                _4039 = _3604;
            }
            else
            {
                if (_4042 == 2)
                {
                    _4039 = _2030;
                }
                else
                {
                    if (_4042 == 3)
                    {
                        _4039 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4039 = _3648;
                    }
                }
            }
            int _4059 = S2_COLOR_ARG2 & 15;
            vec4 _4056;
            if (_4059 == 0)
            {
                _4056 = _3604;
            }
            else
            {
                if (_4059 == 2)
                {
                    _4056 = _2030;
                }
                else
                {
                    if (_4059 == 3)
                    {
                        _4056 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4056 = _3648;
                    }
                }
            }
            vec4 _4073;
            if (S2_COLOR_OP == 2)
            {
                _4073 = _4039;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4073 = _4056;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4073 = _4039 * _4056;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4073 = (_4039 * _4056) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4073 = _4039 + _4056;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4073 = mix(_4056, _4039, vec4(_2030.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4073 = mix(_4056, _4039, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4073 = mix(_4056, _4039, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _4073 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4125 = S2_ALPHA_ARG1 & 15;
            vec4 _4122;
            if (_4125 == 0)
            {
                _4122 = _3604;
            }
            else
            {
                if (_4125 == 2)
                {
                    _4122 = _2030;
                }
                else
                {
                    if (_4125 == 3)
                    {
                        _4122 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4122 = _3648;
                    }
                }
            }
            int _4142 = S2_ALPHA_ARG2 & 15;
            vec4 _4139;
            if (_4142 == 0)
            {
                _4139 = _3604;
            }
            else
            {
                if (_4142 == 2)
                {
                    _4139 = _2030;
                }
                else
                {
                    if (_4142 == 3)
                    {
                        _4139 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4139 = _3648;
                    }
                }
            }
            vec4 _4156;
            if (S2_ALPHA_OP == 2)
            {
                _4156 = _4122;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4156 = _4139;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4156 = _4122 * _4139;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4156 = (_4122 * _4139) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4156 = _4122 + _4139;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4156 = mix(_4139, _4122, vec4(_2030.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4156 = mix(_4139, _4122, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4156 = mix(_4139, _4122, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _4156 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3648 = vec4(_4073.xyz, _4156.w);
        }
        if (STAGES > 3)
        {
            int _4219 = S3_COLOR_ARG1 & 15;
            vec4 _4216;
            if (_4219 == 0)
            {
                _4216 = _3604;
            }
            else
            {
                if (_4219 == 2)
                {
                    _4216 = _2108;
                }
                else
                {
                    if (_4219 == 3)
                    {
                        _4216 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4216 = _3648;
                    }
                }
            }
            int _4236 = S3_COLOR_ARG2 & 15;
            vec4 _4233;
            if (_4236 == 0)
            {
                _4233 = _3604;
            }
            else
            {
                if (_4236 == 2)
                {
                    _4233 = _2108;
                }
                else
                {
                    if (_4236 == 3)
                    {
                        _4233 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4233 = _3648;
                    }
                }
            }
            vec4 _4250;
            if (S3_COLOR_OP == 2)
            {
                _4250 = _4216;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4250 = _4233;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4250 = _4216 * _4233;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4250 = (_4216 * _4233) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4250 = _4216 + _4233;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4250 = mix(_4233, _4216, vec4(_2108.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4250 = mix(_4233, _4216, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4250 = mix(_4233, _4216, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _4250 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4302 = S3_ALPHA_ARG1 & 15;
            vec4 _4299;
            if (_4302 == 0)
            {
                _4299 = _3604;
            }
            else
            {
                if (_4302 == 2)
                {
                    _4299 = _2108;
                }
                else
                {
                    if (_4302 == 3)
                    {
                        _4299 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4299 = _3648;
                    }
                }
            }
            int _4319 = S3_ALPHA_ARG2 & 15;
            vec4 _4316;
            if (_4319 == 0)
            {
                _4316 = _3604;
            }
            else
            {
                if (_4319 == 2)
                {
                    _4316 = _2108;
                }
                else
                {
                    if (_4319 == 3)
                    {
                        _4316 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4316 = _3648;
                    }
                }
            }
            vec4 _4333;
            if (S3_ALPHA_OP == 2)
            {
                _4333 = _4299;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4333 = _4316;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4333 = _4299 * _4316;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4333 = (_4299 * _4316) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4333 = _4299 + _4316;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4333 = mix(_4316, _4299, vec4(_2108.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4333 = mix(_4316, _4299, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4333 = mix(_4316, _4299, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _4333 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3648 = vec4(_4250.xyz, _4333.w);
        }
        _4780 = _3648;
    }
    if (ALPHA_TEST != 0)
    {
        if (_4778.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _4785 = _4778;
    vec4 _4786 = _4779;
    vec4 _4787 = _4780;
    vec3 _4382;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4443 = length(vNormal.xyz);
        vec3 _4440;
        if (_4443 > 9.9999999747524270787835121154785e-07)
        {
            _4440 = vNormal.xyz / vec3(_4443);
        }
        else
        {
            _4440 = vec3(0.0, 0.0, -1.0);
        }
        _4382 = _4440;
    }
    else
    {
        vec3 _4436 = dFdx(vView.xyz);
        vec3 _4439 = dFdy(vView.xyz);
        vec3 _4411 = normalize(cross(_4436, _4439));
        vec3 _4405;
        if (dot(_4411, vView.xyz) > 0.0)
        {
            _4405 = -_4411;
        }
        else
        {
            _4405 = _4411;
        }
        float _4418 = length(vNormal.xyz);
        if (_4418 > 9.9999999747524270787835121154785e-07)
        {
            _4405 = vNormal.xyz / vec3(_4418);
        }
        else
        {
            _4405 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4405, _4405) < (-0.89999997615814208984375))
        {
            _4405 = -_4405;
        }
        _4382 = _4405;
    }
    vec3 _4452;
    if (lit)
    {
        vec3 _4543 = clamp(_4785.xyz, vec3(0.0), vec3(1.0));
        vec3 _4549 = abs(_4543);
        vec3 _4551 = _4549 * vec3(0.077399380505084991455078125);
        vec3 _4556 = pow((_4549 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4544;
        if (_4549.x <= 0.040449999272823333740234375)
        {
            _4544 = _4551.x;
        }
        else
        {
            _4544 = _4556.x;
        }
        float _4545;
        if (_4549.y <= 0.040449999272823333740234375)
        {
            _4545 = _4551.y;
        }
        else
        {
            _4545 = _4556.y;
        }
        float _4546;
        if (_4549.z <= 0.040449999272823333740234375)
        {
            _4546 = _4551.z;
        }
        else
        {
            _4546 = _4556.z;
        }
        vec3 _4588 = clamp(_4786.xyz, vec3(0.0), vec3(1.0));
        vec3 _4594 = abs(_4588);
        vec3 _4596 = _4594 * vec3(0.077399380505084991455078125);
        vec3 _4601 = pow((_4594 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4589;
        if (_4594.x <= 0.040449999272823333740234375)
        {
            _4589 = _4596.x;
        }
        else
        {
            _4589 = _4601.x;
        }
        float _4590;
        if (_4594.y <= 0.040449999272823333740234375)
        {
            _4590 = _4596.y;
        }
        else
        {
            _4590 = _4601.y;
        }
        float _4591;
        if (_4594.z <= 0.040449999272823333740234375)
        {
            _4591 = _4596.z;
        }
        else
        {
            _4591 = _4601.z;
        }
        _4452 = max((vec3(ivec3(sign(_4543))) * vec3(_4544, _4545, _4546)) - (vec3(ivec3(sign(_4588))) * vec3(_4589, _4590, _4591)), vec3(0.0));
    }
    else
    {
        _4452 = vec3(0.0);
    }
    bool _4637 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4453;
    if (lit)
    {
        _4453 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4453 = false;
    }
    float _4454;
    if (_4453)
    {
        _4454 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4454 = 0.0;
    }
    if (_4637)
    {
        _4454 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _4756 = vec4(_4452, _4454);
    int _4455;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4455 = 3;
        }
        else
        {
            _4455 = 1;
        }
    }
    else
    {
        _4455 = 0;
    }
    vec3 _4659 = _4382 / vec3((abs(_4382.x) + abs(_4382.y)) + abs(_4382.z));
    vec2 _4645;
    if (_4659.z < 0.0)
    {
        float _4646;
        if (_4659.x >= 0.0)
        {
            _4646 = 1.0;
        }
        else
        {
            _4646 = -1.0;
        }
        float _4647;
        if (_4659.y >= 0.0)
        {
            _4647 = 1.0;
        }
        else
        {
            _4647 = -1.0;
        }
        _4645 = (vec2(1.0) - abs(_4659.yx)) * vec2(_4646, _4647);
    }
    else
    {
        _4645 = _4659.xy;
    }
    if (lit)
    {
        int _4517 = _4455;
        if (_4637)
        {
            _4455 = 1024;
        }
        else
        {
            _4455 = 0;
        }
        _4454 = float((_4517 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4455);
    }
    else
    {
        _4454 = 0.0;
    }
    vec4 _4757 = vec4((_4645 * 0.5) + vec2(0.5), clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _4454);
    float _4688;
    if (vView.w != 0.0)
    {
        _4688 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _4688 = 1.0;
    }
    vec4 _4758 = vec4(SceneEnvironment_1.gFogColor.xyz, _4688);
    vec3 _4713 = clamp(_4787.xyz, vec3(0.0), vec3(1.0));
    vec3 _4719 = abs(_4713);
    vec3 _4721 = _4719 * vec3(0.077399380505084991455078125);
    vec3 _4726 = pow((_4719 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _4714;
    if (_4719.x <= 0.040449999272823333740234375)
    {
        _4714 = _4721.x;
    }
    else
    {
        _4714 = _4726.x;
    }
    float _4715;
    if (_4719.y <= 0.040449999272823333740234375)
    {
        _4715 = _4721.y;
    }
    else
    {
        _4715 = _4726.y;
    }
    float _4716;
    if (_4719.z <= 0.040449999272823333740234375)
    {
        _4716 = _4721.z;
    }
    else
    {
        _4716 = _4726.z;
    }
    rhi_FragColor = _4756;
    rhi_FragColor1 = _4757;
    rhi_FragColor2 = _4758;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_4713))) * vec3(_4714, _4715, _4716), 1.0);
}

