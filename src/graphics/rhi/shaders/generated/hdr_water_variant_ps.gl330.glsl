#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneForwardHdr.slang (PSForwardHdrVariant SCENE_SURFACE=2), не править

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

struct _Array_std140_vector_float_4_3
{
    vec4 data[3];
};

struct SsrSource_std140
{
    _Array_std140_vector_float_4_3 worldToView;
    vec4 projection;
    vec4 viewport;
    vec4 target;
    vec4 params;
    vec4 fade;
};

struct _Array_std140_vector_float_4_32
{
    vec4 data[32];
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

struct DeferredLight_std140
{
    vec4 position;
    vec4 color;
    vec4 direction;
    vec4 attenuation;
    vec4 spot;
    vec4 up;
    vec4 beam;
    vec4 shape;
    vec4 shadow;
};

struct _Array_std140_DeferredLight10
{
    DeferredLight_std140 data[10];
};

struct _Array_std140_vector_float_4_64
{
    vec4 data[64];
};

struct _Array_std140_vector_float_4_16
{
    vec4 data[16];
};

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

layout(std140) uniform SceneWater
{
    vec4 gWaterProbe;
    vec4 gWaterBoxMin;
    vec4 gWaterBoxMax;
    vec4 gWaterFarProbe;
    vec4 gWaterParams;
    vec4 gWaterDebug;
    SsrSource_std140 gWaterSsr;
    ivec4 gWaterLightCount;
    _Array_std140_vector_float_4_32 gWaterLights;
    _Array_std140_vector_float_4_32 gWaterLightColors;
} SceneWater_1;

layout(std140) uniform SceneView
{
    _MatrixStorage_float4x4_ColMajorstd140 gView;
    _MatrixStorage_float4x4_ColMajorstd140 gProj;
} SceneView_1;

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

layout(std140) uniform SceneLights
{
    ivec4 gObjectLightCount;
    vec4 gLateParams;
    _Array_std140_DeferredLight10 gObjectLights;
} SceneLights_1;

layout(std140) uniform DeferredShadows
{
    _Array_std140_vector_float_4_64 gShadowMatrix;
    _Array_std140_vector_float_4_16 gShadowRect;
    vec4 gShadowParams;
    _Array_std140_vector_float_4_16 gCascadeMatrix;
    vec4 gCascadeSplit;
    vec4 gCascadeTexel;
    vec4 gCascadeParams;
    vec4 gCascadePcf;
    _Array_std140_vector_float_4_4 gCascadeCenter;
    vec4 gShadowFilter;
} DeferredShadows_1;

uniform sampler2D tex0;
uniform sampler2D tex1;
uniform sampler2D tex2;
uniform sampler2D tex3;
uniform sampler2D tex11;
uniform samplerCube tex10;
uniform samplerCube tex14;
uniform sampler2DArrayShadow tex9;
uniform sampler2DShadow tex8;

in vec4 vDiffuse;
in vec4 vNormal;
in vec4 vView;
in vec2 vUv0;
in vec2 vUv1;
in vec2 vUv2;
in vec2 vUv3;
layout(location = 0) out vec4 rhi_FragColor;

void main()
{
    bool _17540 = false;
    bool _14393 = false;
    bool _14186 = false;
    bool _13481 = false;
    bool _11664 = false;
    bool _11457 = false;
    bool _10752 = false;
    bool _8935 = false;
    bool _8728 = false;
    bool _8023 = false;
    vec3 _5430 = dFdx(vView.xyz);
    vec3 _5433 = dFdy(vView.xyz);
    vec3 _5405 = normalize(cross(_5430, _5433));
    vec3 _5399;
    if (dot(_5405, vView.xyz) > 0.0)
    {
        _5399 = -_5405;
    }
    else
    {
        _5399 = _5405;
    }
    float _5412 = length(vNormal.xyz);
    if (_5412 > 9.9999999747524270787835121154785e-07)
    {
        _5399 = vNormal.xyz / vec3(_5412);
    }
    else
    {
        _5399 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5399, _5399) < (-0.89999997615814208984375))
    {
        _5399 = -_5399;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5435;
    do
    {
        int _5436;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5436 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5436 = -1;
        }
        bool _5437;
        if (_5436 >= 0)
        {
            _5437 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5437 = false;
        }
        if (_5437)
        {
            float _5471 = (SceneMaterial_1.gMatParams.z * float(_5436)) * 0.0039215688593685626983642578125;
            float _5438;
            if (_5471 > 0.9900000095367431640625)
            {
                _5438 = 1.0;
            }
            else
            {
                _5438 = _5471;
            }
            _5435 = _5438;
            break;
        }
        _5435 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5435);
    bool _5500 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5707 = dFdx(vView.xyz);
    vec3 _5710 = dFdy(vView.xyz);
    vec3 _5505 = cross(_5707, _5710);
    bool _5506 = STAGES > 0;
    vec4 _5483;
    if (_5506)
    {
        if (S0_TEX != 0)
        {
            vec2 _5711;
            if (S0_UV == 1)
            {
                _5711 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5711 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5711 = vUv3;
                    }
                    else
                    {
                        _5711 = vUv0;
                    }
                }
            }
            _5483 = texture(tex0, _5711);
        }
        else
        {
            _5483 = vec4(1.0);
        }
    }
    else
    {
        _5483 = vec4(1.0);
    }
    bool _5518 = STAGES > 1;
    vec4 _5484;
    vec2 _5485;
    if (_5518)
    {
        if (S1_TEX != 0)
        {
            vec2 _5731;
            if (S1_UV == 1)
            {
                _5731 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5731 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5731 = vUv3;
                    }
                    else
                    {
                        _5731 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5751;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5770 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5773 = cos(_5770) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5775 = sin(_5770) * SceneMaterial_1.gStageBump.data[0].x;
                        _5751 = vec4(_5773, _5775, -_5775, _5773);
                    }
                    else
                    {
                        _5751 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5787 = ((_5483.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5789 = _5787.x;
                    float _5792 = _5787.y;
                    _5485 = _5731 + vec2((_5751.x * _5789) + (_5751.z * _5792), (_5751.y * _5789) + (_5751.w * _5792));
                }
                else
                {
                    _5485 = _5731;
                }
            }
            else
            {
                _5485 = _5731;
            }
            _5484 = texture(tex1, _5485);
        }
        else
        {
            _5484 = vec4(1.0);
        }
    }
    else
    {
        _5484 = vec4(1.0);
    }
    bool _5543 = STAGES > 2;
    vec4 _5486;
    if (_5543)
    {
        if (S2_TEX != 0)
        {
            vec2 _5801;
            if (S2_UV == 1)
            {
                _5801 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5801 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5801 = vUv3;
                    }
                    else
                    {
                        _5801 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5821;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5840 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5843 = cos(_5840) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5845 = sin(_5840) * SceneMaterial_1.gStageBump.data[1].x;
                        _5821 = vec4(_5843, _5845, -_5845, _5843);
                    }
                    else
                    {
                        _5821 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5857 = ((_5484.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5859 = _5857.x;
                    float _5862 = _5857.y;
                    _5485 = _5801 + vec2((_5821.x * _5859) + (_5821.z * _5862), (_5821.y * _5859) + (_5821.w * _5862));
                }
                else
                {
                    _5485 = _5801;
                }
            }
            else
            {
                _5485 = _5801;
            }
            _5486 = texture(tex2, _5485);
        }
        else
        {
            _5486 = vec4(1.0);
        }
    }
    else
    {
        _5486 = vec4(1.0);
    }
    bool _5568 = STAGES > 3;
    vec4 _5487;
    if (_5568)
    {
        if (S3_TEX != 0)
        {
            vec2 _5871;
            if (S3_UV == 1)
            {
                _5871 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5871 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5871 = vUv3;
                    }
                    else
                    {
                        _5871 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5891;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5910 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5913 = cos(_5910) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5915 = sin(_5910) * SceneMaterial_1.gStageBump.data[2].x;
                        _5891 = vec4(_5913, _5915, -_5915, _5913);
                    }
                    else
                    {
                        _5891 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5927 = ((_5486.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5929 = _5927.x;
                    float _5932 = _5927.y;
                    _5485 = _5871 + vec2((_5891.x * _5929) + (_5891.z * _5932), (_5891.y * _5929) + (_5891.w * _5932));
                }
                else
                {
                    _5485 = _5871;
                }
            }
            else
            {
                _5485 = _5871;
            }
            _5487 = texture(tex3, _5485);
        }
        else
        {
            _5487 = vec4(1.0);
        }
    }
    else
    {
        _5487 = vec4(1.0);
    }
    if (_5506)
    {
        if (S0_TEX == 2)
        {
            if (_5483.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5518)
    {
        if (S1_TEX == 2)
        {
            if (_5484.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5543)
    {
        if (S2_TEX == 2)
        {
            if (_5486.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5568)
    {
        if (S3_TEX == 2)
        {
            if (_5487.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5488;
    if (_5500)
    {
        _5488 = S0_COLOR_OP != 22;
    }
    else
    {
        _5488 = false;
    }
    vec4 _5941;
    if (_5488)
    {
        vec3 _5990 = clamp(_5483.xyz, vec3(0.0), vec3(1.0));
        vec3 _5958 = _5990 * 12.9200000762939453125;
        vec3 _5962 = (pow(_5990, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5952;
        if (_5990.x <= 0.003130800090730190277099609375)
        {
            _5952 = _5958.x;
        }
        else
        {
            _5952 = _5962.x;
        }
        float _5953;
        if (_5990.y <= 0.003130800090730190277099609375)
        {
            _5953 = _5958.y;
        }
        else
        {
            _5953 = _5962.y;
        }
        float _5954;
        if (_5990.z <= 0.003130800090730190277099609375)
        {
            _5954 = _5958.z;
        }
        else
        {
            _5954 = _5962.z;
        }
        _5941 = vec4(vec3(_5952, _5953, _5954), _5483.w);
    }
    else
    {
        _5941 = _5483;
    }
    bool _5991;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5991 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5991 = false;
    }
    vec4 _5992;
    if (_5991)
    {
        _5992 = vec4(0.0, 0.0, 0.0, _5941.w);
    }
    else
    {
        _5992 = _5941;
    }
    if (_5500)
    {
        _5488 = S1_COLOR_OP != 22;
    }
    else
    {
        _5488 = false;
    }
    vec4 _6019;
    if (_5488)
    {
        vec3 _6068 = clamp(_5484.xyz, vec3(0.0), vec3(1.0));
        vec3 _6036 = _6068 * 12.9200000762939453125;
        vec3 _6040 = (pow(_6068, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6030;
        if (_6068.x <= 0.003130800090730190277099609375)
        {
            _6030 = _6036.x;
        }
        else
        {
            _6030 = _6040.x;
        }
        float _6031;
        if (_6068.y <= 0.003130800090730190277099609375)
        {
            _6031 = _6036.y;
        }
        else
        {
            _6031 = _6040.y;
        }
        float _6032;
        if (_6068.z <= 0.003130800090730190277099609375)
        {
            _6032 = _6036.z;
        }
        else
        {
            _6032 = _6040.z;
        }
        _6019 = vec4(vec3(_6030, _6031, _6032), _5484.w);
    }
    else
    {
        _6019 = _5484;
    }
    bool _6069;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6069 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6069 = false;
    }
    vec4 _6070;
    if (_6069)
    {
        _6070 = vec4(0.0, 0.0, 0.0, _6019.w);
    }
    else
    {
        _6070 = _6019;
    }
    vec4 _5489 = _6070;
    if (_5500)
    {
        _5488 = S2_COLOR_OP != 22;
    }
    else
    {
        _5488 = false;
    }
    vec4 _6097;
    if (_5488)
    {
        vec3 _6146 = clamp(_5486.xyz, vec3(0.0), vec3(1.0));
        vec3 _6114 = _6146 * 12.9200000762939453125;
        vec3 _6118 = (pow(_6146, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6108;
        if (_6146.x <= 0.003130800090730190277099609375)
        {
            _6108 = _6114.x;
        }
        else
        {
            _6108 = _6118.x;
        }
        float _6109;
        if (_6146.y <= 0.003130800090730190277099609375)
        {
            _6109 = _6114.y;
        }
        else
        {
            _6109 = _6118.y;
        }
        float _6110;
        if (_6146.z <= 0.003130800090730190277099609375)
        {
            _6110 = _6114.z;
        }
        else
        {
            _6110 = _6118.z;
        }
        _6097 = vec4(vec3(_6108, _6109, _6110), _5486.w);
    }
    else
    {
        _6097 = _5486;
    }
    bool _6147;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6147 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6147 = false;
    }
    vec4 _6148;
    if (_6147)
    {
        _6148 = vec4(0.0, 0.0, 0.0, _6097.w);
    }
    else
    {
        _6148 = _6097;
    }
    vec4 _5490 = _6148;
    vec4 _6175;
    if (_5500)
    {
        vec3 _6224 = clamp(_5487.xyz, vec3(0.0), vec3(1.0));
        vec3 _6192 = _6224 * 12.9200000762939453125;
        vec3 _6196 = (pow(_6224, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6186;
        if (_6224.x <= 0.003130800090730190277099609375)
        {
            _6186 = _6192.x;
        }
        else
        {
            _6186 = _6196.x;
        }
        float _6187;
        if (_6224.y <= 0.003130800090730190277099609375)
        {
            _6187 = _6192.y;
        }
        else
        {
            _6187 = _6196.y;
        }
        float _6188;
        if (_6224.z <= 0.003130800090730190277099609375)
        {
            _6188 = _6192.z;
        }
        else
        {
            _6188 = _6196.z;
        }
        _6175 = vec4(vec3(_6186, _6187, _6188), _5487.w);
    }
    else
    {
        _6175 = _5487;
    }
    bool _6225;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6225 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6225 = false;
    }
    vec4 _6226;
    if (_6225)
    {
        _6226 = vec4(0.0, 0.0, 0.0, _6175.w);
    }
    else
    {
        _6226 = _6175;
    }
    vec4 _5491 = _6226;
    vec3 _5492 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6269 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6254;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6337;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6356 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6359 = cos(_6356) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6361 = sin(_6356) * SceneMaterial_1.gStageBump.data[0].x;
                    _6337 = vec4(_6359, _6361, -_6361, _6359);
                }
                else
                {
                    _6337 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6373 = ((_5483.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6375 = _6373.x;
                float _6378 = _6373.y;
                _6254 = vec2((_6337.x * _6375) + (_6337.z * _6378), (_6337.y * _6375) + (_6337.w * _6378));
            }
            else
            {
                _6254 = vec2(0.0);
            }
        }
        else
        {
            _6254 = vec2(0.0);
        }
        vec2 _6255;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6387;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6406 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6409 = cos(_6406) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6411 = sin(_6406) * SceneMaterial_1.gStageBump.data[1].x;
                    _6387 = vec4(_6409, _6411, -_6411, _6409);
                }
                else
                {
                    _6387 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6423 = ((_5484.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6425 = _6423.x;
                float _6428 = _6423.y;
                _6255 = vec2((_6387.x * _6425) + (_6387.z * _6428), (_6387.y * _6425) + (_6387.w * _6428));
            }
            else
            {
                _6255 = vec2(0.0);
            }
        }
        else
        {
            _6255 = vec2(0.0);
        }
        vec2 _6256;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6437;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6456 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6459 = cos(_6456) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6461 = sin(_6456) * SceneMaterial_1.gStageBump.data[2].x;
                    _6437 = vec4(_6459, _6461, -_6461, _6459);
                }
                else
                {
                    _6437 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6473 = ((_5486.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6475 = _6473.x;
                float _6478 = _6473.y;
                _6256 = vec2((_6437.x * _6475) + (_6437.z * _6478), (_6437.y * _6475) + (_6437.w * _6478));
            }
            else
            {
                _6256 = vec2(0.0);
            }
        }
        else
        {
            _6256 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6269 == 1)
                {
                    vec3 _6487;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6487 = vNormal.xyz;
                    }
                    else
                    {
                        _6487 = _5505;
                    }
                    if (dot(_6487, vView.xyz) > 0.0)
                    {
                        _6487 = -_6487;
                    }
                    vec3 _6691 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6728 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6732 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6736 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6737 = cross(_6732, _6736);
                    vec3 _6746 = vec3(dot(_6691, _6737), dot(_6691, cross(_6736, _6728)), dot(_6691, cross(_6728, _6732))) / vec3(dot(_6728, _6737));
                    vec3 _6512 = -vView.xyz;
                    vec3 _6837 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6841 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6845 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6846 = cross(_6841, _6845);
                    vec3 _6514 = normalize(vec3(dot(_6512, _6846), dot(_6512, cross(_6845, _6837)), dot(_6512, cross(_6837, _6841))) / vec3(dot(_6837, _6846)));
                    vec3 _6946 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6950 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6954 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6955 = cross(_6950, _6954);
                    vec3 _6517 = normalize(vec3(dot(_6487, _6955), dot(_6487, cross(_6954, _6946)), dot(_6487, cross(_6946, _6950))) / vec3(dot(_6946, _6955)));
                    vec3 _6522 = normalize(vec3(_6517.xy * 0.00999999977648258209228515625, _6517.z));
                    vec3 _6488;
                    if (abs(_6522.z) < 0.89999997615814208984375)
                    {
                        _6488 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6488 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6531 = normalize(cross(_6488, _6522));
                    vec2 _6535 = _6254 * SceneWater_1.gWaterParams.x;
                    vec3 _6543 = normalize((_6522 + (_6531 * _6535.x)) + (cross(_6522, _6531) * _6535.y));
                    vec3 _6545 = reflect(-_6514, _6543);
                    float _6546 = dot(_6545, _6522);
                    vec3 _6489;
                    if (_6546 < 0.0)
                    {
                        _6489 = normalize(_6545 - (_6522 * (2.0 * _6546)));
                    }
                    else
                    {
                        _6489 = _6545;
                    }
                    float _7054 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7076 = vec4(_6746, 1.0);
                    vec3 _7084 = vec3(dot(_7076, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7076, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7076, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7123 = _7084 + (vec3(dot(_6522, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6522, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6522, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7084.z))));
                    vec3 _6570 = normalize(vec3(dot(_6489, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6489, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6489, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7161 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20103;
                    float _20104;
                    float _20105;
                    float _20106;
                    float _20107;
                    do
                    {
                        vec2 _20139 = vec2(0.0);
                        float _20140 = 0.0;
                        float _20141 = 0.0;
                        float _20142 = 0.0;
                        float _20143 = 0.0;
                        bool _7183;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7183 = true;
                        }
                        else
                        {
                            _7183 = _7054 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7183)
                        {
                            _7183 = true;
                        }
                        else
                        {
                            _7183 = _7123.z <= 0.0500000007450580596923828125;
                        }
                        if (_7183)
                        {
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            _20106 = _20142;
                            _20107 = _20143;
                            break;
                        }
                        float _7238 = _6570.z;
                        float _7184;
                        if (_7238 < 0.0)
                        {
                            _7184 = min(SceneWater_1.gWaterSsr.params.z, (_7123.z - 0.0500000007450580596923828125) / (-_7238));
                        }
                        else
                        {
                            _7184 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7184 <= 0.0)
                        {
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            _20106 = _20142;
                            _20107 = _20143;
                            break;
                        }
                        vec3 _7255 = _7123 + (_6570 * _7184);
                        float _7544 = _7123.z;
                        vec3 _7565 = vec3((((vec2(((_7123.x * SceneWater_1.gWaterSsr.projection.x) / _7544) + SceneWater_1.gWaterSsr.projection.z, -(((_7123.y * SceneWater_1.gWaterSsr.projection.y) / _7544) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7544);
                        float _7572 = _7255.z;
                        vec3 _7593 = vec3((((vec2(((_7255.x * SceneWater_1.gWaterSsr.projection.x) / _7572) + SceneWater_1.gWaterSsr.projection.z, -(((_7255.y * SceneWater_1.gWaterSsr.projection.y) / _7572) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7572);
                        vec2 _7265 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7267 = _7565.xy;
                        vec2 _7268 = _7593.xy - _7267;
                        float _7269 = length(_7268);
                        float _7597 = _7268.x;
                        float _7594;
                        if (_7597 > 0.0)
                        {
                            _7594 = min(1.0, (_7265.x - _7565.x) / _7597);
                        }
                        else
                        {
                            if (_7597 < 0.0)
                            {
                                _7594 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7565.x) / _7597);
                            }
                            else
                            {
                                _7594 = 1.0;
                            }
                        }
                        float _7616 = _7268.y;
                        if (_7616 > 0.0)
                        {
                            _7594 = min(_7594, (_7265.y - _7565.y) / _7616);
                        }
                        else
                        {
                            if (_7616 < 0.0)
                            {
                                _7594 = min(_7594, (SceneWater_1.gWaterSsr.viewport.y - _7565.y) / _7616);
                            }
                        }
                        float _7637 = max(_7594, 0.0);
                        if ((_7269 * _7637) < 1.5)
                        {
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            _20106 = _20142;
                            _20107 = _20143;
                            break;
                        }
                        int _7278 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7187 = -1.0;
                        _7183 = true;
                        bool _7185 = false;
                        float _7188 = _7123.z;
                        float _7189 = 0.0;
                        bool _7186 = true;
                        float _7190 = 0.0;
                        int _7191 = 0;
                        int _7192 = 0;
                        float _7280 = _7565.z;
                        float _7285 = float(_7278);
                        float _7289 = _7593.z - _7280;
                        float _7193;
                        float _7194;
                        bool _7195;
                        bool _7196;
                        bool _7197;
                        bool _7198;
                        bool _7199;
                        bool _7200;
                        bool _7201;
                        bool _7205;
                        float _7206;
                        float _7207;
                        for (;;)
                        {
                            if (!(_7191 < 128))
                            {
                                _7193 = -1.0;
                                break;
                            }
                            if (_7192 >= _7278)
                            {
                                _7193 = -1.0;
                                break;
                            }
                            float _7308 = (((float(_7192) + 1.0) - _7161) / _7285) * _7637;
                            float _7310 = 1.0 / mix(_7280, _7593.z, _7308);
                            float _7313 = (_7187 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7183)
                            {
                                _7195 = !_7185;
                            }
                            else
                            {
                                _7195 = false;
                            }
                            if (_7195)
                            {
                                _7196 = _7187 > 0.0;
                            }
                            else
                            {
                                _7196 = false;
                            }
                            if (_7196)
                            {
                                _7197 = _7188 < _7313;
                            }
                            else
                            {
                                _7197 = false;
                            }
                            if (_7197)
                            {
                                _7198 = _7313 < _7310;
                            }
                            else
                            {
                                _7198 = false;
                            }
                            if (_7198)
                            {
                                float _7343 = ((1.0 / _7313) - _7280) / _7289;
                                if (_7343 > _7189)
                                {
                                    _7199 = _7343 < _7308;
                                }
                                else
                                {
                                    _7199 = false;
                                }
                                if (_7199)
                                {
                                    _7193 = _7343;
                                    _7194 = _7313;
                                }
                                else
                                {
                                    _7193 = _7308;
                                    _7194 = _7310;
                                }
                            }
                            else
                            {
                                _7199 = _7198;
                                _7193 = _7308;
                                _7194 = _7310;
                            }
                            if (!_7199)
                            {
                                _7192++;
                            }
                            if ((_7193 * _7269) >= 1.5)
                            {
                                float _7365 = _7193;
                                vec2 _7367 = mix(_7267, _7593.xy, vec2(_7365));
                                vec4 _7647 = texelFetch(tex11, ivec2(int(_7367.x), int(_7367.y)), 0);
                                float _7649 = _7647.w;
                                float _7370 = _7194 - _7649;
                                if (_7370 > 0.0)
                                {
                                    _7200 = _7183;
                                }
                                else
                                {
                                    _7200 = false;
                                }
                                if (_7200)
                                {
                                    _7201 = _7370 < (SceneWater_1.gWaterSsr.params.y + abs(_7194 - _7188));
                                }
                                else
                                {
                                    _7201 = false;
                                }
                                if (_7201)
                                {
                                    float _7202 = _7189;
                                    float _7203 = _7193;
                                    int _7204 = 0;
                                    for (;;)
                                    {
                                        if (!(_7204 < 5))
                                        {
                                            break;
                                        }
                                        float _7401 = (_7202 + _7203) * 0.5;
                                        vec2 _7405 = mix(_7267, _7593.xy, vec2(_7401));
                                        if ((1.0 / mix(_7280, _7593.z, _7401)) > texelFetch(tex11, ivec2(int(_7405.x), int(_7405.y)), 0).w)
                                        {
                                            _7206 = _7202;
                                            _7207 = _7401;
                                        }
                                        else
                                        {
                                            _7206 = _7401;
                                            _7207 = _7203;
                                        }
                                        _7202 = _7206;
                                        _7203 = _7207;
                                        _7204++;
                                        continue;
                                    }
                                    float _7423 = 1.0 / mix(_7280, _7593.z, _7202);
                                    float _7426 = 1.0 / mix(_7280, _7593.z, _7203);
                                    vec2 _7431 = mix(_7267, _7593.xy, vec2(_7203));
                                    if ((_7426 - texelFetch(tex11, ivec2(int(_7431.x), int(_7431.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7426 - _7423)))
                                    {
                                        vec2 _7677 = mix(_7267, _7593.xy, vec2(_7202)) - vec2(0.5);
                                        vec2 _7678 = floor(_7677);
                                        vec2 _7679 = _7677 - _7678;
                                        vec2 _7681 = _7678 + vec2(0.5);
                                        vec2 _7683 = _7678 + vec2(1.5, 0.5);
                                        float _7685 = _7679.x;
                                        vec2 _7687 = _7678 + vec2(0.5, 1.5);
                                        vec2 _7689 = _7678 + vec2(1.5);
                                        float _7441 = _7423 - mix(mix(texelFetch(tex11, ivec2(int(_7681.x), int(_7681.y)), 0).w, texelFetch(tex11, ivec2(int(_7683.x), int(_7683.y)), 0).w, _7685), mix(texelFetch(tex11, ivec2(int(_7687.x), int(_7687.y)), 0).w, texelFetch(tex11, ivec2(int(_7689.x), int(_7689.y)), 0).w, _7685), _7679.y);
                                        vec2 _7745 = mix(_7267, _7593.xy, vec2(_7203)) - vec2(0.5);
                                        vec2 _7746 = floor(_7745);
                                        vec2 _7747 = _7745 - _7746;
                                        vec2 _7749 = _7746 + vec2(0.5);
                                        vec2 _7751 = _7746 + vec2(1.5, 0.5);
                                        float _7753 = _7747.x;
                                        vec2 _7755 = _7746 + vec2(0.5, 1.5);
                                        vec2 _7757 = _7746 + vec2(1.5);
                                        float _7446 = _7426 - mix(mix(texelFetch(tex11, ivec2(int(_7749.x), int(_7749.y)), 0).w, texelFetch(tex11, ivec2(int(_7751.x), int(_7751.y)), 0).w, _7753), mix(texelFetch(tex11, ivec2(int(_7755.x), int(_7755.y)), 0).w, texelFetch(tex11, ivec2(int(_7757.x), int(_7757.y)), 0).w, _7753), _7747.y);
                                        if (_7446 > _7441)
                                        {
                                            _7187 = max(_7202 + ((_7203 - _7202) * clamp((-_7441) / (_7446 - _7441), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7187 = _7203;
                                        }
                                        _7193 = _7187;
                                        break;
                                    }
                                }
                                bool _7466 = _7370 <= 0.0;
                                if (_7186)
                                {
                                    _7205 = _7466;
                                }
                                else
                                {
                                    _7205 = false;
                                }
                                _7186 = _7205;
                                _7187 = _7649;
                                _7183 = _7466;
                            }
                            if (_7186)
                            {
                                _7190 = _7193;
                            }
                            _7185 = _7199;
                            _7188 = _7194;
                            _7189 = _7193;
                            _7191++;
                            continue;
                        }
                        if (_7193 < 0.0)
                        {
                            float _7816 = _7123.z;
                            float _7817 = _7255.z - _7816;
                            float _7810;
                            if (abs(_7817) > 9.9999997473787516355514526367188e-05)
                            {
                                _7810 = clamp(((1.0 / mix(_7280, _7593.z, _7190)) - _7816) / _7817, 0.0, 1.0);
                            }
                            else
                            {
                                _7810 = _7190;
                            }
                            float _7827 = _7810 * _7184;
                            _20143 = _7827;
                            _20103 = _20139;
                            _20104 = _20140;
                            _20105 = _20141;
                            _20106 = _20142;
                            _20107 = _7827;
                            break;
                        }
                        vec2 _20168 = mix(_7267, _7593.xy, vec2(_7193));
                        float _20169 = 1.0 / mix(_7280, _7593.z, _7193);
                        float _7834 = _7123.z;
                        float _7835 = _7255.z - _7834;
                        float _7828;
                        if (abs(_7835) > 9.9999997473787516355514526367188e-05)
                        {
                            _7828 = clamp(((1.0 / mix(_7280, _7593.z, _7193)) - _7834) / _7835, 0.0, 1.0);
                        }
                        else
                        {
                            _7828 = _7193;
                        }
                        float _7845 = _7828 * _7184;
                        float _20170 = _7845;
                        float _20172 = _7845;
                        vec2 _7512 = min(_20168 - SceneWater_1.gWaterSsr.viewport.xy, _7265 - _20168) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7194 = clamp(min(_7512.x, _7512.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7194 = 1.0;
                        }
                        _20103 = _20168;
                        _20104 = _20169;
                        _20105 = _20170;
                        _20106 = ((_7194 * clamp((_7238 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20170 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7054));
                        _20107 = _20172;
                        break;
                    } while(false);
                    vec3 _20069;
                    bool _20070;
                    do
                    {
                        vec3 _20082 = _6489;
                        bool _20083 = false;
                        if (_20105 > 0.0)
                        {
                            vec3 _7859 = (_6746 + (_6489 * _20105)) - SceneWater_1.gWaterProbe.xyz;
                            float _7860 = length(_7859);
                            if (_7860 > 0.5)
                            {
                                vec3 _7864 = _7859 / vec3(_7860);
                                _20082 = _7864;
                                _20069 = _7864;
                                _20070 = _20083;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7892;
                            do
                            {
                                vec3 _7893 = _6746;
                                int _7902 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7902 == 1)
                                {
                                    vec3 _7912 = _7893;
                                    vec2 _7918 = abs(_7912.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7923 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7918.x, _7918.y));
                                    if (_7923 <= 0.0)
                                    {
                                        _7892 = _6489;
                                        break;
                                    }
                                    vec3 _7928 = _7893;
                                    _7928.z = clamp(_7928.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7893 = _7928;
                                    float _7894;
                                    if (abs(_6489.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7894 = _6489.x;
                                    }
                                    else
                                    {
                                        _7894 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7895;
                                    if (abs(_6489.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7895 = _6489.y;
                                    }
                                    else
                                    {
                                        _7895 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7896;
                                    if (abs(_6489.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7896 = _6489.z;
                                    }
                                    else
                                    {
                                        _7896 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7953 = _7894;
                                    vec3 _7956 = vec3(_7953, _7895, _7896);
                                    vec3 _7963 = max((SceneWater_1.gWaterBoxMax.xyz - _7893) / _7956, (SceneWater_1.gWaterBoxMin.xyz - _7893) / _7956);
                                    float _7968 = min(_7963.x, min(_7963.y, _7963.z));
                                    if (_7968 <= 0.0)
                                    {
                                        _7892 = _6489;
                                        break;
                                    }
                                    vec3 _7976 = normalize((_7893 + (_6489 * _7968)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6489.z > 0.0)
                                    {
                                        _7894 = _7923 * clamp((_7976.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7894 = _7923;
                                    }
                                    _7892 = normalize(mix(_6489, _7976, vec3(_7894)));
                                    break;
                                }
                                if (_7902 == 2)
                                {
                                    vec3 _8000;
                                    do
                                    {
                                        vec3 _8004 = _7893 - SceneWater_1.gWaterProbe.xyz;
                                        float _8005 = dot(_8004, _6489);
                                        float _8008 = dot(_8004, _8004) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8008 >= 0.0)
                                        {
                                            _8000 = _6489;
                                            break;
                                        }
                                        _8000 = normalize(_8004 + (_6489 * ((-_8005) + sqrt(max((_8005 * _8005) - _8008, 0.0)))));
                                        break;
                                    } while(false);
                                    _7892 = _8000;
                                    break;
                                }
                                _7892 = _6489;
                                break;
                            } while(false);
                            _20082 = _7892;
                            _20069 = _7892;
                            _20070 = _20083;
                            break;
                        }
                        _8023 = false;
                        vec3 _7849;
                        bool _8024;
                        do
                        {
                            _7849 = _6489;
                            float _8174 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8038 = _6746 - SceneWater_1.gWaterProbe.xyz;
                            float _8040 = max(length(_8038), 0.5);
                            float _8025;
                            if (length(_8038) > 0.5)
                            {
                                _8025 = length(_8038) - textureLod(tex10, vec3(_8038.xzy), 0.0).w;
                            }
                            else
                            {
                                _8025 = -1.0;
                            }
                            float _8026;
                            if (_20107 > 0.0)
                            {
                                vec3 _8052 = _8038 + (_6489 * _20107);
                                vec3 _8205 = vec3(_8052.xzy);
                                vec3 _8207;
                                do
                                {
                                    vec3 _8211 = abs(_8205);
                                    float _8212 = _8211.x;
                                    float _8213 = _8211.y;
                                    float _8216 = max(_8212, max(_8213, _8211.z));
                                    vec3 _8218 = _8205 / vec3(_8216);
                                    vec3 _8233 = (((min(floor(((_8218 * 0.5) + vec3(0.5)) * _8174), vec3(_8174 - 1.0)) + vec3(0.5)) / vec3(_8174)) * 2.0) - vec3(1.0);
                                    if (_8212 >= _8216)
                                    {
                                        _8207 = vec3(_8218.x, _8233.yz);
                                        break;
                                    }
                                    if (_8213 >= _8216)
                                    {
                                        _8207 = vec3(_8233.x, _8218.y, _8233.z);
                                        break;
                                    }
                                    _8207 = vec3(_8233.xy, _8218.z);
                                    break;
                                } while(false);
                                _8025 = _20107;
                                _8026 = length(_8052) - textureLod(tex10, _8207, 0.0).w;
                            }
                            else
                            {
                                float _8049 = _8025;
                                _8025 = 0.0;
                                _8026 = _8049;
                            }
                            int _8027 = 1;
                            bool _8028;
                            float _8033;
                            vec3 _8271;
                            vec3 _8335;
                            for (;;)
                            {
                                bool _8057_ladder_break = false;
                                do
                                {
                                    if (!(_8027 <= 12))
                                    {
                                        _8057_ladder_break = true;
                                        break;
                                    }
                                    float _8066 = float(_8027) * 0.07916666567325592041015625;
                                    float _8069 = (_8040 * _8066) / (1.0 - _8066);
                                    if (_8069 <= _8025)
                                    {
                                        break;
                                    }
                                    vec3 _8075 = _8038 + (_6489 * _8069);
                                    vec3 _8269 = vec3(_8075.xzy);
                                    do
                                    {
                                        vec3 _8275 = abs(_8269);
                                        float _8276 = _8275.x;
                                        float _8277 = _8275.y;
                                        float _8280 = max(_8276, max(_8277, _8275.z));
                                        vec3 _8282 = _8269 / vec3(_8280);
                                        vec3 _8297 = (((min(floor(((_8282 * 0.5) + vec3(0.5)) * _8174), vec3(_8174 - 1.0)) + vec3(0.5)) / vec3(_8174)) * 2.0) - vec3(1.0);
                                        if (_8276 >= _8280)
                                        {
                                            _8271 = vec3(_8282.x, _8297.yz);
                                            break;
                                        }
                                        if (_8277 >= _8280)
                                        {
                                            _8271 = vec3(_8297.x, _8282.y, _8297.z);
                                            break;
                                        }
                                        _8271 = vec3(_8297.xy, _8282.z);
                                        break;
                                    } while(false);
                                    float _8263 = length(_8075) - textureLod(tex10, _8271, 0.0).w;
                                    if (_8263 >= 0.0)
                                    {
                                        _8028 = _8026 < 0.0;
                                    }
                                    else
                                    {
                                        _8028 = false;
                                    }
                                    if (_8028)
                                    {
                                        float _8029 = _8025;
                                        float _8030 = _8069;
                                        float _8031 = _8263;
                                        int _8032 = 0;
                                        for (;;)
                                        {
                                            if (!(_8032 < 5))
                                            {
                                                break;
                                            }
                                            float _8095 = _8030;
                                            float _8097 = (_8029 + _8095) * 0.5;
                                            vec3 _8099 = _8038 + (_6489 * _8097);
                                            vec3 _8333 = vec3(_8099.xzy);
                                            do
                                            {
                                                vec3 _8339 = abs(_8333);
                                                float _8340 = _8339.x;
                                                float _8341 = _8339.y;
                                                float _8344 = max(_8340, max(_8341, _8339.z));
                                                vec3 _8346 = _8333 / vec3(_8344);
                                                vec3 _8361 = (((min(floor(((_8346 * 0.5) + vec3(0.5)) * _8174), vec3(_8174 - 1.0)) + vec3(0.5)) / vec3(_8174)) * 2.0) - vec3(1.0);
                                                if (_8340 >= _8344)
                                                {
                                                    _8335 = vec3(_8346.x, _8361.yz);
                                                    break;
                                                }
                                                if (_8341 >= _8344)
                                                {
                                                    _8335 = vec3(_8361.x, _8346.y, _8361.z);
                                                    break;
                                                }
                                                _8335 = vec3(_8361.xy, _8346.z);
                                                break;
                                            } while(false);
                                            float _8327 = length(_8099) - textureLod(tex10, _8335, 0.0).w;
                                            if (_8327 >= 0.0)
                                            {
                                                _8030 = _8097;
                                                _8031 = _8327;
                                            }
                                            else
                                            {
                                                _8029 = _8097;
                                            }
                                            _8032++;
                                            continue;
                                        }
                                        vec3 _8113 = _8038 + (_6489 * _8030);
                                        if (_8031 <= ((0.5 + ((length(_8113) * 12.0) / _8174)) + (_8030 - _8029)))
                                        {
                                            vec3 _8128 = _8038 + (_6489 * _8029);
                                            float _8390 = length(_8128) - textureLod(tex10, vec3(_8128.xzy), 0.0).w;
                                            float _8405 = length(_8113) - textureLod(tex10, vec3(_8113.xzy), 0.0).w;
                                            if (_8405 > _8390)
                                            {
                                                _8033 = max(_8029 + ((_8030 - _8029) * clamp((-_8390) / (_8405 - _8390), -1.0, 2.0)), 0.5 * _8030);
                                            }
                                            else
                                            {
                                                _8033 = _8030;
                                            }
                                            _7849 = _8038 + (_6489 * _8033);
                                            _8023 = true;
                                            _8024 = true;
                                            _8057_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8025 = _8069;
                                    _8026 = _8263;
                                    break;
                                } while(false);
                                if (_8057_ladder_break)
                                {
                                    break;
                                }
                                _8027++;
                                continue;
                            }
                            if (_8023)
                            {
                                break;
                            }
                            _8023 = true;
                            _8024 = false;
                            break;
                        } while(false);
                        if (_8024)
                        {
                            vec3 _7879 = normalize(_7849);
                            _20082 = _7879;
                            _20069 = _7879;
                            _20070 = _20083;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20083 = true;
                            vec3 _8413;
                            do
                            {
                                vec3 _8417 = _6746 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8418 = dot(_8417, _6489);
                                float _8421 = dot(_8417, _8417) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8421 >= 0.0)
                                {
                                    _8413 = _6489;
                                    break;
                                }
                                _8413 = normalize(_8417 + (_6489 * ((-_8418) + sqrt(max((_8418 * _8418) - _8421, 0.0)))));
                                break;
                            } while(false);
                            _20082 = _8413;
                        }
                        _20069 = _20082;
                        _20070 = _20083;
                        break;
                    } while(false);
                    vec3 _8441 = vec3(_20069.xzy);
                    float _8456 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8458;
                    do
                    {
                        if (_20070)
                        {
                            _8458 = textureLod(tex14, _8441, _8456);
                            break;
                        }
                        _8458 = textureLod(tex10, _8441, _8456);
                        break;
                    } while(false);
                    vec3 _6490;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8478 = vec2(max(_7054, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20042 = _6489;
                        vec3 _20043 = _6522;
                        vec2 _20046 = _8478 * _8478;
                        vec3 _8485 = _6522 - (_6489 * dot(_6522, _6489));
                        float _8486 = length(_8485);
                        vec3 _8473;
                        if (_8486 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6489.z) < 0.89999997615814208984375)
                            {
                                _8473 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8473 = vec3(1.0, 0.0, 0.0);
                            }
                            _8473 = normalize(cross(cross(_6489, _8473), _6489));
                        }
                        else
                        {
                            _8473 = _8485 / vec3(_8486);
                        }
                        vec3 _8507 = cross(_6489, _8473);
                        int _6491 = 0;
                        _6490 = _8458.xyz;
                        vec3 _8517;
                        bool _8518;
                        vec3 _8519;
                        for (;;)
                        {
                            if (!(_6491 < 32))
                            {
                                break;
                            }
                            if (_6491 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8524 = SceneWater_1.gWaterLights.data[_6491].xyz - _6746;
                                float _8525 = length(_8524);
                                if (_8525 < 0.00999999977648258209228515625)
                                {
                                    _8517 = vec3(0.0);
                                    break;
                                }
                                vec3 _8530 = _8524 / vec3(_8525);
                                float _8532 = dot(_8530, _20042);
                                float _8536 = clamp(dot(_8530, _20043) * 20.0, 0.0, 1.0);
                                if (_8532 < 0.001000000047497451305389404296875)
                                {
                                    _8518 = true;
                                }
                                else
                                {
                                    _8518 = _8536 <= 0.0;
                                }
                                if (_8518)
                                {
                                    _8517 = vec3(0.0);
                                    break;
                                }
                                float _8548 = atan(SceneWater_1.gWaterLights.data[_6491].w / max(_8525, 5.0));
                                float _8549 = _8548 * _8548;
                                vec2 _8552 = _20046 + vec2(_8549);
                                vec2 _8559 = vec2(dot(_8530, _8507), dot(_8530, _8473)) / vec2(_8532);
                                float _8560 = _8559.x;
                                float _8562 = _8552.x;
                                float _8565 = _8559.y;
                                float _8567 = _8552.y;
                                float _8569 = (1.0 + ((_8560 * _8560) / _8562)) + ((_8565 * _8565) / _8567);
                                vec3 _8580 = SceneWater_1.gWaterLightColors.data[_6491].xyz * ((_8549 * _8536) / (((((sqrt(_8562 * _8567) * _8569) * _8569) * _8532) * _8532) * _8532));
                                if (max(_8580.x, max(_8580.y, _8580.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8517 = vec3(0.0);
                                    break;
                                }
                                vec3 _8589 = SceneWater_1.gWaterLights.data[_6491].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8590 = length(_8589);
                                if (_8590 > 0.00999999977648258209228515625)
                                {
                                    _8519 = _8580 * clamp(((textureLod(tex10, vec3((_8589 / vec3(_8590)).xzy), 0.0).w - _8590) / max(SceneWater_1.gWaterLightColors.data[_6491].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8519 = _8580;
                                }
                                _8517 = _8519;
                                break;
                            } while(false);
                            _6491++;
                            _6490 += _8517;
                            continue;
                        }
                    }
                    else
                    {
                        _6490 = _8458.xyz;
                    }
                    vec4 _8637;
                    do
                    {
                        if (_20106 <= 0.0)
                        {
                            _8637 = vec4(0.0);
                            break;
                        }
                        float _8654 = ((_7054 * SceneWater_1.gWaterSsr.fade.y) * _20105) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20104, 0.0500000007450580596923828125)));
                        vec3 _8638;
                        if (false)
                        {
                            float _8670 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8679 = clamp(log2(max(max(_8654, _8654 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8639 = 0;
                            _8638 = vec3(0.0);
                            vec3 _8936;
                            float _9091;
                            float _9108;
                            float _9125;
                            for (;;)
                            {
                                if (!(_8639 < 4))
                                {
                                    break;
                                }
                                vec2 _8700 = vec2(_20103.x, clamp(_20103.y + ((((float(_8639) + _7161) * 0.5) - 1.0) * _8654), SceneWater_1.gWaterSsr.viewport.y, _8670));
                                _8935 = false;
                                do
                                {
                                    float _8949 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20104, 0.0500000007450580596923828125)));
                                    vec2 _8952 = _8700 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8937 = 0;
                                    float _8938 = _8679;
                                    float _8939 = 1.0;
                                    vec3 _8940 = vec3(0.0);
                                    vec2 _8954 = _8700 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8937 < 8))
                                        {
                                            break;
                                        }
                                        if (_8938 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8968 = _8938;
                                        vec4 _8969 = textureLod(tex11, _8952, _8968);
                                        float _9096 = (0.25 + (0.0500000007450580596923828125 * _20104)) + (exp2(_8968) * _8949);
                                        float _9098 = abs(_8969.w - _20104);
                                        if (_9098 < (2.0 * _9096))
                                        {
                                            _9091 = clamp(2.0 - (_9098 / _9096), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9091 = 0.0;
                                        }
                                        float _8976 = _8939;
                                        float _8977 = _9091 * _8976;
                                        vec3 _8981 = _8940 + (_8969.xyz * _8977);
                                        float _8983 = _8976 - _8977;
                                        if (_8983 <= 0.001000000047497451305389404296875)
                                        {
                                            _8935 = true;
                                            _8936 = _8981;
                                            break;
                                        }
                                        _8937++;
                                        _8938 -= 1.0;
                                        _8939 = _8983;
                                        _8940 = _8981;
                                        continue;
                                    }
                                    if (_8935)
                                    {
                                        break;
                                    }
                                    vec4 _8998 = textureLod(tex11, _8952, 0.0);
                                    vec4 _8941 = _8998;
                                    float _9113 = (0.25 + (0.0500000007450580596923828125 * _20104)) + _8949;
                                    float _9115 = abs(_8998.w - _20104);
                                    if (_9115 < (2.0 * _9113))
                                    {
                                        _9108 = clamp(2.0 - (_9115 / _9113), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9108 = 0.0;
                                    }
                                    if (_9108 < 1.0)
                                    {
                                        vec2 _9004 = floor(_8954);
                                        vec2 _9005 = _8954 - _9004;
                                        int _8942 = 0;
                                        vec3 _8944 = vec3(0.0);
                                        float _8943 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8942 < 4))
                                            {
                                                break;
                                            }
                                            int _9014 = _8942;
                                            vec2 _9020 = vec2(float(_9014 & 1), float(_9014 >> 1));
                                            vec2 _9023 = (_9004 + _9020) + vec2(0.5);
                                            vec4 _9031 = texelFetch(tex11, ivec2(int(_9023.x), int(_9023.y)), 0);
                                            vec2 _9035 = mix(vec2(1.0) - _9005, _9005, _9020);
                                            float _9130 = (0.25 + (0.0500000007450580596923828125 * _20104)) + _8949;
                                            float _9132 = abs(_9031.w - _20104);
                                            if (_9132 < (2.0 * _9130))
                                            {
                                                _9125 = clamp(2.0 - (_9132 / _9130), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9125 = 0.0;
                                            }
                                            float _9041 = (_9035.x * _9035.y) * _9125;
                                            _8942++;
                                            _8944 += (_9031.xyz * _9041);
                                            _8943 += _9041;
                                            continue;
                                        }
                                        if (_8943 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9061 = _8941;
                                            vec3 _9064 = mix(_8944 / vec3(_8943), _9061.xyz, vec3(_9108));
                                            vec4 _20448 = _9061;
                                            _20448.x = _9064.x;
                                            _20448.y = _9064.y;
                                            _20448.z = _9064.z;
                                            _8941 = _20448;
                                        }
                                    }
                                    _8935 = true;
                                    _8936 = _8940 + (_8941.xyz * _8939);
                                    break;
                                } while(false);
                                _8639++;
                                _8638 += _8936;
                                continue;
                            }
                            _8638 *= vec3(0.25);
                        }
                        else
                        {
                            _8728 = false;
                            vec3 _8729;
                            do
                            {
                                float _8742 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20104, 0.0500000007450580596923828125)));
                                vec2 _8745 = _20103 / SceneWater_1.gWaterSsr.target.xy;
                                int _8730 = 0;
                                float _8731 = clamp(log2(max(_8654, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8732 = 1.0;
                                vec3 _8733 = vec3(0.0);
                                vec2 _8747 = _20103 - vec2(0.5);
                                float _8884;
                                for (;;)
                                {
                                    if (!(_8730 < 8))
                                    {
                                        break;
                                    }
                                    if (_8731 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8761 = _8731;
                                    vec4 _8762 = textureLod(tex11, _8745, _8761);
                                    float _8889 = (0.25 + (0.0500000007450580596923828125 * _20104)) + (exp2(_8761) * _8742);
                                    float _8891 = abs(_8762.w - _20104);
                                    if (_8891 < (2.0 * _8889))
                                    {
                                        _8884 = clamp(2.0 - (_8891 / _8889), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8884 = 0.0;
                                    }
                                    float _8769 = _8732;
                                    float _8770 = _8884 * _8769;
                                    vec3 _8774 = _8733 + (_8762.xyz * _8770);
                                    float _8776 = _8769 - _8770;
                                    if (_8776 <= 0.001000000047497451305389404296875)
                                    {
                                        _8728 = true;
                                        _8729 = _8774;
                                        break;
                                    }
                                    _8730++;
                                    _8731 -= 1.0;
                                    _8732 = _8776;
                                    _8733 = _8774;
                                    continue;
                                }
                                if (_8728)
                                {
                                    break;
                                }
                                vec4 _8791 = textureLod(tex11, _8745, 0.0);
                                vec4 _8734 = _8791;
                                float _8906 = (0.25 + (0.0500000007450580596923828125 * _20104)) + _8742;
                                float _8908 = abs(_8791.w - _20104);
                                float _8901;
                                if (_8908 < (2.0 * _8906))
                                {
                                    _8901 = clamp(2.0 - (_8908 / _8906), 0.0, 1.0);
                                }
                                else
                                {
                                    _8901 = 0.0;
                                }
                                if (_8901 < 1.0)
                                {
                                    vec2 _8797 = floor(_8747);
                                    vec2 _8798 = _8747 - _8797;
                                    int _8735 = 0;
                                    vec3 _8737 = vec3(0.0);
                                    float _8736 = 0.0;
                                    float _8918;
                                    for (;;)
                                    {
                                        if (!(_8735 < 4))
                                        {
                                            break;
                                        }
                                        int _8807 = _8735;
                                        vec2 _8813 = vec2(float(_8807 & 1), float(_8807 >> 1));
                                        vec2 _8816 = (_8797 + _8813) + vec2(0.5);
                                        vec4 _8824 = texelFetch(tex11, ivec2(int(_8816.x), int(_8816.y)), 0);
                                        vec2 _8828 = mix(vec2(1.0) - _8798, _8798, _8813);
                                        float _8923 = (0.25 + (0.0500000007450580596923828125 * _20104)) + _8742;
                                        float _8925 = abs(_8824.w - _20104);
                                        if (_8925 < (2.0 * _8923))
                                        {
                                            _8918 = clamp(2.0 - (_8925 / _8923), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8918 = 0.0;
                                        }
                                        float _8834 = (_8828.x * _8828.y) * _8918;
                                        _8735++;
                                        _8737 += (_8824.xyz * _8834);
                                        _8736 += _8834;
                                        continue;
                                    }
                                    if (_8736 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8854 = _8734;
                                        vec3 _8857 = mix(_8737 / vec3(_8736), _8854.xyz, vec3(_8901));
                                        vec4 _20442 = _8854;
                                        _20442.x = _8857.x;
                                        _20442.y = _8857.y;
                                        _20442.z = _8857.z;
                                        _8734 = _20442;
                                    }
                                }
                                _8728 = true;
                                _8729 = _8733 + (_8734.xyz * _8732);
                                break;
                            } while(false);
                            _8638 = _8729;
                        }
                        _8637 = vec4(_8638, _20106);
                        break;
                    } while(false);
                    vec3 _9161;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9161 = _8637.xyz * _8637.w;
                            break;
                        }
                        _9161 = mix(_6490, _8637.xyz, vec3(_8637.w));
                        break;
                    } while(false);
                    float _6653 = 1.0 - clamp(dot(_6543, _6514), 0.0, 1.0);
                    float _6654 = _6653 * _6653;
                    float _6492;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6492 = 1.0;
                    }
                    else
                    {
                        _6492 = _5489.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6654) * _6654) * _6653), SceneWater_1.gWaterParams.y);
                    }
                    _5492 = max(_9161 - vec3(1.0), vec3(0.0)) * _6492;
                    vec3 _9217 = clamp(_9161, vec3(0.0), vec3(1.0));
                    vec3 _9185 = _9217 * 12.9200000762939453125;
                    vec3 _9189 = (pow(_9217, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9179;
                    if (_9217.x <= 0.003130800090730190277099609375)
                    {
                        _9179 = _9185.x;
                    }
                    else
                    {
                        _9179 = _9189.x;
                    }
                    float _9180;
                    if (_9217.y <= 0.003130800090730190277099609375)
                    {
                        _9180 = _9185.y;
                    }
                    else
                    {
                        _9180 = _9189.y;
                    }
                    float _9181;
                    if (_9217.z <= 0.003130800090730190277099609375)
                    {
                        _9181 = _9185.z;
                    }
                    else
                    {
                        _9181 = _9189.z;
                    }
                    _5489 = vec4(vec3(_9179, _9180, _9181), _6492);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6269 == 2)
                {
                    vec3 _9218;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9218 = vNormal.xyz;
                    }
                    else
                    {
                        _9218 = _5505;
                    }
                    if (dot(_9218, vView.xyz) > 0.0)
                    {
                        _9218 = -_9218;
                    }
                    vec3 _9422 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9458 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9462 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9466 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9467 = cross(_9462, _9466);
                    vec3 _9476 = vec3(dot(_9422, _9467), dot(_9422, cross(_9466, _9458)), dot(_9422, cross(_9458, _9462))) / vec3(dot(_9458, _9467));
                    vec3 _9243 = -vView.xyz;
                    vec3 _9567 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9571 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9575 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9576 = cross(_9571, _9575);
                    vec3 _9245 = normalize(vec3(dot(_9243, _9576), dot(_9243, cross(_9575, _9567)), dot(_9243, cross(_9567, _9571))) / vec3(dot(_9567, _9576)));
                    vec3 _9676 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9680 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9684 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9685 = cross(_9680, _9684);
                    vec3 _9248 = normalize(vec3(dot(_9218, _9685), dot(_9218, cross(_9684, _9676)), dot(_9218, cross(_9676, _9680))) / vec3(dot(_9676, _9685)));
                    vec3 _9253 = normalize(vec3(_9248.xy * 0.00999999977648258209228515625, _9248.z));
                    vec3 _9219;
                    if (abs(_9253.z) < 0.89999997615814208984375)
                    {
                        _9219 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9219 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9262 = normalize(cross(_9219, _9253));
                    vec2 _9266 = _6255 * SceneWater_1.gWaterParams.x;
                    vec3 _9274 = normalize((_9253 + (_9262 * _9266.x)) + (cross(_9253, _9262) * _9266.y));
                    vec3 _9276 = reflect(-_9245, _9274);
                    float _9277 = dot(_9276, _9253);
                    vec3 _9220;
                    if (_9277 < 0.0)
                    {
                        _9220 = normalize(_9276 - (_9253 * (2.0 * _9277)));
                    }
                    else
                    {
                        _9220 = _9276;
                    }
                    float _9784 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9805 = vec4(_9476, 1.0);
                    vec3 _9813 = vec3(dot(_9805, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9805, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9805, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9852 = _9813 + (vec3(dot(_9253, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9253, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9253, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9813.z))));
                    vec3 _9301 = normalize(vec3(dot(_9220, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9220, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9220, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9890 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19845;
                    float _19846;
                    float _19847;
                    float _19848;
                    float _19849;
                    do
                    {
                        vec2 _19881 = vec2(0.0);
                        float _19882 = 0.0;
                        float _19883 = 0.0;
                        float _19884 = 0.0;
                        float _19885 = 0.0;
                        bool _9912;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9912 = true;
                        }
                        else
                        {
                            _9912 = _9784 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9912)
                        {
                            _9912 = true;
                        }
                        else
                        {
                            _9912 = _9852.z <= 0.0500000007450580596923828125;
                        }
                        if (_9912)
                        {
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            _19848 = _19884;
                            _19849 = _19885;
                            break;
                        }
                        float _9967 = _9301.z;
                        float _9913;
                        if (_9967 < 0.0)
                        {
                            _9913 = min(SceneWater_1.gWaterSsr.params.z, (_9852.z - 0.0500000007450580596923828125) / (-_9967));
                        }
                        else
                        {
                            _9913 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9913 <= 0.0)
                        {
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            _19848 = _19884;
                            _19849 = _19885;
                            break;
                        }
                        vec3 _9984 = _9852 + (_9301 * _9913);
                        float _10273 = _9852.z;
                        vec3 _10294 = vec3((((vec2(((_9852.x * SceneWater_1.gWaterSsr.projection.x) / _10273) + SceneWater_1.gWaterSsr.projection.z, -(((_9852.y * SceneWater_1.gWaterSsr.projection.y) / _10273) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10273);
                        float _10301 = _9984.z;
                        vec3 _10322 = vec3((((vec2(((_9984.x * SceneWater_1.gWaterSsr.projection.x) / _10301) + SceneWater_1.gWaterSsr.projection.z, -(((_9984.y * SceneWater_1.gWaterSsr.projection.y) / _10301) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10301);
                        vec2 _9994 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9996 = _10294.xy;
                        vec2 _9997 = _10322.xy - _9996;
                        float _9998 = length(_9997);
                        float _10326 = _9997.x;
                        float _10323;
                        if (_10326 > 0.0)
                        {
                            _10323 = min(1.0, (_9994.x - _10294.x) / _10326);
                        }
                        else
                        {
                            if (_10326 < 0.0)
                            {
                                _10323 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10294.x) / _10326);
                            }
                            else
                            {
                                _10323 = 1.0;
                            }
                        }
                        float _10345 = _9997.y;
                        if (_10345 > 0.0)
                        {
                            _10323 = min(_10323, (_9994.y - _10294.y) / _10345);
                        }
                        else
                        {
                            if (_10345 < 0.0)
                            {
                                _10323 = min(_10323, (SceneWater_1.gWaterSsr.viewport.y - _10294.y) / _10345);
                            }
                        }
                        float _10366 = max(_10323, 0.0);
                        if ((_9998 * _10366) < 1.5)
                        {
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            _19848 = _19884;
                            _19849 = _19885;
                            break;
                        }
                        int _10007 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9916 = -1.0;
                        _9912 = true;
                        bool _9914 = false;
                        float _9917 = _9852.z;
                        float _9918 = 0.0;
                        bool _9915 = true;
                        float _9919 = 0.0;
                        int _9920 = 0;
                        int _9921 = 0;
                        float _10009 = _10294.z;
                        float _10014 = float(_10007);
                        float _10018 = _10322.z - _10009;
                        float _9922;
                        float _9923;
                        bool _9924;
                        bool _9925;
                        bool _9926;
                        bool _9927;
                        bool _9928;
                        bool _9929;
                        bool _9930;
                        bool _9934;
                        float _9935;
                        float _9936;
                        for (;;)
                        {
                            if (!(_9920 < 128))
                            {
                                _9922 = -1.0;
                                break;
                            }
                            if (_9921 >= _10007)
                            {
                                _9922 = -1.0;
                                break;
                            }
                            float _10037 = (((float(_9921) + 1.0) - _9890) / _10014) * _10366;
                            float _10039 = 1.0 / mix(_10009, _10322.z, _10037);
                            float _10042 = (_9916 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9912)
                            {
                                _9924 = !_9914;
                            }
                            else
                            {
                                _9924 = false;
                            }
                            if (_9924)
                            {
                                _9925 = _9916 > 0.0;
                            }
                            else
                            {
                                _9925 = false;
                            }
                            if (_9925)
                            {
                                _9926 = _9917 < _10042;
                            }
                            else
                            {
                                _9926 = false;
                            }
                            if (_9926)
                            {
                                _9927 = _10042 < _10039;
                            }
                            else
                            {
                                _9927 = false;
                            }
                            if (_9927)
                            {
                                float _10072 = ((1.0 / _10042) - _10009) / _10018;
                                if (_10072 > _9918)
                                {
                                    _9928 = _10072 < _10037;
                                }
                                else
                                {
                                    _9928 = false;
                                }
                                if (_9928)
                                {
                                    _9922 = _10072;
                                    _9923 = _10042;
                                }
                                else
                                {
                                    _9922 = _10037;
                                    _9923 = _10039;
                                }
                            }
                            else
                            {
                                _9928 = _9927;
                                _9922 = _10037;
                                _9923 = _10039;
                            }
                            if (!_9928)
                            {
                                _9921++;
                            }
                            if ((_9922 * _9998) >= 1.5)
                            {
                                float _10094 = _9922;
                                vec2 _10096 = mix(_9996, _10322.xy, vec2(_10094));
                                vec4 _10376 = texelFetch(tex11, ivec2(int(_10096.x), int(_10096.y)), 0);
                                float _10378 = _10376.w;
                                float _10099 = _9923 - _10378;
                                if (_10099 > 0.0)
                                {
                                    _9929 = _9912;
                                }
                                else
                                {
                                    _9929 = false;
                                }
                                if (_9929)
                                {
                                    _9930 = _10099 < (SceneWater_1.gWaterSsr.params.y + abs(_9923 - _9917));
                                }
                                else
                                {
                                    _9930 = false;
                                }
                                if (_9930)
                                {
                                    float _9931 = _9918;
                                    float _9932 = _9922;
                                    int _9933 = 0;
                                    for (;;)
                                    {
                                        if (!(_9933 < 5))
                                        {
                                            break;
                                        }
                                        float _10130 = (_9931 + _9932) * 0.5;
                                        vec2 _10134 = mix(_9996, _10322.xy, vec2(_10130));
                                        if ((1.0 / mix(_10009, _10322.z, _10130)) > texelFetch(tex11, ivec2(int(_10134.x), int(_10134.y)), 0).w)
                                        {
                                            _9935 = _9931;
                                            _9936 = _10130;
                                        }
                                        else
                                        {
                                            _9935 = _10130;
                                            _9936 = _9932;
                                        }
                                        _9931 = _9935;
                                        _9932 = _9936;
                                        _9933++;
                                        continue;
                                    }
                                    float _10152 = 1.0 / mix(_10009, _10322.z, _9931);
                                    float _10155 = 1.0 / mix(_10009, _10322.z, _9932);
                                    vec2 _10160 = mix(_9996, _10322.xy, vec2(_9932));
                                    if ((_10155 - texelFetch(tex11, ivec2(int(_10160.x), int(_10160.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10155 - _10152)))
                                    {
                                        vec2 _10406 = mix(_9996, _10322.xy, vec2(_9931)) - vec2(0.5);
                                        vec2 _10407 = floor(_10406);
                                        vec2 _10408 = _10406 - _10407;
                                        vec2 _10410 = _10407 + vec2(0.5);
                                        vec2 _10412 = _10407 + vec2(1.5, 0.5);
                                        float _10414 = _10408.x;
                                        vec2 _10416 = _10407 + vec2(0.5, 1.5);
                                        vec2 _10418 = _10407 + vec2(1.5);
                                        float _10170 = _10152 - mix(mix(texelFetch(tex11, ivec2(int(_10410.x), int(_10410.y)), 0).w, texelFetch(tex11, ivec2(int(_10412.x), int(_10412.y)), 0).w, _10414), mix(texelFetch(tex11, ivec2(int(_10416.x), int(_10416.y)), 0).w, texelFetch(tex11, ivec2(int(_10418.x), int(_10418.y)), 0).w, _10414), _10408.y);
                                        vec2 _10474 = mix(_9996, _10322.xy, vec2(_9932)) - vec2(0.5);
                                        vec2 _10475 = floor(_10474);
                                        vec2 _10476 = _10474 - _10475;
                                        vec2 _10478 = _10475 + vec2(0.5);
                                        vec2 _10480 = _10475 + vec2(1.5, 0.5);
                                        float _10482 = _10476.x;
                                        vec2 _10484 = _10475 + vec2(0.5, 1.5);
                                        vec2 _10486 = _10475 + vec2(1.5);
                                        float _10175 = _10155 - mix(mix(texelFetch(tex11, ivec2(int(_10478.x), int(_10478.y)), 0).w, texelFetch(tex11, ivec2(int(_10480.x), int(_10480.y)), 0).w, _10482), mix(texelFetch(tex11, ivec2(int(_10484.x), int(_10484.y)), 0).w, texelFetch(tex11, ivec2(int(_10486.x), int(_10486.y)), 0).w, _10482), _10476.y);
                                        if (_10175 > _10170)
                                        {
                                            _9916 = max(_9931 + ((_9932 - _9931) * clamp((-_10170) / (_10175 - _10170), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9916 = _9932;
                                        }
                                        _9922 = _9916;
                                        break;
                                    }
                                }
                                bool _10195 = _10099 <= 0.0;
                                if (_9915)
                                {
                                    _9934 = _10195;
                                }
                                else
                                {
                                    _9934 = false;
                                }
                                _9915 = _9934;
                                _9916 = _10378;
                                _9912 = _10195;
                            }
                            if (_9915)
                            {
                                _9919 = _9922;
                            }
                            _9914 = _9928;
                            _9917 = _9923;
                            _9918 = _9922;
                            _9920++;
                            continue;
                        }
                        if (_9922 < 0.0)
                        {
                            float _10545 = _9852.z;
                            float _10546 = _9984.z - _10545;
                            float _10539;
                            if (abs(_10546) > 9.9999997473787516355514526367188e-05)
                            {
                                _10539 = clamp(((1.0 / mix(_10009, _10322.z, _9919)) - _10545) / _10546, 0.0, 1.0);
                            }
                            else
                            {
                                _10539 = _9919;
                            }
                            float _10556 = _10539 * _9913;
                            _19885 = _10556;
                            _19845 = _19881;
                            _19846 = _19882;
                            _19847 = _19883;
                            _19848 = _19884;
                            _19849 = _10556;
                            break;
                        }
                        vec2 _19910 = mix(_9996, _10322.xy, vec2(_9922));
                        float _19911 = 1.0 / mix(_10009, _10322.z, _9922);
                        float _10563 = _9852.z;
                        float _10564 = _9984.z - _10563;
                        float _10557;
                        if (abs(_10564) > 9.9999997473787516355514526367188e-05)
                        {
                            _10557 = clamp(((1.0 / mix(_10009, _10322.z, _9922)) - _10563) / _10564, 0.0, 1.0);
                        }
                        else
                        {
                            _10557 = _9922;
                        }
                        float _10574 = _10557 * _9913;
                        float _19912 = _10574;
                        float _19914 = _10574;
                        vec2 _10241 = min(_19910 - SceneWater_1.gWaterSsr.viewport.xy, _9994 - _19910) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9923 = clamp(min(_10241.x, _10241.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9923 = 1.0;
                        }
                        _19845 = _19910;
                        _19846 = _19911;
                        _19847 = _19912;
                        _19848 = ((_9923 * clamp((_9967 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19912 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9784));
                        _19849 = _19914;
                        break;
                    } while(false);
                    vec3 _19811;
                    bool _19812;
                    do
                    {
                        vec3 _19824 = _9220;
                        bool _19825 = false;
                        if (_19847 > 0.0)
                        {
                            vec3 _10588 = (_9476 + (_9220 * _19847)) - SceneWater_1.gWaterProbe.xyz;
                            float _10589 = length(_10588);
                            if (_10589 > 0.5)
                            {
                                vec3 _10593 = _10588 / vec3(_10589);
                                _19824 = _10593;
                                _19811 = _10593;
                                _19812 = _19825;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10621;
                            do
                            {
                                vec3 _10622 = _9476;
                                int _10631 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10631 == 1)
                                {
                                    vec3 _10641 = _10622;
                                    vec2 _10647 = abs(_10641.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10652 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10647.x, _10647.y));
                                    if (_10652 <= 0.0)
                                    {
                                        _10621 = _9220;
                                        break;
                                    }
                                    vec3 _10657 = _10622;
                                    _10657.z = clamp(_10657.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10622 = _10657;
                                    float _10623;
                                    if (abs(_9220.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10623 = _9220.x;
                                    }
                                    else
                                    {
                                        _10623 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10624;
                                    if (abs(_9220.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10624 = _9220.y;
                                    }
                                    else
                                    {
                                        _10624 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10625;
                                    if (abs(_9220.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10625 = _9220.z;
                                    }
                                    else
                                    {
                                        _10625 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10682 = _10623;
                                    vec3 _10685 = vec3(_10682, _10624, _10625);
                                    vec3 _10692 = max((SceneWater_1.gWaterBoxMax.xyz - _10622) / _10685, (SceneWater_1.gWaterBoxMin.xyz - _10622) / _10685);
                                    float _10697 = min(_10692.x, min(_10692.y, _10692.z));
                                    if (_10697 <= 0.0)
                                    {
                                        _10621 = _9220;
                                        break;
                                    }
                                    vec3 _10705 = normalize((_10622 + (_9220 * _10697)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9220.z > 0.0)
                                    {
                                        _10623 = _10652 * clamp((_10705.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10623 = _10652;
                                    }
                                    _10621 = normalize(mix(_9220, _10705, vec3(_10623)));
                                    break;
                                }
                                if (_10631 == 2)
                                {
                                    vec3 _10729;
                                    do
                                    {
                                        vec3 _10733 = _10622 - SceneWater_1.gWaterProbe.xyz;
                                        float _10734 = dot(_10733, _9220);
                                        float _10737 = dot(_10733, _10733) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10737 >= 0.0)
                                        {
                                            _10729 = _9220;
                                            break;
                                        }
                                        _10729 = normalize(_10733 + (_9220 * ((-_10734) + sqrt(max((_10734 * _10734) - _10737, 0.0)))));
                                        break;
                                    } while(false);
                                    _10621 = _10729;
                                    break;
                                }
                                _10621 = _9220;
                                break;
                            } while(false);
                            _19824 = _10621;
                            _19811 = _10621;
                            _19812 = _19825;
                            break;
                        }
                        _10752 = false;
                        vec3 _10578;
                        bool _10753;
                        do
                        {
                            _10578 = _9220;
                            float _10903 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10767 = _9476 - SceneWater_1.gWaterProbe.xyz;
                            float _10769 = max(length(_10767), 0.5);
                            float _10754;
                            if (length(_10767) > 0.5)
                            {
                                _10754 = length(_10767) - textureLod(tex10, vec3(_10767.xzy), 0.0).w;
                            }
                            else
                            {
                                _10754 = -1.0;
                            }
                            float _10755;
                            if (_19849 > 0.0)
                            {
                                vec3 _10781 = _10767 + (_9220 * _19849);
                                vec3 _10934 = vec3(_10781.xzy);
                                vec3 _10936;
                                do
                                {
                                    vec3 _10940 = abs(_10934);
                                    float _10941 = _10940.x;
                                    float _10942 = _10940.y;
                                    float _10945 = max(_10941, max(_10942, _10940.z));
                                    vec3 _10947 = _10934 / vec3(_10945);
                                    vec3 _10962 = (((min(floor(((_10947 * 0.5) + vec3(0.5)) * _10903), vec3(_10903 - 1.0)) + vec3(0.5)) / vec3(_10903)) * 2.0) - vec3(1.0);
                                    if (_10941 >= _10945)
                                    {
                                        _10936 = vec3(_10947.x, _10962.yz);
                                        break;
                                    }
                                    if (_10942 >= _10945)
                                    {
                                        _10936 = vec3(_10962.x, _10947.y, _10962.z);
                                        break;
                                    }
                                    _10936 = vec3(_10962.xy, _10947.z);
                                    break;
                                } while(false);
                                _10754 = _19849;
                                _10755 = length(_10781) - textureLod(tex10, _10936, 0.0).w;
                            }
                            else
                            {
                                float _10778 = _10754;
                                _10754 = 0.0;
                                _10755 = _10778;
                            }
                            int _10756 = 1;
                            bool _10757;
                            float _10762;
                            vec3 _11000;
                            vec3 _11064;
                            for (;;)
                            {
                                bool _10786_ladder_break = false;
                                do
                                {
                                    if (!(_10756 <= 12))
                                    {
                                        _10786_ladder_break = true;
                                        break;
                                    }
                                    float _10795 = float(_10756) * 0.07916666567325592041015625;
                                    float _10798 = (_10769 * _10795) / (1.0 - _10795);
                                    if (_10798 <= _10754)
                                    {
                                        break;
                                    }
                                    vec3 _10804 = _10767 + (_9220 * _10798);
                                    vec3 _10998 = vec3(_10804.xzy);
                                    do
                                    {
                                        vec3 _11004 = abs(_10998);
                                        float _11005 = _11004.x;
                                        float _11006 = _11004.y;
                                        float _11009 = max(_11005, max(_11006, _11004.z));
                                        vec3 _11011 = _10998 / vec3(_11009);
                                        vec3 _11026 = (((min(floor(((_11011 * 0.5) + vec3(0.5)) * _10903), vec3(_10903 - 1.0)) + vec3(0.5)) / vec3(_10903)) * 2.0) - vec3(1.0);
                                        if (_11005 >= _11009)
                                        {
                                            _11000 = vec3(_11011.x, _11026.yz);
                                            break;
                                        }
                                        if (_11006 >= _11009)
                                        {
                                            _11000 = vec3(_11026.x, _11011.y, _11026.z);
                                            break;
                                        }
                                        _11000 = vec3(_11026.xy, _11011.z);
                                        break;
                                    } while(false);
                                    float _10992 = length(_10804) - textureLod(tex10, _11000, 0.0).w;
                                    if (_10992 >= 0.0)
                                    {
                                        _10757 = _10755 < 0.0;
                                    }
                                    else
                                    {
                                        _10757 = false;
                                    }
                                    if (_10757)
                                    {
                                        float _10758 = _10754;
                                        float _10759 = _10798;
                                        float _10760 = _10992;
                                        int _10761 = 0;
                                        for (;;)
                                        {
                                            if (!(_10761 < 5))
                                            {
                                                break;
                                            }
                                            float _10824 = _10759;
                                            float _10826 = (_10758 + _10824) * 0.5;
                                            vec3 _10828 = _10767 + (_9220 * _10826);
                                            vec3 _11062 = vec3(_10828.xzy);
                                            do
                                            {
                                                vec3 _11068 = abs(_11062);
                                                float _11069 = _11068.x;
                                                float _11070 = _11068.y;
                                                float _11073 = max(_11069, max(_11070, _11068.z));
                                                vec3 _11075 = _11062 / vec3(_11073);
                                                vec3 _11090 = (((min(floor(((_11075 * 0.5) + vec3(0.5)) * _10903), vec3(_10903 - 1.0)) + vec3(0.5)) / vec3(_10903)) * 2.0) - vec3(1.0);
                                                if (_11069 >= _11073)
                                                {
                                                    _11064 = vec3(_11075.x, _11090.yz);
                                                    break;
                                                }
                                                if (_11070 >= _11073)
                                                {
                                                    _11064 = vec3(_11090.x, _11075.y, _11090.z);
                                                    break;
                                                }
                                                _11064 = vec3(_11090.xy, _11075.z);
                                                break;
                                            } while(false);
                                            float _11056 = length(_10828) - textureLod(tex10, _11064, 0.0).w;
                                            if (_11056 >= 0.0)
                                            {
                                                _10759 = _10826;
                                                _10760 = _11056;
                                            }
                                            else
                                            {
                                                _10758 = _10826;
                                            }
                                            _10761++;
                                            continue;
                                        }
                                        vec3 _10842 = _10767 + (_9220 * _10759);
                                        if (_10760 <= ((0.5 + ((length(_10842) * 12.0) / _10903)) + (_10759 - _10758)))
                                        {
                                            vec3 _10857 = _10767 + (_9220 * _10758);
                                            float _11119 = length(_10857) - textureLod(tex10, vec3(_10857.xzy), 0.0).w;
                                            float _11134 = length(_10842) - textureLod(tex10, vec3(_10842.xzy), 0.0).w;
                                            if (_11134 > _11119)
                                            {
                                                _10762 = max(_10758 + ((_10759 - _10758) * clamp((-_11119) / (_11134 - _11119), -1.0, 2.0)), 0.5 * _10759);
                                            }
                                            else
                                            {
                                                _10762 = _10759;
                                            }
                                            _10578 = _10767 + (_9220 * _10762);
                                            _10752 = true;
                                            _10753 = true;
                                            _10786_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10754 = _10798;
                                    _10755 = _10992;
                                    break;
                                } while(false);
                                if (_10786_ladder_break)
                                {
                                    break;
                                }
                                _10756++;
                                continue;
                            }
                            if (_10752)
                            {
                                break;
                            }
                            _10752 = true;
                            _10753 = false;
                            break;
                        } while(false);
                        if (_10753)
                        {
                            vec3 _10608 = normalize(_10578);
                            _19824 = _10608;
                            _19811 = _10608;
                            _19812 = _19825;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19825 = true;
                            vec3 _11142;
                            do
                            {
                                vec3 _11146 = _9476 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11147 = dot(_11146, _9220);
                                float _11150 = dot(_11146, _11146) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11150 >= 0.0)
                                {
                                    _11142 = _9220;
                                    break;
                                }
                                _11142 = normalize(_11146 + (_9220 * ((-_11147) + sqrt(max((_11147 * _11147) - _11150, 0.0)))));
                                break;
                            } while(false);
                            _19824 = _11142;
                        }
                        _19811 = _19824;
                        _19812 = _19825;
                        break;
                    } while(false);
                    vec3 _11170 = vec3(_19811.xzy);
                    float _11185 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11187;
                    do
                    {
                        if (_19812)
                        {
                            _11187 = textureLod(tex14, _11170, _11185);
                            break;
                        }
                        _11187 = textureLod(tex10, _11170, _11185);
                        break;
                    } while(false);
                    vec3 _9221;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11207 = vec2(max(_9784, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19784 = _9220;
                        vec3 _19785 = _9253;
                        vec2 _19788 = _11207 * _11207;
                        vec3 _11214 = _9253 - (_9220 * dot(_9253, _9220));
                        float _11215 = length(_11214);
                        vec3 _11202;
                        if (_11215 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9220.z) < 0.89999997615814208984375)
                            {
                                _11202 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11202 = vec3(1.0, 0.0, 0.0);
                            }
                            _11202 = normalize(cross(cross(_9220, _11202), _9220));
                        }
                        else
                        {
                            _11202 = _11214 / vec3(_11215);
                        }
                        vec3 _11236 = cross(_9220, _11202);
                        int _9222 = 0;
                        _9221 = _11187.xyz;
                        vec3 _11246;
                        bool _11247;
                        vec3 _11248;
                        for (;;)
                        {
                            if (!(_9222 < 32))
                            {
                                break;
                            }
                            if (_9222 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11253 = SceneWater_1.gWaterLights.data[_9222].xyz - _9476;
                                float _11254 = length(_11253);
                                if (_11254 < 0.00999999977648258209228515625)
                                {
                                    _11246 = vec3(0.0);
                                    break;
                                }
                                vec3 _11259 = _11253 / vec3(_11254);
                                float _11261 = dot(_11259, _19784);
                                float _11265 = clamp(dot(_11259, _19785) * 20.0, 0.0, 1.0);
                                if (_11261 < 0.001000000047497451305389404296875)
                                {
                                    _11247 = true;
                                }
                                else
                                {
                                    _11247 = _11265 <= 0.0;
                                }
                                if (_11247)
                                {
                                    _11246 = vec3(0.0);
                                    break;
                                }
                                float _11277 = atan(SceneWater_1.gWaterLights.data[_9222].w / max(_11254, 5.0));
                                float _11278 = _11277 * _11277;
                                vec2 _11281 = _19788 + vec2(_11278);
                                vec2 _11288 = vec2(dot(_11259, _11236), dot(_11259, _11202)) / vec2(_11261);
                                float _11289 = _11288.x;
                                float _11291 = _11281.x;
                                float _11294 = _11288.y;
                                float _11296 = _11281.y;
                                float _11298 = (1.0 + ((_11289 * _11289) / _11291)) + ((_11294 * _11294) / _11296);
                                vec3 _11309 = SceneWater_1.gWaterLightColors.data[_9222].xyz * ((_11278 * _11265) / (((((sqrt(_11291 * _11296) * _11298) * _11298) * _11261) * _11261) * _11261));
                                if (max(_11309.x, max(_11309.y, _11309.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11246 = vec3(0.0);
                                    break;
                                }
                                vec3 _11318 = SceneWater_1.gWaterLights.data[_9222].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11319 = length(_11318);
                                if (_11319 > 0.00999999977648258209228515625)
                                {
                                    _11248 = _11309 * clamp(((textureLod(tex10, vec3((_11318 / vec3(_11319)).xzy), 0.0).w - _11319) / max(SceneWater_1.gWaterLightColors.data[_9222].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11248 = _11309;
                                }
                                _11246 = _11248;
                                break;
                            } while(false);
                            _9222++;
                            _9221 += _11246;
                            continue;
                        }
                    }
                    else
                    {
                        _9221 = _11187.xyz;
                    }
                    vec4 _11366;
                    do
                    {
                        if (_19848 <= 0.0)
                        {
                            _11366 = vec4(0.0);
                            break;
                        }
                        float _11383 = ((_9784 * SceneWater_1.gWaterSsr.fade.y) * _19847) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19846, 0.0500000007450580596923828125)));
                        vec3 _11367;
                        if (false)
                        {
                            float _11399 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11408 = clamp(log2(max(max(_11383, _11383 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11368 = 0;
                            _11367 = vec3(0.0);
                            vec3 _11665;
                            float _11820;
                            float _11837;
                            float _11854;
                            for (;;)
                            {
                                if (!(_11368 < 4))
                                {
                                    break;
                                }
                                vec2 _11429 = vec2(_19845.x, clamp(_19845.y + ((((float(_11368) + _9890) * 0.5) - 1.0) * _11383), SceneWater_1.gWaterSsr.viewport.y, _11399));
                                _11664 = false;
                                do
                                {
                                    float _11678 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19846, 0.0500000007450580596923828125)));
                                    vec2 _11681 = _11429 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11666 = 0;
                                    float _11667 = _11408;
                                    float _11668 = 1.0;
                                    vec3 _11669 = vec3(0.0);
                                    vec2 _11683 = _11429 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11666 < 8))
                                        {
                                            break;
                                        }
                                        if (_11667 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11697 = _11667;
                                        vec4 _11698 = textureLod(tex11, _11681, _11697);
                                        float _11825 = (0.25 + (0.0500000007450580596923828125 * _19846)) + (exp2(_11697) * _11678);
                                        float _11827 = abs(_11698.w - _19846);
                                        if (_11827 < (2.0 * _11825))
                                        {
                                            _11820 = clamp(2.0 - (_11827 / _11825), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11820 = 0.0;
                                        }
                                        float _11705 = _11668;
                                        float _11706 = _11820 * _11705;
                                        vec3 _11710 = _11669 + (_11698.xyz * _11706);
                                        float _11712 = _11705 - _11706;
                                        if (_11712 <= 0.001000000047497451305389404296875)
                                        {
                                            _11664 = true;
                                            _11665 = _11710;
                                            break;
                                        }
                                        _11666++;
                                        _11667 -= 1.0;
                                        _11668 = _11712;
                                        _11669 = _11710;
                                        continue;
                                    }
                                    if (_11664)
                                    {
                                        break;
                                    }
                                    vec4 _11727 = textureLod(tex11, _11681, 0.0);
                                    vec4 _11670 = _11727;
                                    float _11842 = (0.25 + (0.0500000007450580596923828125 * _19846)) + _11678;
                                    float _11844 = abs(_11727.w - _19846);
                                    if (_11844 < (2.0 * _11842))
                                    {
                                        _11837 = clamp(2.0 - (_11844 / _11842), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11837 = 0.0;
                                    }
                                    if (_11837 < 1.0)
                                    {
                                        vec2 _11733 = floor(_11683);
                                        vec2 _11734 = _11683 - _11733;
                                        int _11671 = 0;
                                        vec3 _11673 = vec3(0.0);
                                        float _11672 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11671 < 4))
                                            {
                                                break;
                                            }
                                            int _11743 = _11671;
                                            vec2 _11749 = vec2(float(_11743 & 1), float(_11743 >> 1));
                                            vec2 _11752 = (_11733 + _11749) + vec2(0.5);
                                            vec4 _11760 = texelFetch(tex11, ivec2(int(_11752.x), int(_11752.y)), 0);
                                            vec2 _11764 = mix(vec2(1.0) - _11734, _11734, _11749);
                                            float _11859 = (0.25 + (0.0500000007450580596923828125 * _19846)) + _11678;
                                            float _11861 = abs(_11760.w - _19846);
                                            if (_11861 < (2.0 * _11859))
                                            {
                                                _11854 = clamp(2.0 - (_11861 / _11859), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11854 = 0.0;
                                            }
                                            float _11770 = (_11764.x * _11764.y) * _11854;
                                            _11671++;
                                            _11673 += (_11760.xyz * _11770);
                                            _11672 += _11770;
                                            continue;
                                        }
                                        if (_11672 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11790 = _11670;
                                            vec3 _11793 = mix(_11673 / vec3(_11672), _11790.xyz, vec3(_11837));
                                            vec4 _20462 = _11790;
                                            _20462.x = _11793.x;
                                            _20462.y = _11793.y;
                                            _20462.z = _11793.z;
                                            _11670 = _20462;
                                        }
                                    }
                                    _11664 = true;
                                    _11665 = _11669 + (_11670.xyz * _11668);
                                    break;
                                } while(false);
                                _11368++;
                                _11367 += _11665;
                                continue;
                            }
                            _11367 *= vec3(0.25);
                        }
                        else
                        {
                            _11457 = false;
                            vec3 _11458;
                            do
                            {
                                float _11471 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19846, 0.0500000007450580596923828125)));
                                vec2 _11474 = _19845 / SceneWater_1.gWaterSsr.target.xy;
                                int _11459 = 0;
                                float _11460 = clamp(log2(max(_11383, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11461 = 1.0;
                                vec3 _11462 = vec3(0.0);
                                vec2 _11476 = _19845 - vec2(0.5);
                                float _11613;
                                for (;;)
                                {
                                    if (!(_11459 < 8))
                                    {
                                        break;
                                    }
                                    if (_11460 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11490 = _11460;
                                    vec4 _11491 = textureLod(tex11, _11474, _11490);
                                    float _11618 = (0.25 + (0.0500000007450580596923828125 * _19846)) + (exp2(_11490) * _11471);
                                    float _11620 = abs(_11491.w - _19846);
                                    if (_11620 < (2.0 * _11618))
                                    {
                                        _11613 = clamp(2.0 - (_11620 / _11618), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11613 = 0.0;
                                    }
                                    float _11498 = _11461;
                                    float _11499 = _11613 * _11498;
                                    vec3 _11503 = _11462 + (_11491.xyz * _11499);
                                    float _11505 = _11498 - _11499;
                                    if (_11505 <= 0.001000000047497451305389404296875)
                                    {
                                        _11457 = true;
                                        _11458 = _11503;
                                        break;
                                    }
                                    _11459++;
                                    _11460 -= 1.0;
                                    _11461 = _11505;
                                    _11462 = _11503;
                                    continue;
                                }
                                if (_11457)
                                {
                                    break;
                                }
                                vec4 _11520 = textureLod(tex11, _11474, 0.0);
                                vec4 _11463 = _11520;
                                float _11635 = (0.25 + (0.0500000007450580596923828125 * _19846)) + _11471;
                                float _11637 = abs(_11520.w - _19846);
                                float _11630;
                                if (_11637 < (2.0 * _11635))
                                {
                                    _11630 = clamp(2.0 - (_11637 / _11635), 0.0, 1.0);
                                }
                                else
                                {
                                    _11630 = 0.0;
                                }
                                if (_11630 < 1.0)
                                {
                                    vec2 _11526 = floor(_11476);
                                    vec2 _11527 = _11476 - _11526;
                                    int _11464 = 0;
                                    vec3 _11466 = vec3(0.0);
                                    float _11465 = 0.0;
                                    float _11647;
                                    for (;;)
                                    {
                                        if (!(_11464 < 4))
                                        {
                                            break;
                                        }
                                        int _11536 = _11464;
                                        vec2 _11542 = vec2(float(_11536 & 1), float(_11536 >> 1));
                                        vec2 _11545 = (_11526 + _11542) + vec2(0.5);
                                        vec4 _11553 = texelFetch(tex11, ivec2(int(_11545.x), int(_11545.y)), 0);
                                        vec2 _11557 = mix(vec2(1.0) - _11527, _11527, _11542);
                                        float _11652 = (0.25 + (0.0500000007450580596923828125 * _19846)) + _11471;
                                        float _11654 = abs(_11553.w - _19846);
                                        if (_11654 < (2.0 * _11652))
                                        {
                                            _11647 = clamp(2.0 - (_11654 / _11652), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11647 = 0.0;
                                        }
                                        float _11563 = (_11557.x * _11557.y) * _11647;
                                        _11464++;
                                        _11466 += (_11553.xyz * _11563);
                                        _11465 += _11563;
                                        continue;
                                    }
                                    if (_11465 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11583 = _11463;
                                        vec3 _11586 = mix(_11466 / vec3(_11465), _11583.xyz, vec3(_11630));
                                        vec4 _20456 = _11583;
                                        _20456.x = _11586.x;
                                        _20456.y = _11586.y;
                                        _20456.z = _11586.z;
                                        _11463 = _20456;
                                    }
                                }
                                _11457 = true;
                                _11458 = _11462 + (_11463.xyz * _11461);
                                break;
                            } while(false);
                            _11367 = _11458;
                        }
                        _11366 = vec4(_11367, _19848);
                        break;
                    } while(false);
                    vec3 _11890;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11890 = _11366.xyz * _11366.w;
                            break;
                        }
                        _11890 = mix(_9221, _11366.xyz, vec3(_11366.w));
                        break;
                    } while(false);
                    float _9384 = 1.0 - clamp(dot(_9274, _9245), 0.0, 1.0);
                    float _9385 = _9384 * _9384;
                    float _9223;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9223 = 1.0;
                    }
                    else
                    {
                        _9223 = _5490.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9385) * _9385) * _9384), SceneWater_1.gWaterParams.y);
                    }
                    _5492 = max(_11890 - vec3(1.0), vec3(0.0)) * _9223;
                    vec3 _11946 = clamp(_11890, vec3(0.0), vec3(1.0));
                    vec3 _11914 = _11946 * 12.9200000762939453125;
                    vec3 _11918 = (pow(_11946, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11908;
                    if (_11946.x <= 0.003130800090730190277099609375)
                    {
                        _11908 = _11914.x;
                    }
                    else
                    {
                        _11908 = _11918.x;
                    }
                    float _11909;
                    if (_11946.y <= 0.003130800090730190277099609375)
                    {
                        _11909 = _11914.y;
                    }
                    else
                    {
                        _11909 = _11918.y;
                    }
                    float _11910;
                    if (_11946.z <= 0.003130800090730190277099609375)
                    {
                        _11910 = _11914.z;
                    }
                    else
                    {
                        _11910 = _11918.z;
                    }
                    _5490 = vec4(vec3(_11908, _11909, _11910), _9223);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6269 == 3)
                {
                    vec3 _11947;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11947 = vNormal.xyz;
                    }
                    else
                    {
                        _11947 = _5505;
                    }
                    if (dot(_11947, vView.xyz) > 0.0)
                    {
                        _11947 = -_11947;
                    }
                    vec3 _12151 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12187 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12191 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12195 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12196 = cross(_12191, _12195);
                    vec3 _12205 = vec3(dot(_12151, _12196), dot(_12151, cross(_12195, _12187)), dot(_12151, cross(_12187, _12191))) / vec3(dot(_12187, _12196));
                    vec3 _11972 = -vView.xyz;
                    vec3 _12296 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12300 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12304 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12305 = cross(_12300, _12304);
                    vec3 _11974 = normalize(vec3(dot(_11972, _12305), dot(_11972, cross(_12304, _12296)), dot(_11972, cross(_12296, _12300))) / vec3(dot(_12296, _12305)));
                    vec3 _12405 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12409 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12413 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12414 = cross(_12409, _12413);
                    vec3 _11977 = normalize(vec3(dot(_11947, _12414), dot(_11947, cross(_12413, _12405)), dot(_11947, cross(_12405, _12409))) / vec3(dot(_12405, _12414)));
                    vec3 _11982 = normalize(vec3(_11977.xy * 0.00999999977648258209228515625, _11977.z));
                    vec3 _11948;
                    if (abs(_11982.z) < 0.89999997615814208984375)
                    {
                        _11948 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11948 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11991 = normalize(cross(_11948, _11982));
                    vec2 _11995 = _6256 * SceneWater_1.gWaterParams.x;
                    vec3 _12003 = normalize((_11982 + (_11991 * _11995.x)) + (cross(_11982, _11991) * _11995.y));
                    vec3 _12005 = reflect(-_11974, _12003);
                    float _12006 = dot(_12005, _11982);
                    vec3 _11949;
                    if (_12006 < 0.0)
                    {
                        _11949 = normalize(_12005 - (_11982 * (2.0 * _12006)));
                    }
                    else
                    {
                        _11949 = _12005;
                    }
                    float _12513 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12534 = vec4(_12205, 1.0);
                    vec3 _12542 = vec3(dot(_12534, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12534, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12534, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12581 = _12542 + (vec3(dot(_11982, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11982, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11982, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12542.z))));
                    vec3 _12030 = normalize(vec3(dot(_11949, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11949, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11949, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12619 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19587;
                    float _19588;
                    float _19589;
                    float _19590;
                    float _19591;
                    do
                    {
                        vec2 _19623 = vec2(0.0);
                        float _19624 = 0.0;
                        float _19625 = 0.0;
                        float _19626 = 0.0;
                        float _19627 = 0.0;
                        bool _12641;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12641 = true;
                        }
                        else
                        {
                            _12641 = _12513 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12641)
                        {
                            _12641 = true;
                        }
                        else
                        {
                            _12641 = _12581.z <= 0.0500000007450580596923828125;
                        }
                        if (_12641)
                        {
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            _19590 = _19626;
                            _19591 = _19627;
                            break;
                        }
                        float _12696 = _12030.z;
                        float _12642;
                        if (_12696 < 0.0)
                        {
                            _12642 = min(SceneWater_1.gWaterSsr.params.z, (_12581.z - 0.0500000007450580596923828125) / (-_12696));
                        }
                        else
                        {
                            _12642 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12642 <= 0.0)
                        {
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            _19590 = _19626;
                            _19591 = _19627;
                            break;
                        }
                        vec3 _12713 = _12581 + (_12030 * _12642);
                        float _13002 = _12581.z;
                        vec3 _13023 = vec3((((vec2(((_12581.x * SceneWater_1.gWaterSsr.projection.x) / _13002) + SceneWater_1.gWaterSsr.projection.z, -(((_12581.y * SceneWater_1.gWaterSsr.projection.y) / _13002) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13002);
                        float _13030 = _12713.z;
                        vec3 _13051 = vec3((((vec2(((_12713.x * SceneWater_1.gWaterSsr.projection.x) / _13030) + SceneWater_1.gWaterSsr.projection.z, -(((_12713.y * SceneWater_1.gWaterSsr.projection.y) / _13030) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13030);
                        vec2 _12723 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12725 = _13023.xy;
                        vec2 _12726 = _13051.xy - _12725;
                        float _12727 = length(_12726);
                        float _13055 = _12726.x;
                        float _13052;
                        if (_13055 > 0.0)
                        {
                            _13052 = min(1.0, (_12723.x - _13023.x) / _13055);
                        }
                        else
                        {
                            if (_13055 < 0.0)
                            {
                                _13052 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13023.x) / _13055);
                            }
                            else
                            {
                                _13052 = 1.0;
                            }
                        }
                        float _13074 = _12726.y;
                        if (_13074 > 0.0)
                        {
                            _13052 = min(_13052, (_12723.y - _13023.y) / _13074);
                        }
                        else
                        {
                            if (_13074 < 0.0)
                            {
                                _13052 = min(_13052, (SceneWater_1.gWaterSsr.viewport.y - _13023.y) / _13074);
                            }
                        }
                        float _13095 = max(_13052, 0.0);
                        if ((_12727 * _13095) < 1.5)
                        {
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            _19590 = _19626;
                            _19591 = _19627;
                            break;
                        }
                        int _12736 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12645 = -1.0;
                        _12641 = true;
                        bool _12643 = false;
                        float _12646 = _12581.z;
                        float _12647 = 0.0;
                        bool _12644 = true;
                        float _12648 = 0.0;
                        int _12649 = 0;
                        int _12650 = 0;
                        float _12738 = _13023.z;
                        float _12743 = float(_12736);
                        float _12747 = _13051.z - _12738;
                        float _12651;
                        float _12652;
                        bool _12653;
                        bool _12654;
                        bool _12655;
                        bool _12656;
                        bool _12657;
                        bool _12658;
                        bool _12659;
                        bool _12663;
                        float _12664;
                        float _12665;
                        for (;;)
                        {
                            if (!(_12649 < 128))
                            {
                                _12651 = -1.0;
                                break;
                            }
                            if (_12650 >= _12736)
                            {
                                _12651 = -1.0;
                                break;
                            }
                            float _12766 = (((float(_12650) + 1.0) - _12619) / _12743) * _13095;
                            float _12768 = 1.0 / mix(_12738, _13051.z, _12766);
                            float _12771 = (_12645 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12641)
                            {
                                _12653 = !_12643;
                            }
                            else
                            {
                                _12653 = false;
                            }
                            if (_12653)
                            {
                                _12654 = _12645 > 0.0;
                            }
                            else
                            {
                                _12654 = false;
                            }
                            if (_12654)
                            {
                                _12655 = _12646 < _12771;
                            }
                            else
                            {
                                _12655 = false;
                            }
                            if (_12655)
                            {
                                _12656 = _12771 < _12768;
                            }
                            else
                            {
                                _12656 = false;
                            }
                            if (_12656)
                            {
                                float _12801 = ((1.0 / _12771) - _12738) / _12747;
                                if (_12801 > _12647)
                                {
                                    _12657 = _12801 < _12766;
                                }
                                else
                                {
                                    _12657 = false;
                                }
                                if (_12657)
                                {
                                    _12651 = _12801;
                                    _12652 = _12771;
                                }
                                else
                                {
                                    _12651 = _12766;
                                    _12652 = _12768;
                                }
                            }
                            else
                            {
                                _12657 = _12656;
                                _12651 = _12766;
                                _12652 = _12768;
                            }
                            if (!_12657)
                            {
                                _12650++;
                            }
                            if ((_12651 * _12727) >= 1.5)
                            {
                                float _12823 = _12651;
                                vec2 _12825 = mix(_12725, _13051.xy, vec2(_12823));
                                vec4 _13105 = texelFetch(tex11, ivec2(int(_12825.x), int(_12825.y)), 0);
                                float _13107 = _13105.w;
                                float _12828 = _12652 - _13107;
                                if (_12828 > 0.0)
                                {
                                    _12658 = _12641;
                                }
                                else
                                {
                                    _12658 = false;
                                }
                                if (_12658)
                                {
                                    _12659 = _12828 < (SceneWater_1.gWaterSsr.params.y + abs(_12652 - _12646));
                                }
                                else
                                {
                                    _12659 = false;
                                }
                                if (_12659)
                                {
                                    float _12660 = _12647;
                                    float _12661 = _12651;
                                    int _12662 = 0;
                                    for (;;)
                                    {
                                        if (!(_12662 < 5))
                                        {
                                            break;
                                        }
                                        float _12859 = (_12660 + _12661) * 0.5;
                                        vec2 _12863 = mix(_12725, _13051.xy, vec2(_12859));
                                        if ((1.0 / mix(_12738, _13051.z, _12859)) > texelFetch(tex11, ivec2(int(_12863.x), int(_12863.y)), 0).w)
                                        {
                                            _12664 = _12660;
                                            _12665 = _12859;
                                        }
                                        else
                                        {
                                            _12664 = _12859;
                                            _12665 = _12661;
                                        }
                                        _12660 = _12664;
                                        _12661 = _12665;
                                        _12662++;
                                        continue;
                                    }
                                    float _12881 = 1.0 / mix(_12738, _13051.z, _12660);
                                    float _12884 = 1.0 / mix(_12738, _13051.z, _12661);
                                    vec2 _12889 = mix(_12725, _13051.xy, vec2(_12661));
                                    if ((_12884 - texelFetch(tex11, ivec2(int(_12889.x), int(_12889.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12884 - _12881)))
                                    {
                                        vec2 _13135 = mix(_12725, _13051.xy, vec2(_12660)) - vec2(0.5);
                                        vec2 _13136 = floor(_13135);
                                        vec2 _13137 = _13135 - _13136;
                                        vec2 _13139 = _13136 + vec2(0.5);
                                        vec2 _13141 = _13136 + vec2(1.5, 0.5);
                                        float _13143 = _13137.x;
                                        vec2 _13145 = _13136 + vec2(0.5, 1.5);
                                        vec2 _13147 = _13136 + vec2(1.5);
                                        float _12899 = _12881 - mix(mix(texelFetch(tex11, ivec2(int(_13139.x), int(_13139.y)), 0).w, texelFetch(tex11, ivec2(int(_13141.x), int(_13141.y)), 0).w, _13143), mix(texelFetch(tex11, ivec2(int(_13145.x), int(_13145.y)), 0).w, texelFetch(tex11, ivec2(int(_13147.x), int(_13147.y)), 0).w, _13143), _13137.y);
                                        vec2 _13203 = mix(_12725, _13051.xy, vec2(_12661)) - vec2(0.5);
                                        vec2 _13204 = floor(_13203);
                                        vec2 _13205 = _13203 - _13204;
                                        vec2 _13207 = _13204 + vec2(0.5);
                                        vec2 _13209 = _13204 + vec2(1.5, 0.5);
                                        float _13211 = _13205.x;
                                        vec2 _13213 = _13204 + vec2(0.5, 1.5);
                                        vec2 _13215 = _13204 + vec2(1.5);
                                        float _12904 = _12884 - mix(mix(texelFetch(tex11, ivec2(int(_13207.x), int(_13207.y)), 0).w, texelFetch(tex11, ivec2(int(_13209.x), int(_13209.y)), 0).w, _13211), mix(texelFetch(tex11, ivec2(int(_13213.x), int(_13213.y)), 0).w, texelFetch(tex11, ivec2(int(_13215.x), int(_13215.y)), 0).w, _13211), _13205.y);
                                        if (_12904 > _12899)
                                        {
                                            _12645 = max(_12660 + ((_12661 - _12660) * clamp((-_12899) / (_12904 - _12899), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12645 = _12661;
                                        }
                                        _12651 = _12645;
                                        break;
                                    }
                                }
                                bool _12924 = _12828 <= 0.0;
                                if (_12644)
                                {
                                    _12663 = _12924;
                                }
                                else
                                {
                                    _12663 = false;
                                }
                                _12644 = _12663;
                                _12645 = _13107;
                                _12641 = _12924;
                            }
                            if (_12644)
                            {
                                _12648 = _12651;
                            }
                            _12643 = _12657;
                            _12646 = _12652;
                            _12647 = _12651;
                            _12649++;
                            continue;
                        }
                        if (_12651 < 0.0)
                        {
                            float _13274 = _12581.z;
                            float _13275 = _12713.z - _13274;
                            float _13268;
                            if (abs(_13275) > 9.9999997473787516355514526367188e-05)
                            {
                                _13268 = clamp(((1.0 / mix(_12738, _13051.z, _12648)) - _13274) / _13275, 0.0, 1.0);
                            }
                            else
                            {
                                _13268 = _12648;
                            }
                            float _13285 = _13268 * _12642;
                            _19627 = _13285;
                            _19587 = _19623;
                            _19588 = _19624;
                            _19589 = _19625;
                            _19590 = _19626;
                            _19591 = _13285;
                            break;
                        }
                        vec2 _19652 = mix(_12725, _13051.xy, vec2(_12651));
                        float _19653 = 1.0 / mix(_12738, _13051.z, _12651);
                        float _13292 = _12581.z;
                        float _13293 = _12713.z - _13292;
                        float _13286;
                        if (abs(_13293) > 9.9999997473787516355514526367188e-05)
                        {
                            _13286 = clamp(((1.0 / mix(_12738, _13051.z, _12651)) - _13292) / _13293, 0.0, 1.0);
                        }
                        else
                        {
                            _13286 = _12651;
                        }
                        float _13303 = _13286 * _12642;
                        float _19654 = _13303;
                        float _19656 = _13303;
                        vec2 _12970 = min(_19652 - SceneWater_1.gWaterSsr.viewport.xy, _12723 - _19652) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12652 = clamp(min(_12970.x, _12970.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12652 = 1.0;
                        }
                        _19587 = _19652;
                        _19588 = _19653;
                        _19589 = _19654;
                        _19590 = ((_12652 * clamp((_12696 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19654 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12513));
                        _19591 = _19656;
                        break;
                    } while(false);
                    vec3 _19553;
                    bool _19554;
                    do
                    {
                        vec3 _19566 = _11949;
                        bool _19567 = false;
                        if (_19589 > 0.0)
                        {
                            vec3 _13317 = (_12205 + (_11949 * _19589)) - SceneWater_1.gWaterProbe.xyz;
                            float _13318 = length(_13317);
                            if (_13318 > 0.5)
                            {
                                vec3 _13322 = _13317 / vec3(_13318);
                                _19566 = _13322;
                                _19553 = _13322;
                                _19554 = _19567;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13350;
                            do
                            {
                                vec3 _13351 = _12205;
                                int _13360 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13360 == 1)
                                {
                                    vec3 _13370 = _13351;
                                    vec2 _13376 = abs(_13370.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13381 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13376.x, _13376.y));
                                    if (_13381 <= 0.0)
                                    {
                                        _13350 = _11949;
                                        break;
                                    }
                                    vec3 _13386 = _13351;
                                    _13386.z = clamp(_13386.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13351 = _13386;
                                    float _13352;
                                    if (abs(_11949.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13352 = _11949.x;
                                    }
                                    else
                                    {
                                        _13352 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13353;
                                    if (abs(_11949.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13353 = _11949.y;
                                    }
                                    else
                                    {
                                        _13353 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13354;
                                    if (abs(_11949.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13354 = _11949.z;
                                    }
                                    else
                                    {
                                        _13354 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13411 = _13352;
                                    vec3 _13414 = vec3(_13411, _13353, _13354);
                                    vec3 _13421 = max((SceneWater_1.gWaterBoxMax.xyz - _13351) / _13414, (SceneWater_1.gWaterBoxMin.xyz - _13351) / _13414);
                                    float _13426 = min(_13421.x, min(_13421.y, _13421.z));
                                    if (_13426 <= 0.0)
                                    {
                                        _13350 = _11949;
                                        break;
                                    }
                                    vec3 _13434 = normalize((_13351 + (_11949 * _13426)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11949.z > 0.0)
                                    {
                                        _13352 = _13381 * clamp((_13434.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13352 = _13381;
                                    }
                                    _13350 = normalize(mix(_11949, _13434, vec3(_13352)));
                                    break;
                                }
                                if (_13360 == 2)
                                {
                                    vec3 _13458;
                                    do
                                    {
                                        vec3 _13462 = _13351 - SceneWater_1.gWaterProbe.xyz;
                                        float _13463 = dot(_13462, _11949);
                                        float _13466 = dot(_13462, _13462) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13466 >= 0.0)
                                        {
                                            _13458 = _11949;
                                            break;
                                        }
                                        _13458 = normalize(_13462 + (_11949 * ((-_13463) + sqrt(max((_13463 * _13463) - _13466, 0.0)))));
                                        break;
                                    } while(false);
                                    _13350 = _13458;
                                    break;
                                }
                                _13350 = _11949;
                                break;
                            } while(false);
                            _19566 = _13350;
                            _19553 = _13350;
                            _19554 = _19567;
                            break;
                        }
                        _13481 = false;
                        vec3 _13307;
                        bool _13482;
                        do
                        {
                            _13307 = _11949;
                            float _13632 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13496 = _12205 - SceneWater_1.gWaterProbe.xyz;
                            float _13498 = max(length(_13496), 0.5);
                            float _13483;
                            if (length(_13496) > 0.5)
                            {
                                _13483 = length(_13496) - textureLod(tex10, vec3(_13496.xzy), 0.0).w;
                            }
                            else
                            {
                                _13483 = -1.0;
                            }
                            float _13484;
                            if (_19591 > 0.0)
                            {
                                vec3 _13510 = _13496 + (_11949 * _19591);
                                vec3 _13663 = vec3(_13510.xzy);
                                vec3 _13665;
                                do
                                {
                                    vec3 _13669 = abs(_13663);
                                    float _13670 = _13669.x;
                                    float _13671 = _13669.y;
                                    float _13674 = max(_13670, max(_13671, _13669.z));
                                    vec3 _13676 = _13663 / vec3(_13674);
                                    vec3 _13691 = (((min(floor(((_13676 * 0.5) + vec3(0.5)) * _13632), vec3(_13632 - 1.0)) + vec3(0.5)) / vec3(_13632)) * 2.0) - vec3(1.0);
                                    if (_13670 >= _13674)
                                    {
                                        _13665 = vec3(_13676.x, _13691.yz);
                                        break;
                                    }
                                    if (_13671 >= _13674)
                                    {
                                        _13665 = vec3(_13691.x, _13676.y, _13691.z);
                                        break;
                                    }
                                    _13665 = vec3(_13691.xy, _13676.z);
                                    break;
                                } while(false);
                                _13483 = _19591;
                                _13484 = length(_13510) - textureLod(tex10, _13665, 0.0).w;
                            }
                            else
                            {
                                float _13507 = _13483;
                                _13483 = 0.0;
                                _13484 = _13507;
                            }
                            int _13485 = 1;
                            bool _13486;
                            float _13491;
                            vec3 _13729;
                            vec3 _13793;
                            for (;;)
                            {
                                bool _13515_ladder_break = false;
                                do
                                {
                                    if (!(_13485 <= 12))
                                    {
                                        _13515_ladder_break = true;
                                        break;
                                    }
                                    float _13524 = float(_13485) * 0.07916666567325592041015625;
                                    float _13527 = (_13498 * _13524) / (1.0 - _13524);
                                    if (_13527 <= _13483)
                                    {
                                        break;
                                    }
                                    vec3 _13533 = _13496 + (_11949 * _13527);
                                    vec3 _13727 = vec3(_13533.xzy);
                                    do
                                    {
                                        vec3 _13733 = abs(_13727);
                                        float _13734 = _13733.x;
                                        float _13735 = _13733.y;
                                        float _13738 = max(_13734, max(_13735, _13733.z));
                                        vec3 _13740 = _13727 / vec3(_13738);
                                        vec3 _13755 = (((min(floor(((_13740 * 0.5) + vec3(0.5)) * _13632), vec3(_13632 - 1.0)) + vec3(0.5)) / vec3(_13632)) * 2.0) - vec3(1.0);
                                        if (_13734 >= _13738)
                                        {
                                            _13729 = vec3(_13740.x, _13755.yz);
                                            break;
                                        }
                                        if (_13735 >= _13738)
                                        {
                                            _13729 = vec3(_13755.x, _13740.y, _13755.z);
                                            break;
                                        }
                                        _13729 = vec3(_13755.xy, _13740.z);
                                        break;
                                    } while(false);
                                    float _13721 = length(_13533) - textureLod(tex10, _13729, 0.0).w;
                                    if (_13721 >= 0.0)
                                    {
                                        _13486 = _13484 < 0.0;
                                    }
                                    else
                                    {
                                        _13486 = false;
                                    }
                                    if (_13486)
                                    {
                                        float _13487 = _13483;
                                        float _13488 = _13527;
                                        float _13489 = _13721;
                                        int _13490 = 0;
                                        for (;;)
                                        {
                                            if (!(_13490 < 5))
                                            {
                                                break;
                                            }
                                            float _13553 = _13488;
                                            float _13555 = (_13487 + _13553) * 0.5;
                                            vec3 _13557 = _13496 + (_11949 * _13555);
                                            vec3 _13791 = vec3(_13557.xzy);
                                            do
                                            {
                                                vec3 _13797 = abs(_13791);
                                                float _13798 = _13797.x;
                                                float _13799 = _13797.y;
                                                float _13802 = max(_13798, max(_13799, _13797.z));
                                                vec3 _13804 = _13791 / vec3(_13802);
                                                vec3 _13819 = (((min(floor(((_13804 * 0.5) + vec3(0.5)) * _13632), vec3(_13632 - 1.0)) + vec3(0.5)) / vec3(_13632)) * 2.0) - vec3(1.0);
                                                if (_13798 >= _13802)
                                                {
                                                    _13793 = vec3(_13804.x, _13819.yz);
                                                    break;
                                                }
                                                if (_13799 >= _13802)
                                                {
                                                    _13793 = vec3(_13819.x, _13804.y, _13819.z);
                                                    break;
                                                }
                                                _13793 = vec3(_13819.xy, _13804.z);
                                                break;
                                            } while(false);
                                            float _13785 = length(_13557) - textureLod(tex10, _13793, 0.0).w;
                                            if (_13785 >= 0.0)
                                            {
                                                _13488 = _13555;
                                                _13489 = _13785;
                                            }
                                            else
                                            {
                                                _13487 = _13555;
                                            }
                                            _13490++;
                                            continue;
                                        }
                                        vec3 _13571 = _13496 + (_11949 * _13488);
                                        if (_13489 <= ((0.5 + ((length(_13571) * 12.0) / _13632)) + (_13488 - _13487)))
                                        {
                                            vec3 _13586 = _13496 + (_11949 * _13487);
                                            float _13848 = length(_13586) - textureLod(tex10, vec3(_13586.xzy), 0.0).w;
                                            float _13863 = length(_13571) - textureLod(tex10, vec3(_13571.xzy), 0.0).w;
                                            if (_13863 > _13848)
                                            {
                                                _13491 = max(_13487 + ((_13488 - _13487) * clamp((-_13848) / (_13863 - _13848), -1.0, 2.0)), 0.5 * _13488);
                                            }
                                            else
                                            {
                                                _13491 = _13488;
                                            }
                                            _13307 = _13496 + (_11949 * _13491);
                                            _13481 = true;
                                            _13482 = true;
                                            _13515_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13483 = _13527;
                                    _13484 = _13721;
                                    break;
                                } while(false);
                                if (_13515_ladder_break)
                                {
                                    break;
                                }
                                _13485++;
                                continue;
                            }
                            if (_13481)
                            {
                                break;
                            }
                            _13481 = true;
                            _13482 = false;
                            break;
                        } while(false);
                        if (_13482)
                        {
                            vec3 _13337 = normalize(_13307);
                            _19566 = _13337;
                            _19553 = _13337;
                            _19554 = _19567;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19567 = true;
                            vec3 _13871;
                            do
                            {
                                vec3 _13875 = _12205 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13876 = dot(_13875, _11949);
                                float _13879 = dot(_13875, _13875) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13879 >= 0.0)
                                {
                                    _13871 = _11949;
                                    break;
                                }
                                _13871 = normalize(_13875 + (_11949 * ((-_13876) + sqrt(max((_13876 * _13876) - _13879, 0.0)))));
                                break;
                            } while(false);
                            _19566 = _13871;
                        }
                        _19553 = _19566;
                        _19554 = _19567;
                        break;
                    } while(false);
                    vec3 _13899 = vec3(_19553.xzy);
                    float _13914 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13916;
                    do
                    {
                        if (_19554)
                        {
                            _13916 = textureLod(tex14, _13899, _13914);
                            break;
                        }
                        _13916 = textureLod(tex10, _13899, _13914);
                        break;
                    } while(false);
                    vec3 _11950;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13936 = vec2(max(_12513, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19526 = _11949;
                        vec3 _19527 = _11982;
                        vec2 _19530 = _13936 * _13936;
                        vec3 _13943 = _11982 - (_11949 * dot(_11982, _11949));
                        float _13944 = length(_13943);
                        vec3 _13931;
                        if (_13944 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11949.z) < 0.89999997615814208984375)
                            {
                                _13931 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13931 = vec3(1.0, 0.0, 0.0);
                            }
                            _13931 = normalize(cross(cross(_11949, _13931), _11949));
                        }
                        else
                        {
                            _13931 = _13943 / vec3(_13944);
                        }
                        vec3 _13965 = cross(_11949, _13931);
                        int _11951 = 0;
                        _11950 = _13916.xyz;
                        vec3 _13975;
                        bool _13976;
                        vec3 _13977;
                        for (;;)
                        {
                            if (!(_11951 < 32))
                            {
                                break;
                            }
                            if (_11951 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13982 = SceneWater_1.gWaterLights.data[_11951].xyz - _12205;
                                float _13983 = length(_13982);
                                if (_13983 < 0.00999999977648258209228515625)
                                {
                                    _13975 = vec3(0.0);
                                    break;
                                }
                                vec3 _13988 = _13982 / vec3(_13983);
                                float _13990 = dot(_13988, _19526);
                                float _13994 = clamp(dot(_13988, _19527) * 20.0, 0.0, 1.0);
                                if (_13990 < 0.001000000047497451305389404296875)
                                {
                                    _13976 = true;
                                }
                                else
                                {
                                    _13976 = _13994 <= 0.0;
                                }
                                if (_13976)
                                {
                                    _13975 = vec3(0.0);
                                    break;
                                }
                                float _14006 = atan(SceneWater_1.gWaterLights.data[_11951].w / max(_13983, 5.0));
                                float _14007 = _14006 * _14006;
                                vec2 _14010 = _19530 + vec2(_14007);
                                vec2 _14017 = vec2(dot(_13988, _13965), dot(_13988, _13931)) / vec2(_13990);
                                float _14018 = _14017.x;
                                float _14020 = _14010.x;
                                float _14023 = _14017.y;
                                float _14025 = _14010.y;
                                float _14027 = (1.0 + ((_14018 * _14018) / _14020)) + ((_14023 * _14023) / _14025);
                                vec3 _14038 = SceneWater_1.gWaterLightColors.data[_11951].xyz * ((_14007 * _13994) / (((((sqrt(_14020 * _14025) * _14027) * _14027) * _13990) * _13990) * _13990));
                                if (max(_14038.x, max(_14038.y, _14038.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13975 = vec3(0.0);
                                    break;
                                }
                                vec3 _14047 = SceneWater_1.gWaterLights.data[_11951].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14048 = length(_14047);
                                if (_14048 > 0.00999999977648258209228515625)
                                {
                                    _13977 = _14038 * clamp(((textureLod(tex10, vec3((_14047 / vec3(_14048)).xzy), 0.0).w - _14048) / max(SceneWater_1.gWaterLightColors.data[_11951].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13977 = _14038;
                                }
                                _13975 = _13977;
                                break;
                            } while(false);
                            _11951++;
                            _11950 += _13975;
                            continue;
                        }
                    }
                    else
                    {
                        _11950 = _13916.xyz;
                    }
                    vec4 _14095;
                    do
                    {
                        if (_19590 <= 0.0)
                        {
                            _14095 = vec4(0.0);
                            break;
                        }
                        float _14112 = ((_12513 * SceneWater_1.gWaterSsr.fade.y) * _19589) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19588, 0.0500000007450580596923828125)));
                        vec3 _14096;
                        if (false)
                        {
                            float _14128 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14137 = clamp(log2(max(max(_14112, _14112 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14097 = 0;
                            _14096 = vec3(0.0);
                            vec3 _14394;
                            float _14549;
                            float _14566;
                            float _14583;
                            for (;;)
                            {
                                if (!(_14097 < 4))
                                {
                                    break;
                                }
                                vec2 _14158 = vec2(_19587.x, clamp(_19587.y + ((((float(_14097) + _12619) * 0.5) - 1.0) * _14112), SceneWater_1.gWaterSsr.viewport.y, _14128));
                                _14393 = false;
                                do
                                {
                                    float _14407 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19588, 0.0500000007450580596923828125)));
                                    vec2 _14410 = _14158 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14395 = 0;
                                    float _14396 = _14137;
                                    float _14397 = 1.0;
                                    vec3 _14398 = vec3(0.0);
                                    vec2 _14412 = _14158 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14395 < 8))
                                        {
                                            break;
                                        }
                                        if (_14396 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14426 = _14396;
                                        vec4 _14427 = textureLod(tex11, _14410, _14426);
                                        float _14554 = (0.25 + (0.0500000007450580596923828125 * _19588)) + (exp2(_14426) * _14407);
                                        float _14556 = abs(_14427.w - _19588);
                                        if (_14556 < (2.0 * _14554))
                                        {
                                            _14549 = clamp(2.0 - (_14556 / _14554), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14549 = 0.0;
                                        }
                                        float _14434 = _14397;
                                        float _14435 = _14549 * _14434;
                                        vec3 _14439 = _14398 + (_14427.xyz * _14435);
                                        float _14441 = _14434 - _14435;
                                        if (_14441 <= 0.001000000047497451305389404296875)
                                        {
                                            _14393 = true;
                                            _14394 = _14439;
                                            break;
                                        }
                                        _14395++;
                                        _14396 -= 1.0;
                                        _14397 = _14441;
                                        _14398 = _14439;
                                        continue;
                                    }
                                    if (_14393)
                                    {
                                        break;
                                    }
                                    vec4 _14456 = textureLod(tex11, _14410, 0.0);
                                    vec4 _14399 = _14456;
                                    float _14571 = (0.25 + (0.0500000007450580596923828125 * _19588)) + _14407;
                                    float _14573 = abs(_14456.w - _19588);
                                    if (_14573 < (2.0 * _14571))
                                    {
                                        _14566 = clamp(2.0 - (_14573 / _14571), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14566 = 0.0;
                                    }
                                    if (_14566 < 1.0)
                                    {
                                        vec2 _14462 = floor(_14412);
                                        vec2 _14463 = _14412 - _14462;
                                        int _14400 = 0;
                                        vec3 _14402 = vec3(0.0);
                                        float _14401 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14400 < 4))
                                            {
                                                break;
                                            }
                                            int _14472 = _14400;
                                            vec2 _14478 = vec2(float(_14472 & 1), float(_14472 >> 1));
                                            vec2 _14481 = (_14462 + _14478) + vec2(0.5);
                                            vec4 _14489 = texelFetch(tex11, ivec2(int(_14481.x), int(_14481.y)), 0);
                                            vec2 _14493 = mix(vec2(1.0) - _14463, _14463, _14478);
                                            float _14588 = (0.25 + (0.0500000007450580596923828125 * _19588)) + _14407;
                                            float _14590 = abs(_14489.w - _19588);
                                            if (_14590 < (2.0 * _14588))
                                            {
                                                _14583 = clamp(2.0 - (_14590 / _14588), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14583 = 0.0;
                                            }
                                            float _14499 = (_14493.x * _14493.y) * _14583;
                                            _14400++;
                                            _14402 += (_14489.xyz * _14499);
                                            _14401 += _14499;
                                            continue;
                                        }
                                        if (_14401 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14519 = _14399;
                                            vec3 _14522 = mix(_14402 / vec3(_14401), _14519.xyz, vec3(_14566));
                                            vec4 _20476 = _14519;
                                            _20476.x = _14522.x;
                                            _20476.y = _14522.y;
                                            _20476.z = _14522.z;
                                            _14399 = _20476;
                                        }
                                    }
                                    _14393 = true;
                                    _14394 = _14398 + (_14399.xyz * _14397);
                                    break;
                                } while(false);
                                _14097++;
                                _14096 += _14394;
                                continue;
                            }
                            _14096 *= vec3(0.25);
                        }
                        else
                        {
                            _14186 = false;
                            vec3 _14187;
                            do
                            {
                                float _14200 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19588, 0.0500000007450580596923828125)));
                                vec2 _14203 = _19587 / SceneWater_1.gWaterSsr.target.xy;
                                int _14188 = 0;
                                float _14189 = clamp(log2(max(_14112, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14190 = 1.0;
                                vec3 _14191 = vec3(0.0);
                                vec2 _14205 = _19587 - vec2(0.5);
                                float _14342;
                                for (;;)
                                {
                                    if (!(_14188 < 8))
                                    {
                                        break;
                                    }
                                    if (_14189 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14219 = _14189;
                                    vec4 _14220 = textureLod(tex11, _14203, _14219);
                                    float _14347 = (0.25 + (0.0500000007450580596923828125 * _19588)) + (exp2(_14219) * _14200);
                                    float _14349 = abs(_14220.w - _19588);
                                    if (_14349 < (2.0 * _14347))
                                    {
                                        _14342 = clamp(2.0 - (_14349 / _14347), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14342 = 0.0;
                                    }
                                    float _14227 = _14190;
                                    float _14228 = _14342 * _14227;
                                    vec3 _14232 = _14191 + (_14220.xyz * _14228);
                                    float _14234 = _14227 - _14228;
                                    if (_14234 <= 0.001000000047497451305389404296875)
                                    {
                                        _14186 = true;
                                        _14187 = _14232;
                                        break;
                                    }
                                    _14188++;
                                    _14189 -= 1.0;
                                    _14190 = _14234;
                                    _14191 = _14232;
                                    continue;
                                }
                                if (_14186)
                                {
                                    break;
                                }
                                vec4 _14249 = textureLod(tex11, _14203, 0.0);
                                vec4 _14192 = _14249;
                                float _14364 = (0.25 + (0.0500000007450580596923828125 * _19588)) + _14200;
                                float _14366 = abs(_14249.w - _19588);
                                float _14359;
                                if (_14366 < (2.0 * _14364))
                                {
                                    _14359 = clamp(2.0 - (_14366 / _14364), 0.0, 1.0);
                                }
                                else
                                {
                                    _14359 = 0.0;
                                }
                                if (_14359 < 1.0)
                                {
                                    vec2 _14255 = floor(_14205);
                                    vec2 _14256 = _14205 - _14255;
                                    int _14193 = 0;
                                    vec3 _14195 = vec3(0.0);
                                    float _14194 = 0.0;
                                    float _14376;
                                    for (;;)
                                    {
                                        if (!(_14193 < 4))
                                        {
                                            break;
                                        }
                                        int _14265 = _14193;
                                        vec2 _14271 = vec2(float(_14265 & 1), float(_14265 >> 1));
                                        vec2 _14274 = (_14255 + _14271) + vec2(0.5);
                                        vec4 _14282 = texelFetch(tex11, ivec2(int(_14274.x), int(_14274.y)), 0);
                                        vec2 _14286 = mix(vec2(1.0) - _14256, _14256, _14271);
                                        float _14381 = (0.25 + (0.0500000007450580596923828125 * _19588)) + _14200;
                                        float _14383 = abs(_14282.w - _19588);
                                        if (_14383 < (2.0 * _14381))
                                        {
                                            _14376 = clamp(2.0 - (_14383 / _14381), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14376 = 0.0;
                                        }
                                        float _14292 = (_14286.x * _14286.y) * _14376;
                                        _14193++;
                                        _14195 += (_14282.xyz * _14292);
                                        _14194 += _14292;
                                        continue;
                                    }
                                    if (_14194 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14312 = _14192;
                                        vec3 _14315 = mix(_14195 / vec3(_14194), _14312.xyz, vec3(_14359));
                                        vec4 _20470 = _14312;
                                        _20470.x = _14315.x;
                                        _20470.y = _14315.y;
                                        _20470.z = _14315.z;
                                        _14192 = _20470;
                                    }
                                }
                                _14186 = true;
                                _14187 = _14191 + (_14192.xyz * _14190);
                                break;
                            } while(false);
                            _14096 = _14187;
                        }
                        _14095 = vec4(_14096, _19590);
                        break;
                    } while(false);
                    vec3 _14619;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14619 = _14095.xyz * _14095.w;
                            break;
                        }
                        _14619 = mix(_11950, _14095.xyz, vec3(_14095.w));
                        break;
                    } while(false);
                    float _12113 = 1.0 - clamp(dot(_12003, _11974), 0.0, 1.0);
                    float _12114 = _12113 * _12113;
                    float _11952;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11952 = 1.0;
                    }
                    else
                    {
                        _11952 = _5491.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12114) * _12114) * _12113), SceneWater_1.gWaterParams.y);
                    }
                    _5492 = max(_14619 - vec3(1.0), vec3(0.0)) * _11952;
                    vec3 _14675 = clamp(_14619, vec3(0.0), vec3(1.0));
                    vec3 _14643 = _14675 * 12.9200000762939453125;
                    vec3 _14647 = (pow(_14675, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14637;
                    if (_14675.x <= 0.003130800090730190277099609375)
                    {
                        _14637 = _14643.x;
                    }
                    else
                    {
                        _14637 = _14647.x;
                    }
                    float _14638;
                    if (_14675.y <= 0.003130800090730190277099609375)
                    {
                        _14638 = _14643.y;
                    }
                    else
                    {
                        _14638 = _14647.y;
                    }
                    float _14639;
                    if (_14675.z <= 0.003130800090730190277099609375)
                    {
                        _14639 = _14643.z;
                    }
                    else
                    {
                        _14639 = _14647.z;
                    }
                    _5491 = vec4(vec3(_14637, _14638, _14639), _11952);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5483 = _203;
    }
    else
    {
        _5483 = vDiffuse;
    }
    vec4 _14676;
    if (STAGES > 0)
    {
        int _14716 = S0_COLOR_ARG1 & 15;
        vec4 _14713;
        if (_14716 == 0)
        {
            _14713 = _5483;
        }
        else
        {
            if (_14716 == 2)
            {
                _14713 = _5992;
            }
            else
            {
                if (_14716 == 3)
                {
                    _14713 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14713 = _5483;
                }
            }
        }
        int _14733 = S0_COLOR_ARG2 & 15;
        vec4 _14730;
        if (_14733 == 0)
        {
            _14730 = _5483;
        }
        else
        {
            if (_14733 == 2)
            {
                _14730 = _5992;
            }
            else
            {
                if (_14733 == 3)
                {
                    _14730 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14730 = _5483;
                }
            }
        }
        vec4 _14747;
        if (S0_COLOR_OP == 2)
        {
            _14747 = _14713;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14747 = _14730;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14747 = _14713 * _14730;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14747 = (_14713 * _14730) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14747 = _14713 + _14730;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14747 = mix(_14730, _14713, vec4(_5992.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14747 = mix(_14730, _14713, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14747 = mix(_14730, _14713, vec4(_5483.w));
                                    }
                                    else
                                    {
                                        _14747 = _5483;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14799 = S0_ALPHA_ARG1 & 15;
        vec4 _14796;
        if (_14799 == 0)
        {
            _14796 = _5483;
        }
        else
        {
            if (_14799 == 2)
            {
                _14796 = _5992;
            }
            else
            {
                if (_14799 == 3)
                {
                    _14796 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14796 = _5483;
                }
            }
        }
        int _14816 = S0_ALPHA_ARG2 & 15;
        vec4 _14813;
        if (_14816 == 0)
        {
            _14813 = _5483;
        }
        else
        {
            if (_14816 == 2)
            {
                _14813 = _5992;
            }
            else
            {
                if (_14816 == 3)
                {
                    _14813 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14813 = _5483;
                }
            }
        }
        vec4 _14830;
        if (S0_ALPHA_OP == 2)
        {
            _14830 = _14796;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14830 = _14813;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14830 = _14796 * _14813;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14830 = (_14796 * _14813) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14830 = _14796 + _14813;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14830 = mix(_14813, _14796, vec4(_5992.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14830 = mix(_14813, _14796, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14830 = mix(_14813, _14796, vec4(_5483.w));
                                    }
                                    else
                                    {
                                        _14830 = _5483;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14676 = vec4(_14747.xyz, _14830.w);
    }
    else
    {
        _14676 = _5483;
    }
    if (STAGES > 1)
    {
        int _14893 = S1_COLOR_ARG1 & 15;
        vec4 _14890;
        if (_14893 == 0)
        {
            _14890 = _5483;
        }
        else
        {
            if (_14893 == 2)
            {
                _14890 = _5489;
            }
            else
            {
                if (_14893 == 3)
                {
                    _14890 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14890 = _14676;
                }
            }
        }
        int _14910 = S1_COLOR_ARG2 & 15;
        vec4 _14907;
        if (_14910 == 0)
        {
            _14907 = _5483;
        }
        else
        {
            if (_14910 == 2)
            {
                _14907 = _5489;
            }
            else
            {
                if (_14910 == 3)
                {
                    _14907 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14907 = _14676;
                }
            }
        }
        vec4 _14924;
        if (S1_COLOR_OP == 2)
        {
            _14924 = _14890;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14924 = _14907;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14924 = _14890 * _14907;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14924 = (_14890 * _14907) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14924 = _14890 + _14907;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14924 = mix(_14907, _14890, vec4(_5489.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14924 = mix(_14907, _14890, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14924 = mix(_14907, _14890, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _14924 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14976 = S1_ALPHA_ARG1 & 15;
        vec4 _14973;
        if (_14976 == 0)
        {
            _14973 = _5483;
        }
        else
        {
            if (_14976 == 2)
            {
                _14973 = _5489;
            }
            else
            {
                if (_14976 == 3)
                {
                    _14973 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14973 = _14676;
                }
            }
        }
        int _14993 = S1_ALPHA_ARG2 & 15;
        vec4 _14990;
        if (_14993 == 0)
        {
            _14990 = _5483;
        }
        else
        {
            if (_14993 == 2)
            {
                _14990 = _5489;
            }
            else
            {
                if (_14993 == 3)
                {
                    _14990 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14990 = _14676;
                }
            }
        }
        vec4 _15007;
        if (S1_ALPHA_OP == 2)
        {
            _15007 = _14973;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15007 = _14990;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15007 = _14973 * _14990;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15007 = (_14973 * _14990) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15007 = _14973 + _14990;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15007 = mix(_14990, _14973, vec4(_5489.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15007 = mix(_14990, _14973, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15007 = mix(_14990, _14973, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _15007 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14676 = vec4(_14924.xyz, _15007.w);
    }
    if (STAGES > 2)
    {
        int _15070 = S2_COLOR_ARG1 & 15;
        vec4 _15067;
        if (_15070 == 0)
        {
            _15067 = _5483;
        }
        else
        {
            if (_15070 == 2)
            {
                _15067 = _5490;
            }
            else
            {
                if (_15070 == 3)
                {
                    _15067 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15067 = _14676;
                }
            }
        }
        int _15087 = S2_COLOR_ARG2 & 15;
        vec4 _15084;
        if (_15087 == 0)
        {
            _15084 = _5483;
        }
        else
        {
            if (_15087 == 2)
            {
                _15084 = _5490;
            }
            else
            {
                if (_15087 == 3)
                {
                    _15084 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15084 = _14676;
                }
            }
        }
        vec4 _15101;
        if (S2_COLOR_OP == 2)
        {
            _15101 = _15067;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15101 = _15084;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15101 = _15067 * _15084;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15101 = (_15067 * _15084) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15101 = _15067 + _15084;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15101 = mix(_15084, _15067, vec4(_5490.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15101 = mix(_15084, _15067, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15101 = mix(_15084, _15067, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _15101 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15153 = S2_ALPHA_ARG1 & 15;
        vec4 _15150;
        if (_15153 == 0)
        {
            _15150 = _5483;
        }
        else
        {
            if (_15153 == 2)
            {
                _15150 = _5490;
            }
            else
            {
                if (_15153 == 3)
                {
                    _15150 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15150 = _14676;
                }
            }
        }
        int _15170 = S2_ALPHA_ARG2 & 15;
        vec4 _15167;
        if (_15170 == 0)
        {
            _15167 = _5483;
        }
        else
        {
            if (_15170 == 2)
            {
                _15167 = _5490;
            }
            else
            {
                if (_15170 == 3)
                {
                    _15167 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15167 = _14676;
                }
            }
        }
        vec4 _15184;
        if (S2_ALPHA_OP == 2)
        {
            _15184 = _15150;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15184 = _15167;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15184 = _15150 * _15167;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15184 = (_15150 * _15167) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15184 = _15150 + _15167;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15184 = mix(_15167, _15150, vec4(_5490.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15184 = mix(_15167, _15150, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15184 = mix(_15167, _15150, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _15184 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14676 = vec4(_15101.xyz, _15184.w);
    }
    if (STAGES > 3)
    {
        int _15247 = S3_COLOR_ARG1 & 15;
        vec4 _15244;
        if (_15247 == 0)
        {
            _15244 = _5483;
        }
        else
        {
            if (_15247 == 2)
            {
                _15244 = _5491;
            }
            else
            {
                if (_15247 == 3)
                {
                    _15244 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15244 = _14676;
                }
            }
        }
        int _15264 = S3_COLOR_ARG2 & 15;
        vec4 _15261;
        if (_15264 == 0)
        {
            _15261 = _5483;
        }
        else
        {
            if (_15264 == 2)
            {
                _15261 = _5491;
            }
            else
            {
                if (_15264 == 3)
                {
                    _15261 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15261 = _14676;
                }
            }
        }
        vec4 _15278;
        if (S3_COLOR_OP == 2)
        {
            _15278 = _15244;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15278 = _15261;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15278 = _15244 * _15261;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15278 = (_15244 * _15261) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15278 = _15244 + _15261;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15278 = mix(_15261, _15244, vec4(_5491.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15278 = mix(_15261, _15244, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15278 = mix(_15261, _15244, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _15278 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15330 = S3_ALPHA_ARG1 & 15;
        vec4 _15327;
        if (_15330 == 0)
        {
            _15327 = _5483;
        }
        else
        {
            if (_15330 == 2)
            {
                _15327 = _5491;
            }
            else
            {
                if (_15330 == 3)
                {
                    _15327 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15327 = _14676;
                }
            }
        }
        int _15347 = S3_ALPHA_ARG2 & 15;
        vec4 _15344;
        if (_15347 == 0)
        {
            _15344 = _5483;
        }
        else
        {
            if (_15347 == 2)
            {
                _15344 = _5491;
            }
            else
            {
                if (_15347 == 3)
                {
                    _15344 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15344 = _14676;
                }
            }
        }
        vec4 _15361;
        if (S3_ALPHA_OP == 2)
        {
            _15361 = _15327;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15361 = _15344;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15361 = _15327 * _15344;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15361 = (_15327 * _15344) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15361 = _15327 + _15344;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15361 = mix(_15344, _15327, vec4(_5491.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15361 = mix(_15344, _15327, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15361 = mix(_15344, _15327, vec4(_14676.w));
                                    }
                                    else
                                    {
                                        _15361 = _14676;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14676 = vec4(_15278.xyz, _15361.w);
    }
    vec4 _20263 = _14676;
    vec4 _20264 = _14676;
    vec4 _20265 = _14676;
    vec3 _20266 = _5492;
    if (lit)
    {
        vec4 _5681 = vec4(0.0, 0.0, 0.0, _5435);
        vec4 _15410;
        if (STAGES > 0)
        {
            int _15450 = S0_COLOR_ARG1 & 15;
            vec4 _15447;
            if (_15450 == 0)
            {
                _15447 = _5681;
            }
            else
            {
                if (_15450 == 2)
                {
                    _15447 = _5992;
                }
                else
                {
                    if (_15450 == 3)
                    {
                        _15447 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15447 = _5681;
                    }
                }
            }
            int _15467 = S0_COLOR_ARG2 & 15;
            vec4 _15464;
            if (_15467 == 0)
            {
                _15464 = _5681;
            }
            else
            {
                if (_15467 == 2)
                {
                    _15464 = _5992;
                }
                else
                {
                    if (_15467 == 3)
                    {
                        _15464 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15464 = _5681;
                    }
                }
            }
            vec4 _15481;
            if (S0_COLOR_OP == 2)
            {
                _15481 = _15447;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15481 = _15464;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15481 = _15447 * _15464;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15481 = (_15447 * _15464) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15481 = _15447 + _15464;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15481 = mix(_15464, _15447, vec4(_5992.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15481 = mix(_15464, _15447, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15481 = mix(_15464, _15447, vec4(_5435));
                                        }
                                        else
                                        {
                                            _15481 = _5681;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15533 = S0_ALPHA_ARG1 & 15;
            vec4 _15530;
            if (_15533 == 0)
            {
                _15530 = _5681;
            }
            else
            {
                if (_15533 == 2)
                {
                    _15530 = _5992;
                }
                else
                {
                    if (_15533 == 3)
                    {
                        _15530 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15530 = _5681;
                    }
                }
            }
            int _15550 = S0_ALPHA_ARG2 & 15;
            vec4 _15547;
            if (_15550 == 0)
            {
                _15547 = _5681;
            }
            else
            {
                if (_15550 == 2)
                {
                    _15547 = _5992;
                }
                else
                {
                    if (_15550 == 3)
                    {
                        _15547 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15547 = _5681;
                    }
                }
            }
            vec4 _15564;
            if (S0_ALPHA_OP == 2)
            {
                _15564 = _15530;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15564 = _15547;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15564 = _15530 * _15547;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15564 = (_15530 * _15547) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15564 = _15530 + _15547;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15564 = mix(_15547, _15530, vec4(_5992.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15564 = mix(_15547, _15530, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15564 = mix(_15547, _15530, vec4(_5435));
                                        }
                                        else
                                        {
                                            _15564 = _5681;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15410 = vec4(_15481.xyz, _15564.w);
        }
        else
        {
            _15410 = _5681;
        }
        if (STAGES > 1)
        {
            int _15627 = S1_COLOR_ARG1 & 15;
            vec4 _15624;
            if (_15627 == 0)
            {
                _15624 = _5681;
            }
            else
            {
                if (_15627 == 2)
                {
                    _15624 = _5489;
                }
                else
                {
                    if (_15627 == 3)
                    {
                        _15624 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15624 = _15410;
                    }
                }
            }
            int _15644 = S1_COLOR_ARG2 & 15;
            vec4 _15641;
            if (_15644 == 0)
            {
                _15641 = _5681;
            }
            else
            {
                if (_15644 == 2)
                {
                    _15641 = _5489;
                }
                else
                {
                    if (_15644 == 3)
                    {
                        _15641 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15641 = _15410;
                    }
                }
            }
            vec4 _15658;
            if (S1_COLOR_OP == 2)
            {
                _15658 = _15624;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15658 = _15641;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15658 = _15624 * _15641;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15658 = (_15624 * _15641) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15658 = _15624 + _15641;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15658 = mix(_15641, _15624, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15658 = mix(_15641, _15624, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15658 = mix(_15641, _15624, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _15658 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15710 = S1_ALPHA_ARG1 & 15;
            vec4 _15707;
            if (_15710 == 0)
            {
                _15707 = _5681;
            }
            else
            {
                if (_15710 == 2)
                {
                    _15707 = _5489;
                }
                else
                {
                    if (_15710 == 3)
                    {
                        _15707 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15707 = _15410;
                    }
                }
            }
            int _15727 = S1_ALPHA_ARG2 & 15;
            vec4 _15724;
            if (_15727 == 0)
            {
                _15724 = _5681;
            }
            else
            {
                if (_15727 == 2)
                {
                    _15724 = _5489;
                }
                else
                {
                    if (_15727 == 3)
                    {
                        _15724 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15724 = _15410;
                    }
                }
            }
            vec4 _15741;
            if (S1_ALPHA_OP == 2)
            {
                _15741 = _15707;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15741 = _15724;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15741 = _15707 * _15724;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15741 = (_15707 * _15724) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15741 = _15707 + _15724;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15741 = mix(_15724, _15707, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15741 = mix(_15724, _15707, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15741 = mix(_15724, _15707, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _15741 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15410 = vec4(_15658.xyz, _15741.w);
        }
        if (STAGES > 2)
        {
            int _15804 = S2_COLOR_ARG1 & 15;
            vec4 _15801;
            if (_15804 == 0)
            {
                _15801 = _5681;
            }
            else
            {
                if (_15804 == 2)
                {
                    _15801 = _5490;
                }
                else
                {
                    if (_15804 == 3)
                    {
                        _15801 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15801 = _15410;
                    }
                }
            }
            int _15821 = S2_COLOR_ARG2 & 15;
            vec4 _15818;
            if (_15821 == 0)
            {
                _15818 = _5681;
            }
            else
            {
                if (_15821 == 2)
                {
                    _15818 = _5490;
                }
                else
                {
                    if (_15821 == 3)
                    {
                        _15818 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15818 = _15410;
                    }
                }
            }
            vec4 _15835;
            if (S2_COLOR_OP == 2)
            {
                _15835 = _15801;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15835 = _15818;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15835 = _15801 * _15818;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15835 = (_15801 * _15818) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15835 = _15801 + _15818;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15835 = mix(_15818, _15801, vec4(_5490.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15835 = mix(_15818, _15801, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15835 = mix(_15818, _15801, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _15835 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15887 = S2_ALPHA_ARG1 & 15;
            vec4 _15884;
            if (_15887 == 0)
            {
                _15884 = _5681;
            }
            else
            {
                if (_15887 == 2)
                {
                    _15884 = _5490;
                }
                else
                {
                    if (_15887 == 3)
                    {
                        _15884 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15884 = _15410;
                    }
                }
            }
            int _15904 = S2_ALPHA_ARG2 & 15;
            vec4 _15901;
            if (_15904 == 0)
            {
                _15901 = _5681;
            }
            else
            {
                if (_15904 == 2)
                {
                    _15901 = _5490;
                }
                else
                {
                    if (_15904 == 3)
                    {
                        _15901 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15901 = _15410;
                    }
                }
            }
            vec4 _15918;
            if (S2_ALPHA_OP == 2)
            {
                _15918 = _15884;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15918 = _15901;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15918 = _15884 * _15901;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15918 = (_15884 * _15901) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15918 = _15884 + _15901;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15918 = mix(_15901, _15884, vec4(_5490.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15918 = mix(_15901, _15884, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15918 = mix(_15901, _15884, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _15918 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15410 = vec4(_15835.xyz, _15918.w);
        }
        if (STAGES > 3)
        {
            int _15981 = S3_COLOR_ARG1 & 15;
            vec4 _15978;
            if (_15981 == 0)
            {
                _15978 = _5681;
            }
            else
            {
                if (_15981 == 2)
                {
                    _15978 = _5491;
                }
                else
                {
                    if (_15981 == 3)
                    {
                        _15978 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15978 = _15410;
                    }
                }
            }
            int _15998 = S3_COLOR_ARG2 & 15;
            vec4 _15995;
            if (_15998 == 0)
            {
                _15995 = _5681;
            }
            else
            {
                if (_15998 == 2)
                {
                    _15995 = _5491;
                }
                else
                {
                    if (_15998 == 3)
                    {
                        _15995 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15995 = _15410;
                    }
                }
            }
            vec4 _16012;
            if (S3_COLOR_OP == 2)
            {
                _16012 = _15978;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16012 = _15995;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16012 = _15978 * _15995;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16012 = (_15978 * _15995) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16012 = _15978 + _15995;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16012 = mix(_15995, _15978, vec4(_5491.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16012 = mix(_15995, _15978, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16012 = mix(_15995, _15978, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _16012 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16064 = S3_ALPHA_ARG1 & 15;
            vec4 _16061;
            if (_16064 == 0)
            {
                _16061 = _5681;
            }
            else
            {
                if (_16064 == 2)
                {
                    _16061 = _5491;
                }
                else
                {
                    if (_16064 == 3)
                    {
                        _16061 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16061 = _15410;
                    }
                }
            }
            int _16081 = S3_ALPHA_ARG2 & 15;
            vec4 _16078;
            if (_16081 == 0)
            {
                _16078 = _5681;
            }
            else
            {
                if (_16081 == 2)
                {
                    _16078 = _5491;
                }
                else
                {
                    if (_16081 == 3)
                    {
                        _16078 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16078 = _15410;
                    }
                }
            }
            vec4 _16095;
            if (S3_ALPHA_OP == 2)
            {
                _16095 = _16061;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16095 = _16078;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16095 = _16061 * _16078;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16095 = (_16061 * _16078) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16095 = _16061 + _16078;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16095 = mix(_16078, _16061, vec4(_5491.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16095 = mix(_16078, _16061, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16095 = mix(_16078, _16061, vec4(_15410.w));
                                        }
                                        else
                                        {
                                            _16095 = _15410;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15410 = vec4(_16012.xyz, _16095.w);
        }
        _20264 = _15410;
        vec4 _16145;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16145 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5435);
                break;
            }
            _16145 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5435);
            break;
        } while(false);
        vec4 _16189;
        if (STAGES > 0)
        {
            int _16229 = S0_COLOR_ARG1 & 15;
            vec4 _16226;
            if (_16229 == 0)
            {
                _16226 = _16145;
            }
            else
            {
                if (_16229 == 2)
                {
                    _16226 = _5992;
                }
                else
                {
                    if (_16229 == 3)
                    {
                        _16226 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16226 = _16145;
                    }
                }
            }
            int _16246 = S0_COLOR_ARG2 & 15;
            vec4 _16243;
            if (_16246 == 0)
            {
                _16243 = _16145;
            }
            else
            {
                if (_16246 == 2)
                {
                    _16243 = _5992;
                }
                else
                {
                    if (_16246 == 3)
                    {
                        _16243 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16243 = _16145;
                    }
                }
            }
            vec4 _16260;
            if (S0_COLOR_OP == 2)
            {
                _16260 = _16226;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16260 = _16243;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16260 = _16226 * _16243;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16260 = (_16226 * _16243) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16260 = _16226 + _16243;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16260 = mix(_16243, _16226, vec4(_5992.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16260 = mix(_16243, _16226, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16260 = mix(_16243, _16226, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16260 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16312 = S0_ALPHA_ARG1 & 15;
            vec4 _16309;
            if (_16312 == 0)
            {
                _16309 = _16145;
            }
            else
            {
                if (_16312 == 2)
                {
                    _16309 = _5992;
                }
                else
                {
                    if (_16312 == 3)
                    {
                        _16309 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16309 = _16145;
                    }
                }
            }
            int _16329 = S0_ALPHA_ARG2 & 15;
            vec4 _16326;
            if (_16329 == 0)
            {
                _16326 = _16145;
            }
            else
            {
                if (_16329 == 2)
                {
                    _16326 = _5992;
                }
                else
                {
                    if (_16329 == 3)
                    {
                        _16326 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16326 = _16145;
                    }
                }
            }
            vec4 _16343;
            if (S0_ALPHA_OP == 2)
            {
                _16343 = _16309;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16343 = _16326;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16343 = _16309 * _16326;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16343 = (_16309 * _16326) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16343 = _16309 + _16326;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16343 = mix(_16326, _16309, vec4(_5992.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16343 = mix(_16326, _16309, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16343 = mix(_16326, _16309, vec4(_16145.w));
                                        }
                                        else
                                        {
                                            _16343 = _16145;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16189 = vec4(_16260.xyz, _16343.w);
        }
        else
        {
            _16189 = _16145;
        }
        if (STAGES > 1)
        {
            int _16406 = S1_COLOR_ARG1 & 15;
            vec4 _16403;
            if (_16406 == 0)
            {
                _16403 = _16145;
            }
            else
            {
                if (_16406 == 2)
                {
                    _16403 = _5489;
                }
                else
                {
                    if (_16406 == 3)
                    {
                        _16403 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16403 = _16189;
                    }
                }
            }
            int _16423 = S1_COLOR_ARG2 & 15;
            vec4 _16420;
            if (_16423 == 0)
            {
                _16420 = _16145;
            }
            else
            {
                if (_16423 == 2)
                {
                    _16420 = _5489;
                }
                else
                {
                    if (_16423 == 3)
                    {
                        _16420 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16420 = _16189;
                    }
                }
            }
            vec4 _16437;
            if (S1_COLOR_OP == 2)
            {
                _16437 = _16403;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16437 = _16420;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16437 = _16403 * _16420;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16437 = (_16403 * _16420) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16437 = _16403 + _16420;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16437 = mix(_16420, _16403, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16437 = mix(_16420, _16403, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16437 = mix(_16420, _16403, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16437 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16489 = S1_ALPHA_ARG1 & 15;
            vec4 _16486;
            if (_16489 == 0)
            {
                _16486 = _16145;
            }
            else
            {
                if (_16489 == 2)
                {
                    _16486 = _5489;
                }
                else
                {
                    if (_16489 == 3)
                    {
                        _16486 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16486 = _16189;
                    }
                }
            }
            int _16506 = S1_ALPHA_ARG2 & 15;
            vec4 _16503;
            if (_16506 == 0)
            {
                _16503 = _16145;
            }
            else
            {
                if (_16506 == 2)
                {
                    _16503 = _5489;
                }
                else
                {
                    if (_16506 == 3)
                    {
                        _16503 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16503 = _16189;
                    }
                }
            }
            vec4 _16520;
            if (S1_ALPHA_OP == 2)
            {
                _16520 = _16486;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16520 = _16503;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16520 = _16486 * _16503;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16520 = (_16486 * _16503) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16520 = _16486 + _16503;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16520 = mix(_16503, _16486, vec4(_5489.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16520 = mix(_16503, _16486, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16520 = mix(_16503, _16486, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16520 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16189 = vec4(_16437.xyz, _16520.w);
        }
        if (STAGES > 2)
        {
            int _16583 = S2_COLOR_ARG1 & 15;
            vec4 _16580;
            if (_16583 == 0)
            {
                _16580 = _16145;
            }
            else
            {
                if (_16583 == 2)
                {
                    _16580 = _5490;
                }
                else
                {
                    if (_16583 == 3)
                    {
                        _16580 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16580 = _16189;
                    }
                }
            }
            int _16600 = S2_COLOR_ARG2 & 15;
            vec4 _16597;
            if (_16600 == 0)
            {
                _16597 = _16145;
            }
            else
            {
                if (_16600 == 2)
                {
                    _16597 = _5490;
                }
                else
                {
                    if (_16600 == 3)
                    {
                        _16597 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16597 = _16189;
                    }
                }
            }
            vec4 _16614;
            if (S2_COLOR_OP == 2)
            {
                _16614 = _16580;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16614 = _16597;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16614 = _16580 * _16597;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16614 = (_16580 * _16597) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16614 = _16580 + _16597;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16614 = mix(_16597, _16580, vec4(_5490.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16614 = mix(_16597, _16580, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16614 = mix(_16597, _16580, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16614 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16666 = S2_ALPHA_ARG1 & 15;
            vec4 _16663;
            if (_16666 == 0)
            {
                _16663 = _16145;
            }
            else
            {
                if (_16666 == 2)
                {
                    _16663 = _5490;
                }
                else
                {
                    if (_16666 == 3)
                    {
                        _16663 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16663 = _16189;
                    }
                }
            }
            int _16683 = S2_ALPHA_ARG2 & 15;
            vec4 _16680;
            if (_16683 == 0)
            {
                _16680 = _16145;
            }
            else
            {
                if (_16683 == 2)
                {
                    _16680 = _5490;
                }
                else
                {
                    if (_16683 == 3)
                    {
                        _16680 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16680 = _16189;
                    }
                }
            }
            vec4 _16697;
            if (S2_ALPHA_OP == 2)
            {
                _16697 = _16663;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16697 = _16680;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16697 = _16663 * _16680;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16697 = (_16663 * _16680) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16697 = _16663 + _16680;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16697 = mix(_16680, _16663, vec4(_5490.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16697 = mix(_16680, _16663, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16697 = mix(_16680, _16663, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16697 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16189 = vec4(_16614.xyz, _16697.w);
        }
        if (STAGES > 3)
        {
            int _16760 = S3_COLOR_ARG1 & 15;
            vec4 _16757;
            if (_16760 == 0)
            {
                _16757 = _16145;
            }
            else
            {
                if (_16760 == 2)
                {
                    _16757 = _5491;
                }
                else
                {
                    if (_16760 == 3)
                    {
                        _16757 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16757 = _16189;
                    }
                }
            }
            int _16777 = S3_COLOR_ARG2 & 15;
            vec4 _16774;
            if (_16777 == 0)
            {
                _16774 = _16145;
            }
            else
            {
                if (_16777 == 2)
                {
                    _16774 = _5491;
                }
                else
                {
                    if (_16777 == 3)
                    {
                        _16774 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16774 = _16189;
                    }
                }
            }
            vec4 _16791;
            if (S3_COLOR_OP == 2)
            {
                _16791 = _16757;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16791 = _16774;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16791 = _16757 * _16774;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16791 = (_16757 * _16774) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16791 = _16757 + _16774;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16791 = mix(_16774, _16757, vec4(_5491.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16791 = mix(_16774, _16757, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16791 = mix(_16774, _16757, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16791 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16843 = S3_ALPHA_ARG1 & 15;
            vec4 _16840;
            if (_16843 == 0)
            {
                _16840 = _16145;
            }
            else
            {
                if (_16843 == 2)
                {
                    _16840 = _5491;
                }
                else
                {
                    if (_16843 == 3)
                    {
                        _16840 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16840 = _16189;
                    }
                }
            }
            int _16860 = S3_ALPHA_ARG2 & 15;
            vec4 _16857;
            if (_16860 == 0)
            {
                _16857 = _16145;
            }
            else
            {
                if (_16860 == 2)
                {
                    _16857 = _5491;
                }
                else
                {
                    if (_16860 == 3)
                    {
                        _16857 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16857 = _16189;
                    }
                }
            }
            vec4 _16874;
            if (S3_ALPHA_OP == 2)
            {
                _16874 = _16840;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16874 = _16857;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16874 = _16840 * _16857;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16874 = (_16840 * _16857) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16874 = _16840 + _16857;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16874 = mix(_16857, _16840, vec4(_5491.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16874 = mix(_16857, _16840, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16874 = mix(_16857, _16840, vec4(_16189.w));
                                        }
                                        else
                                        {
                                            _16874 = _16189;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16189 = vec4(_16791.xyz, _16874.w);
        }
        _20265 = _16189;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20263.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20272 = _20263;
    vec4 _20273 = _20264;
    vec4 _20274 = _20265;
    vec3 _20275 = _20266;
    vec4 _16924;
    do
    {
        float _17084;
        if (vView.w != 0.0)
        {
            _17084 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17084 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17109 = clamp(_20272.xyz, vec3(0.0), vec3(1.0));
            vec3 _16947 = _17109 * clamp(_20272.w, 0.0, 1.0);
            vec3 _17115 = abs(_16947);
            vec3 _17117 = _17115 * vec3(0.077399380505084991455078125);
            vec3 _17122 = pow((_17115 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17110;
            if (_17115.x <= 0.040449999272823333740234375)
            {
                _17110 = _17117.x;
            }
            else
            {
                _17110 = _17122.x;
            }
            float _17111;
            if (_17115.y <= 0.040449999272823333740234375)
            {
                _17111 = _17117.y;
            }
            else
            {
                _17111 = _17122.y;
            }
            float _17112;
            if (_17115.z <= 0.040449999272823333740234375)
            {
                _17112 = _17117.z;
            }
            else
            {
                _17112 = _17122.z;
            }
            vec3 _17157 = abs(_17109);
            vec3 _17159 = _17157 * vec3(0.077399380505084991455078125);
            vec3 _17164 = pow((_17157 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17152;
            if (_17157.x <= 0.040449999272823333740234375)
            {
                _17152 = _17159.x;
            }
            else
            {
                _17152 = _17164.x;
            }
            float _17153;
            if (_17157.y <= 0.040449999272823333740234375)
            {
                _17153 = _17159.y;
            }
            else
            {
                _17153 = _17164.y;
            }
            float _17154;
            if (_17157.z <= 0.040449999272823333740234375)
            {
                _17154 = _17159.z;
            }
            else
            {
                _17154 = _17164.z;
            }
            _16924 = vec4(min((vec3(ivec3(sign(_16947))) * vec3(_17110, _17111, _17112)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17109))) * vec3(_17152, _17153, _17154)) * _17084, 1.0);
            break;
        }
        vec3 _17196 = clamp(_20272.xyz, vec3(0.0), vec3(1.0));
        vec3 _17202 = abs(_17196);
        vec3 _17204 = _17202 * vec3(0.077399380505084991455078125);
        vec3 _17209 = pow((_17202 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17197;
        if (_17202.x <= 0.040449999272823333740234375)
        {
            _17197 = _17204.x;
        }
        else
        {
            _17197 = _17209.x;
        }
        float _17198;
        if (_17202.y <= 0.040449999272823333740234375)
        {
            _17198 = _17204.y;
        }
        else
        {
            _17198 = _17209.y;
        }
        float _17199;
        if (_17202.z <= 0.040449999272823333740234375)
        {
            _17199 = _17204.z;
        }
        else
        {
            _17199 = _17209.z;
        }
        vec3 _17238 = vec3(ivec3(sign(_17196))) * vec3(_17197, _17198, _17199);
        vec3 _16925;
        vec3 _16926;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17241 = clamp(_20273.xyz, vec3(0.0), vec3(1.0));
            vec3 _17247 = abs(_17241);
            vec3 _17249 = _17247 * vec3(0.077399380505084991455078125);
            vec3 _17254 = pow((_17247 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17242;
            if (_17247.x <= 0.040449999272823333740234375)
            {
                _17242 = _17249.x;
            }
            else
            {
                _17242 = _17254.x;
            }
            float _17243;
            if (_17247.y <= 0.040449999272823333740234375)
            {
                _17243 = _17249.y;
            }
            else
            {
                _17243 = _17254.y;
            }
            float _17244;
            if (_17247.z <= 0.040449999272823333740234375)
            {
                _17244 = _17249.z;
            }
            else
            {
                _17244 = _17254.z;
            }
            vec3 _17283 = vec3(ivec3(sign(_17241))) * vec3(_17242, _17243, _17244);
            vec3 _16976 = normalize(-vView.xyz);
            float _16980 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16927 = vec3(0.0);
            vec3 _16928 = vec3(0.0);
            float _16929 = 1.0;
            int _16930 = 0;
            vec3 _17286 = clamp(_20274.xyz, vec3(0.0), vec3(1.0));
            vec3 _17292 = abs(_17286);
            vec3 _17294 = _17292 * vec3(0.077399380505084991455078125);
            vec3 _17299 = pow((_17292 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17287;
            if (_17292.x <= 0.040449999272823333740234375)
            {
                _17287 = _17294.x;
            }
            else
            {
                _17287 = _17299.x;
            }
            float _17288;
            if (_17292.y <= 0.040449999272823333740234375)
            {
                _17288 = _17294.y;
            }
            else
            {
                _17288 = _17299.y;
            }
            float _17289;
            if (_17292.z <= 0.040449999272823333740234375)
            {
                _17289 = _17294.z;
            }
            else
            {
                _17289 = _17299.z;
            }
            vec3 _17328 = vec3(ivec3(sign(_17286))) * vec3(_17287, _17288, _17289);
            float _16931;
            float _17343;
            bool _17347;
            float _17348;
            float _17498;
            bool _17499;
            float _17528;
            bool _17541;
            bool _17543;
            float _17544;
            float _17636;
            bool _17655;
            int _17656;
            float _17657;
            float _17742;
            bool _17743;
            float _17787;
            bool _17788;
            float _17817;
            bool _17858;
            int _17859;
            float _17860;
            float _17945;
            bool _17946;
            float _17990;
            bool _17991;
            float _18020;
            float _18062;
            float _18079;
            bool _18080;
            float _18180;
            float _18202;
            float _18224;
            float _18246;
            float _18268;
            vec4 _18289;
            vec4 _18290;
            vec4 _18291;
            vec4 _18292;
            float _18491;
            float _18565;
            float _18587;
            float _18609;
            float _18626;
            bool _18627;
            float _18727;
            float _18749;
            float _18771;
            float _18793;
            float _18815;
            vec4 _18836;
            vec4 _18837;
            vec4 _18838;
            vec4 _18839;
            float _19038;
            float _19112;
            float _19134;
            float _19156;
            float _19157;
            float _19158;
            vec3 _19159;
            vec2 _19408;
            float _19409;
            int _19410;
            float _19411;
            float _19412;
            vec2 _19435;
            float _19436;
            int _19437;
            float _19438;
            float _19439;
            vec4 _20285;
            float _20286;
            float _20287;
            vec4 _20306;
            float _20307;
            float _20308;
            for (;;)
            {
                if (!(_16930 < 10))
                {
                    break;
                }
                if (_16930 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16930].shadow.x > 0.5)
                {
                    do
                    {
                        int _17356 = int(SceneLights_1.gObjectLights.data[_16930].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16930].shadow.y <= 0.0)
                        {
                            _17343 = 1.0;
                            break;
                        }
                        float _17346 = 0.0;
                        if (_17356 == 16)
                        {
                            _17540 = false;
                            do
                            {
                                int _17552 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17346 = 0.0;
                                int _17542 = 0;
                                for (;;)
                                {
                                    bool _17560_ladder_break = false;
                                    do
                                    {
                                        if (!(_17542 < 4))
                                        {
                                            _17560_ladder_break = true;
                                            break;
                                        }
                                        if (_17542 >= _17552)
                                        {
                                            _17560_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17636 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17542].xyz);
                                        }
                                        else
                                        {
                                            _17636 = vView.z;
                                        }
                                        if (_17636 > DeferredShadows_1.gCascadeSplit[_17542])
                                        {
                                            _17543 = true;
                                        }
                                        else
                                        {
                                            int _17664 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17743 = true;
                                                }
                                                else
                                                {
                                                    _17743 = DeferredShadows_1.gCascadeTexel[_17542] <= 0.0;
                                                }
                                                if (_17743)
                                                {
                                                    _17742 = 1.0;
                                                    break;
                                                }
                                                _17742 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17542]);
                                                break;
                                            } while(false);
                                            if (_17664 >= 3)
                                            {
                                                _17655 = _17664 <= 5;
                                            }
                                            else
                                            {
                                                _17655 = false;
                                            }
                                            if (_17655)
                                            {
                                                _17656 = clamp(int(floor((((float(3 + (2 * (_17664 - 3))) * _17742) - 1.0) * 0.5) + 0.5)), 1, _17664 + (-2)) + 2;
                                                _17657 = 1.0;
                                            }
                                            else
                                            {
                                                _17656 = _17664;
                                                _17657 = _17742;
                                            }
                                            do
                                            {
                                                if (_17656 == 1)
                                                {
                                                    _17787 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17656 == 2)
                                                {
                                                    _17788 = true;
                                                }
                                                else
                                                {
                                                    _17788 = _17656 == 6;
                                                }
                                                if (_17788)
                                                {
                                                    _17787 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17656 >= 3)
                                                {
                                                    _17788 = _17656 <= 5;
                                                }
                                                else
                                                {
                                                    _17788 = false;
                                                }
                                                if (_17788)
                                                {
                                                    _17787 = float(_17656 - 3) + 1.5;
                                                    break;
                                                }
                                                _17787 = 0.0;
                                                break;
                                            } while(false);
                                            float _17680 = _17657;
                                            float _17681 = _17787 * _17680;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17817 = max(1.0, _17681);
                                            }
                                            else
                                            {
                                                _17817 = 1.0;
                                            }
                                            vec3 _17689 = vView.xyz + (_5399 * ((SceneLights_1.gObjectLights.data[_16930].shadow.z * _17817) * DeferredShadows_1.gCascadeTexel[_17542]));
                                            int _17831 = _17542 * 4;
                                            vec3 _17857 = (((DeferredShadows_1.gCascadeMatrix.data[_17831].xyz * _17689.x) + (DeferredShadows_1.gCascadeMatrix.data[_17831 + 1].xyz * _17689.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17831 + 2].xyz * _17689.z)) + DeferredShadows_1.gCascadeMatrix.data[_17831 + 3].xyz;
                                            float _17695 = (_17681 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17696 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17698 = 1.0 - _17696;
                                            float _17701 = _17857.z;
                                            _20285 = vec4(_17696, _17696, _17698, _17698);
                                            _20286 = float(_17542);
                                            _20287 = _17701;
                                            _19408 = _17857.xy;
                                            _19409 = DeferredShadows_1.gCascadeParams.z * _17657;
                                            _19410 = _17656;
                                            _19411 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17701 >= 1.0)
                                            {
                                                _17657 = 1.0;
                                            }
                                            else
                                            {
                                                _17657 = -1.0;
                                            }
                                            _19412 = _17657;
                                            float _17719 = _17857.x;
                                            if (_17719 < _17695)
                                            {
                                                _17655 = true;
                                            }
                                            else
                                            {
                                                _17655 = _17857.y < _17695;
                                            }
                                            if (_17655)
                                            {
                                                _17655 = true;
                                            }
                                            else
                                            {
                                                _17655 = _17719 > (1.0 - _17695);
                                            }
                                            if (_17655)
                                            {
                                                _17655 = true;
                                            }
                                            else
                                            {
                                                _17655 = _17857.y > (1.0 - _17695);
                                            }
                                            _17543 = !(!_17655);
                                        }
                                        if (_17543)
                                        {
                                            break;
                                        }
                                        _20306 = _20285;
                                        _20307 = _20286;
                                        _20308 = _20287;
                                        _19435 = _19408;
                                        _19436 = _19409;
                                        _19437 = _19410;
                                        _19438 = _19411;
                                        _19439 = _19412;
                                        if (_17542 > 0)
                                        {
                                            _17544 = DeferredShadows_1.gCascadeSplit[_17542 - 1];
                                        }
                                        else
                                        {
                                            _17544 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17601 = (DeferredShadows_1.gCascadeSplit[_17542] - _17544) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17601 > 0.0)
                                        {
                                            _17544 = clamp((_17636 - (DeferredShadows_1.gCascadeSplit[_17542] - _17601)) / _17601, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17544 = 0.0;
                                        }
                                        _17346 = _17544;
                                        if (_17544 > 0.0)
                                        {
                                            if ((_17542 + 1) >= _17552)
                                            {
                                                _19439 = 1.0;
                                            }
                                            else
                                            {
                                                int _17618 = _17542 + 1;
                                                int _17867 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17946 = true;
                                                    }
                                                    else
                                                    {
                                                        _17946 = DeferredShadows_1.gCascadeTexel[_17618] <= 0.0;
                                                    }
                                                    if (_17946)
                                                    {
                                                        _17945 = 1.0;
                                                        break;
                                                    }
                                                    _17945 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17618]);
                                                    break;
                                                } while(false);
                                                if (_17867 >= 3)
                                                {
                                                    _17858 = _17867 <= 5;
                                                }
                                                else
                                                {
                                                    _17858 = false;
                                                }
                                                if (_17858)
                                                {
                                                    _17859 = clamp(int(floor((((float(3 + (2 * (_17867 - 3))) * _17945) - 1.0) * 0.5) + 0.5)), 1, _17867 + (-2)) + 2;
                                                    _17860 = 1.0;
                                                }
                                                else
                                                {
                                                    _17859 = _17867;
                                                    _17860 = _17945;
                                                }
                                                do
                                                {
                                                    if (_17859 == 1)
                                                    {
                                                        _17990 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17859 == 2)
                                                    {
                                                        _17991 = true;
                                                    }
                                                    else
                                                    {
                                                        _17991 = _17859 == 6;
                                                    }
                                                    if (_17991)
                                                    {
                                                        _17990 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17859 >= 3)
                                                    {
                                                        _17991 = _17859 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17991 = false;
                                                    }
                                                    if (_17991)
                                                    {
                                                        _17990 = float(_17859 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17990 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17883 = _17860;
                                                float _17884 = _17990 * _17883;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18020 = max(1.0, _17884);
                                                }
                                                else
                                                {
                                                    _18020 = 1.0;
                                                }
                                                vec3 _17892 = vView.xyz + (_5399 * ((SceneLights_1.gObjectLights.data[_16930].shadow.z * _18020) * DeferredShadows_1.gCascadeTexel[_17618]));
                                                int _18034 = _17618 * 4;
                                                vec3 _18060 = (((DeferredShadows_1.gCascadeMatrix.data[_18034].xyz * _17892.x) + (DeferredShadows_1.gCascadeMatrix.data[_18034 + 1].xyz * _17892.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18034 + 2].xyz * _17892.z)) + DeferredShadows_1.gCascadeMatrix.data[_18034 + 3].xyz;
                                                float _17898 = (_17884 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17899 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17901 = 1.0 - _17899;
                                                float _17904 = _18060.z;
                                                _20306 = vec4(_17899, _17899, _17901, _17901);
                                                _20307 = float(_17618);
                                                _20308 = _17904;
                                                _19435 = _18060.xy;
                                                _19436 = DeferredShadows_1.gCascadeParams.z * _17860;
                                                _19437 = _17859;
                                                _19438 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17904 >= 1.0)
                                                {
                                                    _17860 = 1.0;
                                                }
                                                else
                                                {
                                                    _17860 = -1.0;
                                                }
                                                _19439 = _17860;
                                                float _17922 = _18060.x;
                                                if (_17922 < _17898)
                                                {
                                                    _17858 = true;
                                                }
                                                else
                                                {
                                                    _17858 = _18060.y < _17898;
                                                }
                                                if (_17858)
                                                {
                                                    _17858 = true;
                                                }
                                                else
                                                {
                                                    _17858 = _17922 > (1.0 - _17898);
                                                }
                                                if (_17858)
                                                {
                                                    _17858 = true;
                                                }
                                                else
                                                {
                                                    _17858 = _18060.y > (1.0 - _17898);
                                                }
                                                if (!(!_17858))
                                                {
                                                    _17346 = 0.0;
                                                }
                                            }
                                        }
                                        _17540 = true;
                                        _17541 = true;
                                        _17560_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17560_ladder_break)
                                    {
                                        break;
                                    }
                                    _17542++;
                                    continue;
                                }
                                if (_17540)
                                {
                                    break;
                                }
                                _17540 = true;
                                _17541 = false;
                                break;
                            } while(false);
                            if (!_17541)
                            {
                                _17343 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17356 < 0)
                            {
                                _17347 = true;
                            }
                            else
                            {
                                _17347 = _17356 >= 16;
                            }
                            if (_17347)
                            {
                                _17343 = 1.0;
                                break;
                            }
                            int _17375 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17375 == 1)
                                {
                                    _17498 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17375 == 2)
                                {
                                    _17499 = true;
                                }
                                else
                                {
                                    _17499 = _17375 == 6;
                                }
                                if (_17499)
                                {
                                    _17498 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17375 >= 3)
                                {
                                    _17499 = _17375 <= 5;
                                }
                                else
                                {
                                    _17499 = false;
                                }
                                if (_17499)
                                {
                                    _17498 = float(_17375 - 3) + 1.5;
                                    break;
                                }
                                _17498 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17528 = max(1.0, _17498);
                            }
                            else
                            {
                                _17528 = 1.0;
                            }
                            vec3 _17388 = vView.xyz + (_5399 * ((SceneLights_1.gObjectLights.data[_16930].shadow.z * _17528) * length(SceneLights_1.gObjectLights.data[_16930].position.xyz - vView.xyz)));
                            int _17389 = _17356 * 4;
                            vec4 _17411 = (((DeferredShadows_1.gShadowMatrix.data[_17389] * _17388.x) + (DeferredShadows_1.gShadowMatrix.data[_17389 + 1] * _17388.y)) + (DeferredShadows_1.gShadowMatrix.data[_17389 + 2] * _17388.z)) + DeferredShadows_1.gShadowMatrix.data[_17389 + 3];
                            float _17412 = _17411.w;
                            if (_17412 <= 0.0)
                            {
                                _17343 = 1.0;
                                break;
                            }
                            vec3 _17418 = _17411.xyz / vec3(_17412);
                            float _17423 = _17418.z;
                            if (_17423 >= 1.0)
                            {
                                _17347 = true;
                            }
                            else
                            {
                                _17347 = _17418.x < DeferredShadows_1.gShadowRect.data[_17356].x;
                            }
                            if (_17347)
                            {
                                _17347 = true;
                            }
                            else
                            {
                                _17347 = _17418.y < DeferredShadows_1.gShadowRect.data[_17356].y;
                            }
                            if (_17347)
                            {
                                _17347 = true;
                            }
                            else
                            {
                                _17347 = _17418.x > DeferredShadows_1.gShadowRect.data[_17356].z;
                            }
                            if (_17347)
                            {
                                _17347 = true;
                            }
                            else
                            {
                                _17347 = _17418.y > DeferredShadows_1.gShadowRect.data[_17356].w;
                            }
                            if (_17347)
                            {
                                _17343 = 1.0;
                                break;
                            }
                            float _17457 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17465 = vec4(DeferredShadows_1.gShadowRect.data[_17356].xy + vec2(_17457), DeferredShadows_1.gShadowRect.data[_17356].zw - vec2(_17457));
                            _20285 = _17465;
                            _20286 = -1.0;
                            _20287 = _17423;
                            vec2 _17468 = _17418.xy;
                            _19408 = _17468;
                            _19409 = DeferredShadows_1.gShadowParams.x;
                            _19410 = _17375;
                            _19411 = DeferredShadows_1.gShadowParams.z;
                            _19412 = -1.0;
                            _20306 = _17465;
                            _20307 = -1.0;
                            _20308 = _17423;
                            _19435 = _17468;
                            _19436 = DeferredShadows_1.gShadowParams.x;
                            _19437 = _17375;
                            _19438 = DeferredShadows_1.gShadowParams.z;
                            _19439 = -1.0;
                        }
                        do
                        {
                            if (_19412 >= 0.0)
                            {
                                _18062 = _19412;
                                break;
                            }
                            do
                            {
                                if (_19410 == 1)
                                {
                                    float _18089 = _19411 * _19409;
                                    float _18090 = _18089 * 0.5;
                                    float _18091 = _18089 * (-0.5);
                                    do
                                    {
                                        vec2 _18187 = clamp(_19408 + vec2(_18091), _20285.xy, _20285.zw);
                                        if (_20286 < 0.0)
                                        {
                                            _18180 = texture(tex8, vec3(_18187, _20287));
                                            break;
                                        }
                                        _18180 = texture(tex9, vec4(vec3(_18187, _20286), _20287));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18209 = clamp(_19408 + vec2(_18090, _18091), _20285.xy, _20285.zw);
                                        if (_20286 < 0.0)
                                        {
                                            _18202 = texture(tex8, vec3(_18209, _20287));
                                            break;
                                        }
                                        _18202 = texture(tex9, vec4(vec3(_18209, _20286), _20287));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18231 = clamp(_19408 + vec2(_18091, _18090), _20285.xy, _20285.zw);
                                        if (_20286 < 0.0)
                                        {
                                            _18224 = texture(tex8, vec3(_18231, _20287));
                                            break;
                                        }
                                        _18224 = texture(tex9, vec4(vec3(_18231, _20286), _20287));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18253 = clamp(_19408 + vec2(_18090), _20285.xy, _20285.zw);
                                        if (_20286 < 0.0)
                                        {
                                            _18246 = texture(tex8, vec3(_18253, _20287));
                                            break;
                                        }
                                        _18246 = texture(tex9, vec4(vec3(_18253, _20286), _20287));
                                        break;
                                    } while(false);
                                    _18079 = (((_18180 + _18202) + _18224) + _18246) * 0.25;
                                    break;
                                }
                                if (_19410 == 2)
                                {
                                    int _18081 = -1;
                                    float _18082 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18081 <= 1))
                                        {
                                            break;
                                        }
                                        int _18083 = -1;
                                        for (;;)
                                        {
                                            if (!(_18083 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18275 = clamp(_19408 + (vec2(float(_18083), float(_18081)) * (_19411 * _19409)), _20285.xy, _20285.zw);
                                                if (_20286 < 0.0)
                                                {
                                                    _18268 = texture(tex8, vec3(_18275, _20287));
                                                    break;
                                                }
                                                _18268 = texture(tex9, vec4(vec3(_18275, _20286), _20287));
                                                break;
                                            } while(false);
                                            _18083++;
                                            _18082 += _18268;
                                            continue;
                                        }
                                        _18081++;
                                        continue;
                                    }
                                    _18079 = _18082 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19410 >= 3)
                                {
                                    _18080 = _19410 <= 5;
                                }
                                else
                                {
                                    _18080 = false;
                                }
                                if (_18080)
                                {
                                    int _18162 = 3 + (2 * (_19410 - 3));
                                    vec2 _18301 = (_19408 / vec2(_19409)) + vec2(0.5);
                                    vec2 _18302 = floor(_18301);
                                    vec2 _18303 = _18301 - _18302;
                                    vec2 _18306 = (_18302 - vec2(0.5)) * _19409;
                                    float _18307 = _18303.x;
                                    if (_18162 == 3)
                                    {
                                        float _18422 = 2.0 * _18307;
                                        float _18423 = 3.0 - _18422;
                                        float _18424 = 1.0 + _18422;
                                        _18289 = vec4(_18423, _18424, 0.0, 0.0);
                                        _18290 = vec4(((2.0 - _18307) / _18423) - 1.0, (_18307 / _18424) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18162 == 5)
                                        {
                                            float _18407 = 3.0 * _18307;
                                            float _18408 = 4.0 - _18407;
                                            float _18409 = 1.0 + _18407;
                                            _18289 = vec4(_18408, 7.0, _18409, 0.0);
                                            _18290 = vec4(((3.0 - (2.0 * _18307)) / _18408) - 2.0, (3.0 + _18307) * 0.14285714924335479736328125, (_18307 / _18409) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18381 = 5.0 * _18307;
                                            float _18382 = _18381 - 6.0;
                                            float _18383 = 11.0 * _18307;
                                            float _18384 = _18383 - 28.0;
                                            float _18386 = (-17.0) - _18383;
                                            float _18388 = (-1.0) - _18381;
                                            _18289 = vec4(_18382, _18384, _18386, _18388);
                                            float _18390 = 4.0 * _18307;
                                            _18290 = vec4(((_18390 - 5.0) / _18382) - 3.0, ((_18390 - 16.0) / _18384) - 1.0, (((-5.0) - (7.0 * _18307)) / _18386) + 1.0, ((-_18307) / _18388) + 3.0);
                                        }
                                    }
                                    float _18309 = _18303.y;
                                    if (_18162 == 3)
                                    {
                                        float _18479 = 2.0 * _18309;
                                        float _18480 = 3.0 - _18479;
                                        float _18481 = 1.0 + _18479;
                                        _18291 = vec4(_18480, _18481, 0.0, 0.0);
                                        _18292 = vec4(((2.0 - _18309) / _18480) - 1.0, (_18309 / _18481) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18162 == 5)
                                        {
                                            float _18464 = 3.0 * _18309;
                                            float _18465 = 4.0 - _18464;
                                            float _18466 = 1.0 + _18464;
                                            _18291 = vec4(_18465, 7.0, _18466, 0.0);
                                            _18292 = vec4(((3.0 - (2.0 * _18309)) / _18465) - 2.0, (3.0 + _18309) * 0.14285714924335479736328125, (_18309 / _18466) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18438 = 5.0 * _18309;
                                            float _18439 = _18438 - 6.0;
                                            float _18440 = 11.0 * _18309;
                                            float _18441 = _18440 - 28.0;
                                            float _18443 = (-17.0) - _18440;
                                            float _18445 = (-1.0) - _18438;
                                            _18291 = vec4(_18439, _18441, _18443, _18445);
                                            float _18447 = 4.0 * _18309;
                                            _18292 = vec4(((_18447 - 5.0) / _18439) - 3.0, ((_18447 - 16.0) / _18441) - 1.0, (((-5.0) - (7.0 * _18309)) / _18443) + 1.0, ((-_18309) / _18445) + 3.0);
                                        }
                                    }
                                    int _18312 = (_18162 / 2) + 1;
                                    int _18293 = 0;
                                    float _18294 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18293 < 4))
                                        {
                                            break;
                                        }
                                        if (_18293 >= _18312)
                                        {
                                            break;
                                        }
                                        int _18295 = 0;
                                        for (;;)
                                        {
                                            if (!(_18295 < 4))
                                            {
                                                break;
                                            }
                                            if (_18295 >= _18312)
                                            {
                                                break;
                                            }
                                            int _18337 = _18295;
                                            do
                                            {
                                                vec2 _18498 = clamp(_18306 + (vec2(_18290[_18337], _18292[_18293]) * _19409), _20285.xy, _20285.zw);
                                                if (_20286 < 0.0)
                                                {
                                                    _18491 = texture(tex8, vec3(_18498, _20287));
                                                    break;
                                                }
                                                _18491 = texture(tex9, vec4(vec3(_18498, _20286), _20287));
                                                break;
                                            } while(false);
                                            _18295++;
                                            _18294 += ((_18289[_18337] * _18291[_18293]) * _18491);
                                            continue;
                                        }
                                        _18293++;
                                        continue;
                                    }
                                    _18079 = _18294 / (dot(_18289, vec4(1.0)) * dot(_18291, vec4(1.0)));
                                    break;
                                }
                                if (_19410 == 6)
                                {
                                    int _18172 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18173 = _19411 * _19409;
                                    float _18517 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18512 = 0;
                                    float _18513 = 0.0;
                                    float _18518 = float(_18172);
                                    for (;;)
                                    {
                                        if (!(_18512 < 32))
                                        {
                                            break;
                                        }
                                        if (_18512 >= _18172)
                                        {
                                            break;
                                        }
                                        float _18539 = (float(_18512) * 2.3999631404876708984375) + _18517;
                                        do
                                        {
                                            vec2 _18572 = clamp(_19408 + (vec2(cos(_18539), sin(_18539)) * (sqrt((float(_18512) + 0.5) / _18518) * _18173)), _20285.xy, _20285.zw);
                                            if (_20286 < 0.0)
                                            {
                                                _18565 = texture(tex8, vec3(_18572, _20287));
                                                break;
                                            }
                                            _18565 = texture(tex9, vec4(vec3(_18572, _20286), _20287));
                                            break;
                                        } while(false);
                                        _18512++;
                                        _18513 += _18565;
                                        continue;
                                    }
                                    _18079 = _18513 / _18518;
                                    break;
                                }
                                do
                                {
                                    vec2 _18594 = clamp(_19408, _20285.xy, _20285.zw);
                                    if (_20286 < 0.0)
                                    {
                                        _18587 = texture(tex8, vec3(_18594, _20287));
                                        break;
                                    }
                                    _18587 = texture(tex9, vec4(vec3(_18594, _20286), _20287));
                                    break;
                                } while(false);
                                _18079 = _18587;
                                break;
                            } while(false);
                            _18062 = _18079;
                            break;
                        } while(false);
                        if (_17346 > 0.0)
                        {
                            do
                            {
                                if (_19439 >= 0.0)
                                {
                                    _18609 = _19439;
                                    break;
                                }
                                do
                                {
                                    if (_19437 == 1)
                                    {
                                        float _18636 = _19438 * _19436;
                                        float _18637 = _18636 * 0.5;
                                        float _18638 = _18636 * (-0.5);
                                        do
                                        {
                                            vec2 _18734 = clamp(_19435 + vec2(_18638), _20306.xy, _20306.zw);
                                            if (_20307 < 0.0)
                                            {
                                                _18727 = texture(tex8, vec3(_18734, _20308));
                                                break;
                                            }
                                            _18727 = texture(tex9, vec4(vec3(_18734, _20307), _20308));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18756 = clamp(_19435 + vec2(_18637, _18638), _20306.xy, _20306.zw);
                                            if (_20307 < 0.0)
                                            {
                                                _18749 = texture(tex8, vec3(_18756, _20308));
                                                break;
                                            }
                                            _18749 = texture(tex9, vec4(vec3(_18756, _20307), _20308));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18778 = clamp(_19435 + vec2(_18638, _18637), _20306.xy, _20306.zw);
                                            if (_20307 < 0.0)
                                            {
                                                _18771 = texture(tex8, vec3(_18778, _20308));
                                                break;
                                            }
                                            _18771 = texture(tex9, vec4(vec3(_18778, _20307), _20308));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18800 = clamp(_19435 + vec2(_18637), _20306.xy, _20306.zw);
                                            if (_20307 < 0.0)
                                            {
                                                _18793 = texture(tex8, vec3(_18800, _20308));
                                                break;
                                            }
                                            _18793 = texture(tex9, vec4(vec3(_18800, _20307), _20308));
                                            break;
                                        } while(false);
                                        _18626 = (((_18727 + _18749) + _18771) + _18793) * 0.25;
                                        break;
                                    }
                                    if (_19437 == 2)
                                    {
                                        int _18628 = -1;
                                        float _18629 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18628 <= 1))
                                            {
                                                break;
                                            }
                                            int _18630 = -1;
                                            for (;;)
                                            {
                                                if (!(_18630 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18822 = clamp(_19435 + (vec2(float(_18630), float(_18628)) * (_19438 * _19436)), _20306.xy, _20306.zw);
                                                    if (_20307 < 0.0)
                                                    {
                                                        _18815 = texture(tex8, vec3(_18822, _20308));
                                                        break;
                                                    }
                                                    _18815 = texture(tex9, vec4(vec3(_18822, _20307), _20308));
                                                    break;
                                                } while(false);
                                                _18630++;
                                                _18629 += _18815;
                                                continue;
                                            }
                                            _18628++;
                                            continue;
                                        }
                                        _18626 = _18629 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19437 >= 3)
                                    {
                                        _18627 = _19437 <= 5;
                                    }
                                    else
                                    {
                                        _18627 = false;
                                    }
                                    if (_18627)
                                    {
                                        int _18709 = 3 + (2 * (_19437 - 3));
                                        vec2 _18848 = (_19435 / vec2(_19436)) + vec2(0.5);
                                        vec2 _18849 = floor(_18848);
                                        vec2 _18850 = _18848 - _18849;
                                        vec2 _18853 = (_18849 - vec2(0.5)) * _19436;
                                        float _18854 = _18850.x;
                                        if (_18709 == 3)
                                        {
                                            float _18969 = 2.0 * _18854;
                                            float _18970 = 3.0 - _18969;
                                            float _18971 = 1.0 + _18969;
                                            _18836 = vec4(_18970, _18971, 0.0, 0.0);
                                            _18837 = vec4(((2.0 - _18854) / _18970) - 1.0, (_18854 / _18971) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18709 == 5)
                                            {
                                                float _18954 = 3.0 * _18854;
                                                float _18955 = 4.0 - _18954;
                                                float _18956 = 1.0 + _18954;
                                                _18836 = vec4(_18955, 7.0, _18956, 0.0);
                                                _18837 = vec4(((3.0 - (2.0 * _18854)) / _18955) - 2.0, (3.0 + _18854) * 0.14285714924335479736328125, (_18854 / _18956) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18928 = 5.0 * _18854;
                                                float _18929 = _18928 - 6.0;
                                                float _18930 = 11.0 * _18854;
                                                float _18931 = _18930 - 28.0;
                                                float _18933 = (-17.0) - _18930;
                                                float _18935 = (-1.0) - _18928;
                                                _18836 = vec4(_18929, _18931, _18933, _18935);
                                                float _18937 = 4.0 * _18854;
                                                _18837 = vec4(((_18937 - 5.0) / _18929) - 3.0, ((_18937 - 16.0) / _18931) - 1.0, (((-5.0) - (7.0 * _18854)) / _18933) + 1.0, ((-_18854) / _18935) + 3.0);
                                            }
                                        }
                                        float _18856 = _18850.y;
                                        if (_18709 == 3)
                                        {
                                            float _19026 = 2.0 * _18856;
                                            float _19027 = 3.0 - _19026;
                                            float _19028 = 1.0 + _19026;
                                            _18838 = vec4(_19027, _19028, 0.0, 0.0);
                                            _18839 = vec4(((2.0 - _18856) / _19027) - 1.0, (_18856 / _19028) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18709 == 5)
                                            {
                                                float _19011 = 3.0 * _18856;
                                                float _19012 = 4.0 - _19011;
                                                float _19013 = 1.0 + _19011;
                                                _18838 = vec4(_19012, 7.0, _19013, 0.0);
                                                _18839 = vec4(((3.0 - (2.0 * _18856)) / _19012) - 2.0, (3.0 + _18856) * 0.14285714924335479736328125, (_18856 / _19013) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18985 = 5.0 * _18856;
                                                float _18986 = _18985 - 6.0;
                                                float _18987 = 11.0 * _18856;
                                                float _18988 = _18987 - 28.0;
                                                float _18990 = (-17.0) - _18987;
                                                float _18992 = (-1.0) - _18985;
                                                _18838 = vec4(_18986, _18988, _18990, _18992);
                                                float _18994 = 4.0 * _18856;
                                                _18839 = vec4(((_18994 - 5.0) / _18986) - 3.0, ((_18994 - 16.0) / _18988) - 1.0, (((-5.0) - (7.0 * _18856)) / _18990) + 1.0, ((-_18856) / _18992) + 3.0);
                                            }
                                        }
                                        int _18859 = (_18709 / 2) + 1;
                                        int _18840 = 0;
                                        float _18841 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18840 < 4))
                                            {
                                                break;
                                            }
                                            if (_18840 >= _18859)
                                            {
                                                break;
                                            }
                                            int _18842 = 0;
                                            for (;;)
                                            {
                                                if (!(_18842 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18842 >= _18859)
                                                {
                                                    break;
                                                }
                                                int _18884 = _18842;
                                                do
                                                {
                                                    vec2 _19045 = clamp(_18853 + (vec2(_18837[_18884], _18839[_18840]) * _19436), _20306.xy, _20306.zw);
                                                    if (_20307 < 0.0)
                                                    {
                                                        _19038 = texture(tex8, vec3(_19045, _20308));
                                                        break;
                                                    }
                                                    _19038 = texture(tex9, vec4(vec3(_19045, _20307), _20308));
                                                    break;
                                                } while(false);
                                                _18842++;
                                                _18841 += ((_18836[_18884] * _18838[_18840]) * _19038);
                                                continue;
                                            }
                                            _18840++;
                                            continue;
                                        }
                                        _18626 = _18841 / (dot(_18836, vec4(1.0)) * dot(_18838, vec4(1.0)));
                                        break;
                                    }
                                    if (_19437 == 6)
                                    {
                                        int _18719 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18720 = _19438 * _19436;
                                        float _19064 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19059 = 0;
                                        float _19060 = 0.0;
                                        float _19065 = float(_18719);
                                        for (;;)
                                        {
                                            if (!(_19059 < 32))
                                            {
                                                break;
                                            }
                                            if (_19059 >= _18719)
                                            {
                                                break;
                                            }
                                            float _19086 = (float(_19059) * 2.3999631404876708984375) + _19064;
                                            do
                                            {
                                                vec2 _19119 = clamp(_19435 + (vec2(cos(_19086), sin(_19086)) * (sqrt((float(_19059) + 0.5) / _19065) * _18720)), _20306.xy, _20306.zw);
                                                if (_20307 < 0.0)
                                                {
                                                    _19112 = texture(tex8, vec3(_19119, _20308));
                                                    break;
                                                }
                                                _19112 = texture(tex9, vec4(vec3(_19119, _20307), _20308));
                                                break;
                                            } while(false);
                                            _19059++;
                                            _19060 += _19112;
                                            continue;
                                        }
                                        _18626 = _19060 / _19065;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19141 = clamp(_19435, _20306.xy, _20306.zw);
                                        if (_20307 < 0.0)
                                        {
                                            _19134 = texture(tex8, vec3(_19141, _20308));
                                            break;
                                        }
                                        _19134 = texture(tex9, vec4(vec3(_19141, _20307), _20308));
                                        break;
                                    } while(false);
                                    _18626 = _19134;
                                    break;
                                } while(false);
                                _18609 = _18626;
                                break;
                            } while(false);
                            _17348 = mix(_18062, _18609, _17346);
                        }
                        else
                        {
                            _17348 = _18062;
                        }
                        _17343 = mix(1.0, _17348, SceneLights_1.gObjectLights.data[_16930].shadow.y);
                        break;
                    } while(false);
                    _16931 = _17343;
                }
                else
                {
                    _16931 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16930].shadow.x + 0.5) - 1) == 16)
                {
                    _16929 = _16931;
                }
                do
                {
                    int _19164 = int(SceneLights_1.gObjectLights.data[_16930].color.w);
                    if (_19164 == 3)
                    {
                        _19159 = -SceneLights_1.gObjectLights.data[_16930].direction.xyz;
                        _19156 = 0.0;
                        _19157 = 1.0;
                        _19158 = 1.0;
                    }
                    else
                    {
                        vec3 _19169 = SceneLights_1.gObjectLights.data[_16930].position.xyz - vView.xyz;
                        float _19171 = max(length(_19169), 9.9999999747524270787835121154785e-07);
                        if (_19171 >= SceneLights_1.gObjectLights.data[_16930].position.w)
                        {
                            break;
                        }
                        vec3 _19177 = _19169 / vec3(_19171);
                        float _19178 = _19171 / SceneLights_1.gObjectLights.data[_16930].position.w;
                        float _19183 = clamp(1.0 - (((_19178 * _19178) * _19178) * _19178), 0.0, 1.0);
                        float _19195 = (_19183 * _19183) / max((SceneLights_1.gObjectLights.data[_16930].attenuation.x + (SceneLights_1.gObjectLights.data[_16930].attenuation.y * _19171)) + ((SceneLights_1.gObjectLights.data[_16930].attenuation.z * _19171) * _19171), 9.9999999747524270787835121154785e-07);
                        if (_19164 == 2)
                        {
                            float _19268 = dot(-_19177, SceneLights_1.gObjectLights.data[_16930].direction.xyz);
                            if (_19268 <= SceneLights_1.gObjectLights.data[_16930].spot.y)
                            {
                                break;
                            }
                            if (_19268 < SceneLights_1.gObjectLights.data[_16930].spot.x)
                            {
                                _19158 = _19195 * pow(max((_19268 - SceneLights_1.gObjectLights.data[_16930].spot.y) / max(SceneLights_1.gObjectLights.data[_16930].spot.x - SceneLights_1.gObjectLights.data[_16930].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16930].direction.w);
                            }
                            else
                            {
                                _19158 = _19195;
                            }
                            _19156 = 0.0;
                            _19157 = 1.0;
                        }
                        else
                        {
                            if (_19164 == 4)
                            {
                                vec3 _19233 = -_19169;
                                float _19236 = dot(_19233, SceneLights_1.gObjectLights.data[_16930].direction.xyz);
                                if (_19236 <= SceneLights_1.gObjectLights.data[_16930].attenuation.w)
                                {
                                    break;
                                }
                                float _19248 = sqrt(SceneLights_1.gObjectLights.data[_16930].attenuation.w * 0.5);
                                if (_19248 > 0.0)
                                {
                                    _19156 = smoothstep(SceneLights_1.gObjectLights.data[_16930].attenuation.w, SceneLights_1.gObjectLights.data[_16930].attenuation.w + _19248, _19236);
                                }
                                else
                                {
                                    _19156 = 1.0;
                                }
                                float _19256 = dot(_19233, cross(SceneLights_1.gObjectLights.data[_16930].direction.xyz, SceneLights_1.gObjectLights.data[_16930].up.xyz) * SceneLights_1.gObjectLights.data[_16930].up.w) / _19236;
                                float _19258 = dot(_19233, SceneLights_1.gObjectLights.data[_16930].up.xyz) / _19236;
                                float _19341 = SceneLights_1.gObjectLights.data[_16930].beam.y + (SceneLights_1.gObjectLights.data[_16930].beam.w * clamp(_19256 / SceneLights_1.gObjectLights.data[_16930].shape.z, 0.0, 1.0));
                                float _19358 = SceneLights_1.gObjectLights.data[_16930].spot.y / max(abs(_19258 - SceneLights_1.gObjectLights.data[_16930].spot.x), SceneLights_1.gObjectLights.data[_16930].spot.y);
                                float _19260 = _19156;
                                _19156 = max(0.0, SceneLights_1.gObjectLights.data[_16930].direction.w);
                                _19157 = 1.0;
                                _19158 = _19195 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16930].shape.x, SceneLights_1.gObjectLights.data[_16930].beam.x, abs(_19256))) * (1.0 - smoothstep(_19341 - SceneLights_1.gObjectLights.data[_16930].spot.w, _19341 + SceneLights_1.gObjectLights.data[_16930].spot.w, _19258))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16930].shape.y, SceneLights_1.gObjectLights.data[_16930].beam.z, -_19258))) * mix(SceneLights_1.gObjectLights.data[_16930].shape.w, 1.0, _19358 * _19358)) * _19260);
                            }
                            else
                            {
                                if (_19164 == 5)
                                {
                                    float _19207 = dot(-_19169, SceneLights_1.gObjectLights.data[_16930].direction.xyz);
                                    if (_19207 <= SceneLights_1.gObjectLights.data[_16930].attenuation.w)
                                    {
                                        break;
                                    }
                                    float _19216 = sqrt(SceneLights_1.gObjectLights.data[_16930].attenuation.w * 0.5);
                                    if (_19216 > 0.0)
                                    {
                                        _19156 = smoothstep(SceneLights_1.gObjectLights.data[_16930].attenuation.w, SceneLights_1.gObjectLights.data[_16930].attenuation.w + _19216, _19207);
                                    }
                                    else
                                    {
                                        _19156 = 1.0;
                                    }
                                    float _19227 = _19156;
                                    _19156 = max(0.0, SceneLights_1.gObjectLights.data[_16930].direction.w);
                                    _19157 = SceneLights_1.gObjectLights.data[_16930].spot.w;
                                    _19158 = _19195 * (smoothstep(SceneLights_1.gObjectLights.data[_16930].spot.y, SceneLights_1.gObjectLights.data[_16930].spot.x, _19207 / _19171) * _19227);
                                }
                                else
                                {
                                    _19156 = 0.0;
                                    _19157 = 1.0;
                                    _19158 = _19195;
                                }
                            }
                        }
                        _19159 = _19177;
                    }
                    float _19294 = _19158 * _16931;
                    float _19296 = dot(_5399, _19159);
                    float _19301 = (_19296 + _19156) / (1.0 + _19156);
                    if (_19301 <= 0.0)
                    {
                        break;
                    }
                    _16927 += ((SceneLights_1.gObjectLights.data[_16930].color.xyz * _19301) * _19294);
                    if (_19296 <= 0.0)
                    {
                        break;
                    }
                    _16928 += (((SceneLights_1.gObjectLights.data[_16930].color.xyz * pow(max(dot(_5399, normalize(_19159 + _16976)), 0.0), _16980)) * _19294) * _19157);
                    break;
                } while(false);
                _16930++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16931 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16931 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16925 = max(_17328 - (_17283 * ((1.0 - _16929) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16926 = _20275 * (1.0 - ((1.0 - _16929) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16925 = _17328;
                _16926 = _20275;
            }
            _16925 = (_16925 + (max(_17238 - _17283, vec3(0.0)) * min(_16927, vec3(1.0)))) + min(_16928 * _16931, vec3(1.0));
        }
        else
        {
            _16926 = _20275;
            _16925 = _17238;
        }
        vec3 _19370 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19372 = _19370 * vec3(0.077399380505084991455078125);
        vec3 _19377 = pow((_19370 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19365;
        if (_19370.x <= 0.040449999272823333740234375)
        {
            _19365 = _19372.x;
        }
        else
        {
            _19365 = _19377.x;
        }
        float _19366;
        if (_19370.y <= 0.040449999272823333740234375)
        {
            _19366 = _19372.y;
        }
        else
        {
            _19366 = _19377.y;
        }
        float _19367;
        if (_19370.z <= 0.040449999272823333740234375)
        {
            _19367 = _19372.z;
        }
        else
        {
            _19367 = _19377.z;
        }
        _16924 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19365, _19366, _19367), _16925 + _16926, vec3(_17084)), _20272.w);
        break;
    } while(false);
    rhi_FragColor = _16924;
}

