#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneDeferred.slang (PSGBufferVariant SCENE_MOTION=1 SCENE_SURFACE=3), не править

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
    vec4 _1472;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1472 = vDiffuse;
    }
    else
    {
        _1472 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1503 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1504 = STAGES > 0;
    vec4 _1490;
    if (_1504)
    {
        if (S0_TEX != 0)
        {
            vec2 _1692;
            if (S0_UV == 1)
            {
                _1692 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1692 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1692 = vUv3;
                    }
                    else
                    {
                        _1692 = vUv0;
                    }
                }
            }
            _1490 = texture(tex0, _1692);
        }
        else
        {
            _1490 = vec4(1.0);
        }
    }
    else
    {
        _1490 = vec4(1.0);
    }
    bool _1516 = STAGES > 1;
    vec4 _1491;
    vec2 _1492;
    if (_1516)
    {
        if (S1_TEX != 0)
        {
            vec2 _1712;
            if (S1_UV == 1)
            {
                _1712 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1712 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1712 = vUv3;
                    }
                    else
                    {
                        _1712 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1732;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1751 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1754 = cos(_1751) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1756 = sin(_1751) * SceneMaterial_1.gStageBump.data[0].x;
                        _1732 = vec4(_1754, _1756, -_1756, _1754);
                    }
                    else
                    {
                        _1732 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1768 = ((_1490.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1770 = _1768.x;
                    float _1773 = _1768.y;
                    _1492 = _1712 + vec2((_1732.x * _1770) + (_1732.z * _1773), (_1732.y * _1770) + (_1732.w * _1773));
                }
                else
                {
                    _1492 = _1712;
                }
            }
            else
            {
                _1492 = _1712;
            }
            _1491 = texture(tex1, _1492);
        }
        else
        {
            _1491 = vec4(1.0);
        }
    }
    else
    {
        _1491 = vec4(1.0);
    }
    bool _1541 = STAGES > 2;
    vec4 _1493;
    if (_1541)
    {
        if (S2_TEX != 0)
        {
            vec2 _1782;
            if (S2_UV == 1)
            {
                _1782 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1782 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1782 = vUv3;
                    }
                    else
                    {
                        _1782 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1802;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1821 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1824 = cos(_1821) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1826 = sin(_1821) * SceneMaterial_1.gStageBump.data[1].x;
                        _1802 = vec4(_1824, _1826, -_1826, _1824);
                    }
                    else
                    {
                        _1802 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1838 = ((_1491.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1840 = _1838.x;
                    float _1843 = _1838.y;
                    _1492 = _1782 + vec2((_1802.x * _1840) + (_1802.z * _1843), (_1802.y * _1840) + (_1802.w * _1843));
                }
                else
                {
                    _1492 = _1782;
                }
            }
            else
            {
                _1492 = _1782;
            }
            _1493 = texture(tex2, _1492);
        }
        else
        {
            _1493 = vec4(1.0);
        }
    }
    else
    {
        _1493 = vec4(1.0);
    }
    bool _1566 = STAGES > 3;
    vec4 _1494;
    if (_1566)
    {
        if (S3_TEX != 0)
        {
            vec2 _1852;
            if (S3_UV == 1)
            {
                _1852 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1852 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1852 = vUv3;
                    }
                    else
                    {
                        _1852 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1872;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1891 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1894 = cos(_1891) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1896 = sin(_1891) * SceneMaterial_1.gStageBump.data[2].x;
                        _1872 = vec4(_1894, _1896, -_1896, _1894);
                    }
                    else
                    {
                        _1872 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1908 = ((_1493.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1910 = _1908.x;
                    float _1913 = _1908.y;
                    _1492 = _1852 + vec2((_1872.x * _1910) + (_1872.z * _1913), (_1872.y * _1910) + (_1872.w * _1913));
                }
                else
                {
                    _1492 = _1852;
                }
            }
            else
            {
                _1492 = _1852;
            }
            _1494 = texture(tex3, _1492);
        }
        else
        {
            _1494 = vec4(1.0);
        }
    }
    else
    {
        _1494 = vec4(1.0);
    }
    if (_1504)
    {
        if (S0_TEX == 2)
        {
            if (_1490.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1516)
    {
        if (S1_TEX == 2)
        {
            if (_1491.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1541)
    {
        if (S2_TEX == 2)
        {
            if (_1493.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1566)
    {
        if (S3_TEX == 2)
        {
            if (_1494.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1495;
    if (_1503)
    {
        _1495 = S0_COLOR_OP != 22;
    }
    else
    {
        _1495 = false;
    }
    vec4 _1922;
    if (_1495)
    {
        vec3 _1971 = clamp(_1490.xyz, vec3(0.0), vec3(1.0));
        vec3 _1939 = _1971 * 12.9200000762939453125;
        vec3 _1943 = (pow(_1971, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1933;
        if (_1971.x <= 0.003130800090730190277099609375)
        {
            _1933 = _1939.x;
        }
        else
        {
            _1933 = _1943.x;
        }
        float _1934;
        if (_1971.y <= 0.003130800090730190277099609375)
        {
            _1934 = _1939.y;
        }
        else
        {
            _1934 = _1943.y;
        }
        float _1935;
        if (_1971.z <= 0.003130800090730190277099609375)
        {
            _1935 = _1939.z;
        }
        else
        {
            _1935 = _1943.z;
        }
        _1922 = vec4(vec3(_1933, _1934, _1935), _1490.w);
    }
    else
    {
        _1922 = _1490;
    }
    bool _1972;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1972 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _1972 = false;
    }
    vec4 _1973;
    if (_1972)
    {
        _1973 = vec4(0.0, 0.0, 0.0, _1922.w);
    }
    else
    {
        _1973 = _1922;
    }
    if (_1503)
    {
        _1495 = S1_COLOR_OP != 22;
    }
    else
    {
        _1495 = false;
    }
    vec4 _2000;
    if (_1495)
    {
        vec3 _2049 = clamp(_1491.xyz, vec3(0.0), vec3(1.0));
        vec3 _2017 = _2049 * 12.9200000762939453125;
        vec3 _2021 = (pow(_2049, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2011;
        if (_2049.x <= 0.003130800090730190277099609375)
        {
            _2011 = _2017.x;
        }
        else
        {
            _2011 = _2021.x;
        }
        float _2012;
        if (_2049.y <= 0.003130800090730190277099609375)
        {
            _2012 = _2017.y;
        }
        else
        {
            _2012 = _2021.y;
        }
        float _2013;
        if (_2049.z <= 0.003130800090730190277099609375)
        {
            _2013 = _2017.z;
        }
        else
        {
            _2013 = _2021.z;
        }
        _2000 = vec4(vec3(_2011, _2012, _2013), _1491.w);
    }
    else
    {
        _2000 = _1491;
    }
    bool _2050;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2050 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _2050 = false;
    }
    vec4 _2051;
    if (_2050)
    {
        _2051 = vec4(0.0, 0.0, 0.0, _2000.w);
    }
    else
    {
        _2051 = _2000;
    }
    if (_1503)
    {
        _1495 = S2_COLOR_OP != 22;
    }
    else
    {
        _1495 = false;
    }
    vec4 _2078;
    if (_1495)
    {
        vec3 _2127 = clamp(_1493.xyz, vec3(0.0), vec3(1.0));
        vec3 _2095 = _2127 * 12.9200000762939453125;
        vec3 _2099 = (pow(_2127, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2089;
        if (_2127.x <= 0.003130800090730190277099609375)
        {
            _2089 = _2095.x;
        }
        else
        {
            _2089 = _2099.x;
        }
        float _2090;
        if (_2127.y <= 0.003130800090730190277099609375)
        {
            _2090 = _2095.y;
        }
        else
        {
            _2090 = _2099.y;
        }
        float _2091;
        if (_2127.z <= 0.003130800090730190277099609375)
        {
            _2091 = _2095.z;
        }
        else
        {
            _2091 = _2099.z;
        }
        _2078 = vec4(vec3(_2089, _2090, _2091), _1493.w);
    }
    else
    {
        _2078 = _1493;
    }
    bool _2128;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2128 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2128 = false;
    }
    vec4 _2129;
    if (_2128)
    {
        _2129 = vec4(0.0, 0.0, 0.0, _2078.w);
    }
    else
    {
        _2129 = _2078;
    }
    vec4 _2156;
    if (_1503)
    {
        vec3 _2205 = clamp(_1494.xyz, vec3(0.0), vec3(1.0));
        vec3 _2173 = _2205 * 12.9200000762939453125;
        vec3 _2177 = (pow(_2205, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2167;
        if (_2205.x <= 0.003130800090730190277099609375)
        {
            _2167 = _2173.x;
        }
        else
        {
            _2167 = _2177.x;
        }
        float _2168;
        if (_2205.y <= 0.003130800090730190277099609375)
        {
            _2168 = _2173.y;
        }
        else
        {
            _2168 = _2177.y;
        }
        float _2169;
        if (_2205.z <= 0.003130800090730190277099609375)
        {
            _2169 = _2173.z;
        }
        else
        {
            _2169 = _2177.z;
        }
        _2156 = vec4(vec3(_2167, _2168, _2169), _1494.w);
    }
    else
    {
        _2156 = _1494;
    }
    bool _2206;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2206 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2206 = false;
    }
    vec4 _2207;
    if (_2206)
    {
        _2207 = vec4(0.0, 0.0, 0.0, _2156.w);
    }
    else
    {
        _2207 = _2156;
    }
    if (lit)
    {
        _1490 = _1472;
    }
    else
    {
        _1490 = vDiffuse;
    }
    vec4 _2234;
    if (STAGES > 0)
    {
        int _2274 = S0_COLOR_ARG1 & 15;
        vec4 _2271;
        if (_2274 == 0)
        {
            _2271 = _1490;
        }
        else
        {
            if (_2274 == 2)
            {
                _2271 = _1973;
            }
            else
            {
                if (_2274 == 3)
                {
                    _2271 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2271 = _1490;
                }
            }
        }
        int _2291 = S0_COLOR_ARG2 & 15;
        vec4 _2288;
        if (_2291 == 0)
        {
            _2288 = _1490;
        }
        else
        {
            if (_2291 == 2)
            {
                _2288 = _1973;
            }
            else
            {
                if (_2291 == 3)
                {
                    _2288 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2288 = _1490;
                }
            }
        }
        vec4 _2305;
        if (S0_COLOR_OP == 2)
        {
            _2305 = _2271;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2305 = _2288;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2305 = _2271 * _2288;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2305 = (_2271 * _2288) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2305 = _2271 + _2288;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2305 = mix(_2288, _2271, vec4(_1973.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2305 = mix(_2288, _2271, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2305 = mix(_2288, _2271, vec4(_1490.w));
                                    }
                                    else
                                    {
                                        _2305 = _1490;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2357 = S0_ALPHA_ARG1 & 15;
        vec4 _2354;
        if (_2357 == 0)
        {
            _2354 = _1490;
        }
        else
        {
            if (_2357 == 2)
            {
                _2354 = _1973;
            }
            else
            {
                if (_2357 == 3)
                {
                    _2354 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2354 = _1490;
                }
            }
        }
        int _2374 = S0_ALPHA_ARG2 & 15;
        vec4 _2371;
        if (_2374 == 0)
        {
            _2371 = _1490;
        }
        else
        {
            if (_2374 == 2)
            {
                _2371 = _1973;
            }
            else
            {
                if (_2374 == 3)
                {
                    _2371 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2371 = _1490;
                }
            }
        }
        vec4 _2388;
        if (S0_ALPHA_OP == 2)
        {
            _2388 = _2354;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2388 = _2371;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2388 = _2354 * _2371;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2388 = (_2354 * _2371) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2388 = _2354 + _2371;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2388 = mix(_2371, _2354, vec4(_1973.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2388 = mix(_2371, _2354, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2388 = mix(_2371, _2354, vec4(_1490.w));
                                    }
                                    else
                                    {
                                        _2388 = _1490;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2234 = vec4(_2305.xyz, _2388.w);
    }
    else
    {
        _2234 = _1490;
    }
    if (STAGES > 1)
    {
        int _2451 = S1_COLOR_ARG1 & 15;
        vec4 _2448;
        if (_2451 == 0)
        {
            _2448 = _1490;
        }
        else
        {
            if (_2451 == 2)
            {
                _2448 = _2051;
            }
            else
            {
                if (_2451 == 3)
                {
                    _2448 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2448 = _2234;
                }
            }
        }
        int _2468 = S1_COLOR_ARG2 & 15;
        vec4 _2465;
        if (_2468 == 0)
        {
            _2465 = _1490;
        }
        else
        {
            if (_2468 == 2)
            {
                _2465 = _2051;
            }
            else
            {
                if (_2468 == 3)
                {
                    _2465 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2465 = _2234;
                }
            }
        }
        vec4 _2482;
        if (S1_COLOR_OP == 2)
        {
            _2482 = _2448;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2482 = _2465;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2482 = _2448 * _2465;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2482 = (_2448 * _2465) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2482 = _2448 + _2465;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2482 = mix(_2465, _2448, vec4(_2051.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2482 = mix(_2465, _2448, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2482 = mix(_2465, _2448, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2482 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2534 = S1_ALPHA_ARG1 & 15;
        vec4 _2531;
        if (_2534 == 0)
        {
            _2531 = _1490;
        }
        else
        {
            if (_2534 == 2)
            {
                _2531 = _2051;
            }
            else
            {
                if (_2534 == 3)
                {
                    _2531 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2531 = _2234;
                }
            }
        }
        int _2551 = S1_ALPHA_ARG2 & 15;
        vec4 _2548;
        if (_2551 == 0)
        {
            _2548 = _1490;
        }
        else
        {
            if (_2551 == 2)
            {
                _2548 = _2051;
            }
            else
            {
                if (_2551 == 3)
                {
                    _2548 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2548 = _2234;
                }
            }
        }
        vec4 _2565;
        if (S1_ALPHA_OP == 2)
        {
            _2565 = _2531;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2565 = _2548;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2565 = _2531 * _2548;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2565 = (_2531 * _2548) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2565 = _2531 + _2548;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2565 = mix(_2548, _2531, vec4(_2051.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2565 = mix(_2548, _2531, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2565 = mix(_2548, _2531, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2565 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2234 = vec4(_2482.xyz, _2565.w);
    }
    if (STAGES > 2)
    {
        int _2628 = S2_COLOR_ARG1 & 15;
        vec4 _2625;
        if (_2628 == 0)
        {
            _2625 = _1490;
        }
        else
        {
            if (_2628 == 2)
            {
                _2625 = _2129;
            }
            else
            {
                if (_2628 == 3)
                {
                    _2625 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2625 = _2234;
                }
            }
        }
        int _2645 = S2_COLOR_ARG2 & 15;
        vec4 _2642;
        if (_2645 == 0)
        {
            _2642 = _1490;
        }
        else
        {
            if (_2645 == 2)
            {
                _2642 = _2129;
            }
            else
            {
                if (_2645 == 3)
                {
                    _2642 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2642 = _2234;
                }
            }
        }
        vec4 _2659;
        if (S2_COLOR_OP == 2)
        {
            _2659 = _2625;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2659 = _2642;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2659 = _2625 * _2642;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2659 = (_2625 * _2642) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2659 = _2625 + _2642;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2659 = mix(_2642, _2625, vec4(_2129.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2659 = mix(_2642, _2625, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2659 = mix(_2642, _2625, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2659 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2711 = S2_ALPHA_ARG1 & 15;
        vec4 _2708;
        if (_2711 == 0)
        {
            _2708 = _1490;
        }
        else
        {
            if (_2711 == 2)
            {
                _2708 = _2129;
            }
            else
            {
                if (_2711 == 3)
                {
                    _2708 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2708 = _2234;
                }
            }
        }
        int _2728 = S2_ALPHA_ARG2 & 15;
        vec4 _2725;
        if (_2728 == 0)
        {
            _2725 = _1490;
        }
        else
        {
            if (_2728 == 2)
            {
                _2725 = _2129;
            }
            else
            {
                if (_2728 == 3)
                {
                    _2725 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2725 = _2234;
                }
            }
        }
        vec4 _2742;
        if (S2_ALPHA_OP == 2)
        {
            _2742 = _2708;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2742 = _2725;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2742 = _2708 * _2725;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2742 = (_2708 * _2725) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2742 = _2708 + _2725;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2742 = mix(_2725, _2708, vec4(_2129.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2742 = mix(_2725, _2708, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2742 = mix(_2725, _2708, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2742 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2234 = vec4(_2659.xyz, _2742.w);
    }
    if (STAGES > 3)
    {
        int _2805 = S3_COLOR_ARG1 & 15;
        vec4 _2802;
        if (_2805 == 0)
        {
            _2802 = _1490;
        }
        else
        {
            if (_2805 == 2)
            {
                _2802 = _2207;
            }
            else
            {
                if (_2805 == 3)
                {
                    _2802 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2802 = _2234;
                }
            }
        }
        int _2822 = S3_COLOR_ARG2 & 15;
        vec4 _2819;
        if (_2822 == 0)
        {
            _2819 = _1490;
        }
        else
        {
            if (_2822 == 2)
            {
                _2819 = _2207;
            }
            else
            {
                if (_2822 == 3)
                {
                    _2819 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2819 = _2234;
                }
            }
        }
        vec4 _2836;
        if (S3_COLOR_OP == 2)
        {
            _2836 = _2802;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2836 = _2819;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2836 = _2802 * _2819;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2836 = (_2802 * _2819) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2836 = _2802 + _2819;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2836 = mix(_2819, _2802, vec4(_2207.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2836 = mix(_2819, _2802, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2836 = mix(_2819, _2802, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2836 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2888 = S3_ALPHA_ARG1 & 15;
        vec4 _2885;
        if (_2888 == 0)
        {
            _2885 = _1490;
        }
        else
        {
            if (_2888 == 2)
            {
                _2885 = _2207;
            }
            else
            {
                if (_2888 == 3)
                {
                    _2885 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2885 = _2234;
                }
            }
        }
        int _2905 = S3_ALPHA_ARG2 & 15;
        vec4 _2902;
        if (_2905 == 0)
        {
            _2902 = _1490;
        }
        else
        {
            if (_2905 == 2)
            {
                _2902 = _2207;
            }
            else
            {
                if (_2905 == 3)
                {
                    _2902 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2902 = _2234;
                }
            }
        }
        vec4 _2919;
        if (S3_ALPHA_OP == 2)
        {
            _2919 = _2885;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2919 = _2902;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2919 = _2885 * _2902;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2919 = (_2885 * _2902) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2919 = _2885 + _2902;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2919 = mix(_2902, _2885, vec4(_2207.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2919 = mix(_2902, _2885, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2919 = mix(_2902, _2885, vec4(_2234.w));
                                    }
                                    else
                                    {
                                        _2919 = _2234;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2234 = vec4(_2836.xyz, _2919.w);
    }
    vec4 _5815 = _2234;
    vec4 _5816 = _2234;
    vec4 _5817 = _2234;
    if (lit)
    {
        vec4 _1670 = vec4(0.0, 0.0, 0.0, _1472.w);
        vec4 _2968;
        if (STAGES > 0)
        {
            int _3008 = S0_COLOR_ARG1 & 15;
            vec4 _3005;
            if (_3008 == 0)
            {
                _3005 = _1670;
            }
            else
            {
                if (_3008 == 2)
                {
                    _3005 = _1973;
                }
                else
                {
                    if (_3008 == 3)
                    {
                        _3005 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3005 = _1670;
                    }
                }
            }
            int _3025 = S0_COLOR_ARG2 & 15;
            vec4 _3022;
            if (_3025 == 0)
            {
                _3022 = _1670;
            }
            else
            {
                if (_3025 == 2)
                {
                    _3022 = _1973;
                }
                else
                {
                    if (_3025 == 3)
                    {
                        _3022 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3022 = _1670;
                    }
                }
            }
            vec4 _3039;
            if (S0_COLOR_OP == 2)
            {
                _3039 = _3005;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3039 = _3022;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3039 = _3005 * _3022;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3039 = (_3005 * _3022) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3039 = _3005 + _3022;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3039 = mix(_3022, _3005, vec4(_1973.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3039 = mix(_3022, _3005, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3039 = mix(_3022, _3005, vec4(_1472.w));
                                        }
                                        else
                                        {
                                            _3039 = _1670;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3091 = S0_ALPHA_ARG1 & 15;
            vec4 _3088;
            if (_3091 == 0)
            {
                _3088 = _1670;
            }
            else
            {
                if (_3091 == 2)
                {
                    _3088 = _1973;
                }
                else
                {
                    if (_3091 == 3)
                    {
                        _3088 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3088 = _1670;
                    }
                }
            }
            int _3108 = S0_ALPHA_ARG2 & 15;
            vec4 _3105;
            if (_3108 == 0)
            {
                _3105 = _1670;
            }
            else
            {
                if (_3108 == 2)
                {
                    _3105 = _1973;
                }
                else
                {
                    if (_3108 == 3)
                    {
                        _3105 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3105 = _1670;
                    }
                }
            }
            vec4 _3122;
            if (S0_ALPHA_OP == 2)
            {
                _3122 = _3088;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3122 = _3105;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3122 = _3088 * _3105;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3122 = (_3088 * _3105) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3122 = _3088 + _3105;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3122 = mix(_3105, _3088, vec4(_1973.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3122 = mix(_3105, _3088, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3122 = mix(_3105, _3088, vec4(_1472.w));
                                        }
                                        else
                                        {
                                            _3122 = _1670;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2968 = vec4(_3039.xyz, _3122.w);
        }
        else
        {
            _2968 = _1670;
        }
        if (STAGES > 1)
        {
            int _3185 = S1_COLOR_ARG1 & 15;
            vec4 _3182;
            if (_3185 == 0)
            {
                _3182 = _1670;
            }
            else
            {
                if (_3185 == 2)
                {
                    _3182 = _2051;
                }
                else
                {
                    if (_3185 == 3)
                    {
                        _3182 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3182 = _2968;
                    }
                }
            }
            int _3202 = S1_COLOR_ARG2 & 15;
            vec4 _3199;
            if (_3202 == 0)
            {
                _3199 = _1670;
            }
            else
            {
                if (_3202 == 2)
                {
                    _3199 = _2051;
                }
                else
                {
                    if (_3202 == 3)
                    {
                        _3199 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3199 = _2968;
                    }
                }
            }
            vec4 _3216;
            if (S1_COLOR_OP == 2)
            {
                _3216 = _3182;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3216 = _3199;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3216 = _3182 * _3199;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3216 = (_3182 * _3199) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3216 = _3182 + _3199;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3216 = mix(_3199, _3182, vec4(_2051.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3216 = mix(_3199, _3182, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3216 = mix(_3199, _3182, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3216 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3268 = S1_ALPHA_ARG1 & 15;
            vec4 _3265;
            if (_3268 == 0)
            {
                _3265 = _1670;
            }
            else
            {
                if (_3268 == 2)
                {
                    _3265 = _2051;
                }
                else
                {
                    if (_3268 == 3)
                    {
                        _3265 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3265 = _2968;
                    }
                }
            }
            int _3285 = S1_ALPHA_ARG2 & 15;
            vec4 _3282;
            if (_3285 == 0)
            {
                _3282 = _1670;
            }
            else
            {
                if (_3285 == 2)
                {
                    _3282 = _2051;
                }
                else
                {
                    if (_3285 == 3)
                    {
                        _3282 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3282 = _2968;
                    }
                }
            }
            vec4 _3299;
            if (S1_ALPHA_OP == 2)
            {
                _3299 = _3265;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3299 = _3282;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3299 = _3265 * _3282;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3299 = (_3265 * _3282) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3299 = _3265 + _3282;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3299 = mix(_3282, _3265, vec4(_2051.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3299 = mix(_3282, _3265, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3299 = mix(_3282, _3265, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3299 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2968 = vec4(_3216.xyz, _3299.w);
        }
        if (STAGES > 2)
        {
            int _3362 = S2_COLOR_ARG1 & 15;
            vec4 _3359;
            if (_3362 == 0)
            {
                _3359 = _1670;
            }
            else
            {
                if (_3362 == 2)
                {
                    _3359 = _2129;
                }
                else
                {
                    if (_3362 == 3)
                    {
                        _3359 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3359 = _2968;
                    }
                }
            }
            int _3379 = S2_COLOR_ARG2 & 15;
            vec4 _3376;
            if (_3379 == 0)
            {
                _3376 = _1670;
            }
            else
            {
                if (_3379 == 2)
                {
                    _3376 = _2129;
                }
                else
                {
                    if (_3379 == 3)
                    {
                        _3376 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3376 = _2968;
                    }
                }
            }
            vec4 _3393;
            if (S2_COLOR_OP == 2)
            {
                _3393 = _3359;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3393 = _3376;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3393 = _3359 * _3376;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3393 = (_3359 * _3376) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3393 = _3359 + _3376;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3393 = mix(_3376, _3359, vec4(_2129.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3393 = mix(_3376, _3359, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3393 = mix(_3376, _3359, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3393 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3445 = S2_ALPHA_ARG1 & 15;
            vec4 _3442;
            if (_3445 == 0)
            {
                _3442 = _1670;
            }
            else
            {
                if (_3445 == 2)
                {
                    _3442 = _2129;
                }
                else
                {
                    if (_3445 == 3)
                    {
                        _3442 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3442 = _2968;
                    }
                }
            }
            int _3462 = S2_ALPHA_ARG2 & 15;
            vec4 _3459;
            if (_3462 == 0)
            {
                _3459 = _1670;
            }
            else
            {
                if (_3462 == 2)
                {
                    _3459 = _2129;
                }
                else
                {
                    if (_3462 == 3)
                    {
                        _3459 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3459 = _2968;
                    }
                }
            }
            vec4 _3476;
            if (S2_ALPHA_OP == 2)
            {
                _3476 = _3442;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3476 = _3459;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3476 = _3442 * _3459;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3476 = (_3442 * _3459) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3476 = _3442 + _3459;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3476 = mix(_3459, _3442, vec4(_2129.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3476 = mix(_3459, _3442, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3476 = mix(_3459, _3442, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3476 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2968 = vec4(_3393.xyz, _3476.w);
        }
        if (STAGES > 3)
        {
            int _3539 = S3_COLOR_ARG1 & 15;
            vec4 _3536;
            if (_3539 == 0)
            {
                _3536 = _1670;
            }
            else
            {
                if (_3539 == 2)
                {
                    _3536 = _2207;
                }
                else
                {
                    if (_3539 == 3)
                    {
                        _3536 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3536 = _2968;
                    }
                }
            }
            int _3556 = S3_COLOR_ARG2 & 15;
            vec4 _3553;
            if (_3556 == 0)
            {
                _3553 = _1670;
            }
            else
            {
                if (_3556 == 2)
                {
                    _3553 = _2207;
                }
                else
                {
                    if (_3556 == 3)
                    {
                        _3553 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3553 = _2968;
                    }
                }
            }
            vec4 _3570;
            if (S3_COLOR_OP == 2)
            {
                _3570 = _3536;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3570 = _3553;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3570 = _3536 * _3553;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3570 = (_3536 * _3553) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3570 = _3536 + _3553;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3570 = mix(_3553, _3536, vec4(_2207.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3570 = mix(_3553, _3536, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3570 = mix(_3553, _3536, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3570 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3622 = S3_ALPHA_ARG1 & 15;
            vec4 _3619;
            if (_3622 == 0)
            {
                _3619 = _1670;
            }
            else
            {
                if (_3622 == 2)
                {
                    _3619 = _2207;
                }
                else
                {
                    if (_3622 == 3)
                    {
                        _3619 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3619 = _2968;
                    }
                }
            }
            int _3639 = S3_ALPHA_ARG2 & 15;
            vec4 _3636;
            if (_3639 == 0)
            {
                _3636 = _1670;
            }
            else
            {
                if (_3639 == 2)
                {
                    _3636 = _2207;
                }
                else
                {
                    if (_3639 == 3)
                    {
                        _3636 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3636 = _2968;
                    }
                }
            }
            vec4 _3653;
            if (S3_ALPHA_OP == 2)
            {
                _3653 = _3619;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3653 = _3636;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3653 = _3619 * _3636;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3653 = (_3619 * _3636) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3653 = _3619 + _3636;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3653 = mix(_3636, _3619, vec4(_2207.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3653 = mix(_3636, _3619, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3653 = mix(_3636, _3619, vec4(_2968.w));
                                        }
                                        else
                                        {
                                            _3653 = _2968;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2968 = vec4(_3570.xyz, _3653.w);
        }
        _5816 = _2968;
        vec4 _3703;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3703 = vec4(clamp(_1472.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1472.w);
                break;
            }
            _3703 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1472.w);
            break;
        } while(false);
        vec4 _3747;
        if (STAGES > 0)
        {
            int _3787 = S0_COLOR_ARG1 & 15;
            vec4 _3784;
            if (_3787 == 0)
            {
                _3784 = _3703;
            }
            else
            {
                if (_3787 == 2)
                {
                    _3784 = _1973;
                }
                else
                {
                    if (_3787 == 3)
                    {
                        _3784 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3784 = _3703;
                    }
                }
            }
            int _3804 = S0_COLOR_ARG2 & 15;
            vec4 _3801;
            if (_3804 == 0)
            {
                _3801 = _3703;
            }
            else
            {
                if (_3804 == 2)
                {
                    _3801 = _1973;
                }
                else
                {
                    if (_3804 == 3)
                    {
                        _3801 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3801 = _3703;
                    }
                }
            }
            vec4 _3818;
            if (S0_COLOR_OP == 2)
            {
                _3818 = _3784;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3818 = _3801;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3818 = _3784 * _3801;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3818 = (_3784 * _3801) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3818 = _3784 + _3801;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3818 = mix(_3801, _3784, vec4(_1973.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3818 = mix(_3801, _3784, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3818 = mix(_3801, _3784, vec4(_3703.w));
                                        }
                                        else
                                        {
                                            _3818 = _3703;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3870 = S0_ALPHA_ARG1 & 15;
            vec4 _3867;
            if (_3870 == 0)
            {
                _3867 = _3703;
            }
            else
            {
                if (_3870 == 2)
                {
                    _3867 = _1973;
                }
                else
                {
                    if (_3870 == 3)
                    {
                        _3867 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3867 = _3703;
                    }
                }
            }
            int _3887 = S0_ALPHA_ARG2 & 15;
            vec4 _3884;
            if (_3887 == 0)
            {
                _3884 = _3703;
            }
            else
            {
                if (_3887 == 2)
                {
                    _3884 = _1973;
                }
                else
                {
                    if (_3887 == 3)
                    {
                        _3884 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3884 = _3703;
                    }
                }
            }
            vec4 _3901;
            if (S0_ALPHA_OP == 2)
            {
                _3901 = _3867;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3901 = _3884;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3901 = _3867 * _3884;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3901 = (_3867 * _3884) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3901 = _3867 + _3884;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3901 = mix(_3884, _3867, vec4(_1973.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3901 = mix(_3884, _3867, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3901 = mix(_3884, _3867, vec4(_3703.w));
                                        }
                                        else
                                        {
                                            _3901 = _3703;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3747 = vec4(_3818.xyz, _3901.w);
        }
        else
        {
            _3747 = _3703;
        }
        if (STAGES > 1)
        {
            int _3964 = S1_COLOR_ARG1 & 15;
            vec4 _3961;
            if (_3964 == 0)
            {
                _3961 = _3703;
            }
            else
            {
                if (_3964 == 2)
                {
                    _3961 = _2051;
                }
                else
                {
                    if (_3964 == 3)
                    {
                        _3961 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3961 = _3747;
                    }
                }
            }
            int _3981 = S1_COLOR_ARG2 & 15;
            vec4 _3978;
            if (_3981 == 0)
            {
                _3978 = _3703;
            }
            else
            {
                if (_3981 == 2)
                {
                    _3978 = _2051;
                }
                else
                {
                    if (_3981 == 3)
                    {
                        _3978 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3978 = _3747;
                    }
                }
            }
            vec4 _3995;
            if (S1_COLOR_OP == 2)
            {
                _3995 = _3961;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3995 = _3978;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3995 = _3961 * _3978;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3995 = (_3961 * _3978) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3995 = _3961 + _3978;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3995 = mix(_3978, _3961, vec4(_2051.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3995 = mix(_3978, _3961, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3995 = mix(_3978, _3961, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _3995 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4047 = S1_ALPHA_ARG1 & 15;
            vec4 _4044;
            if (_4047 == 0)
            {
                _4044 = _3703;
            }
            else
            {
                if (_4047 == 2)
                {
                    _4044 = _2051;
                }
                else
                {
                    if (_4047 == 3)
                    {
                        _4044 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4044 = _3747;
                    }
                }
            }
            int _4064 = S1_ALPHA_ARG2 & 15;
            vec4 _4061;
            if (_4064 == 0)
            {
                _4061 = _3703;
            }
            else
            {
                if (_4064 == 2)
                {
                    _4061 = _2051;
                }
                else
                {
                    if (_4064 == 3)
                    {
                        _4061 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4061 = _3747;
                    }
                }
            }
            vec4 _4078;
            if (S1_ALPHA_OP == 2)
            {
                _4078 = _4044;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4078 = _4061;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4078 = _4044 * _4061;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4078 = (_4044 * _4061) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4078 = _4044 + _4061;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4078 = mix(_4061, _4044, vec4(_2051.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4078 = mix(_4061, _4044, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4078 = mix(_4061, _4044, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _4078 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3747 = vec4(_3995.xyz, _4078.w);
        }
        if (STAGES > 2)
        {
            int _4141 = S2_COLOR_ARG1 & 15;
            vec4 _4138;
            if (_4141 == 0)
            {
                _4138 = _3703;
            }
            else
            {
                if (_4141 == 2)
                {
                    _4138 = _2129;
                }
                else
                {
                    if (_4141 == 3)
                    {
                        _4138 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4138 = _3747;
                    }
                }
            }
            int _4158 = S2_COLOR_ARG2 & 15;
            vec4 _4155;
            if (_4158 == 0)
            {
                _4155 = _3703;
            }
            else
            {
                if (_4158 == 2)
                {
                    _4155 = _2129;
                }
                else
                {
                    if (_4158 == 3)
                    {
                        _4155 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4155 = _3747;
                    }
                }
            }
            vec4 _4172;
            if (S2_COLOR_OP == 2)
            {
                _4172 = _4138;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4172 = _4155;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4172 = _4138 * _4155;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4172 = (_4138 * _4155) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4172 = _4138 + _4155;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4172 = mix(_4155, _4138, vec4(_2129.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4172 = mix(_4155, _4138, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4172 = mix(_4155, _4138, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _4172 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4224 = S2_ALPHA_ARG1 & 15;
            vec4 _4221;
            if (_4224 == 0)
            {
                _4221 = _3703;
            }
            else
            {
                if (_4224 == 2)
                {
                    _4221 = _2129;
                }
                else
                {
                    if (_4224 == 3)
                    {
                        _4221 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4221 = _3747;
                    }
                }
            }
            int _4241 = S2_ALPHA_ARG2 & 15;
            vec4 _4238;
            if (_4241 == 0)
            {
                _4238 = _3703;
            }
            else
            {
                if (_4241 == 2)
                {
                    _4238 = _2129;
                }
                else
                {
                    if (_4241 == 3)
                    {
                        _4238 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4238 = _3747;
                    }
                }
            }
            vec4 _4255;
            if (S2_ALPHA_OP == 2)
            {
                _4255 = _4221;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4255 = _4238;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4255 = _4221 * _4238;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4255 = (_4221 * _4238) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4255 = _4221 + _4238;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4255 = mix(_4238, _4221, vec4(_2129.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4255 = mix(_4238, _4221, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4255 = mix(_4238, _4221, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _4255 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3747 = vec4(_4172.xyz, _4255.w);
        }
        if (STAGES > 3)
        {
            int _4318 = S3_COLOR_ARG1 & 15;
            vec4 _4315;
            if (_4318 == 0)
            {
                _4315 = _3703;
            }
            else
            {
                if (_4318 == 2)
                {
                    _4315 = _2207;
                }
                else
                {
                    if (_4318 == 3)
                    {
                        _4315 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4315 = _3747;
                    }
                }
            }
            int _4335 = S3_COLOR_ARG2 & 15;
            vec4 _4332;
            if (_4335 == 0)
            {
                _4332 = _3703;
            }
            else
            {
                if (_4335 == 2)
                {
                    _4332 = _2207;
                }
                else
                {
                    if (_4335 == 3)
                    {
                        _4332 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4332 = _3747;
                    }
                }
            }
            vec4 _4349;
            if (S3_COLOR_OP == 2)
            {
                _4349 = _4315;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4349 = _4332;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4349 = _4315 * _4332;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4349 = (_4315 * _4332) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4349 = _4315 + _4332;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4349 = mix(_4332, _4315, vec4(_2207.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4349 = mix(_4332, _4315, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4349 = mix(_4332, _4315, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _4349 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4401 = S3_ALPHA_ARG1 & 15;
            vec4 _4398;
            if (_4401 == 0)
            {
                _4398 = _3703;
            }
            else
            {
                if (_4401 == 2)
                {
                    _4398 = _2207;
                }
                else
                {
                    if (_4401 == 3)
                    {
                        _4398 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4398 = _3747;
                    }
                }
            }
            int _4418 = S3_ALPHA_ARG2 & 15;
            vec4 _4415;
            if (_4418 == 0)
            {
                _4415 = _3703;
            }
            else
            {
                if (_4418 == 2)
                {
                    _4415 = _2207;
                }
                else
                {
                    if (_4418 == 3)
                    {
                        _4415 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4415 = _3747;
                    }
                }
            }
            vec4 _4432;
            if (S3_ALPHA_OP == 2)
            {
                _4432 = _4398;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4432 = _4415;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4432 = _4398 * _4415;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4432 = (_4398 * _4415) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4432 = _4398 + _4415;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4432 = mix(_4415, _4398, vec4(_2207.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4432 = mix(_4415, _4398, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4432 = mix(_4415, _4398, vec4(_3747.w));
                                        }
                                        else
                                        {
                                            _4432 = _3747;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3747 = vec4(_4349.xyz, _4432.w);
        }
        _5817 = _3747;
    }
    vec4 _1677 = vec4(0.0, 0.0, 0.0, vDiffuse.w);
    vec4 _4481;
    if (STAGES > 0)
    {
        int _4521 = S0_COLOR_ARG1 & 15;
        vec4 _4518;
        if (_4521 == 0)
        {
            _4518 = _1677;
        }
        else
        {
            if (_4521 == 2)
            {
                _4518 = _1973;
            }
            else
            {
                if (_4521 == 3)
                {
                    _4518 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4518 = _1677;
                }
            }
        }
        int _4538 = S0_COLOR_ARG2 & 15;
        vec4 _4535;
        if (_4538 == 0)
        {
            _4535 = _1677;
        }
        else
        {
            if (_4538 == 2)
            {
                _4535 = _1973;
            }
            else
            {
                if (_4538 == 3)
                {
                    _4535 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4535 = _1677;
                }
            }
        }
        vec4 _4552;
        if (S0_COLOR_OP == 2)
        {
            _4552 = _4518;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _4552 = _4535;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _4552 = _4518 * _4535;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _4552 = (_4518 * _4535) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _4552 = _4518 + _4535;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _4552 = mix(_4535, _4518, vec4(_1973.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _4552 = mix(_4535, _4518, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _4552 = mix(_4535, _4518, vec4(vDiffuse.w));
                                    }
                                    else
                                    {
                                        _4552 = _1677;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4604 = S0_ALPHA_ARG1 & 15;
        vec4 _4601;
        if (_4604 == 0)
        {
            _4601 = _1677;
        }
        else
        {
            if (_4604 == 2)
            {
                _4601 = _1973;
            }
            else
            {
                if (_4604 == 3)
                {
                    _4601 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4601 = _1677;
                }
            }
        }
        int _4621 = S0_ALPHA_ARG2 & 15;
        vec4 _4618;
        if (_4621 == 0)
        {
            _4618 = _1677;
        }
        else
        {
            if (_4621 == 2)
            {
                _4618 = _1973;
            }
            else
            {
                if (_4621 == 3)
                {
                    _4618 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4618 = _1677;
                }
            }
        }
        vec4 _4635;
        if (S0_ALPHA_OP == 2)
        {
            _4635 = _4601;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _4635 = _4618;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _4635 = _4601 * _4618;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _4635 = (_4601 * _4618) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _4635 = _4601 + _4618;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _4635 = mix(_4618, _4601, vec4(_1973.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _4635 = mix(_4618, _4601, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _4635 = mix(_4618, _4601, vec4(vDiffuse.w));
                                    }
                                    else
                                    {
                                        _4635 = _1677;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4481 = vec4(_4552.xyz, _4635.w);
    }
    else
    {
        _4481 = _1677;
    }
    if (STAGES > 1)
    {
        int _4698 = S1_COLOR_ARG1 & 15;
        vec4 _4695;
        if (_4698 == 0)
        {
            _4695 = _1677;
        }
        else
        {
            if (_4698 == 2)
            {
                _4695 = _2051;
            }
            else
            {
                if (_4698 == 3)
                {
                    _4695 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4695 = _4481;
                }
            }
        }
        int _4715 = S1_COLOR_ARG2 & 15;
        vec4 _4712;
        if (_4715 == 0)
        {
            _4712 = _1677;
        }
        else
        {
            if (_4715 == 2)
            {
                _4712 = _2051;
            }
            else
            {
                if (_4715 == 3)
                {
                    _4712 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4712 = _4481;
                }
            }
        }
        vec4 _4729;
        if (S1_COLOR_OP == 2)
        {
            _4729 = _4695;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _4729 = _4712;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _4729 = _4695 * _4712;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _4729 = (_4695 * _4712) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _4729 = _4695 + _4712;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _4729 = mix(_4712, _4695, vec4(_2051.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _4729 = mix(_4712, _4695, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _4729 = mix(_4712, _4695, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _4729 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4781 = S1_ALPHA_ARG1 & 15;
        vec4 _4778;
        if (_4781 == 0)
        {
            _4778 = _1677;
        }
        else
        {
            if (_4781 == 2)
            {
                _4778 = _2051;
            }
            else
            {
                if (_4781 == 3)
                {
                    _4778 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4778 = _4481;
                }
            }
        }
        int _4798 = S1_ALPHA_ARG2 & 15;
        vec4 _4795;
        if (_4798 == 0)
        {
            _4795 = _1677;
        }
        else
        {
            if (_4798 == 2)
            {
                _4795 = _2051;
            }
            else
            {
                if (_4798 == 3)
                {
                    _4795 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4795 = _4481;
                }
            }
        }
        vec4 _4812;
        if (S1_ALPHA_OP == 2)
        {
            _4812 = _4778;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _4812 = _4795;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _4812 = _4778 * _4795;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _4812 = (_4778 * _4795) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _4812 = _4778 + _4795;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _4812 = mix(_4795, _4778, vec4(_2051.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _4812 = mix(_4795, _4778, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _4812 = mix(_4795, _4778, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _4812 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4481 = vec4(_4729.xyz, _4812.w);
    }
    if (STAGES > 2)
    {
        int _4875 = S2_COLOR_ARG1 & 15;
        vec4 _4872;
        if (_4875 == 0)
        {
            _4872 = _1677;
        }
        else
        {
            if (_4875 == 2)
            {
                _4872 = _2129;
            }
            else
            {
                if (_4875 == 3)
                {
                    _4872 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4872 = _4481;
                }
            }
        }
        int _4892 = S2_COLOR_ARG2 & 15;
        vec4 _4889;
        if (_4892 == 0)
        {
            _4889 = _1677;
        }
        else
        {
            if (_4892 == 2)
            {
                _4889 = _2129;
            }
            else
            {
                if (_4892 == 3)
                {
                    _4889 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4889 = _4481;
                }
            }
        }
        vec4 _4906;
        if (S2_COLOR_OP == 2)
        {
            _4906 = _4872;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _4906 = _4889;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _4906 = _4872 * _4889;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _4906 = (_4872 * _4889) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _4906 = _4872 + _4889;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _4906 = mix(_4889, _4872, vec4(_2129.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _4906 = mix(_4889, _4872, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _4906 = mix(_4889, _4872, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _4906 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _4958 = S2_ALPHA_ARG1 & 15;
        vec4 _4955;
        if (_4958 == 0)
        {
            _4955 = _1677;
        }
        else
        {
            if (_4958 == 2)
            {
                _4955 = _2129;
            }
            else
            {
                if (_4958 == 3)
                {
                    _4955 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4955 = _4481;
                }
            }
        }
        int _4975 = S2_ALPHA_ARG2 & 15;
        vec4 _4972;
        if (_4975 == 0)
        {
            _4972 = _1677;
        }
        else
        {
            if (_4975 == 2)
            {
                _4972 = _2129;
            }
            else
            {
                if (_4975 == 3)
                {
                    _4972 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _4972 = _4481;
                }
            }
        }
        vec4 _4989;
        if (S2_ALPHA_OP == 2)
        {
            _4989 = _4955;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _4989 = _4972;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _4989 = _4955 * _4972;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _4989 = (_4955 * _4972) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _4989 = _4955 + _4972;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _4989 = mix(_4972, _4955, vec4(_2129.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _4989 = mix(_4972, _4955, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _4989 = mix(_4972, _4955, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _4989 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4481 = vec4(_4906.xyz, _4989.w);
    }
    if (STAGES > 3)
    {
        int _5052 = S3_COLOR_ARG1 & 15;
        vec4 _5049;
        if (_5052 == 0)
        {
            _5049 = _1677;
        }
        else
        {
            if (_5052 == 2)
            {
                _5049 = _2207;
            }
            else
            {
                if (_5052 == 3)
                {
                    _5049 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5049 = _4481;
                }
            }
        }
        int _5069 = S3_COLOR_ARG2 & 15;
        vec4 _5066;
        if (_5069 == 0)
        {
            _5066 = _1677;
        }
        else
        {
            if (_5069 == 2)
            {
                _5066 = _2207;
            }
            else
            {
                if (_5069 == 3)
                {
                    _5066 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5066 = _4481;
                }
            }
        }
        vec4 _5083;
        if (S3_COLOR_OP == 2)
        {
            _5083 = _5049;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _5083 = _5066;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _5083 = _5049 * _5066;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _5083 = (_5049 * _5066) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _5083 = _5049 + _5066;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _5083 = mix(_5066, _5049, vec4(_2207.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _5083 = mix(_5066, _5049, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _5083 = mix(_5066, _5049, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _5083 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _5135 = S3_ALPHA_ARG1 & 15;
        vec4 _5132;
        if (_5135 == 0)
        {
            _5132 = _1677;
        }
        else
        {
            if (_5135 == 2)
            {
                _5132 = _2207;
            }
            else
            {
                if (_5135 == 3)
                {
                    _5132 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5132 = _4481;
                }
            }
        }
        int _5152 = S3_ALPHA_ARG2 & 15;
        vec4 _5149;
        if (_5152 == 0)
        {
            _5149 = _1677;
        }
        else
        {
            if (_5152 == 2)
            {
                _5149 = _2207;
            }
            else
            {
                if (_5152 == 3)
                {
                    _5149 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _5149 = _4481;
                }
            }
        }
        vec4 _5166;
        if (S3_ALPHA_OP == 2)
        {
            _5166 = _5132;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _5166 = _5149;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _5166 = _5132 * _5149;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _5166 = (_5132 * _5149) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _5166 = _5132 + _5149;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _5166 = mix(_5149, _5132, vec4(_2207.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _5166 = mix(_5149, _5132, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _5166 = mix(_5149, _5132, vec4(_4481.w));
                                    }
                                    else
                                    {
                                        _5166 = _4481;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _4481 = vec4(_5083.xyz, _5166.w);
    }
    _5816 = _4481;
    if (ALPHA_TEST != 0)
    {
        if (_5815.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _5822 = _5815;
    vec4 _5823 = _5816;
    vec4 _5824 = _5817;
    vec3 _5215;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _5276 = length(vNormal.xyz);
        vec3 _5273;
        if (_5276 > 9.9999999747524270787835121154785e-07)
        {
            _5273 = vNormal.xyz / vec3(_5276);
        }
        else
        {
            _5273 = vec3(0.0, 0.0, -1.0);
        }
        _5215 = _5273;
    }
    else
    {
        vec3 _5269 = dFdx(vView.xyz);
        vec3 _5272 = dFdy(vView.xyz);
        vec3 _5244 = normalize(cross(_5269, _5272));
        vec3 _5238;
        if (dot(_5244, vView.xyz) > 0.0)
        {
            _5238 = -_5244;
        }
        else
        {
            _5238 = _5244;
        }
        float _5251 = length(vNormal.xyz);
        if (_5251 > 9.9999999747524270787835121154785e-07)
        {
            _5238 = vNormal.xyz / vec3(_5251);
        }
        else
        {
            _5238 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_5238, _5238) < (-0.89999997615814208984375))
        {
            _5238 = -_5238;
        }
        _5215 = _5238;
    }
    vec3 _5285;
    if (lit)
    {
        vec3 _5399 = clamp(_5822.xyz, vec3(0.0), vec3(1.0));
        vec3 _5405 = abs(_5399);
        vec3 _5407 = _5405 * vec3(0.077399380505084991455078125);
        vec3 _5412 = pow((_5405 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5400;
        if (_5405.x <= 0.040449999272823333740234375)
        {
            _5400 = _5407.x;
        }
        else
        {
            _5400 = _5412.x;
        }
        float _5401;
        if (_5405.y <= 0.040449999272823333740234375)
        {
            _5401 = _5407.y;
        }
        else
        {
            _5401 = _5412.y;
        }
        float _5402;
        if (_5405.z <= 0.040449999272823333740234375)
        {
            _5402 = _5407.z;
        }
        else
        {
            _5402 = _5412.z;
        }
        vec3 _5444 = clamp(_5823.xyz, vec3(0.0), vec3(1.0));
        vec3 _5450 = abs(_5444);
        vec3 _5452 = _5450 * vec3(0.077399380505084991455078125);
        vec3 _5457 = pow((_5450 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _5445;
        if (_5450.x <= 0.040449999272823333740234375)
        {
            _5445 = _5452.x;
        }
        else
        {
            _5445 = _5457.x;
        }
        float _5446;
        if (_5450.y <= 0.040449999272823333740234375)
        {
            _5446 = _5452.y;
        }
        else
        {
            _5446 = _5457.y;
        }
        float _5447;
        if (_5450.z <= 0.040449999272823333740234375)
        {
            _5447 = _5452.z;
        }
        else
        {
            _5447 = _5457.z;
        }
        _5285 = max((vec3(ivec3(sign(_5399))) * vec3(_5400, _5401, _5402)) - (vec3(ivec3(sign(_5444))) * vec3(_5445, _5446, _5447)), vec3(0.0));
    }
    else
    {
        _5285 = vec3(0.0);
    }
    float _5310 = clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0);
    bool _5493 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _5286;
    if (lit)
    {
        _5286 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _5286 = false;
    }
    float _5287;
    if (_5286)
    {
        _5287 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _5287 = 0.0;
    }
    if (_5493)
    {
        _5287 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _5788 = vec4(_5285, _5287);
    int _5337 = (SceneObject_1.gObjectFlags.x >> 8) & 255;
    int _5288;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _5288 = 3;
        }
        else
        {
            _5288 = 1;
        }
    }
    else
    {
        _5288 = 0;
    }
    vec3 _5515 = _5215 / vec3((abs(_5215.x) + abs(_5215.y)) + abs(_5215.z));
    vec2 _5501;
    if (_5515.z < 0.0)
    {
        float _5502;
        if (_5515.x >= 0.0)
        {
            _5502 = 1.0;
        }
        else
        {
            _5502 = -1.0;
        }
        float _5503;
        if (_5515.y >= 0.0)
        {
            _5503 = 1.0;
        }
        else
        {
            _5503 = -1.0;
        }
        _5501 = (vec2(1.0) - abs(_5515.yx)) * vec2(_5502, _5503);
    }
    else
    {
        _5501 = _5515.xy;
    }
    if (lit)
    {
        int _5350 = _5288;
        if (_5493)
        {
            _5288 = 1024;
        }
        else
        {
            _5288 = 0;
        }
        _5287 = float((_5350 + (_5337 << 2)) + _5288);
    }
    else
    {
        _5287 = 0.0;
    }
    vec4 _5789 = vec4((_5501 * 0.5) + vec2(0.5), _5310, _5287);
    vec3 _5546 = clamp(_5822.xyz, vec3(0.0), vec3(1.0));
    vec3 _5552 = abs(_5546);
    vec3 _5554 = _5552 * vec3(0.077399380505084991455078125);
    vec3 _5559 = pow((_5552 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5547;
    if (_5552.x <= 0.040449999272823333740234375)
    {
        _5547 = _5554.x;
    }
    else
    {
        _5547 = _5559.x;
    }
    float _5548;
    if (_5552.y <= 0.040449999272823333740234375)
    {
        _5548 = _5554.y;
    }
    else
    {
        _5548 = _5559.y;
    }
    float _5549;
    if (_5552.z <= 0.040449999272823333740234375)
    {
        _5549 = _5554.z;
    }
    else
    {
        _5549 = _5559.z;
    }
    vec3 _5591 = clamp(_5823.xyz, vec3(0.0), vec3(1.0));
    vec3 _5597 = abs(_5591);
    vec3 _5599 = _5597 * vec3(0.077399380505084991455078125);
    vec3 _5604 = pow((_5597 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5592;
    if (_5597.x <= 0.040449999272823333740234375)
    {
        _5592 = _5599.x;
    }
    else
    {
        _5592 = _5604.x;
    }
    float _5593;
    if (_5597.y <= 0.040449999272823333740234375)
    {
        _5593 = _5599.y;
    }
    else
    {
        _5593 = _5604.y;
    }
    float _5594;
    if (_5597.z <= 0.040449999272823333740234375)
    {
        _5594 = _5599.z;
    }
    else
    {
        _5594 = _5604.z;
    }
    _5788 = vec4(max((vec3(ivec3(sign(_5546))) * vec3(_5547, _5548, _5549)) - (vec3(ivec3(sign(_5591))) * vec3(_5592, _5593, _5594)), vec3(0.0)), 0.0);
    vec3 _5650 = dFdx(vView.xyz);
    vec3 _5653 = dFdy(vView.xyz);
    vec3 _5640 = normalize(cross(_5650, _5653));
    vec3 _5634;
    if (dot(_5640, vView.xyz) > 0.0)
    {
        _5634 = -_5640;
    }
    else
    {
        _5634 = _5640;
    }
    vec3 _5668 = _5634 / vec3((abs(_5634.x) + abs(_5634.y)) + abs(_5634.z));
    vec2 _5654;
    if (_5668.z < 0.0)
    {
        float _5655;
        if (_5668.x >= 0.0)
        {
            _5655 = 1.0;
        }
        else
        {
            _5655 = -1.0;
        }
        float _5656;
        if (_5668.y >= 0.0)
        {
            _5656 = 1.0;
        }
        else
        {
            _5656 = -1.0;
        }
        _5654 = (vec2(1.0) - abs(_5668.yx)) * vec2(_5655, _5656);
    }
    else
    {
        _5654 = _5668.xy;
    }
    _5789 = vec4((_5654 * 0.5) + vec2(0.5), _5310, float(2048 + (_5337 << 2)));
    float _5697;
    if (vView.w != 0.0)
    {
        _5697 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _5697 = 1.0;
    }
    vec4 _5790 = vec4(SceneEnvironment_1.gFogColor.xyz, _5697);
    vec3 _5722 = clamp(_5824.xyz, vec3(0.0), vec3(1.0));
    vec3 _5728 = abs(_5722);
    vec3 _5730 = _5728 * vec3(0.077399380505084991455078125);
    vec3 _5735 = pow((_5728 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _5723;
    if (_5728.x <= 0.040449999272823333740234375)
    {
        _5723 = _5730.x;
    }
    else
    {
        _5723 = _5735.x;
    }
    float _5724;
    if (_5728.y <= 0.040449999272823333740234375)
    {
        _5724 = _5730.y;
    }
    else
    {
        _5724 = _5735.y;
    }
    float _5725;
    if (_5728.z <= 0.040449999272823333740234375)
    {
        _5725 = _5730.z;
    }
    else
    {
        _5725 = _5735.z;
    }
    rhi_FragColor = _5788;
    rhi_FragColor1 = _5789;
    rhi_FragColor2 = _5790;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_5722))) * vec3(_5723, _5724, _5725), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

