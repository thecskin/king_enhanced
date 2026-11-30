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
    vec4 _1423;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1423 = vDiffuse;
    }
    else
    {
        _1423 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1454 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1455 = STAGES > 0;
    vec4 _1441;
    if (_1455)
    {
        if (S0_TEX != 0)
        {
            vec2 _1639;
            if (S0_UV == 1)
            {
                _1639 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1639 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1639 = vUv3;
                    }
                    else
                    {
                        _1639 = vUv0;
                    }
                }
            }
            _1441 = texture(tex0, _1639);
        }
        else
        {
            _1441 = vec4(1.0);
        }
    }
    else
    {
        _1441 = vec4(1.0);
    }
    bool _1467 = STAGES > 1;
    vec4 _1442;
    vec2 _1443;
    if (_1467)
    {
        if (S1_TEX != 0)
        {
            vec2 _1659;
            if (S1_UV == 1)
            {
                _1659 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1659 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1659 = vUv3;
                    }
                    else
                    {
                        _1659 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1679;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1698 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1701 = cos(_1698) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1703 = sin(_1698) * SceneMaterial_1.gStageBump.data[0].x;
                        _1679 = vec4(_1701, _1703, -_1703, _1701);
                    }
                    else
                    {
                        _1679 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1715 = ((_1441.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1717 = _1715.x;
                    float _1720 = _1715.y;
                    _1443 = _1659 + vec2((_1679.x * _1717) + (_1679.z * _1720), (_1679.y * _1717) + (_1679.w * _1720));
                }
                else
                {
                    _1443 = _1659;
                }
            }
            else
            {
                _1443 = _1659;
            }
            _1442 = texture(tex1, _1443);
        }
        else
        {
            _1442 = vec4(1.0);
        }
    }
    else
    {
        _1442 = vec4(1.0);
    }
    bool _1492 = STAGES > 2;
    vec4 _1444;
    if (_1492)
    {
        if (S2_TEX != 0)
        {
            vec2 _1729;
            if (S2_UV == 1)
            {
                _1729 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1729 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1729 = vUv3;
                    }
                    else
                    {
                        _1729 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1749;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1768 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1771 = cos(_1768) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1773 = sin(_1768) * SceneMaterial_1.gStageBump.data[1].x;
                        _1749 = vec4(_1771, _1773, -_1773, _1771);
                    }
                    else
                    {
                        _1749 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1785 = ((_1442.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1787 = _1785.x;
                    float _1790 = _1785.y;
                    _1443 = _1729 + vec2((_1749.x * _1787) + (_1749.z * _1790), (_1749.y * _1787) + (_1749.w * _1790));
                }
                else
                {
                    _1443 = _1729;
                }
            }
            else
            {
                _1443 = _1729;
            }
            _1444 = texture(tex2, _1443);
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
    bool _1517 = STAGES > 3;
    vec4 _1445;
    if (_1517)
    {
        if (S3_TEX != 0)
        {
            vec2 _1799;
            if (S3_UV == 1)
            {
                _1799 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1799 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1799 = vUv3;
                    }
                    else
                    {
                        _1799 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1819;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1838 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1841 = cos(_1838) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1843 = sin(_1838) * SceneMaterial_1.gStageBump.data[2].x;
                        _1819 = vec4(_1841, _1843, -_1843, _1841);
                    }
                    else
                    {
                        _1819 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1855 = ((_1444.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1857 = _1855.x;
                    float _1860 = _1855.y;
                    _1443 = _1799 + vec2((_1819.x * _1857) + (_1819.z * _1860), (_1819.y * _1857) + (_1819.w * _1860));
                }
                else
                {
                    _1443 = _1799;
                }
            }
            else
            {
                _1443 = _1799;
            }
            _1445 = texture(tex3, _1443);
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
    if (_1455)
    {
        if (S0_TEX == 2)
        {
            if (_1441.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1467)
    {
        if (S1_TEX == 2)
        {
            if (_1442.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1492)
    {
        if (S2_TEX == 2)
        {
            if (_1444.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1517)
    {
        if (S3_TEX == 2)
        {
            if (_1445.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1446;
    if (_1454)
    {
        _1446 = S0_COLOR_OP != 22;
    }
    else
    {
        _1446 = false;
    }
    vec4 _1869;
    if (_1446)
    {
        vec3 _1918 = clamp(_1441.xyz, vec3(0.0), vec3(1.0));
        vec3 _1886 = _1918 * 12.9200000762939453125;
        vec3 _1890 = (pow(_1918, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1880;
        if (_1918.x <= 0.003130800090730190277099609375)
        {
            _1880 = _1886.x;
        }
        else
        {
            _1880 = _1890.x;
        }
        float _1881;
        if (_1918.y <= 0.003130800090730190277099609375)
        {
            _1881 = _1886.y;
        }
        else
        {
            _1881 = _1890.y;
        }
        float _1882;
        if (_1918.z <= 0.003130800090730190277099609375)
        {
            _1882 = _1886.z;
        }
        else
        {
            _1882 = _1890.z;
        }
        _1869 = vec4(vec3(_1880, _1881, _1882), _1441.w);
    }
    else
    {
        _1869 = _1441;
    }
    bool _1919;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1919 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _1919 = false;
    }
    vec4 _1920;
    if (_1919)
    {
        _1920 = vec4(0.0, 0.0, 0.0, _1869.w);
    }
    else
    {
        _1920 = _1869;
    }
    if (_1454)
    {
        _1446 = S1_COLOR_OP != 22;
    }
    else
    {
        _1446 = false;
    }
    vec4 _1947;
    if (_1446)
    {
        vec3 _1996 = clamp(_1442.xyz, vec3(0.0), vec3(1.0));
        vec3 _1964 = _1996 * 12.9200000762939453125;
        vec3 _1968 = (pow(_1996, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1958;
        if (_1996.x <= 0.003130800090730190277099609375)
        {
            _1958 = _1964.x;
        }
        else
        {
            _1958 = _1968.x;
        }
        float _1959;
        if (_1996.y <= 0.003130800090730190277099609375)
        {
            _1959 = _1964.y;
        }
        else
        {
            _1959 = _1968.y;
        }
        float _1960;
        if (_1996.z <= 0.003130800090730190277099609375)
        {
            _1960 = _1964.z;
        }
        else
        {
            _1960 = _1968.z;
        }
        _1947 = vec4(vec3(_1958, _1959, _1960), _1442.w);
    }
    else
    {
        _1947 = _1442;
    }
    bool _1997;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1997 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _1997 = false;
    }
    vec4 _1998;
    if (_1997)
    {
        _1998 = vec4(0.0, 0.0, 0.0, _1947.w);
    }
    else
    {
        _1998 = _1947;
    }
    if (_1454)
    {
        _1446 = S2_COLOR_OP != 22;
    }
    else
    {
        _1446 = false;
    }
    vec4 _2025;
    if (_1446)
    {
        vec3 _2074 = clamp(_1444.xyz, vec3(0.0), vec3(1.0));
        vec3 _2042 = _2074 * 12.9200000762939453125;
        vec3 _2046 = (pow(_2074, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2036;
        if (_2074.x <= 0.003130800090730190277099609375)
        {
            _2036 = _2042.x;
        }
        else
        {
            _2036 = _2046.x;
        }
        float _2037;
        if (_2074.y <= 0.003130800090730190277099609375)
        {
            _2037 = _2042.y;
        }
        else
        {
            _2037 = _2046.y;
        }
        float _2038;
        if (_2074.z <= 0.003130800090730190277099609375)
        {
            _2038 = _2042.z;
        }
        else
        {
            _2038 = _2046.z;
        }
        _2025 = vec4(vec3(_2036, _2037, _2038), _1444.w);
    }
    else
    {
        _2025 = _1444;
    }
    bool _2075;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2075 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2075 = false;
    }
    vec4 _2076;
    if (_2075)
    {
        _2076 = vec4(0.0, 0.0, 0.0, _2025.w);
    }
    else
    {
        _2076 = _2025;
    }
    vec4 _2103;
    if (_1454)
    {
        vec3 _2152 = clamp(_1445.xyz, vec3(0.0), vec3(1.0));
        vec3 _2120 = _2152 * 12.9200000762939453125;
        vec3 _2124 = (pow(_2152, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2114;
        if (_2152.x <= 0.003130800090730190277099609375)
        {
            _2114 = _2120.x;
        }
        else
        {
            _2114 = _2124.x;
        }
        float _2115;
        if (_2152.y <= 0.003130800090730190277099609375)
        {
            _2115 = _2120.y;
        }
        else
        {
            _2115 = _2124.y;
        }
        float _2116;
        if (_2152.z <= 0.003130800090730190277099609375)
        {
            _2116 = _2120.z;
        }
        else
        {
            _2116 = _2124.z;
        }
        _2103 = vec4(vec3(_2114, _2115, _2116), _1445.w);
    }
    else
    {
        _2103 = _1445;
    }
    bool _2153;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2153 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2153 = false;
    }
    vec4 _2154;
    if (_2153)
    {
        _2154 = vec4(0.0, 0.0, 0.0, _2103.w);
    }
    else
    {
        _2154 = _2103;
    }
    if (lit)
    {
        _1441 = _1423;
    }
    else
    {
        _1441 = vDiffuse;
    }
    vec4 _2181;
    if (STAGES > 0)
    {
        int _2221 = S0_COLOR_ARG1 & 15;
        vec4 _2218;
        if (_2221 == 0)
        {
            _2218 = _1441;
        }
        else
        {
            if (_2221 == 2)
            {
                _2218 = _1920;
            }
            else
            {
                if (_2221 == 3)
                {
                    _2218 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2218 = _1441;
                }
            }
        }
        int _2238 = S0_COLOR_ARG2 & 15;
        vec4 _2235;
        if (_2238 == 0)
        {
            _2235 = _1441;
        }
        else
        {
            if (_2238 == 2)
            {
                _2235 = _1920;
            }
            else
            {
                if (_2238 == 3)
                {
                    _2235 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2235 = _1441;
                }
            }
        }
        vec4 _2252;
        if (S0_COLOR_OP == 2)
        {
            _2252 = _2218;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2252 = _2235;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2252 = _2218 * _2235;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2252 = (_2218 * _2235) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2252 = _2218 + _2235;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2252 = mix(_2235, _2218, vec4(_1920.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2252 = mix(_2235, _2218, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2252 = mix(_2235, _2218, vec4(_1441.w));
                                    }
                                    else
                                    {
                                        _2252 = _1441;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2304 = S0_ALPHA_ARG1 & 15;
        vec4 _2301;
        if (_2304 == 0)
        {
            _2301 = _1441;
        }
        else
        {
            if (_2304 == 2)
            {
                _2301 = _1920;
            }
            else
            {
                if (_2304 == 3)
                {
                    _2301 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2301 = _1441;
                }
            }
        }
        int _2321 = S0_ALPHA_ARG2 & 15;
        vec4 _2318;
        if (_2321 == 0)
        {
            _2318 = _1441;
        }
        else
        {
            if (_2321 == 2)
            {
                _2318 = _1920;
            }
            else
            {
                if (_2321 == 3)
                {
                    _2318 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2318 = _1441;
                }
            }
        }
        vec4 _2335;
        if (S0_ALPHA_OP == 2)
        {
            _2335 = _2301;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2335 = _2318;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2335 = _2301 * _2318;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2335 = (_2301 * _2318) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2335 = _2301 + _2318;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2335 = mix(_2318, _2301, vec4(_1920.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2335 = mix(_2318, _2301, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2335 = mix(_2318, _2301, vec4(_1441.w));
                                    }
                                    else
                                    {
                                        _2335 = _1441;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2181 = vec4(_2252.xyz, _2335.w);
    }
    else
    {
        _2181 = _1441;
    }
    if (STAGES > 1)
    {
        int _2398 = S1_COLOR_ARG1 & 15;
        vec4 _2395;
        if (_2398 == 0)
        {
            _2395 = _1441;
        }
        else
        {
            if (_2398 == 2)
            {
                _2395 = _1998;
            }
            else
            {
                if (_2398 == 3)
                {
                    _2395 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2395 = _2181;
                }
            }
        }
        int _2415 = S1_COLOR_ARG2 & 15;
        vec4 _2412;
        if (_2415 == 0)
        {
            _2412 = _1441;
        }
        else
        {
            if (_2415 == 2)
            {
                _2412 = _1998;
            }
            else
            {
                if (_2415 == 3)
                {
                    _2412 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2412 = _2181;
                }
            }
        }
        vec4 _2429;
        if (S1_COLOR_OP == 2)
        {
            _2429 = _2395;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2429 = _2412;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2429 = _2395 * _2412;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2429 = (_2395 * _2412) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2429 = _2395 + _2412;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2429 = mix(_2412, _2395, vec4(_1998.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2429 = mix(_2412, _2395, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2429 = mix(_2412, _2395, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2429 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2481 = S1_ALPHA_ARG1 & 15;
        vec4 _2478;
        if (_2481 == 0)
        {
            _2478 = _1441;
        }
        else
        {
            if (_2481 == 2)
            {
                _2478 = _1998;
            }
            else
            {
                if (_2481 == 3)
                {
                    _2478 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2478 = _2181;
                }
            }
        }
        int _2498 = S1_ALPHA_ARG2 & 15;
        vec4 _2495;
        if (_2498 == 0)
        {
            _2495 = _1441;
        }
        else
        {
            if (_2498 == 2)
            {
                _2495 = _1998;
            }
            else
            {
                if (_2498 == 3)
                {
                    _2495 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2495 = _2181;
                }
            }
        }
        vec4 _2512;
        if (S1_ALPHA_OP == 2)
        {
            _2512 = _2478;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2512 = _2495;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2512 = _2478 * _2495;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2512 = (_2478 * _2495) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2512 = _2478 + _2495;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2512 = mix(_2495, _2478, vec4(_1998.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2512 = mix(_2495, _2478, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2512 = mix(_2495, _2478, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2512 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2181 = vec4(_2429.xyz, _2512.w);
    }
    if (STAGES > 2)
    {
        int _2575 = S2_COLOR_ARG1 & 15;
        vec4 _2572;
        if (_2575 == 0)
        {
            _2572 = _1441;
        }
        else
        {
            if (_2575 == 2)
            {
                _2572 = _2076;
            }
            else
            {
                if (_2575 == 3)
                {
                    _2572 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2572 = _2181;
                }
            }
        }
        int _2592 = S2_COLOR_ARG2 & 15;
        vec4 _2589;
        if (_2592 == 0)
        {
            _2589 = _1441;
        }
        else
        {
            if (_2592 == 2)
            {
                _2589 = _2076;
            }
            else
            {
                if (_2592 == 3)
                {
                    _2589 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2589 = _2181;
                }
            }
        }
        vec4 _2606;
        if (S2_COLOR_OP == 2)
        {
            _2606 = _2572;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2606 = _2589;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2606 = _2572 * _2589;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2606 = (_2572 * _2589) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2606 = _2572 + _2589;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2606 = mix(_2589, _2572, vec4(_2076.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2606 = mix(_2589, _2572, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2606 = mix(_2589, _2572, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2606 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2658 = S2_ALPHA_ARG1 & 15;
        vec4 _2655;
        if (_2658 == 0)
        {
            _2655 = _1441;
        }
        else
        {
            if (_2658 == 2)
            {
                _2655 = _2076;
            }
            else
            {
                if (_2658 == 3)
                {
                    _2655 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2655 = _2181;
                }
            }
        }
        int _2675 = S2_ALPHA_ARG2 & 15;
        vec4 _2672;
        if (_2675 == 0)
        {
            _2672 = _1441;
        }
        else
        {
            if (_2675 == 2)
            {
                _2672 = _2076;
            }
            else
            {
                if (_2675 == 3)
                {
                    _2672 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2672 = _2181;
                }
            }
        }
        vec4 _2689;
        if (S2_ALPHA_OP == 2)
        {
            _2689 = _2655;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2689 = _2672;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2689 = _2655 * _2672;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2689 = (_2655 * _2672) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2689 = _2655 + _2672;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2689 = mix(_2672, _2655, vec4(_2076.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2689 = mix(_2672, _2655, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2689 = mix(_2672, _2655, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2689 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2181 = vec4(_2606.xyz, _2689.w);
    }
    if (STAGES > 3)
    {
        int _2752 = S3_COLOR_ARG1 & 15;
        vec4 _2749;
        if (_2752 == 0)
        {
            _2749 = _1441;
        }
        else
        {
            if (_2752 == 2)
            {
                _2749 = _2154;
            }
            else
            {
                if (_2752 == 3)
                {
                    _2749 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2749 = _2181;
                }
            }
        }
        int _2769 = S3_COLOR_ARG2 & 15;
        vec4 _2766;
        if (_2769 == 0)
        {
            _2766 = _1441;
        }
        else
        {
            if (_2769 == 2)
            {
                _2766 = _2154;
            }
            else
            {
                if (_2769 == 3)
                {
                    _2766 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2766 = _2181;
                }
            }
        }
        vec4 _2783;
        if (S3_COLOR_OP == 2)
        {
            _2783 = _2749;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2783 = _2766;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2783 = _2749 * _2766;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2783 = (_2749 * _2766) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2783 = _2749 + _2766;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2783 = mix(_2766, _2749, vec4(_2154.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2783 = mix(_2766, _2749, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2783 = mix(_2766, _2749, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2783 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2835 = S3_ALPHA_ARG1 & 15;
        vec4 _2832;
        if (_2835 == 0)
        {
            _2832 = _1441;
        }
        else
        {
            if (_2835 == 2)
            {
                _2832 = _2154;
            }
            else
            {
                if (_2835 == 3)
                {
                    _2832 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2832 = _2181;
                }
            }
        }
        int _2852 = S3_ALPHA_ARG2 & 15;
        vec4 _2849;
        if (_2852 == 0)
        {
            _2849 = _1441;
        }
        else
        {
            if (_2852 == 2)
            {
                _2849 = _2154;
            }
            else
            {
                if (_2852 == 3)
                {
                    _2849 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2849 = _2181;
                }
            }
        }
        vec4 _2866;
        if (S3_ALPHA_OP == 2)
        {
            _2866 = _2832;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2866 = _2849;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2866 = _2832 * _2849;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2866 = (_2832 * _2849) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2866 = _2832 + _2849;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2866 = mix(_2849, _2832, vec4(_2154.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2866 = mix(_2849, _2832, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2866 = mix(_2849, _2832, vec4(_2181.w));
                                    }
                                    else
                                    {
                                        _2866 = _2181;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2181 = vec4(_2783.xyz, _2866.w);
    }
    vec4 _4856 = _2181;
    vec4 _4857 = _2181;
    vec4 _4858 = _2181;
    if (lit)
    {
        vec4 _1621 = vec4(0.0, 0.0, 0.0, _1423.w);
        vec4 _2915;
        if (STAGES > 0)
        {
            int _2955 = S0_COLOR_ARG1 & 15;
            vec4 _2952;
            if (_2955 == 0)
            {
                _2952 = _1621;
            }
            else
            {
                if (_2955 == 2)
                {
                    _2952 = _1920;
                }
                else
                {
                    if (_2955 == 3)
                    {
                        _2952 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2952 = _1621;
                    }
                }
            }
            int _2972 = S0_COLOR_ARG2 & 15;
            vec4 _2969;
            if (_2972 == 0)
            {
                _2969 = _1621;
            }
            else
            {
                if (_2972 == 2)
                {
                    _2969 = _1920;
                }
                else
                {
                    if (_2972 == 3)
                    {
                        _2969 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2969 = _1621;
                    }
                }
            }
            vec4 _2986;
            if (S0_COLOR_OP == 2)
            {
                _2986 = _2952;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _2986 = _2969;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _2986 = _2952 * _2969;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _2986 = (_2952 * _2969) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _2986 = _2952 + _2969;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _2986 = mix(_2969, _2952, vec4(_1920.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _2986 = mix(_2969, _2952, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _2986 = mix(_2969, _2952, vec4(_1423.w));
                                        }
                                        else
                                        {
                                            _2986 = _1621;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3038 = S0_ALPHA_ARG1 & 15;
            vec4 _3035;
            if (_3038 == 0)
            {
                _3035 = _1621;
            }
            else
            {
                if (_3038 == 2)
                {
                    _3035 = _1920;
                }
                else
                {
                    if (_3038 == 3)
                    {
                        _3035 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3035 = _1621;
                    }
                }
            }
            int _3055 = S0_ALPHA_ARG2 & 15;
            vec4 _3052;
            if (_3055 == 0)
            {
                _3052 = _1621;
            }
            else
            {
                if (_3055 == 2)
                {
                    _3052 = _1920;
                }
                else
                {
                    if (_3055 == 3)
                    {
                        _3052 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3052 = _1621;
                    }
                }
            }
            vec4 _3069;
            if (S0_ALPHA_OP == 2)
            {
                _3069 = _3035;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3069 = _3052;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3069 = _3035 * _3052;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3069 = (_3035 * _3052) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3069 = _3035 + _3052;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3069 = mix(_3052, _3035, vec4(_1920.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3069 = mix(_3052, _3035, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3069 = mix(_3052, _3035, vec4(_1423.w));
                                        }
                                        else
                                        {
                                            _3069 = _1621;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2915 = vec4(_2986.xyz, _3069.w);
        }
        else
        {
            _2915 = _1621;
        }
        if (STAGES > 1)
        {
            int _3132 = S1_COLOR_ARG1 & 15;
            vec4 _3129;
            if (_3132 == 0)
            {
                _3129 = _1621;
            }
            else
            {
                if (_3132 == 2)
                {
                    _3129 = _1998;
                }
                else
                {
                    if (_3132 == 3)
                    {
                        _3129 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3129 = _2915;
                    }
                }
            }
            int _3149 = S1_COLOR_ARG2 & 15;
            vec4 _3146;
            if (_3149 == 0)
            {
                _3146 = _1621;
            }
            else
            {
                if (_3149 == 2)
                {
                    _3146 = _1998;
                }
                else
                {
                    if (_3149 == 3)
                    {
                        _3146 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3146 = _2915;
                    }
                }
            }
            vec4 _3163;
            if (S1_COLOR_OP == 2)
            {
                _3163 = _3129;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3163 = _3146;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3163 = _3129 * _3146;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3163 = (_3129 * _3146) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3163 = _3129 + _3146;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3163 = mix(_3146, _3129, vec4(_1998.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3163 = mix(_3146, _3129, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3163 = mix(_3146, _3129, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3163 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3215 = S1_ALPHA_ARG1 & 15;
            vec4 _3212;
            if (_3215 == 0)
            {
                _3212 = _1621;
            }
            else
            {
                if (_3215 == 2)
                {
                    _3212 = _1998;
                }
                else
                {
                    if (_3215 == 3)
                    {
                        _3212 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3212 = _2915;
                    }
                }
            }
            int _3232 = S1_ALPHA_ARG2 & 15;
            vec4 _3229;
            if (_3232 == 0)
            {
                _3229 = _1621;
            }
            else
            {
                if (_3232 == 2)
                {
                    _3229 = _1998;
                }
                else
                {
                    if (_3232 == 3)
                    {
                        _3229 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3229 = _2915;
                    }
                }
            }
            vec4 _3246;
            if (S1_ALPHA_OP == 2)
            {
                _3246 = _3212;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3246 = _3229;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3246 = _3212 * _3229;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3246 = (_3212 * _3229) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3246 = _3212 + _3229;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3246 = mix(_3229, _3212, vec4(_1998.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3246 = mix(_3229, _3212, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3246 = mix(_3229, _3212, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3246 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2915 = vec4(_3163.xyz, _3246.w);
        }
        if (STAGES > 2)
        {
            int _3309 = S2_COLOR_ARG1 & 15;
            vec4 _3306;
            if (_3309 == 0)
            {
                _3306 = _1621;
            }
            else
            {
                if (_3309 == 2)
                {
                    _3306 = _2076;
                }
                else
                {
                    if (_3309 == 3)
                    {
                        _3306 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3306 = _2915;
                    }
                }
            }
            int _3326 = S2_COLOR_ARG2 & 15;
            vec4 _3323;
            if (_3326 == 0)
            {
                _3323 = _1621;
            }
            else
            {
                if (_3326 == 2)
                {
                    _3323 = _2076;
                }
                else
                {
                    if (_3326 == 3)
                    {
                        _3323 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3323 = _2915;
                    }
                }
            }
            vec4 _3340;
            if (S2_COLOR_OP == 2)
            {
                _3340 = _3306;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3340 = _3323;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3340 = _3306 * _3323;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3340 = (_3306 * _3323) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3340 = _3306 + _3323;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3340 = mix(_3323, _3306, vec4(_2076.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3340 = mix(_3323, _3306, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3340 = mix(_3323, _3306, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3340 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3392 = S2_ALPHA_ARG1 & 15;
            vec4 _3389;
            if (_3392 == 0)
            {
                _3389 = _1621;
            }
            else
            {
                if (_3392 == 2)
                {
                    _3389 = _2076;
                }
                else
                {
                    if (_3392 == 3)
                    {
                        _3389 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3389 = _2915;
                    }
                }
            }
            int _3409 = S2_ALPHA_ARG2 & 15;
            vec4 _3406;
            if (_3409 == 0)
            {
                _3406 = _1621;
            }
            else
            {
                if (_3409 == 2)
                {
                    _3406 = _2076;
                }
                else
                {
                    if (_3409 == 3)
                    {
                        _3406 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3406 = _2915;
                    }
                }
            }
            vec4 _3423;
            if (S2_ALPHA_OP == 2)
            {
                _3423 = _3389;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3423 = _3406;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3423 = _3389 * _3406;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3423 = (_3389 * _3406) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3423 = _3389 + _3406;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3423 = mix(_3406, _3389, vec4(_2076.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3423 = mix(_3406, _3389, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3423 = mix(_3406, _3389, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3423 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2915 = vec4(_3340.xyz, _3423.w);
        }
        if (STAGES > 3)
        {
            int _3486 = S3_COLOR_ARG1 & 15;
            vec4 _3483;
            if (_3486 == 0)
            {
                _3483 = _1621;
            }
            else
            {
                if (_3486 == 2)
                {
                    _3483 = _2154;
                }
                else
                {
                    if (_3486 == 3)
                    {
                        _3483 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3483 = _2915;
                    }
                }
            }
            int _3503 = S3_COLOR_ARG2 & 15;
            vec4 _3500;
            if (_3503 == 0)
            {
                _3500 = _1621;
            }
            else
            {
                if (_3503 == 2)
                {
                    _3500 = _2154;
                }
                else
                {
                    if (_3503 == 3)
                    {
                        _3500 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3500 = _2915;
                    }
                }
            }
            vec4 _3517;
            if (S3_COLOR_OP == 2)
            {
                _3517 = _3483;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3517 = _3500;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3517 = _3483 * _3500;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3517 = (_3483 * _3500) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3517 = _3483 + _3500;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3517 = mix(_3500, _3483, vec4(_2154.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3517 = mix(_3500, _3483, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3517 = mix(_3500, _3483, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3517 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3569 = S3_ALPHA_ARG1 & 15;
            vec4 _3566;
            if (_3569 == 0)
            {
                _3566 = _1621;
            }
            else
            {
                if (_3569 == 2)
                {
                    _3566 = _2154;
                }
                else
                {
                    if (_3569 == 3)
                    {
                        _3566 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3566 = _2915;
                    }
                }
            }
            int _3586 = S3_ALPHA_ARG2 & 15;
            vec4 _3583;
            if (_3586 == 0)
            {
                _3583 = _1621;
            }
            else
            {
                if (_3586 == 2)
                {
                    _3583 = _2154;
                }
                else
                {
                    if (_3586 == 3)
                    {
                        _3583 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3583 = _2915;
                    }
                }
            }
            vec4 _3600;
            if (S3_ALPHA_OP == 2)
            {
                _3600 = _3566;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3600 = _3583;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3600 = _3566 * _3583;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3600 = (_3566 * _3583) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3600 = _3566 + _3583;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3600 = mix(_3583, _3566, vec4(_2154.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3600 = mix(_3583, _3566, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3600 = mix(_3583, _3566, vec4(_2915.w));
                                        }
                                        else
                                        {
                                            _3600 = _2915;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2915 = vec4(_3517.xyz, _3600.w);
        }
        _4857 = _2915;
        vec4 _3650;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3650 = vec4(clamp(_1423.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1423.w);
                break;
            }
            _3650 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1423.w);
            break;
        } while(false);
        vec4 _3694;
        if (STAGES > 0)
        {
            int _3734 = S0_COLOR_ARG1 & 15;
            vec4 _3731;
            if (_3734 == 0)
            {
                _3731 = _3650;
            }
            else
            {
                if (_3734 == 2)
                {
                    _3731 = _1920;
                }
                else
                {
                    if (_3734 == 3)
                    {
                        _3731 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3731 = _3650;
                    }
                }
            }
            int _3751 = S0_COLOR_ARG2 & 15;
            vec4 _3748;
            if (_3751 == 0)
            {
                _3748 = _3650;
            }
            else
            {
                if (_3751 == 2)
                {
                    _3748 = _1920;
                }
                else
                {
                    if (_3751 == 3)
                    {
                        _3748 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3748 = _3650;
                    }
                }
            }
            vec4 _3765;
            if (S0_COLOR_OP == 2)
            {
                _3765 = _3731;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3765 = _3748;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3765 = _3731 * _3748;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3765 = (_3731 * _3748) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3765 = _3731 + _3748;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3765 = mix(_3748, _3731, vec4(_1920.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3765 = mix(_3748, _3731, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3765 = mix(_3748, _3731, vec4(_3650.w));
                                        }
                                        else
                                        {
                                            _3765 = _3650;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3817 = S0_ALPHA_ARG1 & 15;
            vec4 _3814;
            if (_3817 == 0)
            {
                _3814 = _3650;
            }
            else
            {
                if (_3817 == 2)
                {
                    _3814 = _1920;
                }
                else
                {
                    if (_3817 == 3)
                    {
                        _3814 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3814 = _3650;
                    }
                }
            }
            int _3834 = S0_ALPHA_ARG2 & 15;
            vec4 _3831;
            if (_3834 == 0)
            {
                _3831 = _3650;
            }
            else
            {
                if (_3834 == 2)
                {
                    _3831 = _1920;
                }
                else
                {
                    if (_3834 == 3)
                    {
                        _3831 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3831 = _3650;
                    }
                }
            }
            vec4 _3848;
            if (S0_ALPHA_OP == 2)
            {
                _3848 = _3814;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3848 = _3831;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3848 = _3814 * _3831;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3848 = (_3814 * _3831) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3848 = _3814 + _3831;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3848 = mix(_3831, _3814, vec4(_1920.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3848 = mix(_3831, _3814, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3848 = mix(_3831, _3814, vec4(_3650.w));
                                        }
                                        else
                                        {
                                            _3848 = _3650;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3694 = vec4(_3765.xyz, _3848.w);
        }
        else
        {
            _3694 = _3650;
        }
        if (STAGES > 1)
        {
            int _3911 = S1_COLOR_ARG1 & 15;
            vec4 _3908;
            if (_3911 == 0)
            {
                _3908 = _3650;
            }
            else
            {
                if (_3911 == 2)
                {
                    _3908 = _1998;
                }
                else
                {
                    if (_3911 == 3)
                    {
                        _3908 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3908 = _3694;
                    }
                }
            }
            int _3928 = S1_COLOR_ARG2 & 15;
            vec4 _3925;
            if (_3928 == 0)
            {
                _3925 = _3650;
            }
            else
            {
                if (_3928 == 2)
                {
                    _3925 = _1998;
                }
                else
                {
                    if (_3928 == 3)
                    {
                        _3925 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3925 = _3694;
                    }
                }
            }
            vec4 _3942;
            if (S1_COLOR_OP == 2)
            {
                _3942 = _3908;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3942 = _3925;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3942 = _3908 * _3925;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3942 = (_3908 * _3925) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3942 = _3908 + _3925;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3942 = mix(_3925, _3908, vec4(_1998.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3942 = mix(_3925, _3908, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3942 = mix(_3925, _3908, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _3942 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3994 = S1_ALPHA_ARG1 & 15;
            vec4 _3991;
            if (_3994 == 0)
            {
                _3991 = _3650;
            }
            else
            {
                if (_3994 == 2)
                {
                    _3991 = _1998;
                }
                else
                {
                    if (_3994 == 3)
                    {
                        _3991 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3991 = _3694;
                    }
                }
            }
            int _4011 = S1_ALPHA_ARG2 & 15;
            vec4 _4008;
            if (_4011 == 0)
            {
                _4008 = _3650;
            }
            else
            {
                if (_4011 == 2)
                {
                    _4008 = _1998;
                }
                else
                {
                    if (_4011 == 3)
                    {
                        _4008 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4008 = _3694;
                    }
                }
            }
            vec4 _4025;
            if (S1_ALPHA_OP == 2)
            {
                _4025 = _3991;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4025 = _4008;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4025 = _3991 * _4008;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4025 = (_3991 * _4008) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4025 = _3991 + _4008;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4025 = mix(_4008, _3991, vec4(_1998.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4025 = mix(_4008, _3991, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4025 = mix(_4008, _3991, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _4025 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3694 = vec4(_3942.xyz, _4025.w);
        }
        if (STAGES > 2)
        {
            int _4088 = S2_COLOR_ARG1 & 15;
            vec4 _4085;
            if (_4088 == 0)
            {
                _4085 = _3650;
            }
            else
            {
                if (_4088 == 2)
                {
                    _4085 = _2076;
                }
                else
                {
                    if (_4088 == 3)
                    {
                        _4085 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4085 = _3694;
                    }
                }
            }
            int _4105 = S2_COLOR_ARG2 & 15;
            vec4 _4102;
            if (_4105 == 0)
            {
                _4102 = _3650;
            }
            else
            {
                if (_4105 == 2)
                {
                    _4102 = _2076;
                }
                else
                {
                    if (_4105 == 3)
                    {
                        _4102 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4102 = _3694;
                    }
                }
            }
            vec4 _4119;
            if (S2_COLOR_OP == 2)
            {
                _4119 = _4085;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4119 = _4102;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4119 = _4085 * _4102;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4119 = (_4085 * _4102) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4119 = _4085 + _4102;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4119 = mix(_4102, _4085, vec4(_2076.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4119 = mix(_4102, _4085, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4119 = mix(_4102, _4085, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _4119 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4171 = S2_ALPHA_ARG1 & 15;
            vec4 _4168;
            if (_4171 == 0)
            {
                _4168 = _3650;
            }
            else
            {
                if (_4171 == 2)
                {
                    _4168 = _2076;
                }
                else
                {
                    if (_4171 == 3)
                    {
                        _4168 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4168 = _3694;
                    }
                }
            }
            int _4188 = S2_ALPHA_ARG2 & 15;
            vec4 _4185;
            if (_4188 == 0)
            {
                _4185 = _3650;
            }
            else
            {
                if (_4188 == 2)
                {
                    _4185 = _2076;
                }
                else
                {
                    if (_4188 == 3)
                    {
                        _4185 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4185 = _3694;
                    }
                }
            }
            vec4 _4202;
            if (S2_ALPHA_OP == 2)
            {
                _4202 = _4168;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4202 = _4185;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4202 = _4168 * _4185;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4202 = (_4168 * _4185) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4202 = _4168 + _4185;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4202 = mix(_4185, _4168, vec4(_2076.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4202 = mix(_4185, _4168, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4202 = mix(_4185, _4168, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _4202 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3694 = vec4(_4119.xyz, _4202.w);
        }
        if (STAGES > 3)
        {
            int _4265 = S3_COLOR_ARG1 & 15;
            vec4 _4262;
            if (_4265 == 0)
            {
                _4262 = _3650;
            }
            else
            {
                if (_4265 == 2)
                {
                    _4262 = _2154;
                }
                else
                {
                    if (_4265 == 3)
                    {
                        _4262 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4262 = _3694;
                    }
                }
            }
            int _4282 = S3_COLOR_ARG2 & 15;
            vec4 _4279;
            if (_4282 == 0)
            {
                _4279 = _3650;
            }
            else
            {
                if (_4282 == 2)
                {
                    _4279 = _2154;
                }
                else
                {
                    if (_4282 == 3)
                    {
                        _4279 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4279 = _3694;
                    }
                }
            }
            vec4 _4296;
            if (S3_COLOR_OP == 2)
            {
                _4296 = _4262;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4296 = _4279;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4296 = _4262 * _4279;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4296 = (_4262 * _4279) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4296 = _4262 + _4279;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4296 = mix(_4279, _4262, vec4(_2154.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4296 = mix(_4279, _4262, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4296 = mix(_4279, _4262, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _4296 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4348 = S3_ALPHA_ARG1 & 15;
            vec4 _4345;
            if (_4348 == 0)
            {
                _4345 = _3650;
            }
            else
            {
                if (_4348 == 2)
                {
                    _4345 = _2154;
                }
                else
                {
                    if (_4348 == 3)
                    {
                        _4345 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4345 = _3694;
                    }
                }
            }
            int _4365 = S3_ALPHA_ARG2 & 15;
            vec4 _4362;
            if (_4365 == 0)
            {
                _4362 = _3650;
            }
            else
            {
                if (_4365 == 2)
                {
                    _4362 = _2154;
                }
                else
                {
                    if (_4365 == 3)
                    {
                        _4362 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4362 = _3694;
                    }
                }
            }
            vec4 _4379;
            if (S3_ALPHA_OP == 2)
            {
                _4379 = _4345;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4379 = _4362;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4379 = _4345 * _4362;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4379 = (_4345 * _4362) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4379 = _4345 + _4362;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4379 = mix(_4362, _4345, vec4(_2154.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4379 = mix(_4362, _4345, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4379 = mix(_4362, _4345, vec4(_3694.w));
                                        }
                                        else
                                        {
                                            _4379 = _3694;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3694 = vec4(_4296.xyz, _4379.w);
        }
        _4858 = _3694;
    }
    if (ALPHA_TEST != 0)
    {
        if (_4856.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _4863 = _4856;
    vec4 _4864 = _4857;
    vec4 _4865 = _4858;
    vec3 _4428;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4489 = length(vNormal.xyz);
        vec3 _4486;
        if (_4489 > 9.9999999747524270787835121154785e-07)
        {
            _4486 = vNormal.xyz / vec3(_4489);
        }
        else
        {
            _4486 = vec3(0.0, 0.0, -1.0);
        }
        _4428 = _4486;
    }
    else
    {
        vec3 _4482 = dFdx(vView.xyz);
        vec3 _4485 = dFdy(vView.xyz);
        vec3 _4457 = normalize(cross(_4482, _4485));
        vec3 _4451;
        if (dot(_4457, vView.xyz) > 0.0)
        {
            _4451 = -_4457;
        }
        else
        {
            _4451 = _4457;
        }
        float _4464 = length(vNormal.xyz);
        if (_4464 > 9.9999999747524270787835121154785e-07)
        {
            _4451 = vNormal.xyz / vec3(_4464);
        }
        else
        {
            _4451 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4451, _4451) < (-0.89999997615814208984375))
        {
            _4451 = -_4451;
        }
        _4428 = _4451;
    }
    vec3 _4498;
    if (lit)
    {
        vec3 _4593 = clamp(_4863.xyz, vec3(0.0), vec3(1.0));
        vec3 _4599 = abs(_4593);
        vec3 _4601 = _4599 * vec3(0.077399380505084991455078125);
        vec3 _4606 = pow((_4599 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4594;
        if (_4599.x <= 0.040449999272823333740234375)
        {
            _4594 = _4601.x;
        }
        else
        {
            _4594 = _4606.x;
        }
        float _4595;
        if (_4599.y <= 0.040449999272823333740234375)
        {
            _4595 = _4601.y;
        }
        else
        {
            _4595 = _4606.y;
        }
        float _4596;
        if (_4599.z <= 0.040449999272823333740234375)
        {
            _4596 = _4601.z;
        }
        else
        {
            _4596 = _4606.z;
        }
        vec3 _4638 = clamp(_4864.xyz, vec3(0.0), vec3(1.0));
        vec3 _4644 = abs(_4638);
        vec3 _4646 = _4644 * vec3(0.077399380505084991455078125);
        vec3 _4651 = pow((_4644 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4639;
        if (_4644.x <= 0.040449999272823333740234375)
        {
            _4639 = _4646.x;
        }
        else
        {
            _4639 = _4651.x;
        }
        float _4640;
        if (_4644.y <= 0.040449999272823333740234375)
        {
            _4640 = _4646.y;
        }
        else
        {
            _4640 = _4651.y;
        }
        float _4641;
        if (_4644.z <= 0.040449999272823333740234375)
        {
            _4641 = _4646.z;
        }
        else
        {
            _4641 = _4651.z;
        }
        _4498 = max((vec3(ivec3(sign(_4593))) * vec3(_4594, _4595, _4596)) - (vec3(ivec3(sign(_4638))) * vec3(_4639, _4640, _4641)), vec3(0.0));
    }
    else
    {
        _4498 = vec3(0.0);
    }
    bool _4687 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4499;
    if (lit)
    {
        _4499 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4499 = false;
    }
    float _4500;
    if (_4499)
    {
        _4500 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4500 = 0.0;
    }
    if (_4687)
    {
        _4500 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _4829 = vec4(_4498, _4500);
    int _4501;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4501 = 3;
        }
        else
        {
            _4501 = 1;
        }
    }
    else
    {
        _4501 = 0;
    }
    vec3 _4709 = _4428 / vec3((abs(_4428.x) + abs(_4428.y)) + abs(_4428.z));
    vec2 _4695;
    if (_4709.z < 0.0)
    {
        float _4696;
        if (_4709.x >= 0.0)
        {
            _4696 = 1.0;
        }
        else
        {
            _4696 = -1.0;
        }
        float _4697;
        if (_4709.y >= 0.0)
        {
            _4697 = 1.0;
        }
        else
        {
            _4697 = -1.0;
        }
        _4695 = (vec2(1.0) - abs(_4709.yx)) * vec2(_4696, _4697);
    }
    else
    {
        _4695 = _4709.xy;
    }
    if (lit)
    {
        int _4563 = _4501;
        if (_4687)
        {
            _4501 = 1024;
        }
        else
        {
            _4501 = 0;
        }
        _4500 = float((_4563 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4501);
    }
    else
    {
        _4500 = 0.0;
    }
    vec4 _4830 = vec4((_4695 * 0.5) + vec2(0.5), clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _4500);
    float _4738;
    if (vView.w != 0.0)
    {
        _4738 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _4738 = 1.0;
    }
    vec4 _4831 = vec4(SceneEnvironment_1.gFogColor.xyz, _4738);
    vec3 _4763 = clamp(_4865.xyz, vec3(0.0), vec3(1.0));
    vec3 _4769 = abs(_4763);
    vec3 _4771 = _4769 * vec3(0.077399380505084991455078125);
    vec3 _4776 = pow((_4769 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _4764;
    if (_4769.x <= 0.040449999272823333740234375)
    {
        _4764 = _4771.x;
    }
    else
    {
        _4764 = _4776.x;
    }
    float _4765;
    if (_4769.y <= 0.040449999272823333740234375)
    {
        _4765 = _4771.y;
    }
    else
    {
        _4765 = _4776.y;
    }
    float _4766;
    if (_4769.z <= 0.040449999272823333740234375)
    {
        _4766 = _4771.z;
    }
    else
    {
        _4766 = _4776.z;
    }
    rhi_FragColor = _4829;
    rhi_FragColor1 = _4830;
    rhi_FragColor2 = _4831;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_4763))) * vec3(_4764, _4765, _4766), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

