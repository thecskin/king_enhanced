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
    vec4 _1421;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        _1421 = vDiffuse;
    }
    else
    {
        _1421 = SceneMaterial_1.gMatDiffuse;
    }
    bool _1452 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    bool _1453 = STAGES > 0;
    vec4 _1439;
    if (_1453)
    {
        if (S0_TEX != 0)
        {
            vec2 _1637;
            if (S0_UV == 1)
            {
                _1637 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _1637 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _1637 = vUv3;
                    }
                    else
                    {
                        _1637 = vUv0;
                    }
                }
            }
            _1439 = texture(tex0, _1637);
        }
        else
        {
            _1439 = vec4(1.0);
        }
    }
    else
    {
        _1439 = vec4(1.0);
    }
    bool _1465 = STAGES > 1;
    vec4 _1440;
    vec2 _1441;
    if (_1465)
    {
        if (S1_TEX != 0)
        {
            vec2 _1657;
            if (S1_UV == 1)
            {
                _1657 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _1657 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _1657 = vUv3;
                    }
                    else
                    {
                        _1657 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _1677;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _1696 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _1699 = cos(_1696) * SceneMaterial_1.gStageBump.data[0].x;
                        float _1701 = sin(_1696) * SceneMaterial_1.gStageBump.data[0].x;
                        _1677 = vec4(_1699, _1701, -_1701, _1699);
                    }
                    else
                    {
                        _1677 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _1713 = ((_1439.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1715 = _1713.x;
                    float _1718 = _1713.y;
                    _1441 = _1657 + vec2((_1677.x * _1715) + (_1677.z * _1718), (_1677.y * _1715) + (_1677.w * _1718));
                }
                else
                {
                    _1441 = _1657;
                }
            }
            else
            {
                _1441 = _1657;
            }
            _1440 = texture(tex1, _1441);
        }
        else
        {
            _1440 = vec4(1.0);
        }
    }
    else
    {
        _1440 = vec4(1.0);
    }
    bool _1490 = STAGES > 2;
    vec4 _1442;
    if (_1490)
    {
        if (S2_TEX != 0)
        {
            vec2 _1727;
            if (S2_UV == 1)
            {
                _1727 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _1727 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _1727 = vUv3;
                    }
                    else
                    {
                        _1727 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _1747;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _1766 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _1769 = cos(_1766) * SceneMaterial_1.gStageBump.data[1].x;
                        float _1771 = sin(_1766) * SceneMaterial_1.gStageBump.data[1].x;
                        _1747 = vec4(_1769, _1771, -_1771, _1769);
                    }
                    else
                    {
                        _1747 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _1783 = ((_1440.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1785 = _1783.x;
                    float _1788 = _1783.y;
                    _1441 = _1727 + vec2((_1747.x * _1785) + (_1747.z * _1788), (_1747.y * _1785) + (_1747.w * _1788));
                }
                else
                {
                    _1441 = _1727;
                }
            }
            else
            {
                _1441 = _1727;
            }
            _1442 = texture(tex2, _1441);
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
    bool _1515 = STAGES > 3;
    vec4 _1443;
    if (_1515)
    {
        if (S3_TEX != 0)
        {
            vec2 _1797;
            if (S3_UV == 1)
            {
                _1797 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _1797 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _1797 = vUv3;
                    }
                    else
                    {
                        _1797 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _1817;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _1836 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _1839 = cos(_1836) * SceneMaterial_1.gStageBump.data[2].x;
                        float _1841 = sin(_1836) * SceneMaterial_1.gStageBump.data[2].x;
                        _1817 = vec4(_1839, _1841, -_1841, _1839);
                    }
                    else
                    {
                        _1817 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _1853 = ((_1442.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _1855 = _1853.x;
                    float _1858 = _1853.y;
                    _1441 = _1797 + vec2((_1817.x * _1855) + (_1817.z * _1858), (_1817.y * _1855) + (_1817.w * _1858));
                }
                else
                {
                    _1441 = _1797;
                }
            }
            else
            {
                _1441 = _1797;
            }
            _1443 = texture(tex3, _1441);
        }
        else
        {
            _1443 = vec4(1.0);
        }
    }
    else
    {
        _1443 = vec4(1.0);
    }
    if (_1453)
    {
        if (S0_TEX == 2)
        {
            if (_1439.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1465)
    {
        if (S1_TEX == 2)
        {
            if (_1440.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1490)
    {
        if (S2_TEX == 2)
        {
            if (_1442.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_1515)
    {
        if (S3_TEX == 2)
        {
            if (_1443.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _1444;
    if (_1452)
    {
        _1444 = S0_COLOR_OP != 22;
    }
    else
    {
        _1444 = false;
    }
    vec4 _1867;
    if (_1444)
    {
        vec3 _1916 = clamp(_1439.xyz, vec3(0.0), vec3(1.0));
        vec3 _1884 = _1916 * 12.9200000762939453125;
        vec3 _1888 = (pow(_1916, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1878;
        if (_1916.x <= 0.003130800090730190277099609375)
        {
            _1878 = _1884.x;
        }
        else
        {
            _1878 = _1888.x;
        }
        float _1879;
        if (_1916.y <= 0.003130800090730190277099609375)
        {
            _1879 = _1884.y;
        }
        else
        {
            _1879 = _1888.y;
        }
        float _1880;
        if (_1916.z <= 0.003130800090730190277099609375)
        {
            _1880 = _1884.z;
        }
        else
        {
            _1880 = _1888.z;
        }
        _1867 = vec4(vec3(_1878, _1879, _1880), _1439.w);
    }
    else
    {
        _1867 = _1439;
    }
    bool _1917;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1917 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _1917 = false;
    }
    vec4 _1918;
    if (_1917)
    {
        _1918 = vec4(0.0, 0.0, 0.0, _1867.w);
    }
    else
    {
        _1918 = _1867;
    }
    if (_1452)
    {
        _1444 = S1_COLOR_OP != 22;
    }
    else
    {
        _1444 = false;
    }
    vec4 _1945;
    if (_1444)
    {
        vec3 _1994 = clamp(_1440.xyz, vec3(0.0), vec3(1.0));
        vec3 _1962 = _1994 * 12.9200000762939453125;
        vec3 _1966 = (pow(_1994, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _1956;
        if (_1994.x <= 0.003130800090730190277099609375)
        {
            _1956 = _1962.x;
        }
        else
        {
            _1956 = _1966.x;
        }
        float _1957;
        if (_1994.y <= 0.003130800090730190277099609375)
        {
            _1957 = _1962.y;
        }
        else
        {
            _1957 = _1966.y;
        }
        float _1958;
        if (_1994.z <= 0.003130800090730190277099609375)
        {
            _1958 = _1962.z;
        }
        else
        {
            _1958 = _1966.z;
        }
        _1945 = vec4(vec3(_1956, _1957, _1958), _1440.w);
    }
    else
    {
        _1945 = _1440;
    }
    bool _1995;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _1995 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _1995 = false;
    }
    vec4 _1996;
    if (_1995)
    {
        _1996 = vec4(0.0, 0.0, 0.0, _1945.w);
    }
    else
    {
        _1996 = _1945;
    }
    if (_1452)
    {
        _1444 = S2_COLOR_OP != 22;
    }
    else
    {
        _1444 = false;
    }
    vec4 _2023;
    if (_1444)
    {
        vec3 _2072 = clamp(_1442.xyz, vec3(0.0), vec3(1.0));
        vec3 _2040 = _2072 * 12.9200000762939453125;
        vec3 _2044 = (pow(_2072, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2034;
        if (_2072.x <= 0.003130800090730190277099609375)
        {
            _2034 = _2040.x;
        }
        else
        {
            _2034 = _2044.x;
        }
        float _2035;
        if (_2072.y <= 0.003130800090730190277099609375)
        {
            _2035 = _2040.y;
        }
        else
        {
            _2035 = _2044.y;
        }
        float _2036;
        if (_2072.z <= 0.003130800090730190277099609375)
        {
            _2036 = _2040.z;
        }
        else
        {
            _2036 = _2044.z;
        }
        _2023 = vec4(vec3(_2034, _2035, _2036), _1442.w);
    }
    else
    {
        _2023 = _1442;
    }
    bool _2073;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2073 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _2073 = false;
    }
    vec4 _2074;
    if (_2073)
    {
        _2074 = vec4(0.0, 0.0, 0.0, _2023.w);
    }
    else
    {
        _2074 = _2023;
    }
    vec4 _2101;
    if (_1452)
    {
        vec3 _2150 = clamp(_1443.xyz, vec3(0.0), vec3(1.0));
        vec3 _2118 = _2150 * 12.9200000762939453125;
        vec3 _2122 = (pow(_2150, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _2112;
        if (_2150.x <= 0.003130800090730190277099609375)
        {
            _2112 = _2118.x;
        }
        else
        {
            _2112 = _2122.x;
        }
        float _2113;
        if (_2150.y <= 0.003130800090730190277099609375)
        {
            _2113 = _2118.y;
        }
        else
        {
            _2113 = _2122.y;
        }
        float _2114;
        if (_2150.z <= 0.003130800090730190277099609375)
        {
            _2114 = _2118.z;
        }
        else
        {
            _2114 = _2122.z;
        }
        _2101 = vec4(vec3(_2112, _2113, _2114), _1443.w);
    }
    else
    {
        _2101 = _1443;
    }
    bool _2151;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _2151 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _2151 = false;
    }
    vec4 _2152;
    if (_2151)
    {
        _2152 = vec4(0.0, 0.0, 0.0, _2101.w);
    }
    else
    {
        _2152 = _2101;
    }
    if (lit)
    {
        _1439 = _1421;
    }
    else
    {
        _1439 = vDiffuse;
    }
    vec4 _2179;
    if (STAGES > 0)
    {
        int _2219 = S0_COLOR_ARG1 & 15;
        vec4 _2216;
        if (_2219 == 0)
        {
            _2216 = _1439;
        }
        else
        {
            if (_2219 == 2)
            {
                _2216 = _1918;
            }
            else
            {
                if (_2219 == 3)
                {
                    _2216 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2216 = _1439;
                }
            }
        }
        int _2236 = S0_COLOR_ARG2 & 15;
        vec4 _2233;
        if (_2236 == 0)
        {
            _2233 = _1439;
        }
        else
        {
            if (_2236 == 2)
            {
                _2233 = _1918;
            }
            else
            {
                if (_2236 == 3)
                {
                    _2233 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2233 = _1439;
                }
            }
        }
        vec4 _2250;
        if (S0_COLOR_OP == 2)
        {
            _2250 = _2216;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _2250 = _2233;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _2250 = _2216 * _2233;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _2250 = (_2216 * _2233) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _2250 = _2216 + _2233;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _2250 = mix(_2233, _2216, vec4(_1918.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _2250 = mix(_2233, _2216, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _2250 = mix(_2233, _2216, vec4(_1439.w));
                                    }
                                    else
                                    {
                                        _2250 = _1439;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2302 = S0_ALPHA_ARG1 & 15;
        vec4 _2299;
        if (_2302 == 0)
        {
            _2299 = _1439;
        }
        else
        {
            if (_2302 == 2)
            {
                _2299 = _1918;
            }
            else
            {
                if (_2302 == 3)
                {
                    _2299 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2299 = _1439;
                }
            }
        }
        int _2319 = S0_ALPHA_ARG2 & 15;
        vec4 _2316;
        if (_2319 == 0)
        {
            _2316 = _1439;
        }
        else
        {
            if (_2319 == 2)
            {
                _2316 = _1918;
            }
            else
            {
                if (_2319 == 3)
                {
                    _2316 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2316 = _1439;
                }
            }
        }
        vec4 _2333;
        if (S0_ALPHA_OP == 2)
        {
            _2333 = _2299;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _2333 = _2316;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _2333 = _2299 * _2316;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _2333 = (_2299 * _2316) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _2333 = _2299 + _2316;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _2333 = mix(_2316, _2299, vec4(_1918.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _2333 = mix(_2316, _2299, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _2333 = mix(_2316, _2299, vec4(_1439.w));
                                    }
                                    else
                                    {
                                        _2333 = _1439;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2179 = vec4(_2250.xyz, _2333.w);
    }
    else
    {
        _2179 = _1439;
    }
    if (STAGES > 1)
    {
        int _2396 = S1_COLOR_ARG1 & 15;
        vec4 _2393;
        if (_2396 == 0)
        {
            _2393 = _1439;
        }
        else
        {
            if (_2396 == 2)
            {
                _2393 = _1996;
            }
            else
            {
                if (_2396 == 3)
                {
                    _2393 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2393 = _2179;
                }
            }
        }
        int _2413 = S1_COLOR_ARG2 & 15;
        vec4 _2410;
        if (_2413 == 0)
        {
            _2410 = _1439;
        }
        else
        {
            if (_2413 == 2)
            {
                _2410 = _1996;
            }
            else
            {
                if (_2413 == 3)
                {
                    _2410 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2410 = _2179;
                }
            }
        }
        vec4 _2427;
        if (S1_COLOR_OP == 2)
        {
            _2427 = _2393;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _2427 = _2410;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _2427 = _2393 * _2410;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _2427 = (_2393 * _2410) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _2427 = _2393 + _2410;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _2427 = mix(_2410, _2393, vec4(_1996.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _2427 = mix(_2410, _2393, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _2427 = mix(_2410, _2393, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2427 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2479 = S1_ALPHA_ARG1 & 15;
        vec4 _2476;
        if (_2479 == 0)
        {
            _2476 = _1439;
        }
        else
        {
            if (_2479 == 2)
            {
                _2476 = _1996;
            }
            else
            {
                if (_2479 == 3)
                {
                    _2476 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2476 = _2179;
                }
            }
        }
        int _2496 = S1_ALPHA_ARG2 & 15;
        vec4 _2493;
        if (_2496 == 0)
        {
            _2493 = _1439;
        }
        else
        {
            if (_2496 == 2)
            {
                _2493 = _1996;
            }
            else
            {
                if (_2496 == 3)
                {
                    _2493 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2493 = _2179;
                }
            }
        }
        vec4 _2510;
        if (S1_ALPHA_OP == 2)
        {
            _2510 = _2476;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _2510 = _2493;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _2510 = _2476 * _2493;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _2510 = (_2476 * _2493) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _2510 = _2476 + _2493;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _2510 = mix(_2493, _2476, vec4(_1996.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _2510 = mix(_2493, _2476, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _2510 = mix(_2493, _2476, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2510 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2179 = vec4(_2427.xyz, _2510.w);
    }
    if (STAGES > 2)
    {
        int _2573 = S2_COLOR_ARG1 & 15;
        vec4 _2570;
        if (_2573 == 0)
        {
            _2570 = _1439;
        }
        else
        {
            if (_2573 == 2)
            {
                _2570 = _2074;
            }
            else
            {
                if (_2573 == 3)
                {
                    _2570 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2570 = _2179;
                }
            }
        }
        int _2590 = S2_COLOR_ARG2 & 15;
        vec4 _2587;
        if (_2590 == 0)
        {
            _2587 = _1439;
        }
        else
        {
            if (_2590 == 2)
            {
                _2587 = _2074;
            }
            else
            {
                if (_2590 == 3)
                {
                    _2587 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2587 = _2179;
                }
            }
        }
        vec4 _2604;
        if (S2_COLOR_OP == 2)
        {
            _2604 = _2570;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _2604 = _2587;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _2604 = _2570 * _2587;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _2604 = (_2570 * _2587) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _2604 = _2570 + _2587;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _2604 = mix(_2587, _2570, vec4(_2074.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _2604 = mix(_2587, _2570, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _2604 = mix(_2587, _2570, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2604 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2656 = S2_ALPHA_ARG1 & 15;
        vec4 _2653;
        if (_2656 == 0)
        {
            _2653 = _1439;
        }
        else
        {
            if (_2656 == 2)
            {
                _2653 = _2074;
            }
            else
            {
                if (_2656 == 3)
                {
                    _2653 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2653 = _2179;
                }
            }
        }
        int _2673 = S2_ALPHA_ARG2 & 15;
        vec4 _2670;
        if (_2673 == 0)
        {
            _2670 = _1439;
        }
        else
        {
            if (_2673 == 2)
            {
                _2670 = _2074;
            }
            else
            {
                if (_2673 == 3)
                {
                    _2670 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2670 = _2179;
                }
            }
        }
        vec4 _2687;
        if (S2_ALPHA_OP == 2)
        {
            _2687 = _2653;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _2687 = _2670;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _2687 = _2653 * _2670;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _2687 = (_2653 * _2670) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _2687 = _2653 + _2670;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _2687 = mix(_2670, _2653, vec4(_2074.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _2687 = mix(_2670, _2653, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _2687 = mix(_2670, _2653, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2687 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2179 = vec4(_2604.xyz, _2687.w);
    }
    if (STAGES > 3)
    {
        int _2750 = S3_COLOR_ARG1 & 15;
        vec4 _2747;
        if (_2750 == 0)
        {
            _2747 = _1439;
        }
        else
        {
            if (_2750 == 2)
            {
                _2747 = _2152;
            }
            else
            {
                if (_2750 == 3)
                {
                    _2747 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2747 = _2179;
                }
            }
        }
        int _2767 = S3_COLOR_ARG2 & 15;
        vec4 _2764;
        if (_2767 == 0)
        {
            _2764 = _1439;
        }
        else
        {
            if (_2767 == 2)
            {
                _2764 = _2152;
            }
            else
            {
                if (_2767 == 3)
                {
                    _2764 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2764 = _2179;
                }
            }
        }
        vec4 _2781;
        if (S3_COLOR_OP == 2)
        {
            _2781 = _2747;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _2781 = _2764;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _2781 = _2747 * _2764;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _2781 = (_2747 * _2764) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _2781 = _2747 + _2764;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _2781 = mix(_2764, _2747, vec4(_2152.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _2781 = mix(_2764, _2747, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _2781 = mix(_2764, _2747, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2781 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _2833 = S3_ALPHA_ARG1 & 15;
        vec4 _2830;
        if (_2833 == 0)
        {
            _2830 = _1439;
        }
        else
        {
            if (_2833 == 2)
            {
                _2830 = _2152;
            }
            else
            {
                if (_2833 == 3)
                {
                    _2830 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2830 = _2179;
                }
            }
        }
        int _2850 = S3_ALPHA_ARG2 & 15;
        vec4 _2847;
        if (_2850 == 0)
        {
            _2847 = _1439;
        }
        else
        {
            if (_2850 == 2)
            {
                _2847 = _2152;
            }
            else
            {
                if (_2850 == 3)
                {
                    _2847 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _2847 = _2179;
                }
            }
        }
        vec4 _2864;
        if (S3_ALPHA_OP == 2)
        {
            _2864 = _2830;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _2864 = _2847;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _2864 = _2830 * _2847;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _2864 = (_2830 * _2847) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _2864 = _2830 + _2847;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _2864 = mix(_2847, _2830, vec4(_2152.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _2864 = mix(_2847, _2830, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _2864 = mix(_2847, _2830, vec4(_2179.w));
                                    }
                                    else
                                    {
                                        _2864 = _2179;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _2179 = vec4(_2781.xyz, _2864.w);
    }
    vec4 _4854 = _2179;
    vec4 _4855 = _2179;
    vec4 _4856 = _2179;
    if (lit)
    {
        vec4 _1619 = vec4(0.0, 0.0, 0.0, _1421.w);
        vec4 _2913;
        if (STAGES > 0)
        {
            int _2953 = S0_COLOR_ARG1 & 15;
            vec4 _2950;
            if (_2953 == 0)
            {
                _2950 = _1619;
            }
            else
            {
                if (_2953 == 2)
                {
                    _2950 = _1918;
                }
                else
                {
                    if (_2953 == 3)
                    {
                        _2950 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2950 = _1619;
                    }
                }
            }
            int _2970 = S0_COLOR_ARG2 & 15;
            vec4 _2967;
            if (_2970 == 0)
            {
                _2967 = _1619;
            }
            else
            {
                if (_2970 == 2)
                {
                    _2967 = _1918;
                }
                else
                {
                    if (_2970 == 3)
                    {
                        _2967 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _2967 = _1619;
                    }
                }
            }
            vec4 _2984;
            if (S0_COLOR_OP == 2)
            {
                _2984 = _2950;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _2984 = _2967;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _2984 = _2950 * _2967;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _2984 = (_2950 * _2967) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _2984 = _2950 + _2967;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _2984 = mix(_2967, _2950, vec4(_1918.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _2984 = mix(_2967, _2950, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _2984 = mix(_2967, _2950, vec4(_1421.w));
                                        }
                                        else
                                        {
                                            _2984 = _1619;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3036 = S0_ALPHA_ARG1 & 15;
            vec4 _3033;
            if (_3036 == 0)
            {
                _3033 = _1619;
            }
            else
            {
                if (_3036 == 2)
                {
                    _3033 = _1918;
                }
                else
                {
                    if (_3036 == 3)
                    {
                        _3033 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3033 = _1619;
                    }
                }
            }
            int _3053 = S0_ALPHA_ARG2 & 15;
            vec4 _3050;
            if (_3053 == 0)
            {
                _3050 = _1619;
            }
            else
            {
                if (_3053 == 2)
                {
                    _3050 = _1918;
                }
                else
                {
                    if (_3053 == 3)
                    {
                        _3050 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3050 = _1619;
                    }
                }
            }
            vec4 _3067;
            if (S0_ALPHA_OP == 2)
            {
                _3067 = _3033;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3067 = _3050;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3067 = _3033 * _3050;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3067 = (_3033 * _3050) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3067 = _3033 + _3050;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3067 = mix(_3050, _3033, vec4(_1918.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3067 = mix(_3050, _3033, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3067 = mix(_3050, _3033, vec4(_1421.w));
                                        }
                                        else
                                        {
                                            _3067 = _1619;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2913 = vec4(_2984.xyz, _3067.w);
        }
        else
        {
            _2913 = _1619;
        }
        if (STAGES > 1)
        {
            int _3130 = S1_COLOR_ARG1 & 15;
            vec4 _3127;
            if (_3130 == 0)
            {
                _3127 = _1619;
            }
            else
            {
                if (_3130 == 2)
                {
                    _3127 = _1996;
                }
                else
                {
                    if (_3130 == 3)
                    {
                        _3127 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3127 = _2913;
                    }
                }
            }
            int _3147 = S1_COLOR_ARG2 & 15;
            vec4 _3144;
            if (_3147 == 0)
            {
                _3144 = _1619;
            }
            else
            {
                if (_3147 == 2)
                {
                    _3144 = _1996;
                }
                else
                {
                    if (_3147 == 3)
                    {
                        _3144 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3144 = _2913;
                    }
                }
            }
            vec4 _3161;
            if (S1_COLOR_OP == 2)
            {
                _3161 = _3127;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3161 = _3144;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3161 = _3127 * _3144;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3161 = (_3127 * _3144) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3161 = _3127 + _3144;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3161 = mix(_3144, _3127, vec4(_1996.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3161 = mix(_3144, _3127, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3161 = mix(_3144, _3127, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3161 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3213 = S1_ALPHA_ARG1 & 15;
            vec4 _3210;
            if (_3213 == 0)
            {
                _3210 = _1619;
            }
            else
            {
                if (_3213 == 2)
                {
                    _3210 = _1996;
                }
                else
                {
                    if (_3213 == 3)
                    {
                        _3210 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3210 = _2913;
                    }
                }
            }
            int _3230 = S1_ALPHA_ARG2 & 15;
            vec4 _3227;
            if (_3230 == 0)
            {
                _3227 = _1619;
            }
            else
            {
                if (_3230 == 2)
                {
                    _3227 = _1996;
                }
                else
                {
                    if (_3230 == 3)
                    {
                        _3227 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3227 = _2913;
                    }
                }
            }
            vec4 _3244;
            if (S1_ALPHA_OP == 2)
            {
                _3244 = _3210;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _3244 = _3227;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _3244 = _3210 * _3227;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _3244 = (_3210 * _3227) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _3244 = _3210 + _3227;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _3244 = mix(_3227, _3210, vec4(_1996.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _3244 = mix(_3227, _3210, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _3244 = mix(_3227, _3210, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3244 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2913 = vec4(_3161.xyz, _3244.w);
        }
        if (STAGES > 2)
        {
            int _3307 = S2_COLOR_ARG1 & 15;
            vec4 _3304;
            if (_3307 == 0)
            {
                _3304 = _1619;
            }
            else
            {
                if (_3307 == 2)
                {
                    _3304 = _2074;
                }
                else
                {
                    if (_3307 == 3)
                    {
                        _3304 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3304 = _2913;
                    }
                }
            }
            int _3324 = S2_COLOR_ARG2 & 15;
            vec4 _3321;
            if (_3324 == 0)
            {
                _3321 = _1619;
            }
            else
            {
                if (_3324 == 2)
                {
                    _3321 = _2074;
                }
                else
                {
                    if (_3324 == 3)
                    {
                        _3321 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3321 = _2913;
                    }
                }
            }
            vec4 _3338;
            if (S2_COLOR_OP == 2)
            {
                _3338 = _3304;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _3338 = _3321;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _3338 = _3304 * _3321;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _3338 = (_3304 * _3321) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _3338 = _3304 + _3321;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _3338 = mix(_3321, _3304, vec4(_2074.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _3338 = mix(_3321, _3304, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _3338 = mix(_3321, _3304, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3338 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3390 = S2_ALPHA_ARG1 & 15;
            vec4 _3387;
            if (_3390 == 0)
            {
                _3387 = _1619;
            }
            else
            {
                if (_3390 == 2)
                {
                    _3387 = _2074;
                }
                else
                {
                    if (_3390 == 3)
                    {
                        _3387 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3387 = _2913;
                    }
                }
            }
            int _3407 = S2_ALPHA_ARG2 & 15;
            vec4 _3404;
            if (_3407 == 0)
            {
                _3404 = _1619;
            }
            else
            {
                if (_3407 == 2)
                {
                    _3404 = _2074;
                }
                else
                {
                    if (_3407 == 3)
                    {
                        _3404 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3404 = _2913;
                    }
                }
            }
            vec4 _3421;
            if (S2_ALPHA_OP == 2)
            {
                _3421 = _3387;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _3421 = _3404;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _3421 = _3387 * _3404;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _3421 = (_3387 * _3404) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _3421 = _3387 + _3404;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _3421 = mix(_3404, _3387, vec4(_2074.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _3421 = mix(_3404, _3387, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _3421 = mix(_3404, _3387, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3421 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2913 = vec4(_3338.xyz, _3421.w);
        }
        if (STAGES > 3)
        {
            int _3484 = S3_COLOR_ARG1 & 15;
            vec4 _3481;
            if (_3484 == 0)
            {
                _3481 = _1619;
            }
            else
            {
                if (_3484 == 2)
                {
                    _3481 = _2152;
                }
                else
                {
                    if (_3484 == 3)
                    {
                        _3481 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3481 = _2913;
                    }
                }
            }
            int _3501 = S3_COLOR_ARG2 & 15;
            vec4 _3498;
            if (_3501 == 0)
            {
                _3498 = _1619;
            }
            else
            {
                if (_3501 == 2)
                {
                    _3498 = _2152;
                }
                else
                {
                    if (_3501 == 3)
                    {
                        _3498 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3498 = _2913;
                    }
                }
            }
            vec4 _3515;
            if (S3_COLOR_OP == 2)
            {
                _3515 = _3481;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _3515 = _3498;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _3515 = _3481 * _3498;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _3515 = (_3481 * _3498) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _3515 = _3481 + _3498;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _3515 = mix(_3498, _3481, vec4(_2152.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _3515 = mix(_3498, _3481, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _3515 = mix(_3498, _3481, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3515 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3567 = S3_ALPHA_ARG1 & 15;
            vec4 _3564;
            if (_3567 == 0)
            {
                _3564 = _1619;
            }
            else
            {
                if (_3567 == 2)
                {
                    _3564 = _2152;
                }
                else
                {
                    if (_3567 == 3)
                    {
                        _3564 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3564 = _2913;
                    }
                }
            }
            int _3584 = S3_ALPHA_ARG2 & 15;
            vec4 _3581;
            if (_3584 == 0)
            {
                _3581 = _1619;
            }
            else
            {
                if (_3584 == 2)
                {
                    _3581 = _2152;
                }
                else
                {
                    if (_3584 == 3)
                    {
                        _3581 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3581 = _2913;
                    }
                }
            }
            vec4 _3598;
            if (S3_ALPHA_OP == 2)
            {
                _3598 = _3564;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _3598 = _3581;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _3598 = _3564 * _3581;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _3598 = (_3564 * _3581) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _3598 = _3564 + _3581;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _3598 = mix(_3581, _3564, vec4(_2152.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _3598 = mix(_3581, _3564, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _3598 = mix(_3581, _3564, vec4(_2913.w));
                                        }
                                        else
                                        {
                                            _3598 = _2913;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _2913 = vec4(_3515.xyz, _3598.w);
        }
        _4855 = _2913;
        vec4 _3648;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _3648 = vec4(clamp(_1421.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _1421.w);
                break;
            }
            _3648 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _1421.w);
            break;
        } while(false);
        vec4 _3692;
        if (STAGES > 0)
        {
            int _3732 = S0_COLOR_ARG1 & 15;
            vec4 _3729;
            if (_3732 == 0)
            {
                _3729 = _3648;
            }
            else
            {
                if (_3732 == 2)
                {
                    _3729 = _1918;
                }
                else
                {
                    if (_3732 == 3)
                    {
                        _3729 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3729 = _3648;
                    }
                }
            }
            int _3749 = S0_COLOR_ARG2 & 15;
            vec4 _3746;
            if (_3749 == 0)
            {
                _3746 = _3648;
            }
            else
            {
                if (_3749 == 2)
                {
                    _3746 = _1918;
                }
                else
                {
                    if (_3749 == 3)
                    {
                        _3746 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3746 = _3648;
                    }
                }
            }
            vec4 _3763;
            if (S0_COLOR_OP == 2)
            {
                _3763 = _3729;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _3763 = _3746;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _3763 = _3729 * _3746;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _3763 = (_3729 * _3746) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _3763 = _3729 + _3746;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _3763 = mix(_3746, _3729, vec4(_1918.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _3763 = mix(_3746, _3729, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _3763 = mix(_3746, _3729, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _3763 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3815 = S0_ALPHA_ARG1 & 15;
            vec4 _3812;
            if (_3815 == 0)
            {
                _3812 = _3648;
            }
            else
            {
                if (_3815 == 2)
                {
                    _3812 = _1918;
                }
                else
                {
                    if (_3815 == 3)
                    {
                        _3812 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3812 = _3648;
                    }
                }
            }
            int _3832 = S0_ALPHA_ARG2 & 15;
            vec4 _3829;
            if (_3832 == 0)
            {
                _3829 = _3648;
            }
            else
            {
                if (_3832 == 2)
                {
                    _3829 = _1918;
                }
                else
                {
                    if (_3832 == 3)
                    {
                        _3829 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3829 = _3648;
                    }
                }
            }
            vec4 _3846;
            if (S0_ALPHA_OP == 2)
            {
                _3846 = _3812;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _3846 = _3829;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _3846 = _3812 * _3829;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _3846 = (_3812 * _3829) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _3846 = _3812 + _3829;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _3846 = mix(_3829, _3812, vec4(_1918.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _3846 = mix(_3829, _3812, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _3846 = mix(_3829, _3812, vec4(_3648.w));
                                        }
                                        else
                                        {
                                            _3846 = _3648;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3692 = vec4(_3763.xyz, _3846.w);
        }
        else
        {
            _3692 = _3648;
        }
        if (STAGES > 1)
        {
            int _3909 = S1_COLOR_ARG1 & 15;
            vec4 _3906;
            if (_3909 == 0)
            {
                _3906 = _3648;
            }
            else
            {
                if (_3909 == 2)
                {
                    _3906 = _1996;
                }
                else
                {
                    if (_3909 == 3)
                    {
                        _3906 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3906 = _3692;
                    }
                }
            }
            int _3926 = S1_COLOR_ARG2 & 15;
            vec4 _3923;
            if (_3926 == 0)
            {
                _3923 = _3648;
            }
            else
            {
                if (_3926 == 2)
                {
                    _3923 = _1996;
                }
                else
                {
                    if (_3926 == 3)
                    {
                        _3923 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3923 = _3692;
                    }
                }
            }
            vec4 _3940;
            if (S1_COLOR_OP == 2)
            {
                _3940 = _3906;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _3940 = _3923;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _3940 = _3906 * _3923;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _3940 = (_3906 * _3923) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _3940 = _3906 + _3923;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _3940 = mix(_3923, _3906, vec4(_1996.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _3940 = mix(_3923, _3906, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _3940 = mix(_3923, _3906, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _3940 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _3992 = S1_ALPHA_ARG1 & 15;
            vec4 _3989;
            if (_3992 == 0)
            {
                _3989 = _3648;
            }
            else
            {
                if (_3992 == 2)
                {
                    _3989 = _1996;
                }
                else
                {
                    if (_3992 == 3)
                    {
                        _3989 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _3989 = _3692;
                    }
                }
            }
            int _4009 = S1_ALPHA_ARG2 & 15;
            vec4 _4006;
            if (_4009 == 0)
            {
                _4006 = _3648;
            }
            else
            {
                if (_4009 == 2)
                {
                    _4006 = _1996;
                }
                else
                {
                    if (_4009 == 3)
                    {
                        _4006 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4006 = _3692;
                    }
                }
            }
            vec4 _4023;
            if (S1_ALPHA_OP == 2)
            {
                _4023 = _3989;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _4023 = _4006;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _4023 = _3989 * _4006;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _4023 = (_3989 * _4006) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _4023 = _3989 + _4006;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _4023 = mix(_4006, _3989, vec4(_1996.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _4023 = mix(_4006, _3989, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _4023 = mix(_4006, _3989, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _4023 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3692 = vec4(_3940.xyz, _4023.w);
        }
        if (STAGES > 2)
        {
            int _4086 = S2_COLOR_ARG1 & 15;
            vec4 _4083;
            if (_4086 == 0)
            {
                _4083 = _3648;
            }
            else
            {
                if (_4086 == 2)
                {
                    _4083 = _2074;
                }
                else
                {
                    if (_4086 == 3)
                    {
                        _4083 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4083 = _3692;
                    }
                }
            }
            int _4103 = S2_COLOR_ARG2 & 15;
            vec4 _4100;
            if (_4103 == 0)
            {
                _4100 = _3648;
            }
            else
            {
                if (_4103 == 2)
                {
                    _4100 = _2074;
                }
                else
                {
                    if (_4103 == 3)
                    {
                        _4100 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4100 = _3692;
                    }
                }
            }
            vec4 _4117;
            if (S2_COLOR_OP == 2)
            {
                _4117 = _4083;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _4117 = _4100;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _4117 = _4083 * _4100;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _4117 = (_4083 * _4100) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _4117 = _4083 + _4100;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _4117 = mix(_4100, _4083, vec4(_2074.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _4117 = mix(_4100, _4083, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _4117 = mix(_4100, _4083, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _4117 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4169 = S2_ALPHA_ARG1 & 15;
            vec4 _4166;
            if (_4169 == 0)
            {
                _4166 = _3648;
            }
            else
            {
                if (_4169 == 2)
                {
                    _4166 = _2074;
                }
                else
                {
                    if (_4169 == 3)
                    {
                        _4166 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4166 = _3692;
                    }
                }
            }
            int _4186 = S2_ALPHA_ARG2 & 15;
            vec4 _4183;
            if (_4186 == 0)
            {
                _4183 = _3648;
            }
            else
            {
                if (_4186 == 2)
                {
                    _4183 = _2074;
                }
                else
                {
                    if (_4186 == 3)
                    {
                        _4183 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4183 = _3692;
                    }
                }
            }
            vec4 _4200;
            if (S2_ALPHA_OP == 2)
            {
                _4200 = _4166;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _4200 = _4183;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _4200 = _4166 * _4183;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _4200 = (_4166 * _4183) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _4200 = _4166 + _4183;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _4200 = mix(_4183, _4166, vec4(_2074.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _4200 = mix(_4183, _4166, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _4200 = mix(_4183, _4166, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _4200 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3692 = vec4(_4117.xyz, _4200.w);
        }
        if (STAGES > 3)
        {
            int _4263 = S3_COLOR_ARG1 & 15;
            vec4 _4260;
            if (_4263 == 0)
            {
                _4260 = _3648;
            }
            else
            {
                if (_4263 == 2)
                {
                    _4260 = _2152;
                }
                else
                {
                    if (_4263 == 3)
                    {
                        _4260 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4260 = _3692;
                    }
                }
            }
            int _4280 = S3_COLOR_ARG2 & 15;
            vec4 _4277;
            if (_4280 == 0)
            {
                _4277 = _3648;
            }
            else
            {
                if (_4280 == 2)
                {
                    _4277 = _2152;
                }
                else
                {
                    if (_4280 == 3)
                    {
                        _4277 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4277 = _3692;
                    }
                }
            }
            vec4 _4294;
            if (S3_COLOR_OP == 2)
            {
                _4294 = _4260;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _4294 = _4277;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _4294 = _4260 * _4277;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _4294 = (_4260 * _4277) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _4294 = _4260 + _4277;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _4294 = mix(_4277, _4260, vec4(_2152.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _4294 = mix(_4277, _4260, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _4294 = mix(_4277, _4260, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _4294 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _4346 = S3_ALPHA_ARG1 & 15;
            vec4 _4343;
            if (_4346 == 0)
            {
                _4343 = _3648;
            }
            else
            {
                if (_4346 == 2)
                {
                    _4343 = _2152;
                }
                else
                {
                    if (_4346 == 3)
                    {
                        _4343 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4343 = _3692;
                    }
                }
            }
            int _4363 = S3_ALPHA_ARG2 & 15;
            vec4 _4360;
            if (_4363 == 0)
            {
                _4360 = _3648;
            }
            else
            {
                if (_4363 == 2)
                {
                    _4360 = _2152;
                }
                else
                {
                    if (_4363 == 3)
                    {
                        _4360 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _4360 = _3692;
                    }
                }
            }
            vec4 _4377;
            if (S3_ALPHA_OP == 2)
            {
                _4377 = _4343;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _4377 = _4360;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _4377 = _4343 * _4360;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _4377 = (_4343 * _4360) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _4377 = _4343 + _4360;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _4377 = mix(_4360, _4343, vec4(_2152.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _4377 = mix(_4360, _4343, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _4377 = mix(_4360, _4343, vec4(_3692.w));
                                        }
                                        else
                                        {
                                            _4377 = _3692;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _3692 = vec4(_4294.xyz, _4377.w);
        }
        _4856 = _3692;
    }
    if (ALPHA_TEST != 0)
    {
        if (_4854.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _4861 = _4854;
    vec4 _4862 = _4855;
    vec4 _4863 = _4856;
    vec3 _4426;
    if ((SceneObject_1.gObjectFlags.x & 16) != 0)
    {
        float _4487 = length(vNormal.xyz);
        vec3 _4484;
        if (_4487 > 9.9999999747524270787835121154785e-07)
        {
            _4484 = vNormal.xyz / vec3(_4487);
        }
        else
        {
            _4484 = vec3(0.0, 0.0, -1.0);
        }
        _4426 = _4484;
    }
    else
    {
        vec3 _4480 = dFdx(vView.xyz);
        vec3 _4483 = dFdy(vView.xyz);
        vec3 _4455 = normalize(cross(_4480, _4483));
        vec3 _4449;
        if (dot(_4455, vView.xyz) > 0.0)
        {
            _4449 = -_4455;
        }
        else
        {
            _4449 = _4455;
        }
        float _4462 = length(vNormal.xyz);
        if (_4462 > 9.9999999747524270787835121154785e-07)
        {
            _4449 = vNormal.xyz / vec3(_4462);
        }
        else
        {
            _4449 = vec3(0.0, 0.0, -1.0);
        }
        if (dot(_4449, _4449) < (-0.89999997615814208984375))
        {
            _4449 = -_4449;
        }
        _4426 = _4449;
    }
    vec3 _4496;
    if (lit)
    {
        vec3 _4591 = clamp(_4861.xyz, vec3(0.0), vec3(1.0));
        vec3 _4597 = abs(_4591);
        vec3 _4599 = _4597 * vec3(0.077399380505084991455078125);
        vec3 _4604 = pow((_4597 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4592;
        if (_4597.x <= 0.040449999272823333740234375)
        {
            _4592 = _4599.x;
        }
        else
        {
            _4592 = _4604.x;
        }
        float _4593;
        if (_4597.y <= 0.040449999272823333740234375)
        {
            _4593 = _4599.y;
        }
        else
        {
            _4593 = _4604.y;
        }
        float _4594;
        if (_4597.z <= 0.040449999272823333740234375)
        {
            _4594 = _4599.z;
        }
        else
        {
            _4594 = _4604.z;
        }
        vec3 _4636 = clamp(_4862.xyz, vec3(0.0), vec3(1.0));
        vec3 _4642 = abs(_4636);
        vec3 _4644 = _4642 * vec3(0.077399380505084991455078125);
        vec3 _4649 = pow((_4642 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _4637;
        if (_4642.x <= 0.040449999272823333740234375)
        {
            _4637 = _4644.x;
        }
        else
        {
            _4637 = _4649.x;
        }
        float _4638;
        if (_4642.y <= 0.040449999272823333740234375)
        {
            _4638 = _4644.y;
        }
        else
        {
            _4638 = _4649.y;
        }
        float _4639;
        if (_4642.z <= 0.040449999272823333740234375)
        {
            _4639 = _4644.z;
        }
        else
        {
            _4639 = _4649.z;
        }
        _4496 = max((vec3(ivec3(sign(_4591))) * vec3(_4592, _4593, _4594)) - (vec3(ivec3(sign(_4636))) * vec3(_4637, _4638, _4639)), vec3(0.0));
    }
    else
    {
        _4496 = vec3(0.0);
    }
    bool _4685 = (SceneObject_1.gObjectFlags.x & 64) != 0;
    bool _4497;
    if (lit)
    {
        _4497 = (SceneObject_1.gObjectFlags.x & 4) != 0;
    }
    else
    {
        _4497 = false;
    }
    float _4498;
    if (_4497)
    {
        _4498 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
    }
    else
    {
        _4498 = 0.0;
    }
    if (_4685)
    {
        _4498 = clamp(SceneMaterial_1.gTextureFactor.w, 0.0, 1.0);
    }
    vec4 _4827 = vec4(_4496, _4498);
    int _4499;
    if (lit)
    {
        if ((SceneObject_1.gObjectFlags.x & 16) != 0)
        {
            _4499 = 3;
        }
        else
        {
            _4499 = 1;
        }
    }
    else
    {
        _4499 = 0;
    }
    vec3 _4707 = _4426 / vec3((abs(_4426.x) + abs(_4426.y)) + abs(_4426.z));
    vec2 _4693;
    if (_4707.z < 0.0)
    {
        float _4694;
        if (_4707.x >= 0.0)
        {
            _4694 = 1.0;
        }
        else
        {
            _4694 = -1.0;
        }
        float _4695;
        if (_4707.y >= 0.0)
        {
            _4695 = 1.0;
        }
        else
        {
            _4695 = -1.0;
        }
        _4693 = (vec2(1.0) - abs(_4707.yx)) * vec2(_4694, _4695);
    }
    else
    {
        _4693 = _4707.xy;
    }
    if (lit)
    {
        int _4561 = _4499;
        if (_4685)
        {
            _4499 = 1024;
        }
        else
        {
            _4499 = 0;
        }
        _4498 = float((_4561 + (((SceneObject_1.gObjectFlags.x >> 8) & 255) << 2)) + _4499);
    }
    else
    {
        _4498 = 0.0;
    }
    vec4 _4828 = vec4((_4693 * 0.5) + vec2(0.5), clamp(log2(max(SceneMaterial_1.gMatParams.x, 1.0)) * 0.125, 0.0, 1.0), _4498);
    float _4736;
    if (vView.w != 0.0)
    {
        _4736 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
    }
    else
    {
        _4736 = 1.0;
    }
    vec4 _4829 = vec4(SceneEnvironment_1.gFogColor.xyz, _4736);
    vec3 _4761 = clamp(_4863.xyz, vec3(0.0), vec3(1.0));
    vec3 _4767 = abs(_4761);
    vec3 _4769 = _4767 * vec3(0.077399380505084991455078125);
    vec3 _4774 = pow((_4767 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
    float _4762;
    if (_4767.x <= 0.040449999272823333740234375)
    {
        _4762 = _4769.x;
    }
    else
    {
        _4762 = _4774.x;
    }
    float _4763;
    if (_4767.y <= 0.040449999272823333740234375)
    {
        _4763 = _4769.y;
    }
    else
    {
        _4763 = _4774.y;
    }
    float _4764;
    if (_4767.z <= 0.040449999272823333740234375)
    {
        _4764 = _4769.z;
    }
    else
    {
        _4764 = _4774.z;
    }
    rhi_FragColor = _4827;
    rhi_FragColor1 = _4828;
    rhi_FragColor2 = _4829;
    rhi_FragColor3 = vec4(vec3(ivec3(sign(_4761))) * vec3(_4762, _4763, _4764), 1.0);
    rhi_FragColor4 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x);
}

