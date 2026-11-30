#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_SURFACE=3), не править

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
    vec4 _1426;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1426 = vDiffuse;
    }
    else
    {
        _1426 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1457 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1458 = STAGES > 0;
    vec4 _1444;
    if (_1458)
    {
        if (S0_TEX != 0)
        {
            vec2 _1646;
            if (S0_UV == 1)
            {
                _1646 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1646 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1646 = vUv3;
                    }
                    else
                    {
                        _1646 = vUv0;
                    }
                }
            }
            _1444 = texture(tex0, _1646);
        }
        else
        {
            _1444 = vec4(1.0);
        }
    }
    else
    {
        _1444 = vec4(1.0);
    }
    bool _1470 = STAGES > 1;
    vec4 _1445;
    vec2 _1446;
    if (_1470)
    {
        if (S1_TEX != 0)
        {
            vec2 _1666;
            if (S1_UV == 1)
            {
                _1666 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1666 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1666 = vUv3;
                    }
                    else
                    {
                        _1666 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1686;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1705 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1708 = cos(_1705) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1710 = sin(_1705) * SceneMaterial_1.gStageBump.data[0].x;
                        _1686 = vec4(_1708, _1710, -_1710, _1708);
                    }
                    else
                    {
                        _1686 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1722 = ((_1444.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1724 = _1722.x;
                    float _1727 = _1722.y;
                    _1446 = _1666 + vec2((_1686.x * _1724) + (_1686.z * _1727), (_1686.y * _1724) + (_1686.w * _1727));
                }
                else
                {
                    _1446 = _1666;
                }
            }
            else
            {
                _1446 = _1666;
            }
            _1445 = texture(tex1, _1446);
        }
        else
        {
            _1445 = vec4(1.0);
        }
    }
    else
    {
        _1445 = vec4(1.0);
    }
    bool _1495 = STAGES > 2;
    vec4 _1447;
    if (_1495)
    {
        if (S2_TEX != 0)
        {
            vec2 _1736;
            if (S2_UV == 1)
            {
                _1736 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1736 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1736 = vUv3;
                    }
                    else
                    {
                        _1736 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1756;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1775 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1778 = cos(_1775) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1780 = sin(_1775) * SceneMaterial_1.gStageBump.data[1].x;
                        _1756 = vec4(_1778, _1780, -_1780, _1778);
                    }
                    else
                    {
                        _1756 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1792 = ((_1445.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1794 = _1792.x;
                    float _1797 = _1792.y;
                    _1446 = _1736 + vec2((_1756.x * _1794) + (_1756.z * _1797), (_1756.y * _1794) + (_1756.w * _1797));
                }
                else
                {
                    _1446 = _1736;
                }
            }
            else
            {
                _1446 = _1736;
            }
            _1447 = texture(tex2, _1446);
        }
        else
        {
            _1447 = vec4(1.0);
        }
    }
    else
    {
        _1447 = vec4(1.0);
    }
    bool _1520 = STAGES > 3;
    vec4 _1448;
    if (_1520)
    {
        if (S3_TEX != 0)
        {
            vec2 _1806;
            if (S3_UV == 1)
            {
                _1806 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1806 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1806 = vUv3;
                    }
                    else
                    {
                        _1806 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1826;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1845 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1848 = cos(_1845) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1850 = sin(_1845) * SceneMaterial_1.gStageBump.data[2].x;
                        _1826 = vec4(_1848, _1850, -_1850, _1848);
                    }
                    else
                    {
                        _1826 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1862 = ((_1447.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1864 = _1862.x;
                    float _1867 = _1862.y;
                    _1446 = _1806 + vec2((_1826.x * _1864) + (_1826.z * _1867), (_1826.y * _1864) + (_1826.w * _1867));
                }
                else
                {
                    _1446 = _1806;
                }
            }
            else
            {
                _1446 = _1806;
            }
            _1448 = texture(tex3, _1446);
        }
        else
        {
            _1448 = vec4(1.0);
        }
    }
    else
    {
        _1448 = vec4(1.0);
    }
    if (_1458)
    {
        if (S0_TEX == 2)
        {
            if (_1444.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1470)
    {
        if (S1_TEX == 2)
        {
            if (_1445.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1495)
    {
        if (S2_TEX == 2)
        {
            if (_1447.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1520)
    {
        if (S3_TEX == 2)
        {
            if (_1448.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1449;
    if (_1457)
    {
        _1449 = S0_COLOR_OP != 22;
    }
    else
    {
        _1449 = false;
    }
    vec4 _1876;
    if (_1449)
    {
        vec3 _1925 = clamp(_1444.xyz, vec3(0.0), vec3(1.0));
        vec3 _1893 = _1925 * 12.9200000762939453125;
        vec3 _1897 = (pow(_1925, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1887;
        if (_1925.x <= 0.003130800090730190277099609375)
        {
            _1887 = _1893.x;
        }
        else
        {
            _1887 = _1897.x;
        }
        float _1888;
        if (_1925.y <= 0.003130800090730190277099609375)
        {
            _1888 = _1893.y;
        }
        else
        {
            _1888 = _1897.y;
        }
        float _1889;
        if (_1925.z <= 0.003130800090730190277099609375)
        {
            _1889 = _1893.z;
        }
        else
        {
            _1889 = _1897.z;
        }
        _1876 = vec4(vec3(_1887, _1888, _1889), _1444.w);
    }
    else
    {
        _1876 = _1444;
    }
    bool _1926;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1926 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _1926 = false;
    }
    vec4 _1927;
    if (_1926)
    {
        _1927 = vec4(0.0, 0.0, 0.0, _1876.w);
    }
    else
    {
        _1927 = _1876;
    }
    if (_1457)
    {
        _1449 = S1_COLOR_OP != 22;
    }
    else
    {
        _1449 = false;
    }
    vec4 _1954;
    if (_1449)
    {
        vec3 _2003 = clamp(_1445.xyz, vec3(0.0), vec3(1.0));
        vec3 _1971 = _2003 * 12.9200000762939453125;
        vec3 _1975 = (pow(_2003, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1965;
        if (_2003.x <= 0.003130800090730190277099609375)
        {
            _1965 = _1971.x;
        }
        else
        {
            _1965 = _1975.x;
        }
        float _1966;
        if (_2003.y <= 0.003130800090730190277099609375)
        {
            _1966 = _1971.y;
        }
        else
        {
            _1966 = _1975.y;
        }
        float _1967;
        if (_2003.z <= 0.003130800090730190277099609375)
        {
            _1967 = _1971.z;
        }
        else
        {
            _1967 = _1975.z;
        }
        _1954 = vec4(vec3(_1965, _1966, _1967), _1445.w);
    }
    else
    {
        _1954 = _1445;
    }
    bool _2004;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2004 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2004 = false;
    }
    vec4 _2005;
    if (_2004)
    {
        _2005 = vec4(0.0, 0.0, 0.0, _1954.w);
    }
    else
    {
        _2005 = _1954;
    }
    if (_1457)
    {
        _1449 = S2_COLOR_OP != 22;
    }
    else
    {
        _1449 = false;
    }
    vec4 _2032;
    if (_1449)
    {
        vec3 _2081 = clamp(_1447.xyz, vec3(0.0), vec3(1.0));
        vec3 _2049 = _2081 * 12.9200000762939453125;
        vec3 _2053 = (pow(_2081, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2043;
        if (_2081.x <= 0.003130800090730190277099609375)
        {
            _2043 = _2049.x;
        }
        else
        {
            _2043 = _2053.x;
        }
        float _2044;
        if (_2081.y <= 0.003130800090730190277099609375)
        {
            _2044 = _2049.y;
        }
        else
        {
            _2044 = _2053.y;
        }
        float _2045;
        if (_2081.z <= 0.003130800090730190277099609375)
        {
            _2045 = _2049.z;
        }
        else
        {
            _2045 = _2053.z;
        }
        _2032 = vec4(vec3(_2043, _2044, _2045), _1447.w);
    }
    else
    {
        _2032 = _1447;
    }
    bool _2082;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2082 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2082 = false;
    }
    vec4 _2083;
    if (_2082)
    {
        _2083 = vec4(0.0, 0.0, 0.0, _2032.w);
    }
    else
    {
        _2083 = _2032;
    }
    vec4 _2110;
    if (_1457)
    {
        vec3 _2159 = clamp(_1448.xyz, vec3(0.0), vec3(1.0));
        vec3 _2127 = _2159 * 12.9200000762939453125;
        vec3 _2131 = (pow(_2159, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2121;
        if (_2159.x <= 0.003130800090730190277099609375)
        {
            _2121 = _2127.x;
        }
        else
        {
            _2121 = _2131.x;
        }
        float _2122;
        if (_2159.y <= 0.003130800090730190277099609375)
        {
            _2122 = _2127.y;
        }
        else
        {
            _2122 = _2131.y;
        }
        float _2123;
        if (_2159.z <= 0.003130800090730190277099609375)
        {
            _2123 = _2127.z;
        }
        else
        {
            _2123 = _2131.z;
        }
        _2110 = vec4(vec3(_2121, _2122, _2123), _1448.w);
    }
    else
    {
        _2110 = _1448;
    }
    bool _2160;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2160 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2160 = false;
    }
    vec4 _2161;
    if (_2160)
    {
        _2161 = vec4(0.0, 0.0, 0.0, _2110.w);
    }
    else
    {
        _2161 = _2110;
    }
    if (lit)
    {
        _1444 = _1426;
    }
    else
    {
        _1444 = vDiffuse;
    }
    vec4 _2188;
    if (STAGES > 0)
    {
        int _2228 = S0_COLOR_ARG1 & 15;
        vec4 _2225;
        if (_2228 == 0)
        {
            _2225 = _1444;
        }
        else
        {
            if (_2228 == 2)
            {
                _2225 = _1927;
            }
            else
            {
                if (_2228 == 3)
                {
                    _2225 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2225 = _1444;
                }
            }
        }
        int _2245 = S0_COLOR_ARG2 & 15;
        vec4 _2242;
        if (_2245 == 0)
        {
            _2242 = _1444;
        }
        else
        {
            if (_2245 == 2)
            {
                _2242 = _1927;
            }
            else
            {
                if (_2245 == 3)
                {
                    _2242 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2242 = _1444;
                }
            }
        }
        vec4 _2259;
        if (S0_COLOR_OP == 2)
        {
            _2259 = _2225;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2259 = _2242;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2259 = _2225 * _2242;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2259 = (_2225 * _2242) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2259 = _2225 + _2242;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2259 = mix(_2242, _2225, vec4(_1927.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2259 = mix(_2242, _2225, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2259 = mix(_2242, _2225, vec4(_1444.w));
                                    }
                                    else
                                    {
                                        _2259 = _1444;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2311 = S0_ALPHA_ARG1 & 15;
        vec4 _2308;
        if (_2311 == 0)
        {
            _2308 = _1444;
        }
        else
        {
            if (_2311 == 2)
            {
                _2308 = _1927;
            }
            else
            {
                if (_2311 == 3)
                {
                    _2308 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2308 = _1444;
                }
            }
        }
        int _2328 = S0_ALPHA_ARG2 & 15;
        vec4 _2325;
        if (_2328 == 0)
        {
            _2325 = _1444;
        }
        else
        {
            if (_2328 == 2)
            {
                _2325 = _1927;
            }
            else
            {
                if (_2328 == 3)
                {
                    _2325 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2325 = _1444;
                }
            }
        }
        vec4 _2342;
        if (S0_ALPHA_OP == 2)
        {
            _2342 = _2308;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2342 = _2325;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2342 = _2308 * _2325;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2342 = (_2308 * _2325) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2342 = _2308 + _2325;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2342 = mix(_2325, _2308, vec4(_1927.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2342 = mix(_2325, _2308, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2342 = mix(_2325, _2308, vec4(_1444.w));
                                    }
                                    else
                                    {
                                        _2342 = _1444;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2188 = vec4(_2259.xyz, _2342.w);
    }
    else
    {
        _2188 = _1444;
    }
    if (STAGES > 1)
    {
        int _2405 = S1_COLOR_ARG1 & 15;
        vec4 _2402;
        if (_2405 == 0)
        {
            _2402 = _1444;
        }
        else
        {
            if (_2405 == 2)
            {
                _2402 = _2005;
            }
            else
            {
                if (_2405 == 3)
                {
                    _2402 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2402 = _2188;
                }
            }
        }
        int _2422 = S1_COLOR_ARG2 & 15;
        vec4 _2419;
        if (_2422 == 0)
        {
            _2419 = _1444;
        }
        else
        {
            if (_2422 == 2)
            {
                _2419 = _2005;
            }
            else
            {
                if (_2422 == 3)
                {
                    _2419 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2419 = _2188;
                }
            }
        }
        vec4 _2436;
        if (S1_COLOR_OP == 2)
        {
            _2436 = _2402;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2436 = _2419;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2436 = _2402 * _2419;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2436 = (_2402 * _2419) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2436 = _2402 + _2419;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2436 = mix(_2419, _2402, vec4(_2005.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2436 = mix(_2419, _2402, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2436 = mix(_2419, _2402, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2436 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2488 = S1_ALPHA_ARG1 & 15;
        vec4 _2485;
        if (_2488 == 0)
        {
            _2485 = _1444;
        }
        else
        {
            if (_2488 == 2)
            {
                _2485 = _2005;
            }
            else
            {
                if (_2488 == 3)
                {
                    _2485 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2485 = _2188;
                }
            }
        }
        int _2505 = S1_ALPHA_ARG2 & 15;
        vec4 _2502;
        if (_2505 == 0)
        {
            _2502 = _1444;
        }
        else
        {
            if (_2505 == 2)
            {
                _2502 = _2005;
            }
            else
            {
                if (_2505 == 3)
                {
                    _2502 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2502 = _2188;
                }
            }
        }
        vec4 _2519;
        if (S1_ALPHA_OP == 2)
        {
            _2519 = _2485;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2519 = _2502;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2519 = _2485 * _2502;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2519 = (_2485 * _2502) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2519 = _2485 + _2502;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2519 = mix(_2502, _2485, vec4(_2005.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2519 = mix(_2502, _2485, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2519 = mix(_2502, _2485, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2519 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2188 = vec4(_2436.xyz, _2519.w);
    }
    if (STAGES > 2)
    {
        int _2582 = S2_COLOR_ARG1 & 15;
        vec4 _2579;
        if (_2582 == 0)
        {
            _2579 = _1444;
        }
        else
        {
            if (_2582 == 2)
            {
                _2579 = _2083;
            }
            else
            {
                if (_2582 == 3)
                {
                    _2579 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2579 = _2188;
                }
            }
        }
        int _2599 = S2_COLOR_ARG2 & 15;
        vec4 _2596;
        if (_2599 == 0)
        {
            _2596 = _1444;
        }
        else
        {
            if (_2599 == 2)
            {
                _2596 = _2083;
            }
            else
            {
                if (_2599 == 3)
                {
                    _2596 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2596 = _2188;
                }
            }
        }
        vec4 _2613;
        if (S2_COLOR_OP == 2)
        {
            _2613 = _2579;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2613 = _2596;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2613 = _2579 * _2596;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2613 = (_2579 * _2596) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2613 = _2579 + _2596;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2613 = mix(_2596, _2579, vec4(_2083.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2613 = mix(_2596, _2579, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2613 = mix(_2596, _2579, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2613 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2665 = S2_ALPHA_ARG1 & 15;
        vec4 _2662;
        if (_2665 == 0)
        {
            _2662 = _1444;
        }
        else
        {
            if (_2665 == 2)
            {
                _2662 = _2083;
            }
            else
            {
                if (_2665 == 3)
                {
                    _2662 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2662 = _2188;
                }
            }
        }
        int _2682 = S2_ALPHA_ARG2 & 15;
        vec4 _2679;
        if (_2682 == 0)
        {
            _2679 = _1444;
        }
        else
        {
            if (_2682 == 2)
            {
                _2679 = _2083;
            }
            else
            {
                if (_2682 == 3)
                {
                    _2679 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2679 = _2188;
                }
            }
        }
        vec4 _2696;
        if (S2_ALPHA_OP == 2)
        {
            _2696 = _2662;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2696 = _2679;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2696 = _2662 * _2679;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2696 = (_2662 * _2679) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2696 = _2662 + _2679;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2696 = mix(_2679, _2662, vec4(_2083.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2696 = mix(_2679, _2662, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2696 = mix(_2679, _2662, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2696 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2188 = vec4(_2613.xyz, _2696.w);
    }
    if (STAGES > 3)
    {
        int _2759 = S3_COLOR_ARG1 & 15;
        vec4 _2756;
        if (_2759 == 0)
        {
            _2756 = _1444;
        }
        else
        {
            if (_2759 == 2)
            {
                _2756 = _2161;
            }
            else
            {
                if (_2759 == 3)
                {
                    _2756 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2756 = _2188;
                }
            }
        }
        int _2776 = S3_COLOR_ARG2 & 15;
        vec4 _2773;
        if (_2776 == 0)
        {
            _2773 = _1444;
        }
        else
        {
            if (_2776 == 2)
            {
                _2773 = _2161;
            }
            else
            {
                if (_2776 == 3)
                {
                    _2773 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2773 = _2188;
                }
            }
        }
        vec4 _2790;
        if (S3_COLOR_OP == 2)
        {
            _2790 = _2756;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2790 = _2773;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2790 = _2756 * _2773;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2790 = (_2756 * _2773) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2790 = _2756 + _2773;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2790 = mix(_2773, _2756, vec4(_2161.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2790 = mix(_2773, _2756, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2790 = mix(_2773, _2756, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2790 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2842 = S3_ALPHA_ARG1 & 15;
        vec4 _2839;
        if (_2842 == 0)
        {
            _2839 = _1444;
        }
        else
        {
            if (_2842 == 2)
            {
                _2839 = _2161;
            }
            else
            {
                if (_2842 == 3)
                {
                    _2839 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2839 = _2188;
                }
            }
        }
        int _2859 = S3_ALPHA_ARG2 & 15;
        vec4 _2856;
        if (_2859 == 0)
        {
            _2856 = _1444;
        }
        else
        {
            if (_2859 == 2)
            {
                _2856 = _2161;
            }
            else
            {
                if (_2859 == 3)
                {
                    _2856 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2856 = _2188;
                }
            }
        }
        vec4 _2873;
        if (S3_ALPHA_OP == 2)
        {
            _2873 = _2839;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2873 = _2856;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2873 = _2839 * _2856;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2873 = (_2839 * _2856) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2873 = _2839 + _2856;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2873 = mix(_2856, _2839, vec4(_2161.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2873 = mix(_2856, _2839, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2873 = mix(_2856, _2839, vec4(_2188.w));
                                    }
                                    else
                                    {
                                        _2873 = _2188;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2188 = vec4(_2790.xyz, _2873.w);
    }
    vec4 _5737 = _2188;
    vec4 _5738 = _2188;
    vec4 _5739 = _2188;
    if (lit)
    {
        vec4 _1624 = vec4(0.0, 0.0, 0.0, _1426.w);
        vec4 _2922;
        if (STAGES > 0)
        {
            int _2962 = S0_COLOR_ARG1 & 15;
            vec4 _2959;
            if (_2962 == 0)
            {
                _2959 = _1624;
            }
            else
            {
                if (_2962 == 2)
                {
                    _2959 = _1927;
                }
                else
                {
                    if (_2962 == 3)
                    {
                        _2959 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2959 = _1624;
                    }
                }
            }
            int _2979 = S0_COLOR_ARG2 & 15;
            vec4 _2976;
            if (_2979 == 0)
            {
                _2976 = _1624;
            }
            else
            {
                if (_2979 == 2)
                {
                    _2976 = _1927;
                }
                else
                {
                    if (_2979 == 3)
                    {
                        _2976 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2976 = _1624;
                    }
                }
            }
            vec4 _2993;
            if (S0_COLOR_OP == 2)
            {
                _2993 = _2959;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _2993 = _2976;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _2993 = _2959 * _2976;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _2993 = (_2959 * _2976) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _2993 = _2959 + _2976;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _2993 = mix(_2976, _2959, vec4(_1927.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _2993 = mix(_2976, _2959, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _2993 = mix(_2976, _2959, vec4(_1426.w));
                                        }
                                        else
                                        {
                                            _2993 = _1624;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3045 = S0_ALPHA_ARG1 & 15;
            vec4 _3042;
            if (_3045 == 0)
            {
                _3042 = _1624;
            }
            else
            {
                if (_3045 == 2)
                {
                    _3042 = _1927;
                }
                else
                {
                    if (_3045 == 3)
                    {
                        _3042 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3042 = _1624;
                    }
                }
            }
            int _3062 = S0_ALPHA_ARG2 & 15;
            vec4 _3059;
            if (_3062 == 0)
            {
                _3059 = _1624;
            }
            else
            {
                if (_3062 == 2)
                {
                    _3059 = _1927;
                }
                else
                {
                    if (_3062 == 3)
                    {
                        _3059 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3059 = _1624;
                    }
                }
            }
            vec4 _3076;
            if (S0_ALPHA_OP == 2)
            {
                _3076 = _3042;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3076 = _3059;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3076 = _3042 * _3059;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3076 = (_3042 * _3059) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3076 = _3042 + _3059;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3076 = mix(_3059, _3042, vec4(_1927.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3076 = mix(_3059, _3042, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3076 = mix(_3059, _3042, vec4(_1426.w));
                                        }
                                        else
                                        {
                                            _3076 = _1624;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2922 = vec4(_2993.xyz, _3076.w);
        }
        else
        {
            _2922 = _1624;
        }
        if (STAGES > 1)
        {
            int _3139 = S1_COLOR_ARG1 & 15;
            vec4 _3136;
            if (_3139 == 0)
            {
                _3136 = _1624;
            }
            else
            {
                if (_3139 == 2)
                {
                    _3136 = _2005;
                }
                else
                {
                    if (_3139 == 3)
                    {
                        _3136 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3136 = _2922;
                    }
                }
            }
            int _3156 = S1_COLOR_ARG2 & 15;
            vec4 _3153;
            if (_3156 == 0)
            {
                _3153 = _1624;
            }
            else
            {
                if (_3156 == 2)
                {
                    _3153 = _2005;
                }
                else
                {
                    if (_3156 == 3)
                    {
                        _3153 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3153 = _2922;
                    }
                }
            }
            vec4 _3170;
            if (S1_COLOR_OP == 2)
            {
                _3170 = _3136;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3170 = _3153;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3170 = _3136 * _3153;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3170 = (_3136 * _3153) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3170 = _3136 + _3153;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3170 = mix(_3153, _3136, vec4(_2005.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3170 = mix(_3153, _3136, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3170 = mix(_3153, _3136, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3170 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3222 = S1_ALPHA_ARG1 & 15;
            vec4 _3219;
            if (_3222 == 0)
            {
                _3219 = _1624;
            }
            else
            {
                if (_3222 == 2)
                {
                    _3219 = _2005;
                }
                else
                {
                    if (_3222 == 3)
                    {
                        _3219 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3219 = _2922;
                    }
                }
            }
            int _3239 = S1_ALPHA_ARG2 & 15;
            vec4 _3236;
            if (_3239 == 0)
            {
                _3236 = _1624;
            }
            else
            {
                if (_3239 == 2)
                {
                    _3236 = _2005;
                }
                else
                {
                    if (_3239 == 3)
                    {
                        _3236 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3236 = _2922;
                    }
                }
            }
            vec4 _3253;
            if (S1_ALPHA_OP == 2)
            {
                _3253 = _3219;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3253 = _3236;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3253 = _3219 * _3236;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3253 = (_3219 * _3236) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3253 = _3219 + _3236;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3253 = mix(_3236, _3219, vec4(_2005.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3253 = mix(_3236, _3219, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3253 = mix(_3236, _3219, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3253 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2922 = vec4(_3170.xyz, _3253.w);
        }
        if (STAGES > 2)
        {
            int _3316 = S2_COLOR_ARG1 & 15;
            vec4 _3313;
            if (_3316 == 0)
            {
                _3313 = _1624;
            }
            else
            {
                if (_3316 == 2)
                {
                    _3313 = _2083;
                }
                else
                {
                    if (_3316 == 3)
                    {
                        _3313 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3313 = _2922;
                    }
                }
            }
            int _3333 = S2_COLOR_ARG2 & 15;
            vec4 _3330;
            if (_3333 == 0)
            {
                _3330 = _1624;
            }
            else
            {
                if (_3333 == 2)
                {
                    _3330 = _2083;
                }
                else
                {
                    if (_3333 == 3)
                    {
                        _3330 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3330 = _2922;
                    }
                }
            }
            vec4 _3347;
            if (S2_COLOR_OP == 2)
            {
                _3347 = _3313;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3347 = _3330;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3347 = _3313 * _3330;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3347 = (_3313 * _3330) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3347 = _3313 + _3330;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3347 = mix(_3330, _3313, vec4(_2083.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3347 = mix(_3330, _3313, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3347 = mix(_3330, _3313, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3347 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3399 = S2_ALPHA_ARG1 & 15;
            vec4 _3396;
            if (_3399 == 0)
            {
                _3396 = _1624;
            }
            else
            {
                if (_3399 == 2)
                {
                    _3396 = _2083;
                }
                else
                {
                    if (_3399 == 3)
                    {
                        _3396 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3396 = _2922;
                    }
                }
            }
            int _3416 = S2_ALPHA_ARG2 & 15;
            vec4 _3413;
            if (_3416 == 0)
            {
                _3413 = _1624;
            }
            else
            {
                if (_3416 == 2)
                {
                    _3413 = _2083;
                }
                else
                {
                    if (_3416 == 3)
                    {
                        _3413 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3413 = _2922;
                    }
                }
            }
            vec4 _3430;
            if (S2_ALPHA_OP == 2)
            {
                _3430 = _3396;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3430 = _3413;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3430 = _3396 * _3413;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3430 = (_3396 * _3413) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3430 = _3396 + _3413;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3430 = mix(_3413, _3396, vec4(_2083.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3430 = mix(_3413, _3396, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3430 = mix(_3413, _3396, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3430 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2922 = vec4(_3347.xyz, _3430.w);
        }
        if (STAGES > 3)
        {
            int _3493 = S3_COLOR_ARG1 & 15;
            vec4 _3490;
            if (_3493 == 0)
            {
                _3490 = _1624;
            }
            else
            {
                if (_3493 == 2)
                {
                    _3490 = _2161;
                }
                else
                {
                    if (_3493 == 3)
                    {
                        _3490 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3490 = _2922;
                    }
                }
            }
            int _3510 = S3_COLOR_ARG2 & 15;
            vec4 _3507;
            if (_3510 == 0)
            {
                _3507 = _1624;
            }
            else
            {
                if (_3510 == 2)
                {
                    _3507 = _2161;
                }
                else
                {
                    if (_3510 == 3)
                    {
                        _3507 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3507 = _2922;
                    }
                }
            }
            vec4 _3524;
            if (S3_COLOR_OP == 2)
            {
                _3524 = _3490;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3524 = _3507;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3524 = _3490 * _3507;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3524 = (_3490 * _3507) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3524 = _3490 + _3507;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3524 = mix(_3507, _3490, vec4(_2161.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3524 = mix(_3507, _3490, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3524 = mix(_3507, _3490, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3524 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3576 = S3_ALPHA_ARG1 & 15;
            vec4 _3573;
            if (_3576 == 0)
            {
                _3573 = _1624;
            }
            else
            {
                if (_3576 == 2)
                {
                    _3573 = _2161;
                }
                else
                {
                    if (_3576 == 3)
                    {
                        _3573 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3573 = _2922;
                    }
                }
            }
            int _3593 = S3_ALPHA_ARG2 & 15;
            vec4 _3590;
            if (_3593 == 0)
            {
                _3590 = _1624;
            }
            else
            {
                if (_3593 == 2)
                {
                    _3590 = _2161;
                }
                else
                {
                    if (_3593 == 3)
                    {
                        _3590 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3590 = _2922;
                    }
                }
            }
            vec4 _3607;
            if (S3_ALPHA_OP == 2)
            {
                _3607 = _3573;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3607 = _3590;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3607 = _3573 * _3590;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3607 = (_3573 * _3590) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3607 = _3573 + _3590;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3607 = mix(_3590, _3573, vec4(_2161.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3607 = mix(_3590, _3573, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3607 = mix(_3590, _3573, vec4(_2922.w));
                                        }
                                        else
                                        {
                                            _3607 = _2922;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2922 = vec4(_3524.xyz, _3607.w);
        }
        _5738 = _2922;
        vec4 _3657;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3657 = vec4(clamp(_1426.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1426.w);
                break;
            }
            _3657 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1426.w);
            break;
        } while(false);
        vec4 _3701;
        if (STAGES > 0)
        {
            int _3741 = S0_COLOR_ARG1 & 15;
            vec4 _3738;
            if (_3741 == 0)
            {
                _3738 = _3657;
            }
            else
            {
                if (_3741 == 2)
                {
                    _3738 = _1927;
                }
                else
                {
                    if (_3741 == 3)
                    {
                        _3738 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3738 = _3657;
                    }
                }
            }
            int _3758 = S0_COLOR_ARG2 & 15;
            vec4 _3755;
            if (_3758 == 0)
            {
                _3755 = _3657;
            }
            else
            {
                if (_3758 == 2)
                {
                    _3755 = _1927;
                }
                else
                {
                    if (_3758 == 3)
                    {
                        _3755 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3755 = _3657;
                    }
                }
            }
            vec4 _3772;
            if (S0_COLOR_OP == 2)
            {
                _3772 = _3738;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3772 = _3755;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3772 = _3738 * _3755;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3772 = (_3738 * _3755) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3772 = _3738 + _3755;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3772 = mix(_3755, _3738, vec4(_1927.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3772 = mix(_3755, _3738, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3772 = mix(_3755, _3738, vec4(_3657.w));
                                        }
                                        else
                                        {
                                            _3772 = _3657;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3824 = S0_ALPHA_ARG1 & 15;
            vec4 _3821;
            if (_3824 == 0)
            {
                _3821 = _3657;
            }
            else
            {
                if (_3824 == 2)
                {
                    _3821 = _1927;
                }
                else
                {
                    if (_3824 == 3)
                    {
                        _3821 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3821 = _3657;
                    }
                }
            }
            int _3841 = S0_ALPHA_ARG2 & 15;
            vec4 _3838;
            if (_3841 == 0)
            {
                _3838 = _3657;
            }
            else
            {
                if (_3841 == 2)
                {
                    _3838 = _1927;
                }
                else
                {
                    if (_3841 == 3)
                    {
                        _3838 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3838 = _3657;
                    }
                }
            }
            vec4 _3855;
            if (S0_ALPHA_OP == 2)
            {
                _3855 = _3821;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3855 = _3838;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3855 = _3821 * _3838;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3855 = (_3821 * _3838) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3855 = _3821 + _3838;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3855 = mix(_3838, _3821, vec4(_1927.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3855 = mix(_3838, _3821, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3855 = mix(_3838, _3821, vec4(_3657.w));
                                        }
                                        else
                                        {
                                            _3855 = _3657;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3701 = vec4(_3772.xyz, _3855.w);
        }
        else
        {
            _3701 = _3657;
        }
        if (STAGES > 1)
        {
            int _3918 = S1_COLOR_ARG1 & 15;
            vec4 _3915;
            if (_3918 == 0)
            {
                _3915 = _3657;
            }
            else
            {
                if (_3918 == 2)
                {
                    _3915 = _2005;
                }
                else
                {
                    if (_3918 == 3)
                    {
                        _3915 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3915 = _3701;
                    }
                }
            }
            int _3935 = S1_COLOR_ARG2 & 15;
            vec4 _3932;
            if (_3935 == 0)
            {
                _3932 = _3657;
            }
            else
            {
                if (_3935 == 2)
                {
                    _3932 = _2005;
                }
                else
                {
                    if (_3935 == 3)
                    {
                        _3932 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3932 = _3701;
                    }
                }
            }
            vec4 _3949;
            if (S1_COLOR_OP == 2)
            {
                _3949 = _3915;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3949 = _3932;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3949 = _3915 * _3932;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3949 = (_3915 * _3932) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3949 = _3915 + _3932;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3949 = mix(_3932, _3915, vec4(_2005.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3949 = mix(_3932, _3915, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3949 = mix(_3932, _3915, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _3949 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4001 = S1_ALPHA_ARG1 & 15;
            vec4 _3998;
            if (_4001 == 0)
            {
                _3998 = _3657;
            }
            else
            {
                if (_4001 == 2)
                {
                    _3998 = _2005;
                }
                else
                {
                    if (_4001 == 3)
                    {
                        _3998 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3998 = _3701;
                    }
                }
            }
            int _4018 = S1_ALPHA_ARG2 & 15;
            vec4 _4015;
            if (_4018 == 0)
            {
                _4015 = _3657;
            }
            else
            {
                if (_4018 == 2)
                {
                    _4015 = _2005;
                }
                else
                {
                    if (_4018 == 3)
                    {
                        _4015 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4015 = _3701;
                    }
                }
            }
            vec4 _4032;
            if (S1_ALPHA_OP == 2)
            {
                _4032 = _3998;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4032 = _4015;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4032 = _3998 * _4015;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4032 = (_3998 * _4015) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4032 = _3998 + _4015;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4032 = mix(_4015, _3998, vec4(_2005.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4032 = mix(_4015, _3998, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4032 = mix(_4015, _3998, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _4032 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3701 = vec4(_3949.xyz, _4032.w);
        }
        if (STAGES > 2)
        {
            int _4095 = S2_COLOR_ARG1 & 15;
            vec4 _4092;
            if (_4095 == 0)
            {
                _4092 = _3657;
            }
            else
            {
                if (_4095 == 2)
                {
                    _4092 = _2083;
                }
                else
                {
                    if (_4095 == 3)
                    {
                        _4092 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4092 = _3701;
                    }
                }
            }
            int _4112 = S2_COLOR_ARG2 & 15;
            vec4 _4109;
            if (_4112 == 0)
            {
                _4109 = _3657;
            }
            else
            {
                if (_4112 == 2)
                {
                    _4109 = _2083;
                }
                else
                {
                    if (_4112 == 3)
                    {
                        _4109 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4109 = _3701;
                    }
                }
            }
            vec4 _4126;
            if (S2_COLOR_OP == 2)
            {
                _4126 = _4092;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4126 = _4109;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4126 = _4092 * _4109;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4126 = (_4092 * _4109) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4126 = _4092 + _4109;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4126 = mix(_4109, _4092, vec4(_2083.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4126 = mix(_4109, _4092, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4126 = mix(_4109, _4092, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _4126 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4178 = S2_ALPHA_ARG1 & 15;
            vec4 _4175;
            if (_4178 == 0)
            {
                _4175 = _3657;
            }
            else
            {
                if (_4178 == 2)
                {
                    _4175 = _2083;
                }
                else
                {
                    if (_4178 == 3)
                    {
                        _4175 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4175 = _3701;
                    }
                }
            }
            int _4195 = S2_ALPHA_ARG2 & 15;
            vec4 _4192;
            if (_4195 == 0)
            {
                _4192 = _3657;
            }
            else
            {
                if (_4195 == 2)
                {
                    _4192 = _2083;
                }
                else
                {
                    if (_4195 == 3)
                    {
                        _4192 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4192 = _3701;
                    }
                }
            }
            vec4 _4209;
            if (S2_ALPHA_OP == 2)
            {
                _4209 = _4175;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4209 = _4192;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4209 = _4175 * _4192;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4209 = (_4175 * _4192) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4209 = _4175 + _4192;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4209 = mix(_4192, _4175, vec4(_2083.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4209 = mix(_4192, _4175, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4209 = mix(_4192, _4175, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _4209 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3701 = vec4(_4126.xyz, _4209.w);
        }
        if (STAGES > 3)
        {
            int _4272 = S3_COLOR_ARG1 & 15;
            vec4 _4269;
            if (_4272 == 0)
            {
                _4269 = _3657;
            }
            else
            {
                if (_4272 == 2)
                {
                    _4269 = _2161;
                }
                else
                {
                    if (_4272 == 3)
                    {
                        _4269 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4269 = _3701;
                    }
                }
            }
            int _4289 = S3_COLOR_ARG2 & 15;
            vec4 _4286;
            if (_4289 == 0)
            {
                _4286 = _3657;
            }
            else
            {
                if (_4289 == 2)
                {
                    _4286 = _2161;
                }
                else
                {
                    if (_4289 == 3)
                    {
                        _4286 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4286 = _3701;
                    }
                }
            }
            vec4 _4303;
            if (S3_COLOR_OP == 2)
            {
                _4303 = _4269;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4303 = _4286;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4303 = _4269 * _4286;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4303 = (_4269 * _4286) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4303 = _4269 + _4286;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4303 = mix(_4286, _4269, vec4(_2161.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4303 = mix(_4286, _4269, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4303 = mix(_4286, _4269, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _4303 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4355 = S3_ALPHA_ARG1 & 15;
            vec4 _4352;
            if (_4355 == 0)
            {
                _4352 = _3657;
            }
            else
            {
                if (_4355 == 2)
                {
                    _4352 = _2161;
                }
                else
                {
                    if (_4355 == 3)
                    {
                        _4352 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4352 = _3701;
                    }
                }
            }
            int _4372 = S3_ALPHA_ARG2 & 15;
            vec4 _4369;
            if (_4372 == 0)
            {
                _4369 = _3657;
            }
            else
            {
                if (_4372 == 2)
                {
                    _4369 = _2161;
                }
                else
                {
                    if (_4372 == 3)
                    {
                        _4369 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4369 = _3701;
                    }
                }
            }
            vec4 _4386;
            if (S3_ALPHA_OP == 2)
            {
                _4386 = _4352;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4386 = _4369;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4386 = _4352 * _4369;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4386 = (_4352 * _4369) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4386 = _4352 + _4369;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4386 = mix(_4369, _4352, vec4(_2161.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4386 = mix(_4369, _4352, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4386 = mix(_4369, _4352, vec4(_3701.w));
                                        }
                                        else
                                        {
                                            _4386 = _3701;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3701 = vec4(_4303.xyz, _4386.w);
        }
        _5739 = _3701;
    }
    vec4 _1631 = vec4(0.0, 0.0, 0.0, vDiffuse.w);
    vec4 _4435;
    if (STAGES > 0)
    {
        int _4475 = S0_COLOR_ARG1 & 15;
        vec4 _4472;
        if (_4475 == 0)
        {
            _4472 = _1631;
        }
        else
        {
            if (_4475 == 2)
            {
                _4472 = _1927;
            }
            else
            {
                if (_4475 == 3)
                {
                    _4472 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4472 = _1631;
                }
            }
        }
        int _4492 = S0_COLOR_ARG2 & 15;
        vec4 _4489;
        if (_4492 == 0)
        {
            _4489 = _1631;
        }
        else
        {
            if (_4492 == 2)
            {
                _4489 = _1927;
            }
            else
            {
                if (_4492 == 3)
                {
                    _4489 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4489 = _1631;
                }
            }
        }
        vec4 _4506;
        if (S0_COLOR_OP == 2)
        {
            _4506 = _4472;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _4506 = _4489;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _4506 = _4472 * _4489;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _4506 = (_4472 * _4489) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _4506 = _4472 + _4489;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _4506 = mix(_4489, _4472, vec4(_1927.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _4506 = mix(_4489, _4472, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _4506 = mix(_4489, _4472, vec4(vDiffuse.w));
                                    }
                                    else
                                    {
                                        _4506 = _1631;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4558 = S0_ALPHA_ARG1 & 15;
        vec4 _4555;
        if (_4558 == 0)
        {
            _4555 = _1631;
        }
        else
        {
            if (_4558 == 2)
            {
                _4555 = _1927;
            }
            else
            {
                if (_4558 == 3)
                {
                    _4555 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4555 = _1631;
                }
            }
        }
        int _4575 = S0_ALPHA_ARG2 & 15;
        vec4 _4572;
        if (_4575 == 0)
        {
            _4572 = _1631;
        }
        else
        {
            if (_4575 == 2)
            {
                _4572 = _1927;
            }
            else
            {
                if (_4575 == 3)
                {
                    _4572 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4572 = _1631;
                }
            }
        }
        vec4 _4589;
        if (S0_ALPHA_OP == 2)
        {
            _4589 = _4555;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _4589 = _4572;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _4589 = _4555 * _4572;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _4589 = (_4555 * _4572) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _4589 = _4555 + _4572;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _4589 = mix(_4572, _4555, vec4(_1927.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _4589 = mix(_4572, _4555, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _4589 = mix(_4572, _4555, vec4(vDiffuse.w));
                                    }
                                    else
                                    {
                                        _4589 = _1631;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4435 = vec4(_4506.xyz, _4589.w);
    }
    else
    {
        _4435 = _1631;
    }
    if (STAGES > 1)
    {
        int _4652 = S1_COLOR_ARG1 & 15;
        vec4 _4649;
        if (_4652 == 0)
        {
            _4649 = _1631;
        }
        else
        {
            if (_4652 == 2)
            {
                _4649 = _2005;
            }
            else
            {
                if (_4652 == 3)
                {
                    _4649 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4649 = _4435;
                }
            }
        }
        int _4669 = S1_COLOR_ARG2 & 15;
        vec4 _4666;
        if (_4669 == 0)
        {
            _4666 = _1631;
        }
        else
        {
            if (_4669 == 2)
            {
                _4666 = _2005;
            }
            else
            {
                if (_4669 == 3)
                {
                    _4666 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4666 = _4435;
                }
            }
        }
        vec4 _4683;
        if (S1_COLOR_OP == 2)
        {
            _4683 = _4649;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4683 = _4666;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4683 = _4649 * _4666;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4683 = (_4649 * _4666) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4683 = _4649 + _4666;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4683 = mix(_4666, _4649, vec4(_2005.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4683 = mix(_4666, _4649, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4683 = mix(_4666, _4649, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _4683 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4735 = S1_ALPHA_ARG1 & 15;
        vec4 _4732;
        if (_4735 == 0)
        {
            _4732 = _1631;
        }
        else
        {
            if (_4735 == 2)
            {
                _4732 = _2005;
            }
            else
            {
                if (_4735 == 3)
                {
                    _4732 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4732 = _4435;
                }
            }
        }
        int _4752 = S1_ALPHA_ARG2 & 15;
        vec4 _4749;
        if (_4752 == 0)
        {
            _4749 = _1631;
        }
        else
        {
            if (_4752 == 2)
            {
                _4749 = _2005;
            }
            else
            {
                if (_4752 == 3)
                {
                    _4749 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4749 = _4435;
                }
            }
        }
        vec4 _4766;
        if (S1_ALPHA_OP == 2)
        {
            _4766 = _4732;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4766 = _4749;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4766 = _4732 * _4749;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4766 = (_4732 * _4749) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4766 = _4732 + _4749;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4766 = mix(_4749, _4732, vec4(_2005.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4766 = mix(_4749, _4732, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4766 = mix(_4749, _4732, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _4766 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4435 = vec4(_4683.xyz, _4766.w);
    }
    if (STAGES > 2)
    {
        int _4829 = S2_COLOR_ARG1 & 15;
        vec4 _4826;
        if (_4829 == 0)
        {
            _4826 = _1631;
        }
        else
        {
            if (_4829 == 2)
            {
                _4826 = _2083;
            }
            else
            {
                if (_4829 == 3)
                {
                    _4826 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4826 = _4435;
                }
            }
        }
        int _4846 = S2_COLOR_ARG2 & 15;
        vec4 _4843;
        if (_4846 == 0)
        {
            _4843 = _1631;
        }
        else
        {
            if (_4846 == 2)
            {
                _4843 = _2083;
            }
            else
            {
                if (_4846 == 3)
                {
                    _4843 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4843 = _4435;
                }
            }
        }
        vec4 _4860;
        if (S2_COLOR_OP == 2)
        {
            _4860 = _4826;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4860 = _4843;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4860 = _4826 * _4843;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4860 = (_4826 * _4843) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4860 = _4826 + _4843;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4860 = mix(_4843, _4826, vec4(_2083.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4860 = mix(_4843, _4826, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4860 = mix(_4843, _4826, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _4860 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4912 = S2_ALPHA_ARG1 & 15;
        vec4 _4909;
        if (_4912 == 0)
        {
            _4909 = _1631;
        }
        else
        {
            if (_4912 == 2)
            {
                _4909 = _2083;
            }
            else
            {
                if (_4912 == 3)
                {
                    _4909 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4909 = _4435;
                }
            }
        }
        int _4929 = S2_ALPHA_ARG2 & 15;
        vec4 _4926;
        if (_4929 == 0)
        {
            _4926 = _1631;
        }
        else
        {
            if (_4929 == 2)
            {
                _4926 = _2083;
            }
            else
            {
                if (_4929 == 3)
                {
                    _4926 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4926 = _4435;
                }
            }
        }
        vec4 _4943;
        if (S2_ALPHA_OP == 2)
        {
            _4943 = _4909;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4943 = _4926;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4943 = _4909 * _4926;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4943 = (_4909 * _4926) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4943 = _4909 + _4926;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4943 = mix(_4926, _4909, vec4(_2083.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4943 = mix(_4926, _4909, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4943 = mix(_4926, _4909, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _4943 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4435 = vec4(_4860.xyz, _4943.w);
    }
    if (STAGES > 3)
    {
        int _5006 = S3_COLOR_ARG1 & 15;
        vec4 _5003;
        if (_5006 == 0)
        {
            _5003 = _1631;
        }
        else
        {
            if (_5006 == 2)
            {
                _5003 = _2161;
            }
            else
            {
                if (_5006 == 3)
                {
                    _5003 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5003 = _4435;
                }
            }
        }
        int _5023 = S3_COLOR_ARG2 & 15;
        vec4 _5020;
        if (_5023 == 0)
        {
            _5020 = _1631;
        }
        else
        {
            if (_5023 == 2)
            {
                _5020 = _2161;
            }
            else
            {
                if (_5023 == 3)
                {
                    _5020 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5020 = _4435;
                }
            }
        }
        vec4 _5037;
        if (S3_COLOR_OP == 2)
        {
            _5037 = _5003;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _5037 = _5020;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _5037 = _5003 * _5020;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _5037 = (_5003 * _5020) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _5037 = _5003 + _5020;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _5037 = mix(_5020, _5003, vec4(_2161.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _5037 = mix(_5020, _5003, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _5037 = mix(_5020, _5003, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _5037 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _5089 = S3_ALPHA_ARG1 & 15;
        vec4 _5086;
        if (_5089 == 0)
        {
            _5086 = _1631;
        }
        else
        {
            if (_5089 == 2)
            {
                _5086 = _2161;
            }
            else
            {
                if (_5089 == 3)
                {
                    _5086 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5086 = _4435;
                }
            }
        }
        int _5106 = S3_ALPHA_ARG2 & 15;
        vec4 _5103;
        if (_5106 == 0)
        {
            _5103 = _1631;
        }
        else
        {
            if (_5106 == 2)
            {
                _5103 = _2161;
            }
            else
            {
                if (_5106 == 3)
                {
                    _5103 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5103 = _4435;
                }
            }
        }
        vec4 _5120;
        if (S3_ALPHA_OP == 2)
        {
            _5120 = _5086;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _5120 = _5103;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _5120 = _5086 * _5103;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _5120 = (_5086 * _5103) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _5120 = _5086 + _5103;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _5120 = mix(_5103, _5086, vec4(_2161.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _5120 = mix(_5103, _5086, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _5120 = mix(_5103, _5086, vec4(_4435.w));
                                    }
                                    else
                                    {
                                        _5120 = _4435;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4435 = vec4(_5037.xyz, _5120.w);
    }
    _5738 = _4435;
    if (ALPHA_TEST != 0)
    {
        if (_5737.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5744 = _5737;
    vec4 _5745 = _5738;
    vec4 _5746 = _5739;
    vec3 _5169;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _5230 = length(vNormal.xyz);
        vec3 _5227;
        if (_5230 > 9.9999999747524270787835121154785e-07)
        {
            _5227 = vNormal.xyz / vec3(_5230);
        }
        else
        {
            _5227 = vec3(0.0, 0.0, -1.0);
        }
        _5169 = _5227;
    }
    else
    {
        vec3 _5223 = dFdx(vView.xyz);
        vec3 _5226 = dFdy(vView.xyz);
        vec3 _5198 = normalize(cross(_5223, _5226));
        vec3 _5192;
        if (dot(_5198, vView.xyz) > 0.0)
        {
            _5192 = -_5198;
        }
        else
        {
            _5192 = _5198;
        }
        float _5205 = length(vNormal.xyz);
        if (_5205 > 9.9999999747524270787835121154785e-07)
        {
            _5192 = vNormal.xyz / vec3(_5205);
        }
        else
        {
            _5192 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_5192, _5192) < (-0.89999997615814208984375))
        {
            _5192 = -_5192;
        }
        _5169 = _5192;
    }
    vec3 _5239;
    if (lit)
    {
        vec3 _5349 = clamp(_5744.xyz, vec3(0.0), vec3(1.0));
        vec3 _5355 = abs(_5349);
        vec3 _5357 = _5355 * vec3(0.077399380505084991455078125);
        vec3 _5362 = pow((_5355 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5350;
        if (_5355.x <= 0.040449999272823333740234375)
        {
            _5350 = _5357.x;
        }
        else
        {
            _5350 = _5362.x;
        }
        float _5351;
        if (_5355.y <= 0.040449999272823333740234375)
        {
            _5351 = _5357.y;
        }
        else
        {
            _5351 = _5362.y;
        }
        float _5352;
        if (_5355.z <= 0.040449999272823333740234375)
        {
            _5352 = _5357.z;
        }
        else
        {
            _5352 = _5362.z;
        }
        vec3 _5394 = clamp(_5745.xyz, vec3(0.0), vec3(1.0));
        vec3 _5400 = abs(_5394);
        vec3 _5402 = _5400 * vec3(0.077399380505084991455078125);
        vec3 _5407 = pow((_5400 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5395;
        if (_5400.x <= 0.040449999272823333740234375)
        {
            _5395 = _5402.x;
        }
        else
        {
            _5395 = _5407.x;
        }
        float _5396;
        if (_5400.y <= 0.040449999272823333740234375)
        {
            _5396 = _5402.y;
        }
        else
        {
            _5396 = _5407.y;
        }
        float _5397;
        if (_5400.z <= 0.040449999272823333740234375)
        {
            _5397 = _5402.z;
        }
        else
        {
            _5397 = _5407.z;
        }
        _5239 = max((vec3(ivec3(sign(_5349))) * vec3(_5350, _5351, _5352)) - (vec3(ivec3(sign(_5394))) * vec3(_5395, _5396, _5397)), vec3(0.0));
    }
    else
    {
        _5239 = vec3(0.0);
    }
    float _5264 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
    bool _5443 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _5240;
    if (lit)
    {
        _5240 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _5240 = false;
    }
    float _5241;
    if (_5240)
    {
        _5241 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _5241 = 0.0;
    }
    if (_5443)
    {
        _5241 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5715 = vec4(_5239, _5241);
    int _5291 = (SceneObject_1.gObjectFlags.x >> 8) & 255;
    int _5242;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _5242 = 3;
        }
        else
        {
            _5242 = 1;
        }
    }
    else
    {
        _5242 = 0;
    }
    vec3 _5465 = _5169 / vec3((abs(_5169.x) + abs(_5169.y)) + abs(_5169.z));
    vec2 _5451;
    if (_5465.z < 0.0)
    {
        float _5452;
        if (_5465.x >= 0.0)
        {
            _5452 = 1.0;
        }
        else
        {
            _5452 = -1.0;
        }
        float _5453;
        if (_5465.y >= 0.0)
        {
            _5453 = 1.0;
        }
        else
        {
            _5453 = -1.0;
        }
        _5451 = (vec2(1.0) - abs(_5465.yx)) * vec2(_5452, _5453);
    }
    else
    {
        _5451 = _5465.xy;
    }
    if (lit)
    {
        int _5304 = _5242;
        if (_5443)
        {
            _5242 = 1024;
        }
        else
        {
            _5242 = 0;
        }
        _5241 = float((_5304 + (_5291 << 2)) + _5242);
    }
    else
    {
        _5241 = 0.0;
    }
    vec4 _5716 = vec4((_5451 * 0.5) + vec2(0.5), _5264, _5241);
    vec3 _5496 = clamp(_5744.xyz, vec3(0.0), vec3(1.0));
    vec3 _5502 = abs(_5496);
    vec3 _5504 = _5502 * vec3(0.077399380505084991455078125);
    vec3 _5509 = pow((_5502 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5497;
    if (_5502.x <= 0.040449999272823333740234375)
    {
        _5497 = _5504.x;
    }
    else
    {
        _5497 = _5509.x;
    }
    float _5498;
    if (_5502.y <= 0.040449999272823333740234375)
    {
        _5498 = _5504.y;
    }
    else
    {
        _5498 = _5509.y;
    }
    float _5499;
    if (_5502.z <= 0.040449999272823333740234375)
    {
        _5499 = _5504.z;
    }
    else
    {
        _5499 = _5509.z;
    }
    vec3 _5541 = clamp(_5745.xyz, vec3(0.0), vec3(1.0));
    vec3 _5547 = abs(_5541);
    vec3 _5549 = _5547 * vec3(0.077399380505084991455078125);
    vec3 _5554 = pow((_5547 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5542;
    if (_5547.x <= 0.040449999272823333740234375)
    {
        _5542 = _5549.x;
    }
    else
    {
        _5542 = _5554.x;
    }
    float _5543;
    if (_5547.y <= 0.040449999272823333740234375)
    {
        _5543 = _5549.y;
    }
    else
    {
        _5543 = _5554.y;
    }
    float _5544;
    if (_5547.z <= 0.040449999272823333740234375)
    {
        _5544 = _5549.z;
    }
    else
    {
        _5544 = _5554.z;
    }
    _5715 = vec4(max((vec3(ivec3(sign(_5496))) * vec3(_5497, _5498, _5499)) - (vec3(ivec3(sign(_5541))) * vec3(_5542, _5543, _5544)), vec3(0.0)), 0.0);
    vec3 _5600 = dFdx(vView.xyz);
    vec3 _5603 = dFdy(vView.xyz);
    vec3 _5590 = normalize(cross(_5600, _5603));
    vec3 _5584;
    if (dot(_5590, vView.xyz) > 0.0)
    {
        _5584 = -_5590;
    }
    else
    {
        _5584 = _5590;
    }
    vec3 _5618 = _5584 / vec3((abs(_5584.x) + abs(_5584.y)) + abs(_5584.z));
    vec2 _5604;
    if (_5618.z < 0.0)
    {
        float _5605;
        if (_5618.x >= 0.0)
        {
            _5605 = 1.0;
        }
        else
        {
            _5605 = -1.0;
        }
        float _5606;
        if (_5618.y >= 0.0)
        {
            _5606 = 1.0;
        }
        else
        {
            _5606 = -1.0;
        }
        _5604 = (vec2(1.0) - abs(_5618.yx)) * vec2(_5605, _5606);
    }
    else
    {
        _5604 = _5618.xy;
    }
    _5716 = vec4((_5604 * 0.5) + vec2(0.5), _5264, float(2048 + (_5291 << 2)));
    float _5647;
    if (vView.w != 0.0)
    {
        _5647 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _5647 = 1.0;
    }
    vec4 _5717 = vec4(SceneEnvironment_1.gFogColor.xyz, _5647);
    vec3 _5672 = clamp(_5746.xyz, vec3(0.0), vec3(1.0));
    vec3 _5678 = abs(_5672);
    vec3 _5680 = _5678 * vec3(0.077399380505084991455078125);
    vec3 _5685 = pow((_5678 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5673;
    if (_5678.x <= 0.040449999272823333740234375)
    {
        _5673 = _5680.x;
    }
    else
    {
        _5673 = _5685.x;
    }
    float _5674;
    if (_5678.y <= 0.040449999272823333740234375)
    {
        _5674 = _5680.y;
    }
    else
    {
        _5674 = _5685.y;
    }
    float _5675;
    if (_5678.z <= 0.040449999272823333740234375)
    {
        _5675 = _5680.z;
    }
    else
    {
        _5675 = _5685.z;
    }
    rhi_FragColor = _5715;
    rhi_FragColor1 = _5716;
    rhi_FragColor2 = _5717;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5672))) * vec3(_5673, _5674, _5675), 1.0);
}

