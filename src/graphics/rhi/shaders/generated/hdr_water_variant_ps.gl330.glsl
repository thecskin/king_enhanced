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
    _MatrixStorage_float4x4_ColMajorstd140 gPrevViewProj;
    vec4 gViewMotion;
} SceneView_1;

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
    bool _17494 = false;
    bool _14347 = false;
    bool _14140 = false;
    bool _13435 = false;
    bool _11618 = false;
    bool _11411 = false;
    bool _10706 = false;
    bool _8889 = false;
    bool _8682 = false;
    bool _7977 = false;
    vec3 _5384 = dFdx(vView.xyz);
    vec3 _5387 = dFdy(vView.xyz);
    vec3 _5359 = normalize(cross(_5384, _5387));
    vec3 _5353;
    if (dot(_5359, vView.xyz) > 0.0)
    {
        _5353 = -_5359;
    }
    else
    {
        _5353 = _5359;
    }
    float _5366 = length(vNormal.xyz);
    if (_5366 > 9.9999999747524270787835121154785e-07)
    {
        _5353 = vNormal.xyz / vec3(_5366);
    }
    else
    {
        _5353 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5353, _5353) < (-0.89999997615814208984375))
    {
        _5353 = -_5353;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5389;
    do
    {
        int _5390;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5390 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5390 = -1;
        }
        bool _5391;
        if (_5390 >= 0)
        {
            _5391 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5391 = false;
        }
        if (_5391)
        {
            float _5425 = (SceneMaterial_1.gMatParams.z * float(_5390)) * 0.0039215688593685626983642578125;
            float _5392;
            if (_5425 > 0.9900000095367431640625)
            {
                _5392 = 1.0;
            }
            else
            {
                _5392 = _5425;
            }
            _5389 = _5392;
            break;
        }
        _5389 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5389);
    bool _5454 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5661 = dFdx(vView.xyz);
    vec3 _5664 = dFdy(vView.xyz);
    vec3 _5459 = cross(_5661, _5664);
    bool _5460 = STAGES > 0;
    vec4 _5437;
    if (_5460)
    {
        if (S0_TEX != 0)
        {
            vec2 _5665;
            if (S0_UV == 1)
            {
                _5665 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5665 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5665 = vUv3;
                    }
                    else
                    {
                        _5665 = vUv0;
                    }
                }
            }
            _5437 = texture(tex0, _5665);
        }
        else
        {
            _5437 = vec4(1.0);
        }
    }
    else
    {
        _5437 = vec4(1.0);
    }
    bool _5472 = STAGES > 1;
    vec4 _5438;
    vec2 _5439;
    if (_5472)
    {
        if (S1_TEX != 0)
        {
            vec2 _5685;
            if (S1_UV == 1)
            {
                _5685 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5685 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5685 = vUv3;
                    }
                    else
                    {
                        _5685 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5705;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5724 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5727 = cos(_5724) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5729 = sin(_5724) * SceneMaterial_1.gStageBump.data[0].x;
                        _5705 = vec4(_5727, _5729, -_5729, _5727);
                    }
                    else
                    {
                        _5705 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5741 = ((_5437.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5743 = _5741.x;
                    float _5746 = _5741.y;
                    _5439 = _5685 + vec2((_5705.x * _5743) + (_5705.z * _5746), (_5705.y * _5743) + (_5705.w * _5746));
                }
                else
                {
                    _5439 = _5685;
                }
            }
            else
            {
                _5439 = _5685;
            }
            _5438 = texture(tex1, _5439);
        }
        else
        {
            _5438 = vec4(1.0);
        }
    }
    else
    {
        _5438 = vec4(1.0);
    }
    bool _5497 = STAGES > 2;
    vec4 _5440;
    if (_5497)
    {
        if (S2_TEX != 0)
        {
            vec2 _5755;
            if (S2_UV == 1)
            {
                _5755 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5755 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5755 = vUv3;
                    }
                    else
                    {
                        _5755 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5775;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5794 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5797 = cos(_5794) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5799 = sin(_5794) * SceneMaterial_1.gStageBump.data[1].x;
                        _5775 = vec4(_5797, _5799, -_5799, _5797);
                    }
                    else
                    {
                        _5775 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5811 = ((_5438.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5813 = _5811.x;
                    float _5816 = _5811.y;
                    _5439 = _5755 + vec2((_5775.x * _5813) + (_5775.z * _5816), (_5775.y * _5813) + (_5775.w * _5816));
                }
                else
                {
                    _5439 = _5755;
                }
            }
            else
            {
                _5439 = _5755;
            }
            _5440 = texture(tex2, _5439);
        }
        else
        {
            _5440 = vec4(1.0);
        }
    }
    else
    {
        _5440 = vec4(1.0);
    }
    bool _5522 = STAGES > 3;
    vec4 _5441;
    if (_5522)
    {
        if (S3_TEX != 0)
        {
            vec2 _5825;
            if (S3_UV == 1)
            {
                _5825 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5825 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5825 = vUv3;
                    }
                    else
                    {
                        _5825 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5845;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5864 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5867 = cos(_5864) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5869 = sin(_5864) * SceneMaterial_1.gStageBump.data[2].x;
                        _5845 = vec4(_5867, _5869, -_5869, _5867);
                    }
                    else
                    {
                        _5845 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5881 = ((_5440.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5883 = _5881.x;
                    float _5886 = _5881.y;
                    _5439 = _5825 + vec2((_5845.x * _5883) + (_5845.z * _5886), (_5845.y * _5883) + (_5845.w * _5886));
                }
                else
                {
                    _5439 = _5825;
                }
            }
            else
            {
                _5439 = _5825;
            }
            _5441 = texture(tex3, _5439);
        }
        else
        {
            _5441 = vec4(1.0);
        }
    }
    else
    {
        _5441 = vec4(1.0);
    }
    if (_5460)
    {
        if (S0_TEX == 2)
        {
            if (_5437.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5472)
    {
        if (S1_TEX == 2)
        {
            if (_5438.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5497)
    {
        if (S2_TEX == 2)
        {
            if (_5440.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5522)
    {
        if (S3_TEX == 2)
        {
            if (_5441.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5442;
    if (_5454)
    {
        _5442 = S0_COLOR_OP != 22;
    }
    else
    {
        _5442 = false;
    }
    vec4 _5895;
    if (_5442)
    {
        vec3 _5944 = clamp(_5437.xyz, vec3(0.0), vec3(1.0));
        vec3 _5912 = _5944 * 12.9200000762939453125;
        vec3 _5916 = (pow(_5944, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5906;
        if (_5944.x <= 0.003130800090730190277099609375)
        {
            _5906 = _5912.x;
        }
        else
        {
            _5906 = _5916.x;
        }
        float _5907;
        if (_5944.y <= 0.003130800090730190277099609375)
        {
            _5907 = _5912.y;
        }
        else
        {
            _5907 = _5916.y;
        }
        float _5908;
        if (_5944.z <= 0.003130800090730190277099609375)
        {
            _5908 = _5912.z;
        }
        else
        {
            _5908 = _5916.z;
        }
        _5895 = vec4(vec3(_5906, _5907, _5908), _5437.w);
    }
    else
    {
        _5895 = _5437;
    }
    bool _5945;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5945 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5945 = false;
    }
    vec4 _5946;
    if (_5945)
    {
        _5946 = vec4(0.0, 0.0, 0.0, _5895.w);
    }
    else
    {
        _5946 = _5895;
    }
    if (_5454)
    {
        _5442 = S1_COLOR_OP != 22;
    }
    else
    {
        _5442 = false;
    }
    vec4 _5973;
    if (_5442)
    {
        vec3 _6022 = clamp(_5438.xyz, vec3(0.0), vec3(1.0));
        vec3 _5990 = _6022 * 12.9200000762939453125;
        vec3 _5994 = (pow(_6022, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5984;
        if (_6022.x <= 0.003130800090730190277099609375)
        {
            _5984 = _5990.x;
        }
        else
        {
            _5984 = _5994.x;
        }
        float _5985;
        if (_6022.y <= 0.003130800090730190277099609375)
        {
            _5985 = _5990.y;
        }
        else
        {
            _5985 = _5994.y;
        }
        float _5986;
        if (_6022.z <= 0.003130800090730190277099609375)
        {
            _5986 = _5990.z;
        }
        else
        {
            _5986 = _5994.z;
        }
        _5973 = vec4(vec3(_5984, _5985, _5986), _5438.w);
    }
    else
    {
        _5973 = _5438;
    }
    bool _6023;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6023 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6023 = false;
    }
    vec4 _6024;
    if (_6023)
    {
        _6024 = vec4(0.0, 0.0, 0.0, _5973.w);
    }
    else
    {
        _6024 = _5973;
    }
    vec4 _5443 = _6024;
    if (_5454)
    {
        _5442 = S2_COLOR_OP != 22;
    }
    else
    {
        _5442 = false;
    }
    vec4 _6051;
    if (_5442)
    {
        vec3 _6100 = clamp(_5440.xyz, vec3(0.0), vec3(1.0));
        vec3 _6068 = _6100 * 12.9200000762939453125;
        vec3 _6072 = (pow(_6100, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6062;
        if (_6100.x <= 0.003130800090730190277099609375)
        {
            _6062 = _6068.x;
        }
        else
        {
            _6062 = _6072.x;
        }
        float _6063;
        if (_6100.y <= 0.003130800090730190277099609375)
        {
            _6063 = _6068.y;
        }
        else
        {
            _6063 = _6072.y;
        }
        float _6064;
        if (_6100.z <= 0.003130800090730190277099609375)
        {
            _6064 = _6068.z;
        }
        else
        {
            _6064 = _6072.z;
        }
        _6051 = vec4(vec3(_6062, _6063, _6064), _5440.w);
    }
    else
    {
        _6051 = _5440;
    }
    bool _6101;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6101 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6101 = false;
    }
    vec4 _6102;
    if (_6101)
    {
        _6102 = vec4(0.0, 0.0, 0.0, _6051.w);
    }
    else
    {
        _6102 = _6051;
    }
    vec4 _5444 = _6102;
    vec4 _6129;
    if (_5454)
    {
        vec3 _6178 = clamp(_5441.xyz, vec3(0.0), vec3(1.0));
        vec3 _6146 = _6178 * 12.9200000762939453125;
        vec3 _6150 = (pow(_6178, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6140;
        if (_6178.x <= 0.003130800090730190277099609375)
        {
            _6140 = _6146.x;
        }
        else
        {
            _6140 = _6150.x;
        }
        float _6141;
        if (_6178.y <= 0.003130800090730190277099609375)
        {
            _6141 = _6146.y;
        }
        else
        {
            _6141 = _6150.y;
        }
        float _6142;
        if (_6178.z <= 0.003130800090730190277099609375)
        {
            _6142 = _6146.z;
        }
        else
        {
            _6142 = _6150.z;
        }
        _6129 = vec4(vec3(_6140, _6141, _6142), _5441.w);
    }
    else
    {
        _6129 = _5441;
    }
    bool _6179;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6179 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6179 = false;
    }
    vec4 _6180;
    if (_6179)
    {
        _6180 = vec4(0.0, 0.0, 0.0, _6129.w);
    }
    else
    {
        _6180 = _6129;
    }
    vec4 _5445 = _6180;
    vec3 _5446 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6223 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6208;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6291;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6310 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6313 = cos(_6310) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6315 = sin(_6310) * SceneMaterial_1.gStageBump.data[0].x;
                    _6291 = vec4(_6313, _6315, -_6315, _6313);
                }
                else
                {
                    _6291 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6327 = ((_5437.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6329 = _6327.x;
                float _6332 = _6327.y;
                _6208 = vec2((_6291.x * _6329) + (_6291.z * _6332), (_6291.y * _6329) + (_6291.w * _6332));
            }
            else
            {
                _6208 = vec2(0.0);
            }
        }
        else
        {
            _6208 = vec2(0.0);
        }
        vec2 _6209;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6341;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6360 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6363 = cos(_6360) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6365 = sin(_6360) * SceneMaterial_1.gStageBump.data[1].x;
                    _6341 = vec4(_6363, _6365, -_6365, _6363);
                }
                else
                {
                    _6341 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6377 = ((_5438.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6379 = _6377.x;
                float _6382 = _6377.y;
                _6209 = vec2((_6341.x * _6379) + (_6341.z * _6382), (_6341.y * _6379) + (_6341.w * _6382));
            }
            else
            {
                _6209 = vec2(0.0);
            }
        }
        else
        {
            _6209 = vec2(0.0);
        }
        vec2 _6210;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6391;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6410 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6413 = cos(_6410) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6415 = sin(_6410) * SceneMaterial_1.gStageBump.data[2].x;
                    _6391 = vec4(_6413, _6415, -_6415, _6413);
                }
                else
                {
                    _6391 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6427 = ((_5440.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6429 = _6427.x;
                float _6432 = _6427.y;
                _6210 = vec2((_6391.x * _6429) + (_6391.z * _6432), (_6391.y * _6429) + (_6391.w * _6432));
            }
            else
            {
                _6210 = vec2(0.0);
            }
        }
        else
        {
            _6210 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6223 == 1)
                {
                    vec3 _6441;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6441 = vNormal.xyz;
                    }
                    else
                    {
                        _6441 = _5459;
                    }
                    if (dot(_6441, vView.xyz) > 0.0)
                    {
                        _6441 = -_6441;
                    }
                    vec3 _6645 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6682 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6686 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6690 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6691 = cross(_6686, _6690);
                    vec3 _6700 = vec3(dot(_6645, _6691), dot(_6645, cross(_6690, _6682)), dot(_6645, cross(_6682, _6686))) / vec3(dot(_6682, _6691));
                    vec3 _6466 = -vView.xyz;
                    vec3 _6791 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6795 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6799 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6800 = cross(_6795, _6799);
                    vec3 _6468 = normalize(vec3(dot(_6466, _6800), dot(_6466, cross(_6799, _6791)), dot(_6466, cross(_6791, _6795))) / vec3(dot(_6791, _6800)));
                    vec3 _6900 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6904 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6908 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6909 = cross(_6904, _6908);
                    vec3 _6471 = normalize(vec3(dot(_6441, _6909), dot(_6441, cross(_6908, _6900)), dot(_6441, cross(_6900, _6904))) / vec3(dot(_6900, _6909)));
                    vec3 _6476 = normalize(vec3(_6471.xy * 0.00999999977648258209228515625, _6471.z));
                    vec3 _6442;
                    if (abs(_6476.z) < 0.89999997615814208984375)
                    {
                        _6442 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6442 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6485 = normalize(cross(_6442, _6476));
                    vec2 _6489 = _6208 * SceneWater_1.gWaterParams.x;
                    vec3 _6497 = normalize((_6476 + (_6485 * _6489.x)) + (cross(_6476, _6485) * _6489.y));
                    vec3 _6499 = reflect(-_6468, _6497);
                    float _6500 = dot(_6499, _6476);
                    vec3 _6443;
                    if (_6500 < 0.0)
                    {
                        _6443 = normalize(_6499 - (_6476 * (2.0 * _6500)));
                    }
                    else
                    {
                        _6443 = _6499;
                    }
                    float _7008 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7030 = vec4(_6700, 1.0);
                    vec3 _7038 = vec3(dot(_7030, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7030, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7030, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7077 = _7038 + (vec3(dot(_6476, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6476, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6476, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7038.z))));
                    vec3 _6524 = normalize(vec3(dot(_6443, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6443, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6443, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7115 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20025;
                    float _20026;
                    float _20027;
                    float _20028;
                    float _20029;
                    do
                    {
                        vec2 _20061 = vec2(0.0);
                        float _20062 = 0.0;
                        float _20063 = 0.0;
                        float _20064 = 0.0;
                        float _20065 = 0.0;
                        bool _7137;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7137 = true;
                        }
                        else
                        {
                            _7137 = _7008 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7137)
                        {
                            _7137 = true;
                        }
                        else
                        {
                            _7137 = _7077.z <= 0.0500000007450580596923828125;
                        }
                        if (_7137)
                        {
                            _20025 = _20061;
                            _20026 = _20062;
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            break;
                        }
                        float _7192 = _6524.z;
                        float _7138;
                        if (_7192 < 0.0)
                        {
                            _7138 = min(SceneWater_1.gWaterSsr.params.z, (_7077.z - 0.0500000007450580596923828125) / (-_7192));
                        }
                        else
                        {
                            _7138 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7138 <= 0.0)
                        {
                            _20025 = _20061;
                            _20026 = _20062;
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            break;
                        }
                        vec3 _7209 = _7077 + (_6524 * _7138);
                        float _7498 = _7077.z;
                        vec3 _7519 = vec3((((vec2(((_7077.x * SceneWater_1.gWaterSsr.projection.x) / _7498) + SceneWater_1.gWaterSsr.projection.z, -(((_7077.y * SceneWater_1.gWaterSsr.projection.y) / _7498) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7498);
                        float _7526 = _7209.z;
                        vec3 _7547 = vec3((((vec2(((_7209.x * SceneWater_1.gWaterSsr.projection.x) / _7526) + SceneWater_1.gWaterSsr.projection.z, -(((_7209.y * SceneWater_1.gWaterSsr.projection.y) / _7526) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7526);
                        vec2 _7219 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7221 = _7519.xy;
                        vec2 _7222 = _7547.xy - _7221;
                        float _7223 = length(_7222);
                        float _7551 = _7222.x;
                        float _7548;
                        if (_7551 > 0.0)
                        {
                            _7548 = min(1.0, (_7219.x - _7519.x) / _7551);
                        }
                        else
                        {
                            if (_7551 < 0.0)
                            {
                                _7548 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7519.x) / _7551);
                            }
                            else
                            {
                                _7548 = 1.0;
                            }
                        }
                        float _7570 = _7222.y;
                        if (_7570 > 0.0)
                        {
                            _7548 = min(_7548, (_7219.y - _7519.y) / _7570);
                        }
                        else
                        {
                            if (_7570 < 0.0)
                            {
                                _7548 = min(_7548, (SceneWater_1.gWaterSsr.viewport.y - _7519.y) / _7570);
                            }
                        }
                        float _7591 = max(_7548, 0.0);
                        if ((_7223 * _7591) < 1.5)
                        {
                            _20025 = _20061;
                            _20026 = _20062;
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _20065;
                            break;
                        }
                        int _7232 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7141 = -1.0;
                        _7137 = true;
                        bool _7139 = false;
                        float _7142 = _7077.z;
                        float _7143 = 0.0;
                        bool _7140 = true;
                        float _7144 = 0.0;
                        int _7145 = 0;
                        int _7146 = 0;
                        float _7234 = _7519.z;
                        float _7239 = float(_7232);
                        float _7243 = _7547.z - _7234;
                        float _7147;
                        float _7148;
                        bool _7149;
                        bool _7150;
                        bool _7151;
                        bool _7152;
                        bool _7153;
                        bool _7154;
                        bool _7155;
                        bool _7159;
                        float _7160;
                        float _7161;
                        for (;;)
                        {
                            if (!(_7145 < 128))
                            {
                                _7147 = -1.0;
                                break;
                            }
                            if (_7146 >= _7232)
                            {
                                _7147 = -1.0;
                                break;
                            }
                            float _7262 = (((float(_7146) + 1.0) - _7115) / _7239) * _7591;
                            float _7264 = 1.0 / mix(_7234, _7547.z, _7262);
                            float _7267 = (_7141 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7137)
                            {
                                _7149 = !_7139;
                            }
                            else
                            {
                                _7149 = false;
                            }
                            if (_7149)
                            {
                                _7150 = _7141 > 0.0;
                            }
                            else
                            {
                                _7150 = false;
                            }
                            if (_7150)
                            {
                                _7151 = _7142 < _7267;
                            }
                            else
                            {
                                _7151 = false;
                            }
                            if (_7151)
                            {
                                _7152 = _7267 < _7264;
                            }
                            else
                            {
                                _7152 = false;
                            }
                            if (_7152)
                            {
                                float _7297 = ((1.0 / _7267) - _7234) / _7243;
                                if (_7297 > _7143)
                                {
                                    _7153 = _7297 < _7262;
                                }
                                else
                                {
                                    _7153 = false;
                                }
                                if (_7153)
                                {
                                    _7147 = _7297;
                                    _7148 = _7267;
                                }
                                else
                                {
                                    _7147 = _7262;
                                    _7148 = _7264;
                                }
                            }
                            else
                            {
                                _7153 = _7152;
                                _7147 = _7262;
                                _7148 = _7264;
                            }
                            if (!_7153)
                            {
                                _7146++;
                            }
                            if ((_7147 * _7223) >= 1.5)
                            {
                                float _7319 = _7147;
                                vec2 _7321 = mix(_7221, _7547.xy, vec2(_7319));
                                vec4 _7601 = texelFetch(tex11, ivec2(int(_7321.x), int(_7321.y)), 0);
                                float _7603 = _7601.w;
                                float _7324 = _7148 - _7603;
                                if (_7324 > 0.0)
                                {
                                    _7154 = _7137;
                                }
                                else
                                {
                                    _7154 = false;
                                }
                                if (_7154)
                                {
                                    _7155 = _7324 < (SceneWater_1.gWaterSsr.params.y + abs(_7148 - _7142));
                                }
                                else
                                {
                                    _7155 = false;
                                }
                                if (_7155)
                                {
                                    float _7156 = _7143;
                                    float _7157 = _7147;
                                    int _7158 = 0;
                                    for (;;)
                                    {
                                        if (!(_7158 < 5))
                                        {
                                            break;
                                        }
                                        float _7355 = (_7156 + _7157) * 0.5;
                                        vec2 _7359 = mix(_7221, _7547.xy, vec2(_7355));
                                        if ((1.0 / mix(_7234, _7547.z, _7355)) > texelFetch(tex11, ivec2(int(_7359.x), int(_7359.y)), 0).w)
                                        {
                                            _7160 = _7156;
                                            _7161 = _7355;
                                        }
                                        else
                                        {
                                            _7160 = _7355;
                                            _7161 = _7157;
                                        }
                                        _7156 = _7160;
                                        _7157 = _7161;
                                        _7158++;
                                        continue;
                                    }
                                    float _7377 = 1.0 / mix(_7234, _7547.z, _7156);
                                    float _7380 = 1.0 / mix(_7234, _7547.z, _7157);
                                    vec2 _7385 = mix(_7221, _7547.xy, vec2(_7157));
                                    if ((_7380 - texelFetch(tex11, ivec2(int(_7385.x), int(_7385.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7380 - _7377)))
                                    {
                                        vec2 _7631 = mix(_7221, _7547.xy, vec2(_7156)) - vec2(0.5);
                                        vec2 _7632 = floor(_7631);
                                        vec2 _7633 = _7631 - _7632;
                                        vec2 _7635 = _7632 + vec2(0.5);
                                        vec2 _7637 = _7632 + vec2(1.5, 0.5);
                                        float _7639 = _7633.x;
                                        vec2 _7641 = _7632 + vec2(0.5, 1.5);
                                        vec2 _7643 = _7632 + vec2(1.5);
                                        float _7395 = _7377 - mix(mix(texelFetch(tex11, ivec2(int(_7635.x), int(_7635.y)), 0).w, texelFetch(tex11, ivec2(int(_7637.x), int(_7637.y)), 0).w, _7639), mix(texelFetch(tex11, ivec2(int(_7641.x), int(_7641.y)), 0).w, texelFetch(tex11, ivec2(int(_7643.x), int(_7643.y)), 0).w, _7639), _7633.y);
                                        vec2 _7699 = mix(_7221, _7547.xy, vec2(_7157)) - vec2(0.5);
                                        vec2 _7700 = floor(_7699);
                                        vec2 _7701 = _7699 - _7700;
                                        vec2 _7703 = _7700 + vec2(0.5);
                                        vec2 _7705 = _7700 + vec2(1.5, 0.5);
                                        float _7707 = _7701.x;
                                        vec2 _7709 = _7700 + vec2(0.5, 1.5);
                                        vec2 _7711 = _7700 + vec2(1.5);
                                        float _7400 = _7380 - mix(mix(texelFetch(tex11, ivec2(int(_7703.x), int(_7703.y)), 0).w, texelFetch(tex11, ivec2(int(_7705.x), int(_7705.y)), 0).w, _7707), mix(texelFetch(tex11, ivec2(int(_7709.x), int(_7709.y)), 0).w, texelFetch(tex11, ivec2(int(_7711.x), int(_7711.y)), 0).w, _7707), _7701.y);
                                        if (_7400 > _7395)
                                        {
                                            _7141 = max(_7156 + ((_7157 - _7156) * clamp((-_7395) / (_7400 - _7395), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7141 = _7157;
                                        }
                                        _7147 = _7141;
                                        break;
                                    }
                                }
                                bool _7420 = _7324 <= 0.0;
                                if (_7140)
                                {
                                    _7159 = _7420;
                                }
                                else
                                {
                                    _7159 = false;
                                }
                                _7140 = _7159;
                                _7141 = _7603;
                                _7137 = _7420;
                            }
                            if (_7140)
                            {
                                _7144 = _7147;
                            }
                            _7139 = _7153;
                            _7142 = _7148;
                            _7143 = _7147;
                            _7145++;
                            continue;
                        }
                        if (_7147 < 0.0)
                        {
                            float _7770 = _7077.z;
                            float _7771 = _7209.z - _7770;
                            float _7764;
                            if (abs(_7771) > 9.9999997473787516355514526367188e-05)
                            {
                                _7764 = clamp(((1.0 / mix(_7234, _7547.z, _7144)) - _7770) / _7771, 0.0, 1.0);
                            }
                            else
                            {
                                _7764 = _7144;
                            }
                            float _7781 = _7764 * _7138;
                            _20065 = _7781;
                            _20025 = _20061;
                            _20026 = _20062;
                            _20027 = _20063;
                            _20028 = _20064;
                            _20029 = _7781;
                            break;
                        }
                        vec2 _20090 = mix(_7221, _7547.xy, vec2(_7147));
                        float _20091 = 1.0 / mix(_7234, _7547.z, _7147);
                        float _7788 = _7077.z;
                        float _7789 = _7209.z - _7788;
                        float _7782;
                        if (abs(_7789) > 9.9999997473787516355514526367188e-05)
                        {
                            _7782 = clamp(((1.0 / mix(_7234, _7547.z, _7147)) - _7788) / _7789, 0.0, 1.0);
                        }
                        else
                        {
                            _7782 = _7147;
                        }
                        float _7799 = _7782 * _7138;
                        float _20092 = _7799;
                        float _20094 = _7799;
                        vec2 _7466 = min(_20090 - SceneWater_1.gWaterSsr.viewport.xy, _7219 - _20090) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7148 = clamp(min(_7466.x, _7466.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7148 = 1.0;
                        }
                        _20025 = _20090;
                        _20026 = _20091;
                        _20027 = _20092;
                        _20028 = ((_7148 * clamp((_7192 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20092 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7008));
                        _20029 = _20094;
                        break;
                    } while(false);
                    vec3 _19991;
                    bool _19992;
                    do
                    {
                        vec3 _20004 = _6443;
                        bool _20005 = false;
                        if (_20027 > 0.0)
                        {
                            vec3 _7813 = (_6700 + (_6443 * _20027)) - SceneWater_1.gWaterProbe.xyz;
                            float _7814 = length(_7813);
                            if (_7814 > 0.5)
                            {
                                vec3 _7818 = _7813 / vec3(_7814);
                                _20004 = _7818;
                                _19991 = _7818;
                                _19992 = _20005;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7846;
                            do
                            {
                                vec3 _7847 = _6700;
                                int _7856 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7856 == 1)
                                {
                                    vec3 _7866 = _7847;
                                    vec2 _7872 = abs(_7866.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7877 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7872.x, _7872.y));
                                    if (_7877 <= 0.0)
                                    {
                                        _7846 = _6443;
                                        break;
                                    }
                                    vec3 _7882 = _7847;
                                    _7882.z = clamp(_7882.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7847 = _7882;
                                    float _7848;
                                    if (abs(_6443.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7848 = _6443.x;
                                    }
                                    else
                                    {
                                        _7848 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7849;
                                    if (abs(_6443.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7849 = _6443.y;
                                    }
                                    else
                                    {
                                        _7849 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7850;
                                    if (abs(_6443.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7850 = _6443.z;
                                    }
                                    else
                                    {
                                        _7850 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7907 = _7848;
                                    vec3 _7910 = vec3(_7907, _7849, _7850);
                                    vec3 _7917 = max((SceneWater_1.gWaterBoxMax.xyz - _7847) / _7910, (SceneWater_1.gWaterBoxMin.xyz - _7847) / _7910);
                                    float _7922 = min(_7917.x, min(_7917.y, _7917.z));
                                    if (_7922 <= 0.0)
                                    {
                                        _7846 = _6443;
                                        break;
                                    }
                                    vec3 _7930 = normalize((_7847 + (_6443 * _7922)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6443.z > 0.0)
                                    {
                                        _7848 = _7877 * clamp((_7930.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7848 = _7877;
                                    }
                                    _7846 = normalize(mix(_6443, _7930, vec3(_7848)));
                                    break;
                                }
                                if (_7856 == 2)
                                {
                                    vec3 _7954;
                                    do
                                    {
                                        vec3 _7958 = _7847 - SceneWater_1.gWaterProbe.xyz;
                                        float _7959 = dot(_7958, _6443);
                                        float _7962 = dot(_7958, _7958) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_7962 >= 0.0)
                                        {
                                            _7954 = _6443;
                                            break;
                                        }
                                        _7954 = normalize(_7958 + (_6443 * ((-_7959) + sqrt(max((_7959 * _7959) - _7962, 0.0)))));
                                        break;
                                    } while(false);
                                    _7846 = _7954;
                                    break;
                                }
                                _7846 = _6443;
                                break;
                            } while(false);
                            _20004 = _7846;
                            _19991 = _7846;
                            _19992 = _20005;
                            break;
                        }
                        _7977 = false;
                        vec3 _7803;
                        bool _7978;
                        do
                        {
                            _7803 = _6443;
                            float _8128 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _7992 = _6700 - SceneWater_1.gWaterProbe.xyz;
                            float _7994 = max(length(_7992), 0.5);
                            float _7979;
                            if (length(_7992) > 0.5)
                            {
                                _7979 = length(_7992) - textureLod(tex10, vec3(_7992.xzy), 0.0).w;
                            }
                            else
                            {
                                _7979 = -1.0;
                            }
                            float _7980;
                            if (_20029 > 0.0)
                            {
                                vec3 _8006 = _7992 + (_6443 * _20029);
                                vec3 _8159 = vec3(_8006.xzy);
                                vec3 _8161;
                                do
                                {
                                    vec3 _8165 = abs(_8159);
                                    float _8166 = _8165.x;
                                    float _8167 = _8165.y;
                                    float _8170 = max(_8166, max(_8167, _8165.z));
                                    vec3 _8172 = _8159 / vec3(_8170);
                                    vec3 _8187 = (((min(floor(((_8172 * 0.5) + vec3(0.5)) * _8128), vec3(_8128 - 1.0)) + vec3(0.5)) / vec3(_8128)) * 2.0) - vec3(1.0);
                                    if (_8166 >= _8170)
                                    {
                                        _8161 = vec3(_8172.x, _8187.yz);
                                        break;
                                    }
                                    if (_8167 >= _8170)
                                    {
                                        _8161 = vec3(_8187.x, _8172.y, _8187.z);
                                        break;
                                    }
                                    _8161 = vec3(_8187.xy, _8172.z);
                                    break;
                                } while(false);
                                _7979 = _20029;
                                _7980 = length(_8006) - textureLod(tex10, _8161, 0.0).w;
                            }
                            else
                            {
                                float _8003 = _7979;
                                _7979 = 0.0;
                                _7980 = _8003;
                            }
                            int _7981 = 1;
                            bool _7982;
                            float _7987;
                            vec3 _8225;
                            vec3 _8289;
                            for (;;)
                            {
                                bool _8011_ladder_break = false;
                                do
                                {
                                    if (!(_7981 <= 12))
                                    {
                                        _8011_ladder_break = true;
                                        break;
                                    }
                                    float _8020 = float(_7981) * 0.07916666567325592041015625;
                                    float _8023 = (_7994 * _8020) / (1.0 - _8020);
                                    if (_8023 <= _7979)
                                    {
                                        break;
                                    }
                                    vec3 _8029 = _7992 + (_6443 * _8023);
                                    vec3 _8223 = vec3(_8029.xzy);
                                    do
                                    {
                                        vec3 _8229 = abs(_8223);
                                        float _8230 = _8229.x;
                                        float _8231 = _8229.y;
                                        float _8234 = max(_8230, max(_8231, _8229.z));
                                        vec3 _8236 = _8223 / vec3(_8234);
                                        vec3 _8251 = (((min(floor(((_8236 * 0.5) + vec3(0.5)) * _8128), vec3(_8128 - 1.0)) + vec3(0.5)) / vec3(_8128)) * 2.0) - vec3(1.0);
                                        if (_8230 >= _8234)
                                        {
                                            _8225 = vec3(_8236.x, _8251.yz);
                                            break;
                                        }
                                        if (_8231 >= _8234)
                                        {
                                            _8225 = vec3(_8251.x, _8236.y, _8251.z);
                                            break;
                                        }
                                        _8225 = vec3(_8251.xy, _8236.z);
                                        break;
                                    } while(false);
                                    float _8217 = length(_8029) - textureLod(tex10, _8225, 0.0).w;
                                    if (_8217 >= 0.0)
                                    {
                                        _7982 = _7980 < 0.0;
                                    }
                                    else
                                    {
                                        _7982 = false;
                                    }
                                    if (_7982)
                                    {
                                        float _7983 = _7979;
                                        float _7984 = _8023;
                                        float _7985 = _8217;
                                        int _7986 = 0;
                                        for (;;)
                                        {
                                            if (!(_7986 < 5))
                                            {
                                                break;
                                            }
                                            float _8049 = _7984;
                                            float _8051 = (_7983 + _8049) * 0.5;
                                            vec3 _8053 = _7992 + (_6443 * _8051);
                                            vec3 _8287 = vec3(_8053.xzy);
                                            do
                                            {
                                                vec3 _8293 = abs(_8287);
                                                float _8294 = _8293.x;
                                                float _8295 = _8293.y;
                                                float _8298 = max(_8294, max(_8295, _8293.z));
                                                vec3 _8300 = _8287 / vec3(_8298);
                                                vec3 _8315 = (((min(floor(((_8300 * 0.5) + vec3(0.5)) * _8128), vec3(_8128 - 1.0)) + vec3(0.5)) / vec3(_8128)) * 2.0) - vec3(1.0);
                                                if (_8294 >= _8298)
                                                {
                                                    _8289 = vec3(_8300.x, _8315.yz);
                                                    break;
                                                }
                                                if (_8295 >= _8298)
                                                {
                                                    _8289 = vec3(_8315.x, _8300.y, _8315.z);
                                                    break;
                                                }
                                                _8289 = vec3(_8315.xy, _8300.z);
                                                break;
                                            } while(false);
                                            float _8281 = length(_8053) - textureLod(tex10, _8289, 0.0).w;
                                            if (_8281 >= 0.0)
                                            {
                                                _7984 = _8051;
                                                _7985 = _8281;
                                            }
                                            else
                                            {
                                                _7983 = _8051;
                                            }
                                            _7986++;
                                            continue;
                                        }
                                        vec3 _8067 = _7992 + (_6443 * _7984);
                                        if (_7985 <= ((0.5 + ((length(_8067) * 12.0) / _8128)) + (_7984 - _7983)))
                                        {
                                            vec3 _8082 = _7992 + (_6443 * _7983);
                                            float _8344 = length(_8082) - textureLod(tex10, vec3(_8082.xzy), 0.0).w;
                                            float _8359 = length(_8067) - textureLod(tex10, vec3(_8067.xzy), 0.0).w;
                                            if (_8359 > _8344)
                                            {
                                                _7987 = max(_7983 + ((_7984 - _7983) * clamp((-_8344) / (_8359 - _8344), -1.0, 2.0)), 0.5 * _7984);
                                            }
                                            else
                                            {
                                                _7987 = _7984;
                                            }
                                            _7803 = _7992 + (_6443 * _7987);
                                            _7977 = true;
                                            _7978 = true;
                                            _8011_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _7979 = _8023;
                                    _7980 = _8217;
                                    break;
                                } while(false);
                                if (_8011_ladder_break)
                                {
                                    break;
                                }
                                _7981++;
                                continue;
                            }
                            if (_7977)
                            {
                                break;
                            }
                            _7977 = true;
                            _7978 = false;
                            break;
                        } while(false);
                        if (_7978)
                        {
                            vec3 _7833 = normalize(_7803);
                            _20004 = _7833;
                            _19991 = _7833;
                            _19992 = _20005;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20005 = true;
                            vec3 _8367;
                            do
                            {
                                vec3 _8371 = _6700 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8372 = dot(_8371, _6443);
                                float _8375 = dot(_8371, _8371) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8375 >= 0.0)
                                {
                                    _8367 = _6443;
                                    break;
                                }
                                _8367 = normalize(_8371 + (_6443 * ((-_8372) + sqrt(max((_8372 * _8372) - _8375, 0.0)))));
                                break;
                            } while(false);
                            _20004 = _8367;
                        }
                        _19991 = _20004;
                        _19992 = _20005;
                        break;
                    } while(false);
                    vec3 _8395 = vec3(_19991.xzy);
                    float _8410 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8412;
                    do
                    {
                        if (_19992)
                        {
                            _8412 = textureLod(tex14, _8395, _8410);
                            break;
                        }
                        _8412 = textureLod(tex10, _8395, _8410);
                        break;
                    } while(false);
                    vec3 _6444;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8432 = vec2(max(_7008, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19964 = _6443;
                        vec3 _19965 = _6476;
                        vec2 _19968 = _8432 * _8432;
                        vec3 _8439 = _6476 - (_6443 * dot(_6476, _6443));
                        float _8440 = length(_8439);
                        vec3 _8427;
                        if (_8440 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6443.z) < 0.89999997615814208984375)
                            {
                                _8427 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8427 = vec3(1.0, 0.0, 0.0);
                            }
                            _8427 = normalize(cross(cross(_6443, _8427), _6443));
                        }
                        else
                        {
                            _8427 = _8439 / vec3(_8440);
                        }
                        vec3 _8461 = cross(_6443, _8427);
                        int _6445 = 0;
                        _6444 = _8412.xyz;
                        vec3 _8471;
                        bool _8472;
                        vec3 _8473;
                        for (;;)
                        {
                            if (!(_6445 < 32))
                            {
                                break;
                            }
                            if (_6445 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8478 = SceneWater_1.gWaterLights.data[_6445].xyz - _6700;
                                float _8479 = length(_8478);
                                if (_8479 < 0.00999999977648258209228515625)
                                {
                                    _8471 = vec3(0.0);
                                    break;
                                }
                                vec3 _8484 = _8478 / vec3(_8479);
                                float _8486 = dot(_8484, _19964);
                                float _8490 = clamp(dot(_8484, _19965) * 20.0, 0.0, 1.0);
                                if (_8486 < 0.001000000047497451305389404296875)
                                {
                                    _8472 = true;
                                }
                                else
                                {
                                    _8472 = _8490 <= 0.0;
                                }
                                if (_8472)
                                {
                                    _8471 = vec3(0.0);
                                    break;
                                }
                                float _8502 = atan(SceneWater_1.gWaterLights.data[_6445].w / max(_8479, 5.0));
                                float _8503 = _8502 * _8502;
                                vec2 _8506 = _19968 + vec2(_8503);
                                vec2 _8513 = vec2(dot(_8484, _8461), dot(_8484, _8427)) / vec2(_8486);
                                float _8514 = _8513.x;
                                float _8516 = _8506.x;
                                float _8519 = _8513.y;
                                float _8521 = _8506.y;
                                float _8523 = (1.0 + ((_8514 * _8514) / _8516)) + ((_8519 * _8519) / _8521);
                                vec3 _8534 = SceneWater_1.gWaterLightColors.data[_6445].xyz * ((_8503 * _8490) / (((((sqrt(_8516 * _8521) * _8523) * _8523) * _8486) * _8486) * _8486));
                                if (max(_8534.x, max(_8534.y, _8534.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8471 = vec3(0.0);
                                    break;
                                }
                                vec3 _8543 = SceneWater_1.gWaterLights.data[_6445].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8544 = length(_8543);
                                if (_8544 > 0.00999999977648258209228515625)
                                {
                                    _8473 = _8534 * clamp(((textureLod(tex10, vec3((_8543 / vec3(_8544)).xzy), 0.0).w - _8544) / max(SceneWater_1.gWaterLightColors.data[_6445].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8473 = _8534;
                                }
                                _8471 = _8473;
                                break;
                            } while(false);
                            _6445++;
                            _6444 += _8471;
                            continue;
                        }
                    }
                    else
                    {
                        _6444 = _8412.xyz;
                    }
                    vec4 _8591;
                    do
                    {
                        if (_20028 <= 0.0)
                        {
                            _8591 = vec4(0.0);
                            break;
                        }
                        float _8608 = ((_7008 * SceneWater_1.gWaterSsr.fade.y) * _20027) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20026, 0.0500000007450580596923828125)));
                        vec3 _8592;
                        if (false)
                        {
                            float _8624 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8633 = clamp(log2(max(max(_8608, _8608 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8593 = 0;
                            _8592 = vec3(0.0);
                            vec3 _8890;
                            float _9045;
                            float _9062;
                            float _9079;
                            for (;;)
                            {
                                if (!(_8593 < 4))
                                {
                                    break;
                                }
                                vec2 _8654 = vec2(_20025.x, clamp(_20025.y + ((((float(_8593) + _7115) * 0.5) - 1.0) * _8608), SceneWater_1.gWaterSsr.viewport.y, _8624));
                                _8889 = false;
                                do
                                {
                                    float _8903 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20026, 0.0500000007450580596923828125)));
                                    vec2 _8906 = _8654 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8891 = 0;
                                    float _8892 = _8633;
                                    float _8893 = 1.0;
                                    vec3 _8894 = vec3(0.0);
                                    vec2 _8908 = _8654 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8891 < 8))
                                        {
                                            break;
                                        }
                                        if (_8892 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8922 = _8892;
                                        vec4 _8923 = textureLod(tex11, _8906, _8922);
                                        float _9050 = (0.25 + (0.0500000007450580596923828125 * _20026)) + (exp2(_8922) * _8903);
                                        float _9052 = abs(_8923.w - _20026);
                                        if (_9052 < (2.0 * _9050))
                                        {
                                            _9045 = clamp(2.0 - (_9052 / _9050), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9045 = 0.0;
                                        }
                                        float _8930 = _8893;
                                        float _8931 = _9045 * _8930;
                                        vec3 _8935 = _8894 + (_8923.xyz * _8931);
                                        float _8937 = _8930 - _8931;
                                        if (_8937 <= 0.001000000047497451305389404296875)
                                        {
                                            _8889 = true;
                                            _8890 = _8935;
                                            break;
                                        }
                                        _8891++;
                                        _8892 -= 1.0;
                                        _8893 = _8937;
                                        _8894 = _8935;
                                        continue;
                                    }
                                    if (_8889)
                                    {
                                        break;
                                    }
                                    vec4 _8952 = textureLod(tex11, _8906, 0.0);
                                    vec4 _8895 = _8952;
                                    float _9067 = (0.25 + (0.0500000007450580596923828125 * _20026)) + _8903;
                                    float _9069 = abs(_8952.w - _20026);
                                    if (_9069 < (2.0 * _9067))
                                    {
                                        _9062 = clamp(2.0 - (_9069 / _9067), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9062 = 0.0;
                                    }
                                    if (_9062 < 1.0)
                                    {
                                        vec2 _8958 = floor(_8908);
                                        vec2 _8959 = _8908 - _8958;
                                        int _8896 = 0;
                                        vec3 _8898 = vec3(0.0);
                                        float _8897 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8896 < 4))
                                            {
                                                break;
                                            }
                                            int _8968 = _8896;
                                            vec2 _8974 = vec2(float(_8968 & 1), float(_8968 >> 1));
                                            vec2 _8977 = (_8958 + _8974) + vec2(0.5);
                                            vec4 _8985 = texelFetch(tex11, ivec2(int(_8977.x), int(_8977.y)), 0);
                                            vec2 _8989 = mix(vec2(1.0) - _8959, _8959, _8974);
                                            float _9084 = (0.25 + (0.0500000007450580596923828125 * _20026)) + _8903;
                                            float _9086 = abs(_8985.w - _20026);
                                            if (_9086 < (2.0 * _9084))
                                            {
                                                _9079 = clamp(2.0 - (_9086 / _9084), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9079 = 0.0;
                                            }
                                            float _8995 = (_8989.x * _8989.y) * _9079;
                                            _8896++;
                                            _8898 += (_8985.xyz * _8995);
                                            _8897 += _8995;
                                            continue;
                                        }
                                        if (_8897 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9015 = _8895;
                                            vec3 _9018 = mix(_8898 / vec3(_8897), _9015.xyz, vec3(_9062));
                                            vec4 _20370 = _9015;
                                            _20370.x = _9018.x;
                                            _20370.y = _9018.y;
                                            _20370.z = _9018.z;
                                            _8895 = _20370;
                                        }
                                    }
                                    _8889 = true;
                                    _8890 = _8894 + (_8895.xyz * _8893);
                                    break;
                                } while(false);
                                _8593++;
                                _8592 += _8890;
                                continue;
                            }
                            _8592 *= vec3(0.25);
                        }
                        else
                        {
                            _8682 = false;
                            vec3 _8683;
                            do
                            {
                                float _8696 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20026, 0.0500000007450580596923828125)));
                                vec2 _8699 = _20025 / SceneWater_1.gWaterSsr.target.xy;
                                int _8684 = 0;
                                float _8685 = clamp(log2(max(_8608, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8686 = 1.0;
                                vec3 _8687 = vec3(0.0);
                                vec2 _8701 = _20025 - vec2(0.5);
                                float _8838;
                                for (;;)
                                {
                                    if (!(_8684 < 8))
                                    {
                                        break;
                                    }
                                    if (_8685 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8715 = _8685;
                                    vec4 _8716 = textureLod(tex11, _8699, _8715);
                                    float _8843 = (0.25 + (0.0500000007450580596923828125 * _20026)) + (exp2(_8715) * _8696);
                                    float _8845 = abs(_8716.w - _20026);
                                    if (_8845 < (2.0 * _8843))
                                    {
                                        _8838 = clamp(2.0 - (_8845 / _8843), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8838 = 0.0;
                                    }
                                    float _8723 = _8686;
                                    float _8724 = _8838 * _8723;
                                    vec3 _8728 = _8687 + (_8716.xyz * _8724);
                                    float _8730 = _8723 - _8724;
                                    if (_8730 <= 0.001000000047497451305389404296875)
                                    {
                                        _8682 = true;
                                        _8683 = _8728;
                                        break;
                                    }
                                    _8684++;
                                    _8685 -= 1.0;
                                    _8686 = _8730;
                                    _8687 = _8728;
                                    continue;
                                }
                                if (_8682)
                                {
                                    break;
                                }
                                vec4 _8745 = textureLod(tex11, _8699, 0.0);
                                vec4 _8688 = _8745;
                                float _8860 = (0.25 + (0.0500000007450580596923828125 * _20026)) + _8696;
                                float _8862 = abs(_8745.w - _20026);
                                float _8855;
                                if (_8862 < (2.0 * _8860))
                                {
                                    _8855 = clamp(2.0 - (_8862 / _8860), 0.0, 1.0);
                                }
                                else
                                {
                                    _8855 = 0.0;
                                }
                                if (_8855 < 1.0)
                                {
                                    vec2 _8751 = floor(_8701);
                                    vec2 _8752 = _8701 - _8751;
                                    int _8689 = 0;
                                    vec3 _8691 = vec3(0.0);
                                    float _8690 = 0.0;
                                    float _8872;
                                    for (;;)
                                    {
                                        if (!(_8689 < 4))
                                        {
                                            break;
                                        }
                                        int _8761 = _8689;
                                        vec2 _8767 = vec2(float(_8761 & 1), float(_8761 >> 1));
                                        vec2 _8770 = (_8751 + _8767) + vec2(0.5);
                                        vec4 _8778 = texelFetch(tex11, ivec2(int(_8770.x), int(_8770.y)), 0);
                                        vec2 _8782 = mix(vec2(1.0) - _8752, _8752, _8767);
                                        float _8877 = (0.25 + (0.0500000007450580596923828125 * _20026)) + _8696;
                                        float _8879 = abs(_8778.w - _20026);
                                        if (_8879 < (2.0 * _8877))
                                        {
                                            _8872 = clamp(2.0 - (_8879 / _8877), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8872 = 0.0;
                                        }
                                        float _8788 = (_8782.x * _8782.y) * _8872;
                                        _8689++;
                                        _8691 += (_8778.xyz * _8788);
                                        _8690 += _8788;
                                        continue;
                                    }
                                    if (_8690 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8808 = _8688;
                                        vec3 _8811 = mix(_8691 / vec3(_8690), _8808.xyz, vec3(_8855));
                                        vec4 _20364 = _8808;
                                        _20364.x = _8811.x;
                                        _20364.y = _8811.y;
                                        _20364.z = _8811.z;
                                        _8688 = _20364;
                                    }
                                }
                                _8682 = true;
                                _8683 = _8687 + (_8688.xyz * _8686);
                                break;
                            } while(false);
                            _8592 = _8683;
                        }
                        _8591 = vec4(_8592, _20028);
                        break;
                    } while(false);
                    vec3 _9115;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9115 = _8591.xyz * _8591.w;
                            break;
                        }
                        _9115 = mix(_6444, _8591.xyz, vec3(_8591.w));
                        break;
                    } while(false);
                    float _6607 = 1.0 - clamp(dot(_6497, _6468), 0.0, 1.0);
                    float _6608 = _6607 * _6607;
                    float _6446;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6446 = 1.0;
                    }
                    else
                    {
                        _6446 = _5443.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6608) * _6608) * _6607), SceneWater_1.gWaterParams.y);
                    }
                    _5446 = max(_9115 - vec3(1.0), vec3(0.0)) * _6446;
                    vec3 _9171 = clamp(_9115, vec3(0.0), vec3(1.0));
                    vec3 _9139 = _9171 * 12.9200000762939453125;
                    vec3 _9143 = (pow(_9171, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9133;
                    if (_9171.x <= 0.003130800090730190277099609375)
                    {
                        _9133 = _9139.x;
                    }
                    else
                    {
                        _9133 = _9143.x;
                    }
                    float _9134;
                    if (_9171.y <= 0.003130800090730190277099609375)
                    {
                        _9134 = _9139.y;
                    }
                    else
                    {
                        _9134 = _9143.y;
                    }
                    float _9135;
                    if (_9171.z <= 0.003130800090730190277099609375)
                    {
                        _9135 = _9139.z;
                    }
                    else
                    {
                        _9135 = _9143.z;
                    }
                    _5443 = vec4(vec3(_9133, _9134, _9135), _6446);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6223 == 2)
                {
                    vec3 _9172;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9172 = vNormal.xyz;
                    }
                    else
                    {
                        _9172 = _5459;
                    }
                    if (dot(_9172, vView.xyz) > 0.0)
                    {
                        _9172 = -_9172;
                    }
                    vec3 _9376 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9412 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9416 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9420 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9421 = cross(_9416, _9420);
                    vec3 _9430 = vec3(dot(_9376, _9421), dot(_9376, cross(_9420, _9412)), dot(_9376, cross(_9412, _9416))) / vec3(dot(_9412, _9421));
                    vec3 _9197 = -vView.xyz;
                    vec3 _9521 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9525 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9529 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9530 = cross(_9525, _9529);
                    vec3 _9199 = normalize(vec3(dot(_9197, _9530), dot(_9197, cross(_9529, _9521)), dot(_9197, cross(_9521, _9525))) / vec3(dot(_9521, _9530)));
                    vec3 _9630 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9634 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9638 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9639 = cross(_9634, _9638);
                    vec3 _9202 = normalize(vec3(dot(_9172, _9639), dot(_9172, cross(_9638, _9630)), dot(_9172, cross(_9630, _9634))) / vec3(dot(_9630, _9639)));
                    vec3 _9207 = normalize(vec3(_9202.xy * 0.00999999977648258209228515625, _9202.z));
                    vec3 _9173;
                    if (abs(_9207.z) < 0.89999997615814208984375)
                    {
                        _9173 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9173 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9216 = normalize(cross(_9173, _9207));
                    vec2 _9220 = _6209 * SceneWater_1.gWaterParams.x;
                    vec3 _9228 = normalize((_9207 + (_9216 * _9220.x)) + (cross(_9207, _9216) * _9220.y));
                    vec3 _9230 = reflect(-_9199, _9228);
                    float _9231 = dot(_9230, _9207);
                    vec3 _9174;
                    if (_9231 < 0.0)
                    {
                        _9174 = normalize(_9230 - (_9207 * (2.0 * _9231)));
                    }
                    else
                    {
                        _9174 = _9230;
                    }
                    float _9738 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9759 = vec4(_9430, 1.0);
                    vec3 _9767 = vec3(dot(_9759, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9759, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9759, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9806 = _9767 + (vec3(dot(_9207, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9207, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9207, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9767.z))));
                    vec3 _9255 = normalize(vec3(dot(_9174, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9174, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9174, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9844 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19767;
                    float _19768;
                    float _19769;
                    float _19770;
                    float _19771;
                    do
                    {
                        vec2 _19803 = vec2(0.0);
                        float _19804 = 0.0;
                        float _19805 = 0.0;
                        float _19806 = 0.0;
                        float _19807 = 0.0;
                        bool _9866;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9866 = true;
                        }
                        else
                        {
                            _9866 = _9738 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9866)
                        {
                            _9866 = true;
                        }
                        else
                        {
                            _9866 = _9806.z <= 0.0500000007450580596923828125;
                        }
                        if (_9866)
                        {
                            _19767 = _19803;
                            _19768 = _19804;
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            break;
                        }
                        float _9921 = _9255.z;
                        float _9867;
                        if (_9921 < 0.0)
                        {
                            _9867 = min(SceneWater_1.gWaterSsr.params.z, (_9806.z - 0.0500000007450580596923828125) / (-_9921));
                        }
                        else
                        {
                            _9867 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9867 <= 0.0)
                        {
                            _19767 = _19803;
                            _19768 = _19804;
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            break;
                        }
                        vec3 _9938 = _9806 + (_9255 * _9867);
                        float _10227 = _9806.z;
                        vec3 _10248 = vec3((((vec2(((_9806.x * SceneWater_1.gWaterSsr.projection.x) / _10227) + SceneWater_1.gWaterSsr.projection.z, -(((_9806.y * SceneWater_1.gWaterSsr.projection.y) / _10227) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10227);
                        float _10255 = _9938.z;
                        vec3 _10276 = vec3((((vec2(((_9938.x * SceneWater_1.gWaterSsr.projection.x) / _10255) + SceneWater_1.gWaterSsr.projection.z, -(((_9938.y * SceneWater_1.gWaterSsr.projection.y) / _10255) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10255);
                        vec2 _9948 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9950 = _10248.xy;
                        vec2 _9951 = _10276.xy - _9950;
                        float _9952 = length(_9951);
                        float _10280 = _9951.x;
                        float _10277;
                        if (_10280 > 0.0)
                        {
                            _10277 = min(1.0, (_9948.x - _10248.x) / _10280);
                        }
                        else
                        {
                            if (_10280 < 0.0)
                            {
                                _10277 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10248.x) / _10280);
                            }
                            else
                            {
                                _10277 = 1.0;
                            }
                        }
                        float _10299 = _9951.y;
                        if (_10299 > 0.0)
                        {
                            _10277 = min(_10277, (_9948.y - _10248.y) / _10299);
                        }
                        else
                        {
                            if (_10299 < 0.0)
                            {
                                _10277 = min(_10277, (SceneWater_1.gWaterSsr.viewport.y - _10248.y) / _10299);
                            }
                        }
                        float _10320 = max(_10277, 0.0);
                        if ((_9952 * _10320) < 1.5)
                        {
                            _19767 = _19803;
                            _19768 = _19804;
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _19807;
                            break;
                        }
                        int _9961 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9870 = -1.0;
                        _9866 = true;
                        bool _9868 = false;
                        float _9871 = _9806.z;
                        float _9872 = 0.0;
                        bool _9869 = true;
                        float _9873 = 0.0;
                        int _9874 = 0;
                        int _9875 = 0;
                        float _9963 = _10248.z;
                        float _9968 = float(_9961);
                        float _9972 = _10276.z - _9963;
                        float _9876;
                        float _9877;
                        bool _9878;
                        bool _9879;
                        bool _9880;
                        bool _9881;
                        bool _9882;
                        bool _9883;
                        bool _9884;
                        bool _9888;
                        float _9889;
                        float _9890;
                        for (;;)
                        {
                            if (!(_9874 < 128))
                            {
                                _9876 = -1.0;
                                break;
                            }
                            if (_9875 >= _9961)
                            {
                                _9876 = -1.0;
                                break;
                            }
                            float _9991 = (((float(_9875) + 1.0) - _9844) / _9968) * _10320;
                            float _9993 = 1.0 / mix(_9963, _10276.z, _9991);
                            float _9996 = (_9870 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9866)
                            {
                                _9878 = !_9868;
                            }
                            else
                            {
                                _9878 = false;
                            }
                            if (_9878)
                            {
                                _9879 = _9870 > 0.0;
                            }
                            else
                            {
                                _9879 = false;
                            }
                            if (_9879)
                            {
                                _9880 = _9871 < _9996;
                            }
                            else
                            {
                                _9880 = false;
                            }
                            if (_9880)
                            {
                                _9881 = _9996 < _9993;
                            }
                            else
                            {
                                _9881 = false;
                            }
                            if (_9881)
                            {
                                float _10026 = ((1.0 / _9996) - _9963) / _9972;
                                if (_10026 > _9872)
                                {
                                    _9882 = _10026 < _9991;
                                }
                                else
                                {
                                    _9882 = false;
                                }
                                if (_9882)
                                {
                                    _9876 = _10026;
                                    _9877 = _9996;
                                }
                                else
                                {
                                    _9876 = _9991;
                                    _9877 = _9993;
                                }
                            }
                            else
                            {
                                _9882 = _9881;
                                _9876 = _9991;
                                _9877 = _9993;
                            }
                            if (!_9882)
                            {
                                _9875++;
                            }
                            if ((_9876 * _9952) >= 1.5)
                            {
                                float _10048 = _9876;
                                vec2 _10050 = mix(_9950, _10276.xy, vec2(_10048));
                                vec4 _10330 = texelFetch(tex11, ivec2(int(_10050.x), int(_10050.y)), 0);
                                float _10332 = _10330.w;
                                float _10053 = _9877 - _10332;
                                if (_10053 > 0.0)
                                {
                                    _9883 = _9866;
                                }
                                else
                                {
                                    _9883 = false;
                                }
                                if (_9883)
                                {
                                    _9884 = _10053 < (SceneWater_1.gWaterSsr.params.y + abs(_9877 - _9871));
                                }
                                else
                                {
                                    _9884 = false;
                                }
                                if (_9884)
                                {
                                    float _9885 = _9872;
                                    float _9886 = _9876;
                                    int _9887 = 0;
                                    for (;;)
                                    {
                                        if (!(_9887 < 5))
                                        {
                                            break;
                                        }
                                        float _10084 = (_9885 + _9886) * 0.5;
                                        vec2 _10088 = mix(_9950, _10276.xy, vec2(_10084));
                                        if ((1.0 / mix(_9963, _10276.z, _10084)) > texelFetch(tex11, ivec2(int(_10088.x), int(_10088.y)), 0).w)
                                        {
                                            _9889 = _9885;
                                            _9890 = _10084;
                                        }
                                        else
                                        {
                                            _9889 = _10084;
                                            _9890 = _9886;
                                        }
                                        _9885 = _9889;
                                        _9886 = _9890;
                                        _9887++;
                                        continue;
                                    }
                                    float _10106 = 1.0 / mix(_9963, _10276.z, _9885);
                                    float _10109 = 1.0 / mix(_9963, _10276.z, _9886);
                                    vec2 _10114 = mix(_9950, _10276.xy, vec2(_9886));
                                    if ((_10109 - texelFetch(tex11, ivec2(int(_10114.x), int(_10114.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10109 - _10106)))
                                    {
                                        vec2 _10360 = mix(_9950, _10276.xy, vec2(_9885)) - vec2(0.5);
                                        vec2 _10361 = floor(_10360);
                                        vec2 _10362 = _10360 - _10361;
                                        vec2 _10364 = _10361 + vec2(0.5);
                                        vec2 _10366 = _10361 + vec2(1.5, 0.5);
                                        float _10368 = _10362.x;
                                        vec2 _10370 = _10361 + vec2(0.5, 1.5);
                                        vec2 _10372 = _10361 + vec2(1.5);
                                        float _10124 = _10106 - mix(mix(texelFetch(tex11, ivec2(int(_10364.x), int(_10364.y)), 0).w, texelFetch(tex11, ivec2(int(_10366.x), int(_10366.y)), 0).w, _10368), mix(texelFetch(tex11, ivec2(int(_10370.x), int(_10370.y)), 0).w, texelFetch(tex11, ivec2(int(_10372.x), int(_10372.y)), 0).w, _10368), _10362.y);
                                        vec2 _10428 = mix(_9950, _10276.xy, vec2(_9886)) - vec2(0.5);
                                        vec2 _10429 = floor(_10428);
                                        vec2 _10430 = _10428 - _10429;
                                        vec2 _10432 = _10429 + vec2(0.5);
                                        vec2 _10434 = _10429 + vec2(1.5, 0.5);
                                        float _10436 = _10430.x;
                                        vec2 _10438 = _10429 + vec2(0.5, 1.5);
                                        vec2 _10440 = _10429 + vec2(1.5);
                                        float _10129 = _10109 - mix(mix(texelFetch(tex11, ivec2(int(_10432.x), int(_10432.y)), 0).w, texelFetch(tex11, ivec2(int(_10434.x), int(_10434.y)), 0).w, _10436), mix(texelFetch(tex11, ivec2(int(_10438.x), int(_10438.y)), 0).w, texelFetch(tex11, ivec2(int(_10440.x), int(_10440.y)), 0).w, _10436), _10430.y);
                                        if (_10129 > _10124)
                                        {
                                            _9870 = max(_9885 + ((_9886 - _9885) * clamp((-_10124) / (_10129 - _10124), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9870 = _9886;
                                        }
                                        _9876 = _9870;
                                        break;
                                    }
                                }
                                bool _10149 = _10053 <= 0.0;
                                if (_9869)
                                {
                                    _9888 = _10149;
                                }
                                else
                                {
                                    _9888 = false;
                                }
                                _9869 = _9888;
                                _9870 = _10332;
                                _9866 = _10149;
                            }
                            if (_9869)
                            {
                                _9873 = _9876;
                            }
                            _9868 = _9882;
                            _9871 = _9877;
                            _9872 = _9876;
                            _9874++;
                            continue;
                        }
                        if (_9876 < 0.0)
                        {
                            float _10499 = _9806.z;
                            float _10500 = _9938.z - _10499;
                            float _10493;
                            if (abs(_10500) > 9.9999997473787516355514526367188e-05)
                            {
                                _10493 = clamp(((1.0 / mix(_9963, _10276.z, _9873)) - _10499) / _10500, 0.0, 1.0);
                            }
                            else
                            {
                                _10493 = _9873;
                            }
                            float _10510 = _10493 * _9867;
                            _19807 = _10510;
                            _19767 = _19803;
                            _19768 = _19804;
                            _19769 = _19805;
                            _19770 = _19806;
                            _19771 = _10510;
                            break;
                        }
                        vec2 _19832 = mix(_9950, _10276.xy, vec2(_9876));
                        float _19833 = 1.0 / mix(_9963, _10276.z, _9876);
                        float _10517 = _9806.z;
                        float _10518 = _9938.z - _10517;
                        float _10511;
                        if (abs(_10518) > 9.9999997473787516355514526367188e-05)
                        {
                            _10511 = clamp(((1.0 / mix(_9963, _10276.z, _9876)) - _10517) / _10518, 0.0, 1.0);
                        }
                        else
                        {
                            _10511 = _9876;
                        }
                        float _10528 = _10511 * _9867;
                        float _19834 = _10528;
                        float _19836 = _10528;
                        vec2 _10195 = min(_19832 - SceneWater_1.gWaterSsr.viewport.xy, _9948 - _19832) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9877 = clamp(min(_10195.x, _10195.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9877 = 1.0;
                        }
                        _19767 = _19832;
                        _19768 = _19833;
                        _19769 = _19834;
                        _19770 = ((_9877 * clamp((_9921 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19834 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9738));
                        _19771 = _19836;
                        break;
                    } while(false);
                    vec3 _19733;
                    bool _19734;
                    do
                    {
                        vec3 _19746 = _9174;
                        bool _19747 = false;
                        if (_19769 > 0.0)
                        {
                            vec3 _10542 = (_9430 + (_9174 * _19769)) - SceneWater_1.gWaterProbe.xyz;
                            float _10543 = length(_10542);
                            if (_10543 > 0.5)
                            {
                                vec3 _10547 = _10542 / vec3(_10543);
                                _19746 = _10547;
                                _19733 = _10547;
                                _19734 = _19747;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10575;
                            do
                            {
                                vec3 _10576 = _9430;
                                int _10585 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10585 == 1)
                                {
                                    vec3 _10595 = _10576;
                                    vec2 _10601 = abs(_10595.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10606 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10601.x, _10601.y));
                                    if (_10606 <= 0.0)
                                    {
                                        _10575 = _9174;
                                        break;
                                    }
                                    vec3 _10611 = _10576;
                                    _10611.z = clamp(_10611.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10576 = _10611;
                                    float _10577;
                                    if (abs(_9174.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10577 = _9174.x;
                                    }
                                    else
                                    {
                                        _10577 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10578;
                                    if (abs(_9174.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10578 = _9174.y;
                                    }
                                    else
                                    {
                                        _10578 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10579;
                                    if (abs(_9174.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10579 = _9174.z;
                                    }
                                    else
                                    {
                                        _10579 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10636 = _10577;
                                    vec3 _10639 = vec3(_10636, _10578, _10579);
                                    vec3 _10646 = max((SceneWater_1.gWaterBoxMax.xyz - _10576) / _10639, (SceneWater_1.gWaterBoxMin.xyz - _10576) / _10639);
                                    float _10651 = min(_10646.x, min(_10646.y, _10646.z));
                                    if (_10651 <= 0.0)
                                    {
                                        _10575 = _9174;
                                        break;
                                    }
                                    vec3 _10659 = normalize((_10576 + (_9174 * _10651)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9174.z > 0.0)
                                    {
                                        _10577 = _10606 * clamp((_10659.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10577 = _10606;
                                    }
                                    _10575 = normalize(mix(_9174, _10659, vec3(_10577)));
                                    break;
                                }
                                if (_10585 == 2)
                                {
                                    vec3 _10683;
                                    do
                                    {
                                        vec3 _10687 = _10576 - SceneWater_1.gWaterProbe.xyz;
                                        float _10688 = dot(_10687, _9174);
                                        float _10691 = dot(_10687, _10687) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10691 >= 0.0)
                                        {
                                            _10683 = _9174;
                                            break;
                                        }
                                        _10683 = normalize(_10687 + (_9174 * ((-_10688) + sqrt(max((_10688 * _10688) - _10691, 0.0)))));
                                        break;
                                    } while(false);
                                    _10575 = _10683;
                                    break;
                                }
                                _10575 = _9174;
                                break;
                            } while(false);
                            _19746 = _10575;
                            _19733 = _10575;
                            _19734 = _19747;
                            break;
                        }
                        _10706 = false;
                        vec3 _10532;
                        bool _10707;
                        do
                        {
                            _10532 = _9174;
                            float _10857 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10721 = _9430 - SceneWater_1.gWaterProbe.xyz;
                            float _10723 = max(length(_10721), 0.5);
                            float _10708;
                            if (length(_10721) > 0.5)
                            {
                                _10708 = length(_10721) - textureLod(tex10, vec3(_10721.xzy), 0.0).w;
                            }
                            else
                            {
                                _10708 = -1.0;
                            }
                            float _10709;
                            if (_19771 > 0.0)
                            {
                                vec3 _10735 = _10721 + (_9174 * _19771);
                                vec3 _10888 = vec3(_10735.xzy);
                                vec3 _10890;
                                do
                                {
                                    vec3 _10894 = abs(_10888);
                                    float _10895 = _10894.x;
                                    float _10896 = _10894.y;
                                    float _10899 = max(_10895, max(_10896, _10894.z));
                                    vec3 _10901 = _10888 / vec3(_10899);
                                    vec3 _10916 = (((min(floor(((_10901 * 0.5) + vec3(0.5)) * _10857), vec3(_10857 - 1.0)) + vec3(0.5)) / vec3(_10857)) * 2.0) - vec3(1.0);
                                    if (_10895 >= _10899)
                                    {
                                        _10890 = vec3(_10901.x, _10916.yz);
                                        break;
                                    }
                                    if (_10896 >= _10899)
                                    {
                                        _10890 = vec3(_10916.x, _10901.y, _10916.z);
                                        break;
                                    }
                                    _10890 = vec3(_10916.xy, _10901.z);
                                    break;
                                } while(false);
                                _10708 = _19771;
                                _10709 = length(_10735) - textureLod(tex10, _10890, 0.0).w;
                            }
                            else
                            {
                                float _10732 = _10708;
                                _10708 = 0.0;
                                _10709 = _10732;
                            }
                            int _10710 = 1;
                            bool _10711;
                            float _10716;
                            vec3 _10954;
                            vec3 _11018;
                            for (;;)
                            {
                                bool _10740_ladder_break = false;
                                do
                                {
                                    if (!(_10710 <= 12))
                                    {
                                        _10740_ladder_break = true;
                                        break;
                                    }
                                    float _10749 = float(_10710) * 0.07916666567325592041015625;
                                    float _10752 = (_10723 * _10749) / (1.0 - _10749);
                                    if (_10752 <= _10708)
                                    {
                                        break;
                                    }
                                    vec3 _10758 = _10721 + (_9174 * _10752);
                                    vec3 _10952 = vec3(_10758.xzy);
                                    do
                                    {
                                        vec3 _10958 = abs(_10952);
                                        float _10959 = _10958.x;
                                        float _10960 = _10958.y;
                                        float _10963 = max(_10959, max(_10960, _10958.z));
                                        vec3 _10965 = _10952 / vec3(_10963);
                                        vec3 _10980 = (((min(floor(((_10965 * 0.5) + vec3(0.5)) * _10857), vec3(_10857 - 1.0)) + vec3(0.5)) / vec3(_10857)) * 2.0) - vec3(1.0);
                                        if (_10959 >= _10963)
                                        {
                                            _10954 = vec3(_10965.x, _10980.yz);
                                            break;
                                        }
                                        if (_10960 >= _10963)
                                        {
                                            _10954 = vec3(_10980.x, _10965.y, _10980.z);
                                            break;
                                        }
                                        _10954 = vec3(_10980.xy, _10965.z);
                                        break;
                                    } while(false);
                                    float _10946 = length(_10758) - textureLod(tex10, _10954, 0.0).w;
                                    if (_10946 >= 0.0)
                                    {
                                        _10711 = _10709 < 0.0;
                                    }
                                    else
                                    {
                                        _10711 = false;
                                    }
                                    if (_10711)
                                    {
                                        float _10712 = _10708;
                                        float _10713 = _10752;
                                        float _10714 = _10946;
                                        int _10715 = 0;
                                        for (;;)
                                        {
                                            if (!(_10715 < 5))
                                            {
                                                break;
                                            }
                                            float _10778 = _10713;
                                            float _10780 = (_10712 + _10778) * 0.5;
                                            vec3 _10782 = _10721 + (_9174 * _10780);
                                            vec3 _11016 = vec3(_10782.xzy);
                                            do
                                            {
                                                vec3 _11022 = abs(_11016);
                                                float _11023 = _11022.x;
                                                float _11024 = _11022.y;
                                                float _11027 = max(_11023, max(_11024, _11022.z));
                                                vec3 _11029 = _11016 / vec3(_11027);
                                                vec3 _11044 = (((min(floor(((_11029 * 0.5) + vec3(0.5)) * _10857), vec3(_10857 - 1.0)) + vec3(0.5)) / vec3(_10857)) * 2.0) - vec3(1.0);
                                                if (_11023 >= _11027)
                                                {
                                                    _11018 = vec3(_11029.x, _11044.yz);
                                                    break;
                                                }
                                                if (_11024 >= _11027)
                                                {
                                                    _11018 = vec3(_11044.x, _11029.y, _11044.z);
                                                    break;
                                                }
                                                _11018 = vec3(_11044.xy, _11029.z);
                                                break;
                                            } while(false);
                                            float _11010 = length(_10782) - textureLod(tex10, _11018, 0.0).w;
                                            if (_11010 >= 0.0)
                                            {
                                                _10713 = _10780;
                                                _10714 = _11010;
                                            }
                                            else
                                            {
                                                _10712 = _10780;
                                            }
                                            _10715++;
                                            continue;
                                        }
                                        vec3 _10796 = _10721 + (_9174 * _10713);
                                        if (_10714 <= ((0.5 + ((length(_10796) * 12.0) / _10857)) + (_10713 - _10712)))
                                        {
                                            vec3 _10811 = _10721 + (_9174 * _10712);
                                            float _11073 = length(_10811) - textureLod(tex10, vec3(_10811.xzy), 0.0).w;
                                            float _11088 = length(_10796) - textureLod(tex10, vec3(_10796.xzy), 0.0).w;
                                            if (_11088 > _11073)
                                            {
                                                _10716 = max(_10712 + ((_10713 - _10712) * clamp((-_11073) / (_11088 - _11073), -1.0, 2.0)), 0.5 * _10713);
                                            }
                                            else
                                            {
                                                _10716 = _10713;
                                            }
                                            _10532 = _10721 + (_9174 * _10716);
                                            _10706 = true;
                                            _10707 = true;
                                            _10740_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10708 = _10752;
                                    _10709 = _10946;
                                    break;
                                } while(false);
                                if (_10740_ladder_break)
                                {
                                    break;
                                }
                                _10710++;
                                continue;
                            }
                            if (_10706)
                            {
                                break;
                            }
                            _10706 = true;
                            _10707 = false;
                            break;
                        } while(false);
                        if (_10707)
                        {
                            vec3 _10562 = normalize(_10532);
                            _19746 = _10562;
                            _19733 = _10562;
                            _19734 = _19747;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19747 = true;
                            vec3 _11096;
                            do
                            {
                                vec3 _11100 = _9430 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11101 = dot(_11100, _9174);
                                float _11104 = dot(_11100, _11100) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11104 >= 0.0)
                                {
                                    _11096 = _9174;
                                    break;
                                }
                                _11096 = normalize(_11100 + (_9174 * ((-_11101) + sqrt(max((_11101 * _11101) - _11104, 0.0)))));
                                break;
                            } while(false);
                            _19746 = _11096;
                        }
                        _19733 = _19746;
                        _19734 = _19747;
                        break;
                    } while(false);
                    vec3 _11124 = vec3(_19733.xzy);
                    float _11139 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11141;
                    do
                    {
                        if (_19734)
                        {
                            _11141 = textureLod(tex14, _11124, _11139);
                            break;
                        }
                        _11141 = textureLod(tex10, _11124, _11139);
                        break;
                    } while(false);
                    vec3 _9175;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11161 = vec2(max(_9738, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19706 = _9174;
                        vec3 _19707 = _9207;
                        vec2 _19710 = _11161 * _11161;
                        vec3 _11168 = _9207 - (_9174 * dot(_9207, _9174));
                        float _11169 = length(_11168);
                        vec3 _11156;
                        if (_11169 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9174.z) < 0.89999997615814208984375)
                            {
                                _11156 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11156 = vec3(1.0, 0.0, 0.0);
                            }
                            _11156 = normalize(cross(cross(_9174, _11156), _9174));
                        }
                        else
                        {
                            _11156 = _11168 / vec3(_11169);
                        }
                        vec3 _11190 = cross(_9174, _11156);
                        int _9176 = 0;
                        _9175 = _11141.xyz;
                        vec3 _11200;
                        bool _11201;
                        vec3 _11202;
                        for (;;)
                        {
                            if (!(_9176 < 32))
                            {
                                break;
                            }
                            if (_9176 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11207 = SceneWater_1.gWaterLights.data[_9176].xyz - _9430;
                                float _11208 = length(_11207);
                                if (_11208 < 0.00999999977648258209228515625)
                                {
                                    _11200 = vec3(0.0);
                                    break;
                                }
                                vec3 _11213 = _11207 / vec3(_11208);
                                float _11215 = dot(_11213, _19706);
                                float _11219 = clamp(dot(_11213, _19707) * 20.0, 0.0, 1.0);
                                if (_11215 < 0.001000000047497451305389404296875)
                                {
                                    _11201 = true;
                                }
                                else
                                {
                                    _11201 = _11219 <= 0.0;
                                }
                                if (_11201)
                                {
                                    _11200 = vec3(0.0);
                                    break;
                                }
                                float _11231 = atan(SceneWater_1.gWaterLights.data[_9176].w / max(_11208, 5.0));
                                float _11232 = _11231 * _11231;
                                vec2 _11235 = _19710 + vec2(_11232);
                                vec2 _11242 = vec2(dot(_11213, _11190), dot(_11213, _11156)) / vec2(_11215);
                                float _11243 = _11242.x;
                                float _11245 = _11235.x;
                                float _11248 = _11242.y;
                                float _11250 = _11235.y;
                                float _11252 = (1.0 + ((_11243 * _11243) / _11245)) + ((_11248 * _11248) / _11250);
                                vec3 _11263 = SceneWater_1.gWaterLightColors.data[_9176].xyz * ((_11232 * _11219) / (((((sqrt(_11245 * _11250) * _11252) * _11252) * _11215) * _11215) * _11215));
                                if (max(_11263.x, max(_11263.y, _11263.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11200 = vec3(0.0);
                                    break;
                                }
                                vec3 _11272 = SceneWater_1.gWaterLights.data[_9176].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11273 = length(_11272);
                                if (_11273 > 0.00999999977648258209228515625)
                                {
                                    _11202 = _11263 * clamp(((textureLod(tex10, vec3((_11272 / vec3(_11273)).xzy), 0.0).w - _11273) / max(SceneWater_1.gWaterLightColors.data[_9176].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11202 = _11263;
                                }
                                _11200 = _11202;
                                break;
                            } while(false);
                            _9176++;
                            _9175 += _11200;
                            continue;
                        }
                    }
                    else
                    {
                        _9175 = _11141.xyz;
                    }
                    vec4 _11320;
                    do
                    {
                        if (_19770 <= 0.0)
                        {
                            _11320 = vec4(0.0);
                            break;
                        }
                        float _11337 = ((_9738 * SceneWater_1.gWaterSsr.fade.y) * _19769) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19768, 0.0500000007450580596923828125)));
                        vec3 _11321;
                        if (false)
                        {
                            float _11353 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11362 = clamp(log2(max(max(_11337, _11337 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11322 = 0;
                            _11321 = vec3(0.0);
                            vec3 _11619;
                            float _11774;
                            float _11791;
                            float _11808;
                            for (;;)
                            {
                                if (!(_11322 < 4))
                                {
                                    break;
                                }
                                vec2 _11383 = vec2(_19767.x, clamp(_19767.y + ((((float(_11322) + _9844) * 0.5) - 1.0) * _11337), SceneWater_1.gWaterSsr.viewport.y, _11353));
                                _11618 = false;
                                do
                                {
                                    float _11632 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19768, 0.0500000007450580596923828125)));
                                    vec2 _11635 = _11383 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11620 = 0;
                                    float _11621 = _11362;
                                    float _11622 = 1.0;
                                    vec3 _11623 = vec3(0.0);
                                    vec2 _11637 = _11383 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11620 < 8))
                                        {
                                            break;
                                        }
                                        if (_11621 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11651 = _11621;
                                        vec4 _11652 = textureLod(tex11, _11635, _11651);
                                        float _11779 = (0.25 + (0.0500000007450580596923828125 * _19768)) + (exp2(_11651) * _11632);
                                        float _11781 = abs(_11652.w - _19768);
                                        if (_11781 < (2.0 * _11779))
                                        {
                                            _11774 = clamp(2.0 - (_11781 / _11779), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11774 = 0.0;
                                        }
                                        float _11659 = _11622;
                                        float _11660 = _11774 * _11659;
                                        vec3 _11664 = _11623 + (_11652.xyz * _11660);
                                        float _11666 = _11659 - _11660;
                                        if (_11666 <= 0.001000000047497451305389404296875)
                                        {
                                            _11618 = true;
                                            _11619 = _11664;
                                            break;
                                        }
                                        _11620++;
                                        _11621 -= 1.0;
                                        _11622 = _11666;
                                        _11623 = _11664;
                                        continue;
                                    }
                                    if (_11618)
                                    {
                                        break;
                                    }
                                    vec4 _11681 = textureLod(tex11, _11635, 0.0);
                                    vec4 _11624 = _11681;
                                    float _11796 = (0.25 + (0.0500000007450580596923828125 * _19768)) + _11632;
                                    float _11798 = abs(_11681.w - _19768);
                                    if (_11798 < (2.0 * _11796))
                                    {
                                        _11791 = clamp(2.0 - (_11798 / _11796), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11791 = 0.0;
                                    }
                                    if (_11791 < 1.0)
                                    {
                                        vec2 _11687 = floor(_11637);
                                        vec2 _11688 = _11637 - _11687;
                                        int _11625 = 0;
                                        vec3 _11627 = vec3(0.0);
                                        float _11626 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11625 < 4))
                                            {
                                                break;
                                            }
                                            int _11697 = _11625;
                                            vec2 _11703 = vec2(float(_11697 & 1), float(_11697 >> 1));
                                            vec2 _11706 = (_11687 + _11703) + vec2(0.5);
                                            vec4 _11714 = texelFetch(tex11, ivec2(int(_11706.x), int(_11706.y)), 0);
                                            vec2 _11718 = mix(vec2(1.0) - _11688, _11688, _11703);
                                            float _11813 = (0.25 + (0.0500000007450580596923828125 * _19768)) + _11632;
                                            float _11815 = abs(_11714.w - _19768);
                                            if (_11815 < (2.0 * _11813))
                                            {
                                                _11808 = clamp(2.0 - (_11815 / _11813), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11808 = 0.0;
                                            }
                                            float _11724 = (_11718.x * _11718.y) * _11808;
                                            _11625++;
                                            _11627 += (_11714.xyz * _11724);
                                            _11626 += _11724;
                                            continue;
                                        }
                                        if (_11626 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11744 = _11624;
                                            vec3 _11747 = mix(_11627 / vec3(_11626), _11744.xyz, vec3(_11791));
                                            vec4 _20384 = _11744;
                                            _20384.x = _11747.x;
                                            _20384.y = _11747.y;
                                            _20384.z = _11747.z;
                                            _11624 = _20384;
                                        }
                                    }
                                    _11618 = true;
                                    _11619 = _11623 + (_11624.xyz * _11622);
                                    break;
                                } while(false);
                                _11322++;
                                _11321 += _11619;
                                continue;
                            }
                            _11321 *= vec3(0.25);
                        }
                        else
                        {
                            _11411 = false;
                            vec3 _11412;
                            do
                            {
                                float _11425 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19768, 0.0500000007450580596923828125)));
                                vec2 _11428 = _19767 / SceneWater_1.gWaterSsr.target.xy;
                                int _11413 = 0;
                                float _11414 = clamp(log2(max(_11337, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11415 = 1.0;
                                vec3 _11416 = vec3(0.0);
                                vec2 _11430 = _19767 - vec2(0.5);
                                float _11567;
                                for (;;)
                                {
                                    if (!(_11413 < 8))
                                    {
                                        break;
                                    }
                                    if (_11414 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11444 = _11414;
                                    vec4 _11445 = textureLod(tex11, _11428, _11444);
                                    float _11572 = (0.25 + (0.0500000007450580596923828125 * _19768)) + (exp2(_11444) * _11425);
                                    float _11574 = abs(_11445.w - _19768);
                                    if (_11574 < (2.0 * _11572))
                                    {
                                        _11567 = clamp(2.0 - (_11574 / _11572), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11567 = 0.0;
                                    }
                                    float _11452 = _11415;
                                    float _11453 = _11567 * _11452;
                                    vec3 _11457 = _11416 + (_11445.xyz * _11453);
                                    float _11459 = _11452 - _11453;
                                    if (_11459 <= 0.001000000047497451305389404296875)
                                    {
                                        _11411 = true;
                                        _11412 = _11457;
                                        break;
                                    }
                                    _11413++;
                                    _11414 -= 1.0;
                                    _11415 = _11459;
                                    _11416 = _11457;
                                    continue;
                                }
                                if (_11411)
                                {
                                    break;
                                }
                                vec4 _11474 = textureLod(tex11, _11428, 0.0);
                                vec4 _11417 = _11474;
                                float _11589 = (0.25 + (0.0500000007450580596923828125 * _19768)) + _11425;
                                float _11591 = abs(_11474.w - _19768);
                                float _11584;
                                if (_11591 < (2.0 * _11589))
                                {
                                    _11584 = clamp(2.0 - (_11591 / _11589), 0.0, 1.0);
                                }
                                else
                                {
                                    _11584 = 0.0;
                                }
                                if (_11584 < 1.0)
                                {
                                    vec2 _11480 = floor(_11430);
                                    vec2 _11481 = _11430 - _11480;
                                    int _11418 = 0;
                                    vec3 _11420 = vec3(0.0);
                                    float _11419 = 0.0;
                                    float _11601;
                                    for (;;)
                                    {
                                        if (!(_11418 < 4))
                                        {
                                            break;
                                        }
                                        int _11490 = _11418;
                                        vec2 _11496 = vec2(float(_11490 & 1), float(_11490 >> 1));
                                        vec2 _11499 = (_11480 + _11496) + vec2(0.5);
                                        vec4 _11507 = texelFetch(tex11, ivec2(int(_11499.x), int(_11499.y)), 0);
                                        vec2 _11511 = mix(vec2(1.0) - _11481, _11481, _11496);
                                        float _11606 = (0.25 + (0.0500000007450580596923828125 * _19768)) + _11425;
                                        float _11608 = abs(_11507.w - _19768);
                                        if (_11608 < (2.0 * _11606))
                                        {
                                            _11601 = clamp(2.0 - (_11608 / _11606), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11601 = 0.0;
                                        }
                                        float _11517 = (_11511.x * _11511.y) * _11601;
                                        _11418++;
                                        _11420 += (_11507.xyz * _11517);
                                        _11419 += _11517;
                                        continue;
                                    }
                                    if (_11419 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11537 = _11417;
                                        vec3 _11540 = mix(_11420 / vec3(_11419), _11537.xyz, vec3(_11584));
                                        vec4 _20378 = _11537;
                                        _20378.x = _11540.x;
                                        _20378.y = _11540.y;
                                        _20378.z = _11540.z;
                                        _11417 = _20378;
                                    }
                                }
                                _11411 = true;
                                _11412 = _11416 + (_11417.xyz * _11415);
                                break;
                            } while(false);
                            _11321 = _11412;
                        }
                        _11320 = vec4(_11321, _19770);
                        break;
                    } while(false);
                    vec3 _11844;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11844 = _11320.xyz * _11320.w;
                            break;
                        }
                        _11844 = mix(_9175, _11320.xyz, vec3(_11320.w));
                        break;
                    } while(false);
                    float _9338 = 1.0 - clamp(dot(_9228, _9199), 0.0, 1.0);
                    float _9339 = _9338 * _9338;
                    float _9177;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9177 = 1.0;
                    }
                    else
                    {
                        _9177 = _5444.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9339) * _9339) * _9338), SceneWater_1.gWaterParams.y);
                    }
                    _5446 = max(_11844 - vec3(1.0), vec3(0.0)) * _9177;
                    vec3 _11900 = clamp(_11844, vec3(0.0), vec3(1.0));
                    vec3 _11868 = _11900 * 12.9200000762939453125;
                    vec3 _11872 = (pow(_11900, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11862;
                    if (_11900.x <= 0.003130800090730190277099609375)
                    {
                        _11862 = _11868.x;
                    }
                    else
                    {
                        _11862 = _11872.x;
                    }
                    float _11863;
                    if (_11900.y <= 0.003130800090730190277099609375)
                    {
                        _11863 = _11868.y;
                    }
                    else
                    {
                        _11863 = _11872.y;
                    }
                    float _11864;
                    if (_11900.z <= 0.003130800090730190277099609375)
                    {
                        _11864 = _11868.z;
                    }
                    else
                    {
                        _11864 = _11872.z;
                    }
                    _5444 = vec4(vec3(_11862, _11863, _11864), _9177);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6223 == 3)
                {
                    vec3 _11901;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11901 = vNormal.xyz;
                    }
                    else
                    {
                        _11901 = _5459;
                    }
                    if (dot(_11901, vView.xyz) > 0.0)
                    {
                        _11901 = -_11901;
                    }
                    vec3 _12105 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12141 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12145 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12149 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12150 = cross(_12145, _12149);
                    vec3 _12159 = vec3(dot(_12105, _12150), dot(_12105, cross(_12149, _12141)), dot(_12105, cross(_12141, _12145))) / vec3(dot(_12141, _12150));
                    vec3 _11926 = -vView.xyz;
                    vec3 _12250 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12254 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12258 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12259 = cross(_12254, _12258);
                    vec3 _11928 = normalize(vec3(dot(_11926, _12259), dot(_11926, cross(_12258, _12250)), dot(_11926, cross(_12250, _12254))) / vec3(dot(_12250, _12259)));
                    vec3 _12359 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12363 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12367 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12368 = cross(_12363, _12367);
                    vec3 _11931 = normalize(vec3(dot(_11901, _12368), dot(_11901, cross(_12367, _12359)), dot(_11901, cross(_12359, _12363))) / vec3(dot(_12359, _12368)));
                    vec3 _11936 = normalize(vec3(_11931.xy * 0.00999999977648258209228515625, _11931.z));
                    vec3 _11902;
                    if (abs(_11936.z) < 0.89999997615814208984375)
                    {
                        _11902 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11902 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11945 = normalize(cross(_11902, _11936));
                    vec2 _11949 = _6210 * SceneWater_1.gWaterParams.x;
                    vec3 _11957 = normalize((_11936 + (_11945 * _11949.x)) + (cross(_11936, _11945) * _11949.y));
                    vec3 _11959 = reflect(-_11928, _11957);
                    float _11960 = dot(_11959, _11936);
                    vec3 _11903;
                    if (_11960 < 0.0)
                    {
                        _11903 = normalize(_11959 - (_11936 * (2.0 * _11960)));
                    }
                    else
                    {
                        _11903 = _11959;
                    }
                    float _12467 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12488 = vec4(_12159, 1.0);
                    vec3 _12496 = vec3(dot(_12488, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12488, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12488, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12535 = _12496 + (vec3(dot(_11936, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11936, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11936, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12496.z))));
                    vec3 _11984 = normalize(vec3(dot(_11903, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11903, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11903, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12573 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19509;
                    float _19510;
                    float _19511;
                    float _19512;
                    float _19513;
                    do
                    {
                        vec2 _19545 = vec2(0.0);
                        float _19546 = 0.0;
                        float _19547 = 0.0;
                        float _19548 = 0.0;
                        float _19549 = 0.0;
                        bool _12595;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12595 = true;
                        }
                        else
                        {
                            _12595 = _12467 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12595)
                        {
                            _12595 = true;
                        }
                        else
                        {
                            _12595 = _12535.z <= 0.0500000007450580596923828125;
                        }
                        if (_12595)
                        {
                            _19509 = _19545;
                            _19510 = _19546;
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            break;
                        }
                        float _12650 = _11984.z;
                        float _12596;
                        if (_12650 < 0.0)
                        {
                            _12596 = min(SceneWater_1.gWaterSsr.params.z, (_12535.z - 0.0500000007450580596923828125) / (-_12650));
                        }
                        else
                        {
                            _12596 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12596 <= 0.0)
                        {
                            _19509 = _19545;
                            _19510 = _19546;
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            break;
                        }
                        vec3 _12667 = _12535 + (_11984 * _12596);
                        float _12956 = _12535.z;
                        vec3 _12977 = vec3((((vec2(((_12535.x * SceneWater_1.gWaterSsr.projection.x) / _12956) + SceneWater_1.gWaterSsr.projection.z, -(((_12535.y * SceneWater_1.gWaterSsr.projection.y) / _12956) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12956);
                        float _12984 = _12667.z;
                        vec3 _13005 = vec3((((vec2(((_12667.x * SceneWater_1.gWaterSsr.projection.x) / _12984) + SceneWater_1.gWaterSsr.projection.z, -(((_12667.y * SceneWater_1.gWaterSsr.projection.y) / _12984) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12984);
                        vec2 _12677 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12679 = _12977.xy;
                        vec2 _12680 = _13005.xy - _12679;
                        float _12681 = length(_12680);
                        float _13009 = _12680.x;
                        float _13006;
                        if (_13009 > 0.0)
                        {
                            _13006 = min(1.0, (_12677.x - _12977.x) / _13009);
                        }
                        else
                        {
                            if (_13009 < 0.0)
                            {
                                _13006 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _12977.x) / _13009);
                            }
                            else
                            {
                                _13006 = 1.0;
                            }
                        }
                        float _13028 = _12680.y;
                        if (_13028 > 0.0)
                        {
                            _13006 = min(_13006, (_12677.y - _12977.y) / _13028);
                        }
                        else
                        {
                            if (_13028 < 0.0)
                            {
                                _13006 = min(_13006, (SceneWater_1.gWaterSsr.viewport.y - _12977.y) / _13028);
                            }
                        }
                        float _13049 = max(_13006, 0.0);
                        if ((_12681 * _13049) < 1.5)
                        {
                            _19509 = _19545;
                            _19510 = _19546;
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _19549;
                            break;
                        }
                        int _12690 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12599 = -1.0;
                        _12595 = true;
                        bool _12597 = false;
                        float _12600 = _12535.z;
                        float _12601 = 0.0;
                        bool _12598 = true;
                        float _12602 = 0.0;
                        int _12603 = 0;
                        int _12604 = 0;
                        float _12692 = _12977.z;
                        float _12697 = float(_12690);
                        float _12701 = _13005.z - _12692;
                        float _12605;
                        float _12606;
                        bool _12607;
                        bool _12608;
                        bool _12609;
                        bool _12610;
                        bool _12611;
                        bool _12612;
                        bool _12613;
                        bool _12617;
                        float _12618;
                        float _12619;
                        for (;;)
                        {
                            if (!(_12603 < 128))
                            {
                                _12605 = -1.0;
                                break;
                            }
                            if (_12604 >= _12690)
                            {
                                _12605 = -1.0;
                                break;
                            }
                            float _12720 = (((float(_12604) + 1.0) - _12573) / _12697) * _13049;
                            float _12722 = 1.0 / mix(_12692, _13005.z, _12720);
                            float _12725 = (_12599 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12595)
                            {
                                _12607 = !_12597;
                            }
                            else
                            {
                                _12607 = false;
                            }
                            if (_12607)
                            {
                                _12608 = _12599 > 0.0;
                            }
                            else
                            {
                                _12608 = false;
                            }
                            if (_12608)
                            {
                                _12609 = _12600 < _12725;
                            }
                            else
                            {
                                _12609 = false;
                            }
                            if (_12609)
                            {
                                _12610 = _12725 < _12722;
                            }
                            else
                            {
                                _12610 = false;
                            }
                            if (_12610)
                            {
                                float _12755 = ((1.0 / _12725) - _12692) / _12701;
                                if (_12755 > _12601)
                                {
                                    _12611 = _12755 < _12720;
                                }
                                else
                                {
                                    _12611 = false;
                                }
                                if (_12611)
                                {
                                    _12605 = _12755;
                                    _12606 = _12725;
                                }
                                else
                                {
                                    _12605 = _12720;
                                    _12606 = _12722;
                                }
                            }
                            else
                            {
                                _12611 = _12610;
                                _12605 = _12720;
                                _12606 = _12722;
                            }
                            if (!_12611)
                            {
                                _12604++;
                            }
                            if ((_12605 * _12681) >= 1.5)
                            {
                                float _12777 = _12605;
                                vec2 _12779 = mix(_12679, _13005.xy, vec2(_12777));
                                vec4 _13059 = texelFetch(tex11, ivec2(int(_12779.x), int(_12779.y)), 0);
                                float _13061 = _13059.w;
                                float _12782 = _12606 - _13061;
                                if (_12782 > 0.0)
                                {
                                    _12612 = _12595;
                                }
                                else
                                {
                                    _12612 = false;
                                }
                                if (_12612)
                                {
                                    _12613 = _12782 < (SceneWater_1.gWaterSsr.params.y + abs(_12606 - _12600));
                                }
                                else
                                {
                                    _12613 = false;
                                }
                                if (_12613)
                                {
                                    float _12614 = _12601;
                                    float _12615 = _12605;
                                    int _12616 = 0;
                                    for (;;)
                                    {
                                        if (!(_12616 < 5))
                                        {
                                            break;
                                        }
                                        float _12813 = (_12614 + _12615) * 0.5;
                                        vec2 _12817 = mix(_12679, _13005.xy, vec2(_12813));
                                        if ((1.0 / mix(_12692, _13005.z, _12813)) > texelFetch(tex11, ivec2(int(_12817.x), int(_12817.y)), 0).w)
                                        {
                                            _12618 = _12614;
                                            _12619 = _12813;
                                        }
                                        else
                                        {
                                            _12618 = _12813;
                                            _12619 = _12615;
                                        }
                                        _12614 = _12618;
                                        _12615 = _12619;
                                        _12616++;
                                        continue;
                                    }
                                    float _12835 = 1.0 / mix(_12692, _13005.z, _12614);
                                    float _12838 = 1.0 / mix(_12692, _13005.z, _12615);
                                    vec2 _12843 = mix(_12679, _13005.xy, vec2(_12615));
                                    if ((_12838 - texelFetch(tex11, ivec2(int(_12843.x), int(_12843.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12838 - _12835)))
                                    {
                                        vec2 _13089 = mix(_12679, _13005.xy, vec2(_12614)) - vec2(0.5);
                                        vec2 _13090 = floor(_13089);
                                        vec2 _13091 = _13089 - _13090;
                                        vec2 _13093 = _13090 + vec2(0.5);
                                        vec2 _13095 = _13090 + vec2(1.5, 0.5);
                                        float _13097 = _13091.x;
                                        vec2 _13099 = _13090 + vec2(0.5, 1.5);
                                        vec2 _13101 = _13090 + vec2(1.5);
                                        float _12853 = _12835 - mix(mix(texelFetch(tex11, ivec2(int(_13093.x), int(_13093.y)), 0).w, texelFetch(tex11, ivec2(int(_13095.x), int(_13095.y)), 0).w, _13097), mix(texelFetch(tex11, ivec2(int(_13099.x), int(_13099.y)), 0).w, texelFetch(tex11, ivec2(int(_13101.x), int(_13101.y)), 0).w, _13097), _13091.y);
                                        vec2 _13157 = mix(_12679, _13005.xy, vec2(_12615)) - vec2(0.5);
                                        vec2 _13158 = floor(_13157);
                                        vec2 _13159 = _13157 - _13158;
                                        vec2 _13161 = _13158 + vec2(0.5);
                                        vec2 _13163 = _13158 + vec2(1.5, 0.5);
                                        float _13165 = _13159.x;
                                        vec2 _13167 = _13158 + vec2(0.5, 1.5);
                                        vec2 _13169 = _13158 + vec2(1.5);
                                        float _12858 = _12838 - mix(mix(texelFetch(tex11, ivec2(int(_13161.x), int(_13161.y)), 0).w, texelFetch(tex11, ivec2(int(_13163.x), int(_13163.y)), 0).w, _13165), mix(texelFetch(tex11, ivec2(int(_13167.x), int(_13167.y)), 0).w, texelFetch(tex11, ivec2(int(_13169.x), int(_13169.y)), 0).w, _13165), _13159.y);
                                        if (_12858 > _12853)
                                        {
                                            _12599 = max(_12614 + ((_12615 - _12614) * clamp((-_12853) / (_12858 - _12853), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12599 = _12615;
                                        }
                                        _12605 = _12599;
                                        break;
                                    }
                                }
                                bool _12878 = _12782 <= 0.0;
                                if (_12598)
                                {
                                    _12617 = _12878;
                                }
                                else
                                {
                                    _12617 = false;
                                }
                                _12598 = _12617;
                                _12599 = _13061;
                                _12595 = _12878;
                            }
                            if (_12598)
                            {
                                _12602 = _12605;
                            }
                            _12597 = _12611;
                            _12600 = _12606;
                            _12601 = _12605;
                            _12603++;
                            continue;
                        }
                        if (_12605 < 0.0)
                        {
                            float _13228 = _12535.z;
                            float _13229 = _12667.z - _13228;
                            float _13222;
                            if (abs(_13229) > 9.9999997473787516355514526367188e-05)
                            {
                                _13222 = clamp(((1.0 / mix(_12692, _13005.z, _12602)) - _13228) / _13229, 0.0, 1.0);
                            }
                            else
                            {
                                _13222 = _12602;
                            }
                            float _13239 = _13222 * _12596;
                            _19549 = _13239;
                            _19509 = _19545;
                            _19510 = _19546;
                            _19511 = _19547;
                            _19512 = _19548;
                            _19513 = _13239;
                            break;
                        }
                        vec2 _19574 = mix(_12679, _13005.xy, vec2(_12605));
                        float _19575 = 1.0 / mix(_12692, _13005.z, _12605);
                        float _13246 = _12535.z;
                        float _13247 = _12667.z - _13246;
                        float _13240;
                        if (abs(_13247) > 9.9999997473787516355514526367188e-05)
                        {
                            _13240 = clamp(((1.0 / mix(_12692, _13005.z, _12605)) - _13246) / _13247, 0.0, 1.0);
                        }
                        else
                        {
                            _13240 = _12605;
                        }
                        float _13257 = _13240 * _12596;
                        float _19576 = _13257;
                        float _19578 = _13257;
                        vec2 _12924 = min(_19574 - SceneWater_1.gWaterSsr.viewport.xy, _12677 - _19574) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12606 = clamp(min(_12924.x, _12924.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12606 = 1.0;
                        }
                        _19509 = _19574;
                        _19510 = _19575;
                        _19511 = _19576;
                        _19512 = ((_12606 * clamp((_12650 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19576 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12467));
                        _19513 = _19578;
                        break;
                    } while(false);
                    vec3 _19475;
                    bool _19476;
                    do
                    {
                        vec3 _19488 = _11903;
                        bool _19489 = false;
                        if (_19511 > 0.0)
                        {
                            vec3 _13271 = (_12159 + (_11903 * _19511)) - SceneWater_1.gWaterProbe.xyz;
                            float _13272 = length(_13271);
                            if (_13272 > 0.5)
                            {
                                vec3 _13276 = _13271 / vec3(_13272);
                                _19488 = _13276;
                                _19475 = _13276;
                                _19476 = _19489;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13304;
                            do
                            {
                                vec3 _13305 = _12159;
                                int _13314 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13314 == 1)
                                {
                                    vec3 _13324 = _13305;
                                    vec2 _13330 = abs(_13324.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13335 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13330.x, _13330.y));
                                    if (_13335 <= 0.0)
                                    {
                                        _13304 = _11903;
                                        break;
                                    }
                                    vec3 _13340 = _13305;
                                    _13340.z = clamp(_13340.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13305 = _13340;
                                    float _13306;
                                    if (abs(_11903.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13306 = _11903.x;
                                    }
                                    else
                                    {
                                        _13306 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13307;
                                    if (abs(_11903.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13307 = _11903.y;
                                    }
                                    else
                                    {
                                        _13307 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13308;
                                    if (abs(_11903.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13308 = _11903.z;
                                    }
                                    else
                                    {
                                        _13308 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13365 = _13306;
                                    vec3 _13368 = vec3(_13365, _13307, _13308);
                                    vec3 _13375 = max((SceneWater_1.gWaterBoxMax.xyz - _13305) / _13368, (SceneWater_1.gWaterBoxMin.xyz - _13305) / _13368);
                                    float _13380 = min(_13375.x, min(_13375.y, _13375.z));
                                    if (_13380 <= 0.0)
                                    {
                                        _13304 = _11903;
                                        break;
                                    }
                                    vec3 _13388 = normalize((_13305 + (_11903 * _13380)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11903.z > 0.0)
                                    {
                                        _13306 = _13335 * clamp((_13388.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13306 = _13335;
                                    }
                                    _13304 = normalize(mix(_11903, _13388, vec3(_13306)));
                                    break;
                                }
                                if (_13314 == 2)
                                {
                                    vec3 _13412;
                                    do
                                    {
                                        vec3 _13416 = _13305 - SceneWater_1.gWaterProbe.xyz;
                                        float _13417 = dot(_13416, _11903);
                                        float _13420 = dot(_13416, _13416) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13420 >= 0.0)
                                        {
                                            _13412 = _11903;
                                            break;
                                        }
                                        _13412 = normalize(_13416 + (_11903 * ((-_13417) + sqrt(max((_13417 * _13417) - _13420, 0.0)))));
                                        break;
                                    } while(false);
                                    _13304 = _13412;
                                    break;
                                }
                                _13304 = _11903;
                                break;
                            } while(false);
                            _19488 = _13304;
                            _19475 = _13304;
                            _19476 = _19489;
                            break;
                        }
                        _13435 = false;
                        vec3 _13261;
                        bool _13436;
                        do
                        {
                            _13261 = _11903;
                            float _13586 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13450 = _12159 - SceneWater_1.gWaterProbe.xyz;
                            float _13452 = max(length(_13450), 0.5);
                            float _13437;
                            if (length(_13450) > 0.5)
                            {
                                _13437 = length(_13450) - textureLod(tex10, vec3(_13450.xzy), 0.0).w;
                            }
                            else
                            {
                                _13437 = -1.0;
                            }
                            float _13438;
                            if (_19513 > 0.0)
                            {
                                vec3 _13464 = _13450 + (_11903 * _19513);
                                vec3 _13617 = vec3(_13464.xzy);
                                vec3 _13619;
                                do
                                {
                                    vec3 _13623 = abs(_13617);
                                    float _13624 = _13623.x;
                                    float _13625 = _13623.y;
                                    float _13628 = max(_13624, max(_13625, _13623.z));
                                    vec3 _13630 = _13617 / vec3(_13628);
                                    vec3 _13645 = (((min(floor(((_13630 * 0.5) + vec3(0.5)) * _13586), vec3(_13586 - 1.0)) + vec3(0.5)) / vec3(_13586)) * 2.0) - vec3(1.0);
                                    if (_13624 >= _13628)
                                    {
                                        _13619 = vec3(_13630.x, _13645.yz);
                                        break;
                                    }
                                    if (_13625 >= _13628)
                                    {
                                        _13619 = vec3(_13645.x, _13630.y, _13645.z);
                                        break;
                                    }
                                    _13619 = vec3(_13645.xy, _13630.z);
                                    break;
                                } while(false);
                                _13437 = _19513;
                                _13438 = length(_13464) - textureLod(tex10, _13619, 0.0).w;
                            }
                            else
                            {
                                float _13461 = _13437;
                                _13437 = 0.0;
                                _13438 = _13461;
                            }
                            int _13439 = 1;
                            bool _13440;
                            float _13445;
                            vec3 _13683;
                            vec3 _13747;
                            for (;;)
                            {
                                bool _13469_ladder_break = false;
                                do
                                {
                                    if (!(_13439 <= 12))
                                    {
                                        _13469_ladder_break = true;
                                        break;
                                    }
                                    float _13478 = float(_13439) * 0.07916666567325592041015625;
                                    float _13481 = (_13452 * _13478) / (1.0 - _13478);
                                    if (_13481 <= _13437)
                                    {
                                        break;
                                    }
                                    vec3 _13487 = _13450 + (_11903 * _13481);
                                    vec3 _13681 = vec3(_13487.xzy);
                                    do
                                    {
                                        vec3 _13687 = abs(_13681);
                                        float _13688 = _13687.x;
                                        float _13689 = _13687.y;
                                        float _13692 = max(_13688, max(_13689, _13687.z));
                                        vec3 _13694 = _13681 / vec3(_13692);
                                        vec3 _13709 = (((min(floor(((_13694 * 0.5) + vec3(0.5)) * _13586), vec3(_13586 - 1.0)) + vec3(0.5)) / vec3(_13586)) * 2.0) - vec3(1.0);
                                        if (_13688 >= _13692)
                                        {
                                            _13683 = vec3(_13694.x, _13709.yz);
                                            break;
                                        }
                                        if (_13689 >= _13692)
                                        {
                                            _13683 = vec3(_13709.x, _13694.y, _13709.z);
                                            break;
                                        }
                                        _13683 = vec3(_13709.xy, _13694.z);
                                        break;
                                    } while(false);
                                    float _13675 = length(_13487) - textureLod(tex10, _13683, 0.0).w;
                                    if (_13675 >= 0.0)
                                    {
                                        _13440 = _13438 < 0.0;
                                    }
                                    else
                                    {
                                        _13440 = false;
                                    }
                                    if (_13440)
                                    {
                                        float _13441 = _13437;
                                        float _13442 = _13481;
                                        float _13443 = _13675;
                                        int _13444 = 0;
                                        for (;;)
                                        {
                                            if (!(_13444 < 5))
                                            {
                                                break;
                                            }
                                            float _13507 = _13442;
                                            float _13509 = (_13441 + _13507) * 0.5;
                                            vec3 _13511 = _13450 + (_11903 * _13509);
                                            vec3 _13745 = vec3(_13511.xzy);
                                            do
                                            {
                                                vec3 _13751 = abs(_13745);
                                                float _13752 = _13751.x;
                                                float _13753 = _13751.y;
                                                float _13756 = max(_13752, max(_13753, _13751.z));
                                                vec3 _13758 = _13745 / vec3(_13756);
                                                vec3 _13773 = (((min(floor(((_13758 * 0.5) + vec3(0.5)) * _13586), vec3(_13586 - 1.0)) + vec3(0.5)) / vec3(_13586)) * 2.0) - vec3(1.0);
                                                if (_13752 >= _13756)
                                                {
                                                    _13747 = vec3(_13758.x, _13773.yz);
                                                    break;
                                                }
                                                if (_13753 >= _13756)
                                                {
                                                    _13747 = vec3(_13773.x, _13758.y, _13773.z);
                                                    break;
                                                }
                                                _13747 = vec3(_13773.xy, _13758.z);
                                                break;
                                            } while(false);
                                            float _13739 = length(_13511) - textureLod(tex10, _13747, 0.0).w;
                                            if (_13739 >= 0.0)
                                            {
                                                _13442 = _13509;
                                                _13443 = _13739;
                                            }
                                            else
                                            {
                                                _13441 = _13509;
                                            }
                                            _13444++;
                                            continue;
                                        }
                                        vec3 _13525 = _13450 + (_11903 * _13442);
                                        if (_13443 <= ((0.5 + ((length(_13525) * 12.0) / _13586)) + (_13442 - _13441)))
                                        {
                                            vec3 _13540 = _13450 + (_11903 * _13441);
                                            float _13802 = length(_13540) - textureLod(tex10, vec3(_13540.xzy), 0.0).w;
                                            float _13817 = length(_13525) - textureLod(tex10, vec3(_13525.xzy), 0.0).w;
                                            if (_13817 > _13802)
                                            {
                                                _13445 = max(_13441 + ((_13442 - _13441) * clamp((-_13802) / (_13817 - _13802), -1.0, 2.0)), 0.5 * _13442);
                                            }
                                            else
                                            {
                                                _13445 = _13442;
                                            }
                                            _13261 = _13450 + (_11903 * _13445);
                                            _13435 = true;
                                            _13436 = true;
                                            _13469_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13437 = _13481;
                                    _13438 = _13675;
                                    break;
                                } while(false);
                                if (_13469_ladder_break)
                                {
                                    break;
                                }
                                _13439++;
                                continue;
                            }
                            if (_13435)
                            {
                                break;
                            }
                            _13435 = true;
                            _13436 = false;
                            break;
                        } while(false);
                        if (_13436)
                        {
                            vec3 _13291 = normalize(_13261);
                            _19488 = _13291;
                            _19475 = _13291;
                            _19476 = _19489;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19489 = true;
                            vec3 _13825;
                            do
                            {
                                vec3 _13829 = _12159 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13830 = dot(_13829, _11903);
                                float _13833 = dot(_13829, _13829) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13833 >= 0.0)
                                {
                                    _13825 = _11903;
                                    break;
                                }
                                _13825 = normalize(_13829 + (_11903 * ((-_13830) + sqrt(max((_13830 * _13830) - _13833, 0.0)))));
                                break;
                            } while(false);
                            _19488 = _13825;
                        }
                        _19475 = _19488;
                        _19476 = _19489;
                        break;
                    } while(false);
                    vec3 _13853 = vec3(_19475.xzy);
                    float _13868 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13870;
                    do
                    {
                        if (_19476)
                        {
                            _13870 = textureLod(tex14, _13853, _13868);
                            break;
                        }
                        _13870 = textureLod(tex10, _13853, _13868);
                        break;
                    } while(false);
                    vec3 _11904;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13890 = vec2(max(_12467, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19448 = _11903;
                        vec3 _19449 = _11936;
                        vec2 _19452 = _13890 * _13890;
                        vec3 _13897 = _11936 - (_11903 * dot(_11936, _11903));
                        float _13898 = length(_13897);
                        vec3 _13885;
                        if (_13898 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11903.z) < 0.89999997615814208984375)
                            {
                                _13885 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13885 = vec3(1.0, 0.0, 0.0);
                            }
                            _13885 = normalize(cross(cross(_11903, _13885), _11903));
                        }
                        else
                        {
                            _13885 = _13897 / vec3(_13898);
                        }
                        vec3 _13919 = cross(_11903, _13885);
                        int _11905 = 0;
                        _11904 = _13870.xyz;
                        vec3 _13929;
                        bool _13930;
                        vec3 _13931;
                        for (;;)
                        {
                            if (!(_11905 < 32))
                            {
                                break;
                            }
                            if (_11905 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13936 = SceneWater_1.gWaterLights.data[_11905].xyz - _12159;
                                float _13937 = length(_13936);
                                if (_13937 < 0.00999999977648258209228515625)
                                {
                                    _13929 = vec3(0.0);
                                    break;
                                }
                                vec3 _13942 = _13936 / vec3(_13937);
                                float _13944 = dot(_13942, _19448);
                                float _13948 = clamp(dot(_13942, _19449) * 20.0, 0.0, 1.0);
                                if (_13944 < 0.001000000047497451305389404296875)
                                {
                                    _13930 = true;
                                }
                                else
                                {
                                    _13930 = _13948 <= 0.0;
                                }
                                if (_13930)
                                {
                                    _13929 = vec3(0.0);
                                    break;
                                }
                                float _13960 = atan(SceneWater_1.gWaterLights.data[_11905].w / max(_13937, 5.0));
                                float _13961 = _13960 * _13960;
                                vec2 _13964 = _19452 + vec2(_13961);
                                vec2 _13971 = vec2(dot(_13942, _13919), dot(_13942, _13885)) / vec2(_13944);
                                float _13972 = _13971.x;
                                float _13974 = _13964.x;
                                float _13977 = _13971.y;
                                float _13979 = _13964.y;
                                float _13981 = (1.0 + ((_13972 * _13972) / _13974)) + ((_13977 * _13977) / _13979);
                                vec3 _13992 = SceneWater_1.gWaterLightColors.data[_11905].xyz * ((_13961 * _13948) / (((((sqrt(_13974 * _13979) * _13981) * _13981) * _13944) * _13944) * _13944));
                                if (max(_13992.x, max(_13992.y, _13992.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13929 = vec3(0.0);
                                    break;
                                }
                                vec3 _14001 = SceneWater_1.gWaterLights.data[_11905].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14002 = length(_14001);
                                if (_14002 > 0.00999999977648258209228515625)
                                {
                                    _13931 = _13992 * clamp(((textureLod(tex10, vec3((_14001 / vec3(_14002)).xzy), 0.0).w - _14002) / max(SceneWater_1.gWaterLightColors.data[_11905].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13931 = _13992;
                                }
                                _13929 = _13931;
                                break;
                            } while(false);
                            _11905++;
                            _11904 += _13929;
                            continue;
                        }
                    }
                    else
                    {
                        _11904 = _13870.xyz;
                    }
                    vec4 _14049;
                    do
                    {
                        if (_19512 <= 0.0)
                        {
                            _14049 = vec4(0.0);
                            break;
                        }
                        float _14066 = ((_12467 * SceneWater_1.gWaterSsr.fade.y) * _19511) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19510, 0.0500000007450580596923828125)));
                        vec3 _14050;
                        if (false)
                        {
                            float _14082 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14091 = clamp(log2(max(max(_14066, _14066 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14051 = 0;
                            _14050 = vec3(0.0);
                            vec3 _14348;
                            float _14503;
                            float _14520;
                            float _14537;
                            for (;;)
                            {
                                if (!(_14051 < 4))
                                {
                                    break;
                                }
                                vec2 _14112 = vec2(_19509.x, clamp(_19509.y + ((((float(_14051) + _12573) * 0.5) - 1.0) * _14066), SceneWater_1.gWaterSsr.viewport.y, _14082));
                                _14347 = false;
                                do
                                {
                                    float _14361 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19510, 0.0500000007450580596923828125)));
                                    vec2 _14364 = _14112 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14349 = 0;
                                    float _14350 = _14091;
                                    float _14351 = 1.0;
                                    vec3 _14352 = vec3(0.0);
                                    vec2 _14366 = _14112 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14349 < 8))
                                        {
                                            break;
                                        }
                                        if (_14350 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14380 = _14350;
                                        vec4 _14381 = textureLod(tex11, _14364, _14380);
                                        float _14508 = (0.25 + (0.0500000007450580596923828125 * _19510)) + (exp2(_14380) * _14361);
                                        float _14510 = abs(_14381.w - _19510);
                                        if (_14510 < (2.0 * _14508))
                                        {
                                            _14503 = clamp(2.0 - (_14510 / _14508), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14503 = 0.0;
                                        }
                                        float _14388 = _14351;
                                        float _14389 = _14503 * _14388;
                                        vec3 _14393 = _14352 + (_14381.xyz * _14389);
                                        float _14395 = _14388 - _14389;
                                        if (_14395 <= 0.001000000047497451305389404296875)
                                        {
                                            _14347 = true;
                                            _14348 = _14393;
                                            break;
                                        }
                                        _14349++;
                                        _14350 -= 1.0;
                                        _14351 = _14395;
                                        _14352 = _14393;
                                        continue;
                                    }
                                    if (_14347)
                                    {
                                        break;
                                    }
                                    vec4 _14410 = textureLod(tex11, _14364, 0.0);
                                    vec4 _14353 = _14410;
                                    float _14525 = (0.25 + (0.0500000007450580596923828125 * _19510)) + _14361;
                                    float _14527 = abs(_14410.w - _19510);
                                    if (_14527 < (2.0 * _14525))
                                    {
                                        _14520 = clamp(2.0 - (_14527 / _14525), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14520 = 0.0;
                                    }
                                    if (_14520 < 1.0)
                                    {
                                        vec2 _14416 = floor(_14366);
                                        vec2 _14417 = _14366 - _14416;
                                        int _14354 = 0;
                                        vec3 _14356 = vec3(0.0);
                                        float _14355 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14354 < 4))
                                            {
                                                break;
                                            }
                                            int _14426 = _14354;
                                            vec2 _14432 = vec2(float(_14426 & 1), float(_14426 >> 1));
                                            vec2 _14435 = (_14416 + _14432) + vec2(0.5);
                                            vec4 _14443 = texelFetch(tex11, ivec2(int(_14435.x), int(_14435.y)), 0);
                                            vec2 _14447 = mix(vec2(1.0) - _14417, _14417, _14432);
                                            float _14542 = (0.25 + (0.0500000007450580596923828125 * _19510)) + _14361;
                                            float _14544 = abs(_14443.w - _19510);
                                            if (_14544 < (2.0 * _14542))
                                            {
                                                _14537 = clamp(2.0 - (_14544 / _14542), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14537 = 0.0;
                                            }
                                            float _14453 = (_14447.x * _14447.y) * _14537;
                                            _14354++;
                                            _14356 += (_14443.xyz * _14453);
                                            _14355 += _14453;
                                            continue;
                                        }
                                        if (_14355 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14473 = _14353;
                                            vec3 _14476 = mix(_14356 / vec3(_14355), _14473.xyz, vec3(_14520));
                                            vec4 _20398 = _14473;
                                            _20398.x = _14476.x;
                                            _20398.y = _14476.y;
                                            _20398.z = _14476.z;
                                            _14353 = _20398;
                                        }
                                    }
                                    _14347 = true;
                                    _14348 = _14352 + (_14353.xyz * _14351);
                                    break;
                                } while(false);
                                _14051++;
                                _14050 += _14348;
                                continue;
                            }
                            _14050 *= vec3(0.25);
                        }
                        else
                        {
                            _14140 = false;
                            vec3 _14141;
                            do
                            {
                                float _14154 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19510, 0.0500000007450580596923828125)));
                                vec2 _14157 = _19509 / SceneWater_1.gWaterSsr.target.xy;
                                int _14142 = 0;
                                float _14143 = clamp(log2(max(_14066, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14144 = 1.0;
                                vec3 _14145 = vec3(0.0);
                                vec2 _14159 = _19509 - vec2(0.5);
                                float _14296;
                                for (;;)
                                {
                                    if (!(_14142 < 8))
                                    {
                                        break;
                                    }
                                    if (_14143 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14173 = _14143;
                                    vec4 _14174 = textureLod(tex11, _14157, _14173);
                                    float _14301 = (0.25 + (0.0500000007450580596923828125 * _19510)) + (exp2(_14173) * _14154);
                                    float _14303 = abs(_14174.w - _19510);
                                    if (_14303 < (2.0 * _14301))
                                    {
                                        _14296 = clamp(2.0 - (_14303 / _14301), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14296 = 0.0;
                                    }
                                    float _14181 = _14144;
                                    float _14182 = _14296 * _14181;
                                    vec3 _14186 = _14145 + (_14174.xyz * _14182);
                                    float _14188 = _14181 - _14182;
                                    if (_14188 <= 0.001000000047497451305389404296875)
                                    {
                                        _14140 = true;
                                        _14141 = _14186;
                                        break;
                                    }
                                    _14142++;
                                    _14143 -= 1.0;
                                    _14144 = _14188;
                                    _14145 = _14186;
                                    continue;
                                }
                                if (_14140)
                                {
                                    break;
                                }
                                vec4 _14203 = textureLod(tex11, _14157, 0.0);
                                vec4 _14146 = _14203;
                                float _14318 = (0.25 + (0.0500000007450580596923828125 * _19510)) + _14154;
                                float _14320 = abs(_14203.w - _19510);
                                float _14313;
                                if (_14320 < (2.0 * _14318))
                                {
                                    _14313 = clamp(2.0 - (_14320 / _14318), 0.0, 1.0);
                                }
                                else
                                {
                                    _14313 = 0.0;
                                }
                                if (_14313 < 1.0)
                                {
                                    vec2 _14209 = floor(_14159);
                                    vec2 _14210 = _14159 - _14209;
                                    int _14147 = 0;
                                    vec3 _14149 = vec3(0.0);
                                    float _14148 = 0.0;
                                    float _14330;
                                    for (;;)
                                    {
                                        if (!(_14147 < 4))
                                        {
                                            break;
                                        }
                                        int _14219 = _14147;
                                        vec2 _14225 = vec2(float(_14219 & 1), float(_14219 >> 1));
                                        vec2 _14228 = (_14209 + _14225) + vec2(0.5);
                                        vec4 _14236 = texelFetch(tex11, ivec2(int(_14228.x), int(_14228.y)), 0);
                                        vec2 _14240 = mix(vec2(1.0) - _14210, _14210, _14225);
                                        float _14335 = (0.25 + (0.0500000007450580596923828125 * _19510)) + _14154;
                                        float _14337 = abs(_14236.w - _19510);
                                        if (_14337 < (2.0 * _14335))
                                        {
                                            _14330 = clamp(2.0 - (_14337 / _14335), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14330 = 0.0;
                                        }
                                        float _14246 = (_14240.x * _14240.y) * _14330;
                                        _14147++;
                                        _14149 += (_14236.xyz * _14246);
                                        _14148 += _14246;
                                        continue;
                                    }
                                    if (_14148 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14266 = _14146;
                                        vec3 _14269 = mix(_14149 / vec3(_14148), _14266.xyz, vec3(_14313));
                                        vec4 _20392 = _14266;
                                        _20392.x = _14269.x;
                                        _20392.y = _14269.y;
                                        _20392.z = _14269.z;
                                        _14146 = _20392;
                                    }
                                }
                                _14140 = true;
                                _14141 = _14145 + (_14146.xyz * _14144);
                                break;
                            } while(false);
                            _14050 = _14141;
                        }
                        _14049 = vec4(_14050, _19512);
                        break;
                    } while(false);
                    vec3 _14573;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14573 = _14049.xyz * _14049.w;
                            break;
                        }
                        _14573 = mix(_11904, _14049.xyz, vec3(_14049.w));
                        break;
                    } while(false);
                    float _12067 = 1.0 - clamp(dot(_11957, _11928), 0.0, 1.0);
                    float _12068 = _12067 * _12067;
                    float _11906;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11906 = 1.0;
                    }
                    else
                    {
                        _11906 = _5445.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12068) * _12068) * _12067), SceneWater_1.gWaterParams.y);
                    }
                    _5446 = max(_14573 - vec3(1.0), vec3(0.0)) * _11906;
                    vec3 _14629 = clamp(_14573, vec3(0.0), vec3(1.0));
                    vec3 _14597 = _14629 * 12.9200000762939453125;
                    vec3 _14601 = (pow(_14629, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14591;
                    if (_14629.x <= 0.003130800090730190277099609375)
                    {
                        _14591 = _14597.x;
                    }
                    else
                    {
                        _14591 = _14601.x;
                    }
                    float _14592;
                    if (_14629.y <= 0.003130800090730190277099609375)
                    {
                        _14592 = _14597.y;
                    }
                    else
                    {
                        _14592 = _14601.y;
                    }
                    float _14593;
                    if (_14629.z <= 0.003130800090730190277099609375)
                    {
                        _14593 = _14597.z;
                    }
                    else
                    {
                        _14593 = _14601.z;
                    }
                    _5445 = vec4(vec3(_14591, _14592, _14593), _11906);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5437 = _203;
    }
    else
    {
        _5437 = vDiffuse;
    }
    vec4 _14630;
    if (STAGES > 0)
    {
        int _14670 = S0_COLOR_ARG1 & 15;
        vec4 _14667;
        if (_14670 == 0)
        {
            _14667 = _5437;
        }
        else
        {
            if (_14670 == 2)
            {
                _14667 = _5946;
            }
            else
            {
                if (_14670 == 3)
                {
                    _14667 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14667 = _5437;
                }
            }
        }
        int _14687 = S0_COLOR_ARG2 & 15;
        vec4 _14684;
        if (_14687 == 0)
        {
            _14684 = _5437;
        }
        else
        {
            if (_14687 == 2)
            {
                _14684 = _5946;
            }
            else
            {
                if (_14687 == 3)
                {
                    _14684 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14684 = _5437;
                }
            }
        }
        vec4 _14701;
        if (S0_COLOR_OP == 2)
        {
            _14701 = _14667;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14701 = _14684;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14701 = _14667 * _14684;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14701 = (_14667 * _14684) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14701 = _14667 + _14684;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14701 = mix(_14684, _14667, vec4(_5946.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14701 = mix(_14684, _14667, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14701 = mix(_14684, _14667, vec4(_5437.w));
                                    }
                                    else
                                    {
                                        _14701 = _5437;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14753 = S0_ALPHA_ARG1 & 15;
        vec4 _14750;
        if (_14753 == 0)
        {
            _14750 = _5437;
        }
        else
        {
            if (_14753 == 2)
            {
                _14750 = _5946;
            }
            else
            {
                if (_14753 == 3)
                {
                    _14750 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14750 = _5437;
                }
            }
        }
        int _14770 = S0_ALPHA_ARG2 & 15;
        vec4 _14767;
        if (_14770 == 0)
        {
            _14767 = _5437;
        }
        else
        {
            if (_14770 == 2)
            {
                _14767 = _5946;
            }
            else
            {
                if (_14770 == 3)
                {
                    _14767 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14767 = _5437;
                }
            }
        }
        vec4 _14784;
        if (S0_ALPHA_OP == 2)
        {
            _14784 = _14750;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14784 = _14767;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14784 = _14750 * _14767;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14784 = (_14750 * _14767) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14784 = _14750 + _14767;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14784 = mix(_14767, _14750, vec4(_5946.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14784 = mix(_14767, _14750, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14784 = mix(_14767, _14750, vec4(_5437.w));
                                    }
                                    else
                                    {
                                        _14784 = _5437;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14630 = vec4(_14701.xyz, _14784.w);
    }
    else
    {
        _14630 = _5437;
    }
    if (STAGES > 1)
    {
        int _14847 = S1_COLOR_ARG1 & 15;
        vec4 _14844;
        if (_14847 == 0)
        {
            _14844 = _5437;
        }
        else
        {
            if (_14847 == 2)
            {
                _14844 = _5443;
            }
            else
            {
                if (_14847 == 3)
                {
                    _14844 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14844 = _14630;
                }
            }
        }
        int _14864 = S1_COLOR_ARG2 & 15;
        vec4 _14861;
        if (_14864 == 0)
        {
            _14861 = _5437;
        }
        else
        {
            if (_14864 == 2)
            {
                _14861 = _5443;
            }
            else
            {
                if (_14864 == 3)
                {
                    _14861 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14861 = _14630;
                }
            }
        }
        vec4 _14878;
        if (S1_COLOR_OP == 2)
        {
            _14878 = _14844;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14878 = _14861;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14878 = _14844 * _14861;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14878 = (_14844 * _14861) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14878 = _14844 + _14861;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14878 = mix(_14861, _14844, vec4(_5443.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14878 = mix(_14861, _14844, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14878 = mix(_14861, _14844, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _14878 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14930 = S1_ALPHA_ARG1 & 15;
        vec4 _14927;
        if (_14930 == 0)
        {
            _14927 = _5437;
        }
        else
        {
            if (_14930 == 2)
            {
                _14927 = _5443;
            }
            else
            {
                if (_14930 == 3)
                {
                    _14927 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14927 = _14630;
                }
            }
        }
        int _14947 = S1_ALPHA_ARG2 & 15;
        vec4 _14944;
        if (_14947 == 0)
        {
            _14944 = _5437;
        }
        else
        {
            if (_14947 == 2)
            {
                _14944 = _5443;
            }
            else
            {
                if (_14947 == 3)
                {
                    _14944 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14944 = _14630;
                }
            }
        }
        vec4 _14961;
        if (S1_ALPHA_OP == 2)
        {
            _14961 = _14927;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _14961 = _14944;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _14961 = _14927 * _14944;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _14961 = (_14927 * _14944) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _14961 = _14927 + _14944;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _14961 = mix(_14944, _14927, vec4(_5443.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _14961 = mix(_14944, _14927, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _14961 = mix(_14944, _14927, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _14961 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14630 = vec4(_14878.xyz, _14961.w);
    }
    if (STAGES > 2)
    {
        int _15024 = S2_COLOR_ARG1 & 15;
        vec4 _15021;
        if (_15024 == 0)
        {
            _15021 = _5437;
        }
        else
        {
            if (_15024 == 2)
            {
                _15021 = _5444;
            }
            else
            {
                if (_15024 == 3)
                {
                    _15021 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15021 = _14630;
                }
            }
        }
        int _15041 = S2_COLOR_ARG2 & 15;
        vec4 _15038;
        if (_15041 == 0)
        {
            _15038 = _5437;
        }
        else
        {
            if (_15041 == 2)
            {
                _15038 = _5444;
            }
            else
            {
                if (_15041 == 3)
                {
                    _15038 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15038 = _14630;
                }
            }
        }
        vec4 _15055;
        if (S2_COLOR_OP == 2)
        {
            _15055 = _15021;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15055 = _15038;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15055 = _15021 * _15038;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15055 = (_15021 * _15038) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15055 = _15021 + _15038;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15055 = mix(_15038, _15021, vec4(_5444.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15055 = mix(_15038, _15021, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15055 = mix(_15038, _15021, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _15055 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15107 = S2_ALPHA_ARG1 & 15;
        vec4 _15104;
        if (_15107 == 0)
        {
            _15104 = _5437;
        }
        else
        {
            if (_15107 == 2)
            {
                _15104 = _5444;
            }
            else
            {
                if (_15107 == 3)
                {
                    _15104 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15104 = _14630;
                }
            }
        }
        int _15124 = S2_ALPHA_ARG2 & 15;
        vec4 _15121;
        if (_15124 == 0)
        {
            _15121 = _5437;
        }
        else
        {
            if (_15124 == 2)
            {
                _15121 = _5444;
            }
            else
            {
                if (_15124 == 3)
                {
                    _15121 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15121 = _14630;
                }
            }
        }
        vec4 _15138;
        if (S2_ALPHA_OP == 2)
        {
            _15138 = _15104;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15138 = _15121;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15138 = _15104 * _15121;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15138 = (_15104 * _15121) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15138 = _15104 + _15121;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15138 = mix(_15121, _15104, vec4(_5444.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15138 = mix(_15121, _15104, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15138 = mix(_15121, _15104, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _15138 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14630 = vec4(_15055.xyz, _15138.w);
    }
    if (STAGES > 3)
    {
        int _15201 = S3_COLOR_ARG1 & 15;
        vec4 _15198;
        if (_15201 == 0)
        {
            _15198 = _5437;
        }
        else
        {
            if (_15201 == 2)
            {
                _15198 = _5445;
            }
            else
            {
                if (_15201 == 3)
                {
                    _15198 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15198 = _14630;
                }
            }
        }
        int _15218 = S3_COLOR_ARG2 & 15;
        vec4 _15215;
        if (_15218 == 0)
        {
            _15215 = _5437;
        }
        else
        {
            if (_15218 == 2)
            {
                _15215 = _5445;
            }
            else
            {
                if (_15218 == 3)
                {
                    _15215 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15215 = _14630;
                }
            }
        }
        vec4 _15232;
        if (S3_COLOR_OP == 2)
        {
            _15232 = _15198;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15232 = _15215;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15232 = _15198 * _15215;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15232 = (_15198 * _15215) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15232 = _15198 + _15215;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15232 = mix(_15215, _15198, vec4(_5445.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15232 = mix(_15215, _15198, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15232 = mix(_15215, _15198, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _15232 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15284 = S3_ALPHA_ARG1 & 15;
        vec4 _15281;
        if (_15284 == 0)
        {
            _15281 = _5437;
        }
        else
        {
            if (_15284 == 2)
            {
                _15281 = _5445;
            }
            else
            {
                if (_15284 == 3)
                {
                    _15281 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15281 = _14630;
                }
            }
        }
        int _15301 = S3_ALPHA_ARG2 & 15;
        vec4 _15298;
        if (_15301 == 0)
        {
            _15298 = _5437;
        }
        else
        {
            if (_15301 == 2)
            {
                _15298 = _5445;
            }
            else
            {
                if (_15301 == 3)
                {
                    _15298 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15298 = _14630;
                }
            }
        }
        vec4 _15315;
        if (S3_ALPHA_OP == 2)
        {
            _15315 = _15281;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15315 = _15298;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15315 = _15281 * _15298;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15315 = (_15281 * _15298) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15315 = _15281 + _15298;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15315 = mix(_15298, _15281, vec4(_5445.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15315 = mix(_15298, _15281, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15315 = mix(_15298, _15281, vec4(_14630.w));
                                    }
                                    else
                                    {
                                        _15315 = _14630;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14630 = vec4(_15232.xyz, _15315.w);
    }
    vec4 _20185 = _14630;
    vec4 _20186 = _14630;
    vec4 _20187 = _14630;
    vec3 _20188 = _5446;
    if (lit)
    {
        vec4 _5635 = vec4(0.0, 0.0, 0.0, _5389);
        vec4 _15364;
        if (STAGES > 0)
        {
            int _15404 = S0_COLOR_ARG1 & 15;
            vec4 _15401;
            if (_15404 == 0)
            {
                _15401 = _5635;
            }
            else
            {
                if (_15404 == 2)
                {
                    _15401 = _5946;
                }
                else
                {
                    if (_15404 == 3)
                    {
                        _15401 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15401 = _5635;
                    }
                }
            }
            int _15421 = S0_COLOR_ARG2 & 15;
            vec4 _15418;
            if (_15421 == 0)
            {
                _15418 = _5635;
            }
            else
            {
                if (_15421 == 2)
                {
                    _15418 = _5946;
                }
                else
                {
                    if (_15421 == 3)
                    {
                        _15418 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15418 = _5635;
                    }
                }
            }
            vec4 _15435;
            if (S0_COLOR_OP == 2)
            {
                _15435 = _15401;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15435 = _15418;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15435 = _15401 * _15418;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15435 = (_15401 * _15418) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15435 = _15401 + _15418;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15435 = mix(_15418, _15401, vec4(_5946.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15435 = mix(_15418, _15401, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15435 = mix(_15418, _15401, vec4(_5389));
                                        }
                                        else
                                        {
                                            _15435 = _5635;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15487 = S0_ALPHA_ARG1 & 15;
            vec4 _15484;
            if (_15487 == 0)
            {
                _15484 = _5635;
            }
            else
            {
                if (_15487 == 2)
                {
                    _15484 = _5946;
                }
                else
                {
                    if (_15487 == 3)
                    {
                        _15484 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15484 = _5635;
                    }
                }
            }
            int _15504 = S0_ALPHA_ARG2 & 15;
            vec4 _15501;
            if (_15504 == 0)
            {
                _15501 = _5635;
            }
            else
            {
                if (_15504 == 2)
                {
                    _15501 = _5946;
                }
                else
                {
                    if (_15504 == 3)
                    {
                        _15501 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15501 = _5635;
                    }
                }
            }
            vec4 _15518;
            if (S0_ALPHA_OP == 2)
            {
                _15518 = _15484;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15518 = _15501;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15518 = _15484 * _15501;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15518 = (_15484 * _15501) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15518 = _15484 + _15501;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15518 = mix(_15501, _15484, vec4(_5946.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15518 = mix(_15501, _15484, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15518 = mix(_15501, _15484, vec4(_5389));
                                        }
                                        else
                                        {
                                            _15518 = _5635;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15364 = vec4(_15435.xyz, _15518.w);
        }
        else
        {
            _15364 = _5635;
        }
        if (STAGES > 1)
        {
            int _15581 = S1_COLOR_ARG1 & 15;
            vec4 _15578;
            if (_15581 == 0)
            {
                _15578 = _5635;
            }
            else
            {
                if (_15581 == 2)
                {
                    _15578 = _5443;
                }
                else
                {
                    if (_15581 == 3)
                    {
                        _15578 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15578 = _15364;
                    }
                }
            }
            int _15598 = S1_COLOR_ARG2 & 15;
            vec4 _15595;
            if (_15598 == 0)
            {
                _15595 = _5635;
            }
            else
            {
                if (_15598 == 2)
                {
                    _15595 = _5443;
                }
                else
                {
                    if (_15598 == 3)
                    {
                        _15595 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15595 = _15364;
                    }
                }
            }
            vec4 _15612;
            if (S1_COLOR_OP == 2)
            {
                _15612 = _15578;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15612 = _15595;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15612 = _15578 * _15595;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15612 = (_15578 * _15595) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15612 = _15578 + _15595;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15612 = mix(_15595, _15578, vec4(_5443.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15612 = mix(_15595, _15578, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15612 = mix(_15595, _15578, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _15612 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15664 = S1_ALPHA_ARG1 & 15;
            vec4 _15661;
            if (_15664 == 0)
            {
                _15661 = _5635;
            }
            else
            {
                if (_15664 == 2)
                {
                    _15661 = _5443;
                }
                else
                {
                    if (_15664 == 3)
                    {
                        _15661 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15661 = _15364;
                    }
                }
            }
            int _15681 = S1_ALPHA_ARG2 & 15;
            vec4 _15678;
            if (_15681 == 0)
            {
                _15678 = _5635;
            }
            else
            {
                if (_15681 == 2)
                {
                    _15678 = _5443;
                }
                else
                {
                    if (_15681 == 3)
                    {
                        _15678 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15678 = _15364;
                    }
                }
            }
            vec4 _15695;
            if (S1_ALPHA_OP == 2)
            {
                _15695 = _15661;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15695 = _15678;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15695 = _15661 * _15678;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15695 = (_15661 * _15678) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15695 = _15661 + _15678;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15695 = mix(_15678, _15661, vec4(_5443.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15695 = mix(_15678, _15661, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15695 = mix(_15678, _15661, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _15695 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15364 = vec4(_15612.xyz, _15695.w);
        }
        if (STAGES > 2)
        {
            int _15758 = S2_COLOR_ARG1 & 15;
            vec4 _15755;
            if (_15758 == 0)
            {
                _15755 = _5635;
            }
            else
            {
                if (_15758 == 2)
                {
                    _15755 = _5444;
                }
                else
                {
                    if (_15758 == 3)
                    {
                        _15755 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15755 = _15364;
                    }
                }
            }
            int _15775 = S2_COLOR_ARG2 & 15;
            vec4 _15772;
            if (_15775 == 0)
            {
                _15772 = _5635;
            }
            else
            {
                if (_15775 == 2)
                {
                    _15772 = _5444;
                }
                else
                {
                    if (_15775 == 3)
                    {
                        _15772 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15772 = _15364;
                    }
                }
            }
            vec4 _15789;
            if (S2_COLOR_OP == 2)
            {
                _15789 = _15755;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15789 = _15772;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15789 = _15755 * _15772;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15789 = (_15755 * _15772) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15789 = _15755 + _15772;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15789 = mix(_15772, _15755, vec4(_5444.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15789 = mix(_15772, _15755, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15789 = mix(_15772, _15755, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _15789 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15841 = S2_ALPHA_ARG1 & 15;
            vec4 _15838;
            if (_15841 == 0)
            {
                _15838 = _5635;
            }
            else
            {
                if (_15841 == 2)
                {
                    _15838 = _5444;
                }
                else
                {
                    if (_15841 == 3)
                    {
                        _15838 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15838 = _15364;
                    }
                }
            }
            int _15858 = S2_ALPHA_ARG2 & 15;
            vec4 _15855;
            if (_15858 == 0)
            {
                _15855 = _5635;
            }
            else
            {
                if (_15858 == 2)
                {
                    _15855 = _5444;
                }
                else
                {
                    if (_15858 == 3)
                    {
                        _15855 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15855 = _15364;
                    }
                }
            }
            vec4 _15872;
            if (S2_ALPHA_OP == 2)
            {
                _15872 = _15838;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15872 = _15855;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15872 = _15838 * _15855;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15872 = (_15838 * _15855) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15872 = _15838 + _15855;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15872 = mix(_15855, _15838, vec4(_5444.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15872 = mix(_15855, _15838, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15872 = mix(_15855, _15838, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _15872 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15364 = vec4(_15789.xyz, _15872.w);
        }
        if (STAGES > 3)
        {
            int _15935 = S3_COLOR_ARG1 & 15;
            vec4 _15932;
            if (_15935 == 0)
            {
                _15932 = _5635;
            }
            else
            {
                if (_15935 == 2)
                {
                    _15932 = _5445;
                }
                else
                {
                    if (_15935 == 3)
                    {
                        _15932 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15932 = _15364;
                    }
                }
            }
            int _15952 = S3_COLOR_ARG2 & 15;
            vec4 _15949;
            if (_15952 == 0)
            {
                _15949 = _5635;
            }
            else
            {
                if (_15952 == 2)
                {
                    _15949 = _5445;
                }
                else
                {
                    if (_15952 == 3)
                    {
                        _15949 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15949 = _15364;
                    }
                }
            }
            vec4 _15966;
            if (S3_COLOR_OP == 2)
            {
                _15966 = _15932;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15966 = _15949;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15966 = _15932 * _15949;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15966 = (_15932 * _15949) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15966 = _15932 + _15949;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15966 = mix(_15949, _15932, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15966 = mix(_15949, _15932, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15966 = mix(_15949, _15932, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _15966 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16018 = S3_ALPHA_ARG1 & 15;
            vec4 _16015;
            if (_16018 == 0)
            {
                _16015 = _5635;
            }
            else
            {
                if (_16018 == 2)
                {
                    _16015 = _5445;
                }
                else
                {
                    if (_16018 == 3)
                    {
                        _16015 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16015 = _15364;
                    }
                }
            }
            int _16035 = S3_ALPHA_ARG2 & 15;
            vec4 _16032;
            if (_16035 == 0)
            {
                _16032 = _5635;
            }
            else
            {
                if (_16035 == 2)
                {
                    _16032 = _5445;
                }
                else
                {
                    if (_16035 == 3)
                    {
                        _16032 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16032 = _15364;
                    }
                }
            }
            vec4 _16049;
            if (S3_ALPHA_OP == 2)
            {
                _16049 = _16015;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16049 = _16032;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16049 = _16015 * _16032;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16049 = (_16015 * _16032) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16049 = _16015 + _16032;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16049 = mix(_16032, _16015, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16049 = mix(_16032, _16015, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16049 = mix(_16032, _16015, vec4(_15364.w));
                                        }
                                        else
                                        {
                                            _16049 = _15364;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15364 = vec4(_15966.xyz, _16049.w);
        }
        _20186 = _15364;
        vec4 _16099;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16099 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5389);
                break;
            }
            _16099 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5389);
            break;
        } while(false);
        vec4 _16143;
        if (STAGES > 0)
        {
            int _16183 = S0_COLOR_ARG1 & 15;
            vec4 _16180;
            if (_16183 == 0)
            {
                _16180 = _16099;
            }
            else
            {
                if (_16183 == 2)
                {
                    _16180 = _5946;
                }
                else
                {
                    if (_16183 == 3)
                    {
                        _16180 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16180 = _16099;
                    }
                }
            }
            int _16200 = S0_COLOR_ARG2 & 15;
            vec4 _16197;
            if (_16200 == 0)
            {
                _16197 = _16099;
            }
            else
            {
                if (_16200 == 2)
                {
                    _16197 = _5946;
                }
                else
                {
                    if (_16200 == 3)
                    {
                        _16197 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16197 = _16099;
                    }
                }
            }
            vec4 _16214;
            if (S0_COLOR_OP == 2)
            {
                _16214 = _16180;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16214 = _16197;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16214 = _16180 * _16197;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16214 = (_16180 * _16197) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16214 = _16180 + _16197;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16214 = mix(_16197, _16180, vec4(_5946.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16214 = mix(_16197, _16180, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16214 = mix(_16197, _16180, vec4(_16099.w));
                                        }
                                        else
                                        {
                                            _16214 = _16099;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16266 = S0_ALPHA_ARG1 & 15;
            vec4 _16263;
            if (_16266 == 0)
            {
                _16263 = _16099;
            }
            else
            {
                if (_16266 == 2)
                {
                    _16263 = _5946;
                }
                else
                {
                    if (_16266 == 3)
                    {
                        _16263 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16263 = _16099;
                    }
                }
            }
            int _16283 = S0_ALPHA_ARG2 & 15;
            vec4 _16280;
            if (_16283 == 0)
            {
                _16280 = _16099;
            }
            else
            {
                if (_16283 == 2)
                {
                    _16280 = _5946;
                }
                else
                {
                    if (_16283 == 3)
                    {
                        _16280 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16280 = _16099;
                    }
                }
            }
            vec4 _16297;
            if (S0_ALPHA_OP == 2)
            {
                _16297 = _16263;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16297 = _16280;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16297 = _16263 * _16280;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16297 = (_16263 * _16280) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16297 = _16263 + _16280;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16297 = mix(_16280, _16263, vec4(_5946.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16297 = mix(_16280, _16263, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16297 = mix(_16280, _16263, vec4(_16099.w));
                                        }
                                        else
                                        {
                                            _16297 = _16099;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16143 = vec4(_16214.xyz, _16297.w);
        }
        else
        {
            _16143 = _16099;
        }
        if (STAGES > 1)
        {
            int _16360 = S1_COLOR_ARG1 & 15;
            vec4 _16357;
            if (_16360 == 0)
            {
                _16357 = _16099;
            }
            else
            {
                if (_16360 == 2)
                {
                    _16357 = _5443;
                }
                else
                {
                    if (_16360 == 3)
                    {
                        _16357 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16357 = _16143;
                    }
                }
            }
            int _16377 = S1_COLOR_ARG2 & 15;
            vec4 _16374;
            if (_16377 == 0)
            {
                _16374 = _16099;
            }
            else
            {
                if (_16377 == 2)
                {
                    _16374 = _5443;
                }
                else
                {
                    if (_16377 == 3)
                    {
                        _16374 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16374 = _16143;
                    }
                }
            }
            vec4 _16391;
            if (S1_COLOR_OP == 2)
            {
                _16391 = _16357;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16391 = _16374;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16391 = _16357 * _16374;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16391 = (_16357 * _16374) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16391 = _16357 + _16374;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16391 = mix(_16374, _16357, vec4(_5443.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16391 = mix(_16374, _16357, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16391 = mix(_16374, _16357, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16391 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16443 = S1_ALPHA_ARG1 & 15;
            vec4 _16440;
            if (_16443 == 0)
            {
                _16440 = _16099;
            }
            else
            {
                if (_16443 == 2)
                {
                    _16440 = _5443;
                }
                else
                {
                    if (_16443 == 3)
                    {
                        _16440 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16440 = _16143;
                    }
                }
            }
            int _16460 = S1_ALPHA_ARG2 & 15;
            vec4 _16457;
            if (_16460 == 0)
            {
                _16457 = _16099;
            }
            else
            {
                if (_16460 == 2)
                {
                    _16457 = _5443;
                }
                else
                {
                    if (_16460 == 3)
                    {
                        _16457 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16457 = _16143;
                    }
                }
            }
            vec4 _16474;
            if (S1_ALPHA_OP == 2)
            {
                _16474 = _16440;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16474 = _16457;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16474 = _16440 * _16457;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16474 = (_16440 * _16457) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16474 = _16440 + _16457;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16474 = mix(_16457, _16440, vec4(_5443.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16474 = mix(_16457, _16440, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16474 = mix(_16457, _16440, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16474 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16143 = vec4(_16391.xyz, _16474.w);
        }
        if (STAGES > 2)
        {
            int _16537 = S2_COLOR_ARG1 & 15;
            vec4 _16534;
            if (_16537 == 0)
            {
                _16534 = _16099;
            }
            else
            {
                if (_16537 == 2)
                {
                    _16534 = _5444;
                }
                else
                {
                    if (_16537 == 3)
                    {
                        _16534 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16534 = _16143;
                    }
                }
            }
            int _16554 = S2_COLOR_ARG2 & 15;
            vec4 _16551;
            if (_16554 == 0)
            {
                _16551 = _16099;
            }
            else
            {
                if (_16554 == 2)
                {
                    _16551 = _5444;
                }
                else
                {
                    if (_16554 == 3)
                    {
                        _16551 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16551 = _16143;
                    }
                }
            }
            vec4 _16568;
            if (S2_COLOR_OP == 2)
            {
                _16568 = _16534;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16568 = _16551;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16568 = _16534 * _16551;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16568 = (_16534 * _16551) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16568 = _16534 + _16551;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16568 = mix(_16551, _16534, vec4(_5444.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16568 = mix(_16551, _16534, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16568 = mix(_16551, _16534, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16568 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16620 = S2_ALPHA_ARG1 & 15;
            vec4 _16617;
            if (_16620 == 0)
            {
                _16617 = _16099;
            }
            else
            {
                if (_16620 == 2)
                {
                    _16617 = _5444;
                }
                else
                {
                    if (_16620 == 3)
                    {
                        _16617 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16617 = _16143;
                    }
                }
            }
            int _16637 = S2_ALPHA_ARG2 & 15;
            vec4 _16634;
            if (_16637 == 0)
            {
                _16634 = _16099;
            }
            else
            {
                if (_16637 == 2)
                {
                    _16634 = _5444;
                }
                else
                {
                    if (_16637 == 3)
                    {
                        _16634 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16634 = _16143;
                    }
                }
            }
            vec4 _16651;
            if (S2_ALPHA_OP == 2)
            {
                _16651 = _16617;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16651 = _16634;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16651 = _16617 * _16634;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16651 = (_16617 * _16634) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16651 = _16617 + _16634;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16651 = mix(_16634, _16617, vec4(_5444.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16651 = mix(_16634, _16617, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16651 = mix(_16634, _16617, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16651 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16143 = vec4(_16568.xyz, _16651.w);
        }
        if (STAGES > 3)
        {
            int _16714 = S3_COLOR_ARG1 & 15;
            vec4 _16711;
            if (_16714 == 0)
            {
                _16711 = _16099;
            }
            else
            {
                if (_16714 == 2)
                {
                    _16711 = _5445;
                }
                else
                {
                    if (_16714 == 3)
                    {
                        _16711 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16711 = _16143;
                    }
                }
            }
            int _16731 = S3_COLOR_ARG2 & 15;
            vec4 _16728;
            if (_16731 == 0)
            {
                _16728 = _16099;
            }
            else
            {
                if (_16731 == 2)
                {
                    _16728 = _5445;
                }
                else
                {
                    if (_16731 == 3)
                    {
                        _16728 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16728 = _16143;
                    }
                }
            }
            vec4 _16745;
            if (S3_COLOR_OP == 2)
            {
                _16745 = _16711;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16745 = _16728;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16745 = _16711 * _16728;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16745 = (_16711 * _16728) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16745 = _16711 + _16728;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16745 = mix(_16728, _16711, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16745 = mix(_16728, _16711, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16745 = mix(_16728, _16711, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16745 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16797 = S3_ALPHA_ARG1 & 15;
            vec4 _16794;
            if (_16797 == 0)
            {
                _16794 = _16099;
            }
            else
            {
                if (_16797 == 2)
                {
                    _16794 = _5445;
                }
                else
                {
                    if (_16797 == 3)
                    {
                        _16794 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16794 = _16143;
                    }
                }
            }
            int _16814 = S3_ALPHA_ARG2 & 15;
            vec4 _16811;
            if (_16814 == 0)
            {
                _16811 = _16099;
            }
            else
            {
                if (_16814 == 2)
                {
                    _16811 = _5445;
                }
                else
                {
                    if (_16814 == 3)
                    {
                        _16811 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16811 = _16143;
                    }
                }
            }
            vec4 _16828;
            if (S3_ALPHA_OP == 2)
            {
                _16828 = _16794;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16828 = _16811;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16828 = _16794 * _16811;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16828 = (_16794 * _16811) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16828 = _16794 + _16811;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16828 = mix(_16811, _16794, vec4(_5445.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16828 = mix(_16811, _16794, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16828 = mix(_16811, _16794, vec4(_16143.w));
                                        }
                                        else
                                        {
                                            _16828 = _16143;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16143 = vec4(_16745.xyz, _16828.w);
        }
        _20187 = _16143;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20185.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20194 = _20185;
    vec4 _20195 = _20186;
    vec4 _20196 = _20187;
    vec3 _20197 = _20188;
    vec4 _16878;
    do
    {
        float _17038;
        if (vView.w != 0.0)
        {
            _17038 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17038 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17063 = clamp(_20194.xyz, vec3(0.0), vec3(1.0));
            vec3 _16901 = _17063 * clamp(_20194.w, 0.0, 1.0);
            vec3 _17069 = abs(_16901);
            vec3 _17071 = _17069 * vec3(0.077399380505084991455078125);
            vec3 _17076 = pow((_17069 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17064;
            if (_17069.x <= 0.040449999272823333740234375)
            {
                _17064 = _17071.x;
            }
            else
            {
                _17064 = _17076.x;
            }
            float _17065;
            if (_17069.y <= 0.040449999272823333740234375)
            {
                _17065 = _17071.y;
            }
            else
            {
                _17065 = _17076.y;
            }
            float _17066;
            if (_17069.z <= 0.040449999272823333740234375)
            {
                _17066 = _17071.z;
            }
            else
            {
                _17066 = _17076.z;
            }
            vec3 _17111 = abs(_17063);
            vec3 _17113 = _17111 * vec3(0.077399380505084991455078125);
            vec3 _17118 = pow((_17111 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17106;
            if (_17111.x <= 0.040449999272823333740234375)
            {
                _17106 = _17113.x;
            }
            else
            {
                _17106 = _17118.x;
            }
            float _17107;
            if (_17111.y <= 0.040449999272823333740234375)
            {
                _17107 = _17113.y;
            }
            else
            {
                _17107 = _17118.y;
            }
            float _17108;
            if (_17111.z <= 0.040449999272823333740234375)
            {
                _17108 = _17113.z;
            }
            else
            {
                _17108 = _17118.z;
            }
            _16878 = vec4(min((vec3(ivec3(sign(_16901))) * vec3(_17064, _17065, _17066)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17063))) * vec3(_17106, _17107, _17108)) * _17038, 1.0);
            break;
        }
        vec3 _17150 = clamp(_20194.xyz, vec3(0.0), vec3(1.0));
        vec3 _17156 = abs(_17150);
        vec3 _17158 = _17156 * vec3(0.077399380505084991455078125);
        vec3 _17163 = pow((_17156 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17151;
        if (_17156.x <= 0.040449999272823333740234375)
        {
            _17151 = _17158.x;
        }
        else
        {
            _17151 = _17163.x;
        }
        float _17152;
        if (_17156.y <= 0.040449999272823333740234375)
        {
            _17152 = _17158.y;
        }
        else
        {
            _17152 = _17163.y;
        }
        float _17153;
        if (_17156.z <= 0.040449999272823333740234375)
        {
            _17153 = _17158.z;
        }
        else
        {
            _17153 = _17163.z;
        }
        vec3 _17192 = vec3(ivec3(sign(_17150))) * vec3(_17151, _17152, _17153);
        vec3 _16879;
        vec3 _16880;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17195 = clamp(_20195.xyz, vec3(0.0), vec3(1.0));
            vec3 _17201 = abs(_17195);
            vec3 _17203 = _17201 * vec3(0.077399380505084991455078125);
            vec3 _17208 = pow((_17201 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17196;
            if (_17201.x <= 0.040449999272823333740234375)
            {
                _17196 = _17203.x;
            }
            else
            {
                _17196 = _17208.x;
            }
            float _17197;
            if (_17201.y <= 0.040449999272823333740234375)
            {
                _17197 = _17203.y;
            }
            else
            {
                _17197 = _17208.y;
            }
            float _17198;
            if (_17201.z <= 0.040449999272823333740234375)
            {
                _17198 = _17203.z;
            }
            else
            {
                _17198 = _17208.z;
            }
            vec3 _17237 = vec3(ivec3(sign(_17195))) * vec3(_17196, _17197, _17198);
            vec3 _16930 = normalize(-vView.xyz);
            float _16934 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16881 = vec3(0.0);
            vec3 _16882 = vec3(0.0);
            float _16883 = 1.0;
            int _16884 = 0;
            vec3 _17240 = clamp(_20196.xyz, vec3(0.0), vec3(1.0));
            vec3 _17246 = abs(_17240);
            vec3 _17248 = _17246 * vec3(0.077399380505084991455078125);
            vec3 _17253 = pow((_17246 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17241;
            if (_17246.x <= 0.040449999272823333740234375)
            {
                _17241 = _17248.x;
            }
            else
            {
                _17241 = _17253.x;
            }
            float _17242;
            if (_17246.y <= 0.040449999272823333740234375)
            {
                _17242 = _17248.y;
            }
            else
            {
                _17242 = _17253.y;
            }
            float _17243;
            if (_17246.z <= 0.040449999272823333740234375)
            {
                _17243 = _17248.z;
            }
            else
            {
                _17243 = _17253.z;
            }
            vec3 _17282 = vec3(ivec3(sign(_17240))) * vec3(_17241, _17242, _17243);
            float _16885;
            float _17297;
            bool _17301;
            float _17302;
            float _17452;
            bool _17453;
            float _17482;
            bool _17495;
            bool _17497;
            float _17498;
            float _17590;
            bool _17609;
            int _17610;
            float _17611;
            float _17696;
            bool _17697;
            float _17741;
            bool _17742;
            float _17771;
            bool _17812;
            int _17813;
            float _17814;
            float _17899;
            bool _17900;
            float _17944;
            bool _17945;
            float _17974;
            float _18016;
            float _18033;
            bool _18034;
            float _18134;
            float _18156;
            float _18178;
            float _18200;
            float _18222;
            vec4 _18243;
            vec4 _18244;
            vec4 _18245;
            vec4 _18246;
            float _18445;
            float _18519;
            float _18541;
            float _18563;
            float _18580;
            bool _18581;
            float _18681;
            float _18703;
            float _18725;
            float _18747;
            float _18769;
            vec4 _18790;
            vec4 _18791;
            vec4 _18792;
            vec4 _18793;
            float _18992;
            float _19066;
            float _19088;
            float _19110;
            float _19111;
            vec3 _19112;
            vec2 _19330;
            float _19331;
            int _19332;
            float _19333;
            float _19334;
            vec2 _19357;
            float _19358;
            int _19359;
            float _19360;
            float _19361;
            vec4 _20207;
            float _20208;
            float _20209;
            vec4 _20228;
            float _20229;
            float _20230;
            for (;;)
            {
                if (!(_16884 < 10))
                {
                    break;
                }
                if (_16884 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16884].shadow.x > 0.5)
                {
                    do
                    {
                        int _17310 = int(SceneLights_1.gObjectLights.data[_16884].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16884].shadow.y <= 0.0)
                        {
                            _17297 = 1.0;
                            break;
                        }
                        float _17300 = 0.0;
                        if (_17310 == 16)
                        {
                            _17494 = false;
                            do
                            {
                                int _17506 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17300 = 0.0;
                                int _17496 = 0;
                                for (;;)
                                {
                                    bool _17514_ladder_break = false;
                                    do
                                    {
                                        if (!(_17496 < 4))
                                        {
                                            _17514_ladder_break = true;
                                            break;
                                        }
                                        if (_17496 >= _17506)
                                        {
                                            _17514_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17590 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17496].xyz);
                                        }
                                        else
                                        {
                                            _17590 = vView.z;
                                        }
                                        if (_17590 > DeferredShadows_1.gCascadeSplit[_17496])
                                        {
                                            _17497 = true;
                                        }
                                        else
                                        {
                                            int _17618 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17697 = true;
                                                }
                                                else
                                                {
                                                    _17697 = DeferredShadows_1.gCascadeTexel[_17496] <= 0.0;
                                                }
                                                if (_17697)
                                                {
                                                    _17696 = 1.0;
                                                    break;
                                                }
                                                _17696 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17496]);
                                                break;
                                            } while(false);
                                            if (_17618 >= 3)
                                            {
                                                _17609 = _17618 <= 5;
                                            }
                                            else
                                            {
                                                _17609 = false;
                                            }
                                            if (_17609)
                                            {
                                                _17610 = clamp(int(floor((((float(3 + (2 * (_17618 - 3))) * _17696) - 1.0) * 0.5) + 0.5)), 1, _17618 + (-2)) + 2;
                                                _17611 = 1.0;
                                            }
                                            else
                                            {
                                                _17610 = _17618;
                                                _17611 = _17696;
                                            }
                                            do
                                            {
                                                if (_17610 == 1)
                                                {
                                                    _17741 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17610 == 2)
                                                {
                                                    _17742 = true;
                                                }
                                                else
                                                {
                                                    _17742 = _17610 == 6;
                                                }
                                                if (_17742)
                                                {
                                                    _17741 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17610 >= 3)
                                                {
                                                    _17742 = _17610 <= 5;
                                                }
                                                else
                                                {
                                                    _17742 = false;
                                                }
                                                if (_17742)
                                                {
                                                    _17741 = float(_17610 - 3) + 1.5;
                                                    break;
                                                }
                                                _17741 = 0.0;
                                                break;
                                            } while(false);
                                            float _17634 = _17611;
                                            float _17635 = _17741 * _17634;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17771 = max(1.0, _17635);
                                            }
                                            else
                                            {
                                                _17771 = 1.0;
                                            }
                                            vec3 _17643 = vView.xyz + (_5353 * ((SceneLights_1.gObjectLights.data[_16884].shadow.z * _17771) * DeferredShadows_1.gCascadeTexel[_17496]));
                                            int _17785 = _17496 * 4;
                                            vec3 _17811 = (((DeferredShadows_1.gCascadeMatrix.data[_17785].xyz * _17643.x) + (DeferredShadows_1.gCascadeMatrix.data[_17785 + 1].xyz * _17643.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17785 + 2].xyz * _17643.z)) + DeferredShadows_1.gCascadeMatrix.data[_17785 + 3].xyz;
                                            float _17649 = (_17635 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17650 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17652 = 1.0 - _17650;
                                            float _17655 = _17811.z;
                                            _20207 = vec4(_17650, _17650, _17652, _17652);
                                            _20208 = float(_17496);
                                            _20209 = _17655;
                                            _19330 = _17811.xy;
                                            _19331 = DeferredShadows_1.gCascadeParams.z * _17611;
                                            _19332 = _17610;
                                            _19333 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17655 >= 1.0)
                                            {
                                                _17611 = 1.0;
                                            }
                                            else
                                            {
                                                _17611 = -1.0;
                                            }
                                            _19334 = _17611;
                                            float _17673 = _17811.x;
                                            if (_17673 < _17649)
                                            {
                                                _17609 = true;
                                            }
                                            else
                                            {
                                                _17609 = _17811.y < _17649;
                                            }
                                            if (_17609)
                                            {
                                                _17609 = true;
                                            }
                                            else
                                            {
                                                _17609 = _17673 > (1.0 - _17649);
                                            }
                                            if (_17609)
                                            {
                                                _17609 = true;
                                            }
                                            else
                                            {
                                                _17609 = _17811.y > (1.0 - _17649);
                                            }
                                            _17497 = !(!_17609);
                                        }
                                        if (_17497)
                                        {
                                            break;
                                        }
                                        _20228 = _20207;
                                        _20229 = _20208;
                                        _20230 = _20209;
                                        _19357 = _19330;
                                        _19358 = _19331;
                                        _19359 = _19332;
                                        _19360 = _19333;
                                        _19361 = _19334;
                                        if (_17496 > 0)
                                        {
                                            _17498 = DeferredShadows_1.gCascadeSplit[_17496 - 1];
                                        }
                                        else
                                        {
                                            _17498 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17555 = (DeferredShadows_1.gCascadeSplit[_17496] - _17498) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17555 > 0.0)
                                        {
                                            _17498 = clamp((_17590 - (DeferredShadows_1.gCascadeSplit[_17496] - _17555)) / _17555, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17498 = 0.0;
                                        }
                                        _17300 = _17498;
                                        if (_17498 > 0.0)
                                        {
                                            if ((_17496 + 1) >= _17506)
                                            {
                                                _19361 = 1.0;
                                            }
                                            else
                                            {
                                                int _17572 = _17496 + 1;
                                                int _17821 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17900 = true;
                                                    }
                                                    else
                                                    {
                                                        _17900 = DeferredShadows_1.gCascadeTexel[_17572] <= 0.0;
                                                    }
                                                    if (_17900)
                                                    {
                                                        _17899 = 1.0;
                                                        break;
                                                    }
                                                    _17899 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17572]);
                                                    break;
                                                } while(false);
                                                if (_17821 >= 3)
                                                {
                                                    _17812 = _17821 <= 5;
                                                }
                                                else
                                                {
                                                    _17812 = false;
                                                }
                                                if (_17812)
                                                {
                                                    _17813 = clamp(int(floor((((float(3 + (2 * (_17821 - 3))) * _17899) - 1.0) * 0.5) + 0.5)), 1, _17821 + (-2)) + 2;
                                                    _17814 = 1.0;
                                                }
                                                else
                                                {
                                                    _17813 = _17821;
                                                    _17814 = _17899;
                                                }
                                                do
                                                {
                                                    if (_17813 == 1)
                                                    {
                                                        _17944 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17813 == 2)
                                                    {
                                                        _17945 = true;
                                                    }
                                                    else
                                                    {
                                                        _17945 = _17813 == 6;
                                                    }
                                                    if (_17945)
                                                    {
                                                        _17944 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17813 >= 3)
                                                    {
                                                        _17945 = _17813 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17945 = false;
                                                    }
                                                    if (_17945)
                                                    {
                                                        _17944 = float(_17813 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17944 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17837 = _17814;
                                                float _17838 = _17944 * _17837;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _17974 = max(1.0, _17838);
                                                }
                                                else
                                                {
                                                    _17974 = 1.0;
                                                }
                                                vec3 _17846 = vView.xyz + (_5353 * ((SceneLights_1.gObjectLights.data[_16884].shadow.z * _17974) * DeferredShadows_1.gCascadeTexel[_17572]));
                                                int _17988 = _17572 * 4;
                                                vec3 _18014 = (((DeferredShadows_1.gCascadeMatrix.data[_17988].xyz * _17846.x) + (DeferredShadows_1.gCascadeMatrix.data[_17988 + 1].xyz * _17846.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17988 + 2].xyz * _17846.z)) + DeferredShadows_1.gCascadeMatrix.data[_17988 + 3].xyz;
                                                float _17852 = (_17838 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17853 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17855 = 1.0 - _17853;
                                                float _17858 = _18014.z;
                                                _20228 = vec4(_17853, _17853, _17855, _17855);
                                                _20229 = float(_17572);
                                                _20230 = _17858;
                                                _19357 = _18014.xy;
                                                _19358 = DeferredShadows_1.gCascadeParams.z * _17814;
                                                _19359 = _17813;
                                                _19360 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17858 >= 1.0)
                                                {
                                                    _17814 = 1.0;
                                                }
                                                else
                                                {
                                                    _17814 = -1.0;
                                                }
                                                _19361 = _17814;
                                                float _17876 = _18014.x;
                                                if (_17876 < _17852)
                                                {
                                                    _17812 = true;
                                                }
                                                else
                                                {
                                                    _17812 = _18014.y < _17852;
                                                }
                                                if (_17812)
                                                {
                                                    _17812 = true;
                                                }
                                                else
                                                {
                                                    _17812 = _17876 > (1.0 - _17852);
                                                }
                                                if (_17812)
                                                {
                                                    _17812 = true;
                                                }
                                                else
                                                {
                                                    _17812 = _18014.y > (1.0 - _17852);
                                                }
                                                if (!(!_17812))
                                                {
                                                    _17300 = 0.0;
                                                }
                                            }
                                        }
                                        _17494 = true;
                                        _17495 = true;
                                        _17514_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17514_ladder_break)
                                    {
                                        break;
                                    }
                                    _17496++;
                                    continue;
                                }
                                if (_17494)
                                {
                                    break;
                                }
                                _17494 = true;
                                _17495 = false;
                                break;
                            } while(false);
                            if (!_17495)
                            {
                                _17297 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17310 < 0)
                            {
                                _17301 = true;
                            }
                            else
                            {
                                _17301 = _17310 >= 16;
                            }
                            if (_17301)
                            {
                                _17297 = 1.0;
                                break;
                            }
                            int _17329 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17329 == 1)
                                {
                                    _17452 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17329 == 2)
                                {
                                    _17453 = true;
                                }
                                else
                                {
                                    _17453 = _17329 == 6;
                                }
                                if (_17453)
                                {
                                    _17452 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17329 >= 3)
                                {
                                    _17453 = _17329 <= 5;
                                }
                                else
                                {
                                    _17453 = false;
                                }
                                if (_17453)
                                {
                                    _17452 = float(_17329 - 3) + 1.5;
                                    break;
                                }
                                _17452 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17482 = max(1.0, _17452);
                            }
                            else
                            {
                                _17482 = 1.0;
                            }
                            vec3 _17342 = vView.xyz + (_5353 * ((SceneLights_1.gObjectLights.data[_16884].shadow.z * _17482) * length(SceneLights_1.gObjectLights.data[_16884].position.xyz - vView.xyz)));
                            int _17343 = _17310 * 4;
                            vec4 _17365 = (((DeferredShadows_1.gShadowMatrix.data[_17343] * _17342.x) + (DeferredShadows_1.gShadowMatrix.data[_17343 + 1] * _17342.y)) + (DeferredShadows_1.gShadowMatrix.data[_17343 + 2] * _17342.z)) + DeferredShadows_1.gShadowMatrix.data[_17343 + 3];
                            float _17366 = _17365.w;
                            if (_17366 <= 0.0)
                            {
                                _17297 = 1.0;
                                break;
                            }
                            vec3 _17372 = _17365.xyz / vec3(_17366);
                            float _17377 = _17372.z;
                            if (_17377 >= 1.0)
                            {
                                _17301 = true;
                            }
                            else
                            {
                                _17301 = _17372.x < DeferredShadows_1.gShadowRect.data[_17310].x;
                            }
                            if (_17301)
                            {
                                _17301 = true;
                            }
                            else
                            {
                                _17301 = _17372.y < DeferredShadows_1.gShadowRect.data[_17310].y;
                            }
                            if (_17301)
                            {
                                _17301 = true;
                            }
                            else
                            {
                                _17301 = _17372.x > DeferredShadows_1.gShadowRect.data[_17310].z;
                            }
                            if (_17301)
                            {
                                _17301 = true;
                            }
                            else
                            {
                                _17301 = _17372.y > DeferredShadows_1.gShadowRect.data[_17310].w;
                            }
                            if (_17301)
                            {
                                _17297 = 1.0;
                                break;
                            }
                            float _17411 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17419 = vec4(DeferredShadows_1.gShadowRect.data[_17310].xy + vec2(_17411), DeferredShadows_1.gShadowRect.data[_17310].zw - vec2(_17411));
                            _20207 = _17419;
                            _20208 = -1.0;
                            _20209 = _17377;
                            vec2 _17422 = _17372.xy;
                            _19330 = _17422;
                            _19331 = DeferredShadows_1.gShadowParams.x;
                            _19332 = _17329;
                            _19333 = DeferredShadows_1.gShadowParams.z;
                            _19334 = -1.0;
                            _20228 = _17419;
                            _20229 = -1.0;
                            _20230 = _17377;
                            _19357 = _17422;
                            _19358 = DeferredShadows_1.gShadowParams.x;
                            _19359 = _17329;
                            _19360 = DeferredShadows_1.gShadowParams.z;
                            _19361 = -1.0;
                        }
                        do
                        {
                            if (_19334 >= 0.0)
                            {
                                _18016 = _19334;
                                break;
                            }
                            do
                            {
                                if (_19332 == 1)
                                {
                                    float _18043 = _19333 * _19331;
                                    float _18044 = _18043 * 0.5;
                                    float _18045 = _18043 * (-0.5);
                                    do
                                    {
                                        vec2 _18141 = clamp(_19330 + vec2(_18045), _20207.xy, _20207.zw);
                                        if (_20208 < 0.0)
                                        {
                                            _18134 = texture(tex8, vec3(_18141, _20209));
                                            break;
                                        }
                                        _18134 = texture(tex9, vec4(vec3(_18141, _20208), _20209));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18163 = clamp(_19330 + vec2(_18044, _18045), _20207.xy, _20207.zw);
                                        if (_20208 < 0.0)
                                        {
                                            _18156 = texture(tex8, vec3(_18163, _20209));
                                            break;
                                        }
                                        _18156 = texture(tex9, vec4(vec3(_18163, _20208), _20209));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18185 = clamp(_19330 + vec2(_18045, _18044), _20207.xy, _20207.zw);
                                        if (_20208 < 0.0)
                                        {
                                            _18178 = texture(tex8, vec3(_18185, _20209));
                                            break;
                                        }
                                        _18178 = texture(tex9, vec4(vec3(_18185, _20208), _20209));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18207 = clamp(_19330 + vec2(_18044), _20207.xy, _20207.zw);
                                        if (_20208 < 0.0)
                                        {
                                            _18200 = texture(tex8, vec3(_18207, _20209));
                                            break;
                                        }
                                        _18200 = texture(tex9, vec4(vec3(_18207, _20208), _20209));
                                        break;
                                    } while(false);
                                    _18033 = (((_18134 + _18156) + _18178) + _18200) * 0.25;
                                    break;
                                }
                                if (_19332 == 2)
                                {
                                    int _18035 = -1;
                                    float _18036 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18035 <= 1))
                                        {
                                            break;
                                        }
                                        int _18037 = -1;
                                        for (;;)
                                        {
                                            if (!(_18037 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18229 = clamp(_19330 + (vec2(float(_18037), float(_18035)) * (_19333 * _19331)), _20207.xy, _20207.zw);
                                                if (_20208 < 0.0)
                                                {
                                                    _18222 = texture(tex8, vec3(_18229, _20209));
                                                    break;
                                                }
                                                _18222 = texture(tex9, vec4(vec3(_18229, _20208), _20209));
                                                break;
                                            } while(false);
                                            _18037++;
                                            _18036 += _18222;
                                            continue;
                                        }
                                        _18035++;
                                        continue;
                                    }
                                    _18033 = _18036 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19332 >= 3)
                                {
                                    _18034 = _19332 <= 5;
                                }
                                else
                                {
                                    _18034 = false;
                                }
                                if (_18034)
                                {
                                    int _18116 = 3 + (2 * (_19332 - 3));
                                    vec2 _18255 = (_19330 / vec2(_19331)) + vec2(0.5);
                                    vec2 _18256 = floor(_18255);
                                    vec2 _18257 = _18255 - _18256;
                                    vec2 _18260 = (_18256 - vec2(0.5)) * _19331;
                                    float _18261 = _18257.x;
                                    if (_18116 == 3)
                                    {
                                        float _18376 = 2.0 * _18261;
                                        float _18377 = 3.0 - _18376;
                                        float _18378 = 1.0 + _18376;
                                        _18243 = vec4(_18377, _18378, 0.0, 0.0);
                                        _18244 = vec4(((2.0 - _18261) / _18377) - 1.0, (_18261 / _18378) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18116 == 5)
                                        {
                                            float _18361 = 3.0 * _18261;
                                            float _18362 = 4.0 - _18361;
                                            float _18363 = 1.0 + _18361;
                                            _18243 = vec4(_18362, 7.0, _18363, 0.0);
                                            _18244 = vec4(((3.0 - (2.0 * _18261)) / _18362) - 2.0, (3.0 + _18261) * 0.14285714924335479736328125, (_18261 / _18363) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18335 = 5.0 * _18261;
                                            float _18336 = _18335 - 6.0;
                                            float _18337 = 11.0 * _18261;
                                            float _18338 = _18337 - 28.0;
                                            float _18340 = (-17.0) - _18337;
                                            float _18342 = (-1.0) - _18335;
                                            _18243 = vec4(_18336, _18338, _18340, _18342);
                                            float _18344 = 4.0 * _18261;
                                            _18244 = vec4(((_18344 - 5.0) / _18336) - 3.0, ((_18344 - 16.0) / _18338) - 1.0, (((-5.0) - (7.0 * _18261)) / _18340) + 1.0, ((-_18261) / _18342) + 3.0);
                                        }
                                    }
                                    float _18263 = _18257.y;
                                    if (_18116 == 3)
                                    {
                                        float _18433 = 2.0 * _18263;
                                        float _18434 = 3.0 - _18433;
                                        float _18435 = 1.0 + _18433;
                                        _18245 = vec4(_18434, _18435, 0.0, 0.0);
                                        _18246 = vec4(((2.0 - _18263) / _18434) - 1.0, (_18263 / _18435) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18116 == 5)
                                        {
                                            float _18418 = 3.0 * _18263;
                                            float _18419 = 4.0 - _18418;
                                            float _18420 = 1.0 + _18418;
                                            _18245 = vec4(_18419, 7.0, _18420, 0.0);
                                            _18246 = vec4(((3.0 - (2.0 * _18263)) / _18419) - 2.0, (3.0 + _18263) * 0.14285714924335479736328125, (_18263 / _18420) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18392 = 5.0 * _18263;
                                            float _18393 = _18392 - 6.0;
                                            float _18394 = 11.0 * _18263;
                                            float _18395 = _18394 - 28.0;
                                            float _18397 = (-17.0) - _18394;
                                            float _18399 = (-1.0) - _18392;
                                            _18245 = vec4(_18393, _18395, _18397, _18399);
                                            float _18401 = 4.0 * _18263;
                                            _18246 = vec4(((_18401 - 5.0) / _18393) - 3.0, ((_18401 - 16.0) / _18395) - 1.0, (((-5.0) - (7.0 * _18263)) / _18397) + 1.0, ((-_18263) / _18399) + 3.0);
                                        }
                                    }
                                    int _18266 = (_18116 / 2) + 1;
                                    int _18247 = 0;
                                    float _18248 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18247 < 4))
                                        {
                                            break;
                                        }
                                        if (_18247 >= _18266)
                                        {
                                            break;
                                        }
                                        int _18249 = 0;
                                        for (;;)
                                        {
                                            if (!(_18249 < 4))
                                            {
                                                break;
                                            }
                                            if (_18249 >= _18266)
                                            {
                                                break;
                                            }
                                            int _18291 = _18249;
                                            do
                                            {
                                                vec2 _18452 = clamp(_18260 + (vec2(_18244[_18291], _18246[_18247]) * _19331), _20207.xy, _20207.zw);
                                                if (_20208 < 0.0)
                                                {
                                                    _18445 = texture(tex8, vec3(_18452, _20209));
                                                    break;
                                                }
                                                _18445 = texture(tex9, vec4(vec3(_18452, _20208), _20209));
                                                break;
                                            } while(false);
                                            _18249++;
                                            _18248 += ((_18243[_18291] * _18245[_18247]) * _18445);
                                            continue;
                                        }
                                        _18247++;
                                        continue;
                                    }
                                    _18033 = _18248 / (dot(_18243, vec4(1.0)) * dot(_18245, vec4(1.0)));
                                    break;
                                }
                                if (_19332 == 6)
                                {
                                    int _18126 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18127 = _19333 * _19331;
                                    float _18471 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18466 = 0;
                                    float _18467 = 0.0;
                                    float _18472 = float(_18126);
                                    for (;;)
                                    {
                                        if (!(_18466 < 32))
                                        {
                                            break;
                                        }
                                        if (_18466 >= _18126)
                                        {
                                            break;
                                        }
                                        float _18493 = (float(_18466) * 2.3999631404876708984375) + _18471;
                                        do
                                        {
                                            vec2 _18526 = clamp(_19330 + (vec2(cos(_18493), sin(_18493)) * (sqrt((float(_18466) + 0.5) / _18472) * _18127)), _20207.xy, _20207.zw);
                                            if (_20208 < 0.0)
                                            {
                                                _18519 = texture(tex8, vec3(_18526, _20209));
                                                break;
                                            }
                                            _18519 = texture(tex9, vec4(vec3(_18526, _20208), _20209));
                                            break;
                                        } while(false);
                                        _18466++;
                                        _18467 += _18519;
                                        continue;
                                    }
                                    _18033 = _18467 / _18472;
                                    break;
                                }
                                do
                                {
                                    vec2 _18548 = clamp(_19330, _20207.xy, _20207.zw);
                                    if (_20208 < 0.0)
                                    {
                                        _18541 = texture(tex8, vec3(_18548, _20209));
                                        break;
                                    }
                                    _18541 = texture(tex9, vec4(vec3(_18548, _20208), _20209));
                                    break;
                                } while(false);
                                _18033 = _18541;
                                break;
                            } while(false);
                            _18016 = _18033;
                            break;
                        } while(false);
                        if (_17300 > 0.0)
                        {
                            do
                            {
                                if (_19361 >= 0.0)
                                {
                                    _18563 = _19361;
                                    break;
                                }
                                do
                                {
                                    if (_19359 == 1)
                                    {
                                        float _18590 = _19360 * _19358;
                                        float _18591 = _18590 * 0.5;
                                        float _18592 = _18590 * (-0.5);
                                        do
                                        {
                                            vec2 _18688 = clamp(_19357 + vec2(_18592), _20228.xy, _20228.zw);
                                            if (_20229 < 0.0)
                                            {
                                                _18681 = texture(tex8, vec3(_18688, _20230));
                                                break;
                                            }
                                            _18681 = texture(tex9, vec4(vec3(_18688, _20229), _20230));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18710 = clamp(_19357 + vec2(_18591, _18592), _20228.xy, _20228.zw);
                                            if (_20229 < 0.0)
                                            {
                                                _18703 = texture(tex8, vec3(_18710, _20230));
                                                break;
                                            }
                                            _18703 = texture(tex9, vec4(vec3(_18710, _20229), _20230));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18732 = clamp(_19357 + vec2(_18592, _18591), _20228.xy, _20228.zw);
                                            if (_20229 < 0.0)
                                            {
                                                _18725 = texture(tex8, vec3(_18732, _20230));
                                                break;
                                            }
                                            _18725 = texture(tex9, vec4(vec3(_18732, _20229), _20230));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18754 = clamp(_19357 + vec2(_18591), _20228.xy, _20228.zw);
                                            if (_20229 < 0.0)
                                            {
                                                _18747 = texture(tex8, vec3(_18754, _20230));
                                                break;
                                            }
                                            _18747 = texture(tex9, vec4(vec3(_18754, _20229), _20230));
                                            break;
                                        } while(false);
                                        _18580 = (((_18681 + _18703) + _18725) + _18747) * 0.25;
                                        break;
                                    }
                                    if (_19359 == 2)
                                    {
                                        int _18582 = -1;
                                        float _18583 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18582 <= 1))
                                            {
                                                break;
                                            }
                                            int _18584 = -1;
                                            for (;;)
                                            {
                                                if (!(_18584 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18776 = clamp(_19357 + (vec2(float(_18584), float(_18582)) * (_19360 * _19358)), _20228.xy, _20228.zw);
                                                    if (_20229 < 0.0)
                                                    {
                                                        _18769 = texture(tex8, vec3(_18776, _20230));
                                                        break;
                                                    }
                                                    _18769 = texture(tex9, vec4(vec3(_18776, _20229), _20230));
                                                    break;
                                                } while(false);
                                                _18584++;
                                                _18583 += _18769;
                                                continue;
                                            }
                                            _18582++;
                                            continue;
                                        }
                                        _18580 = _18583 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19359 >= 3)
                                    {
                                        _18581 = _19359 <= 5;
                                    }
                                    else
                                    {
                                        _18581 = false;
                                    }
                                    if (_18581)
                                    {
                                        int _18663 = 3 + (2 * (_19359 - 3));
                                        vec2 _18802 = (_19357 / vec2(_19358)) + vec2(0.5);
                                        vec2 _18803 = floor(_18802);
                                        vec2 _18804 = _18802 - _18803;
                                        vec2 _18807 = (_18803 - vec2(0.5)) * _19358;
                                        float _18808 = _18804.x;
                                        if (_18663 == 3)
                                        {
                                            float _18923 = 2.0 * _18808;
                                            float _18924 = 3.0 - _18923;
                                            float _18925 = 1.0 + _18923;
                                            _18790 = vec4(_18924, _18925, 0.0, 0.0);
                                            _18791 = vec4(((2.0 - _18808) / _18924) - 1.0, (_18808 / _18925) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18663 == 5)
                                            {
                                                float _18908 = 3.0 * _18808;
                                                float _18909 = 4.0 - _18908;
                                                float _18910 = 1.0 + _18908;
                                                _18790 = vec4(_18909, 7.0, _18910, 0.0);
                                                _18791 = vec4(((3.0 - (2.0 * _18808)) / _18909) - 2.0, (3.0 + _18808) * 0.14285714924335479736328125, (_18808 / _18910) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18882 = 5.0 * _18808;
                                                float _18883 = _18882 - 6.0;
                                                float _18884 = 11.0 * _18808;
                                                float _18885 = _18884 - 28.0;
                                                float _18887 = (-17.0) - _18884;
                                                float _18889 = (-1.0) - _18882;
                                                _18790 = vec4(_18883, _18885, _18887, _18889);
                                                float _18891 = 4.0 * _18808;
                                                _18791 = vec4(((_18891 - 5.0) / _18883) - 3.0, ((_18891 - 16.0) / _18885) - 1.0, (((-5.0) - (7.0 * _18808)) / _18887) + 1.0, ((-_18808) / _18889) + 3.0);
                                            }
                                        }
                                        float _18810 = _18804.y;
                                        if (_18663 == 3)
                                        {
                                            float _18980 = 2.0 * _18810;
                                            float _18981 = 3.0 - _18980;
                                            float _18982 = 1.0 + _18980;
                                            _18792 = vec4(_18981, _18982, 0.0, 0.0);
                                            _18793 = vec4(((2.0 - _18810) / _18981) - 1.0, (_18810 / _18982) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18663 == 5)
                                            {
                                                float _18965 = 3.0 * _18810;
                                                float _18966 = 4.0 - _18965;
                                                float _18967 = 1.0 + _18965;
                                                _18792 = vec4(_18966, 7.0, _18967, 0.0);
                                                _18793 = vec4(((3.0 - (2.0 * _18810)) / _18966) - 2.0, (3.0 + _18810) * 0.14285714924335479736328125, (_18810 / _18967) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18939 = 5.0 * _18810;
                                                float _18940 = _18939 - 6.0;
                                                float _18941 = 11.0 * _18810;
                                                float _18942 = _18941 - 28.0;
                                                float _18944 = (-17.0) - _18941;
                                                float _18946 = (-1.0) - _18939;
                                                _18792 = vec4(_18940, _18942, _18944, _18946);
                                                float _18948 = 4.0 * _18810;
                                                _18793 = vec4(((_18948 - 5.0) / _18940) - 3.0, ((_18948 - 16.0) / _18942) - 1.0, (((-5.0) - (7.0 * _18810)) / _18944) + 1.0, ((-_18810) / _18946) + 3.0);
                                            }
                                        }
                                        int _18813 = (_18663 / 2) + 1;
                                        int _18794 = 0;
                                        float _18795 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18794 < 4))
                                            {
                                                break;
                                            }
                                            if (_18794 >= _18813)
                                            {
                                                break;
                                            }
                                            int _18796 = 0;
                                            for (;;)
                                            {
                                                if (!(_18796 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18796 >= _18813)
                                                {
                                                    break;
                                                }
                                                int _18838 = _18796;
                                                do
                                                {
                                                    vec2 _18999 = clamp(_18807 + (vec2(_18791[_18838], _18793[_18794]) * _19358), _20228.xy, _20228.zw);
                                                    if (_20229 < 0.0)
                                                    {
                                                        _18992 = texture(tex8, vec3(_18999, _20230));
                                                        break;
                                                    }
                                                    _18992 = texture(tex9, vec4(vec3(_18999, _20229), _20230));
                                                    break;
                                                } while(false);
                                                _18796++;
                                                _18795 += ((_18790[_18838] * _18792[_18794]) * _18992);
                                                continue;
                                            }
                                            _18794++;
                                            continue;
                                        }
                                        _18580 = _18795 / (dot(_18790, vec4(1.0)) * dot(_18792, vec4(1.0)));
                                        break;
                                    }
                                    if (_19359 == 6)
                                    {
                                        int _18673 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18674 = _19360 * _19358;
                                        float _19018 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19013 = 0;
                                        float _19014 = 0.0;
                                        float _19019 = float(_18673);
                                        for (;;)
                                        {
                                            if (!(_19013 < 32))
                                            {
                                                break;
                                            }
                                            if (_19013 >= _18673)
                                            {
                                                break;
                                            }
                                            float _19040 = (float(_19013) * 2.3999631404876708984375) + _19018;
                                            do
                                            {
                                                vec2 _19073 = clamp(_19357 + (vec2(cos(_19040), sin(_19040)) * (sqrt((float(_19013) + 0.5) / _19019) * _18674)), _20228.xy, _20228.zw);
                                                if (_20229 < 0.0)
                                                {
                                                    _19066 = texture(tex8, vec3(_19073, _20230));
                                                    break;
                                                }
                                                _19066 = texture(tex9, vec4(vec3(_19073, _20229), _20230));
                                                break;
                                            } while(false);
                                            _19013++;
                                            _19014 += _19066;
                                            continue;
                                        }
                                        _18580 = _19014 / _19019;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19095 = clamp(_19357, _20228.xy, _20228.zw);
                                        if (_20229 < 0.0)
                                        {
                                            _19088 = texture(tex8, vec3(_19095, _20230));
                                            break;
                                        }
                                        _19088 = texture(tex9, vec4(vec3(_19095, _20229), _20230));
                                        break;
                                    } while(false);
                                    _18580 = _19088;
                                    break;
                                } while(false);
                                _18563 = _18580;
                                break;
                            } while(false);
                            _17302 = mix(_18016, _18563, _17300);
                        }
                        else
                        {
                            _17302 = _18016;
                        }
                        _17297 = mix(1.0, _17302, SceneLights_1.gObjectLights.data[_16884].shadow.y);
                        break;
                    } while(false);
                    _16885 = _17297;
                }
                else
                {
                    _16885 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16884].shadow.x + 0.5) - 1) == 16)
                {
                    _16883 = _16885;
                }
                do
                {
                    int _19117 = int(SceneLights_1.gObjectLights.data[_16884].color.w);
                    if (_19117 == 3)
                    {
                        _19112 = -SceneLights_1.gObjectLights.data[_16884].direction.xyz;
                        _19110 = 0.0;
                        _19111 = 1.0;
                    }
                    else
                    {
                        vec3 _19122 = SceneLights_1.gObjectLights.data[_16884].position.xyz - vView.xyz;
                        float _19124 = max(length(_19122), 9.9999999747524270787835121154785e-07);
                        if (_19124 >= SceneLights_1.gObjectLights.data[_16884].position.w)
                        {
                            break;
                        }
                        vec3 _19130 = _19122 / vec3(_19124);
                        float _19131 = _19124 / SceneLights_1.gObjectLights.data[_16884].position.w;
                        float _19136 = clamp(1.0 - (((_19131 * _19131) * _19131) * _19131), 0.0, 1.0);
                        float _19148 = (_19136 * _19136) / max((SceneLights_1.gObjectLights.data[_16884].attenuation.x + (SceneLights_1.gObjectLights.data[_16884].attenuation.y * _19124)) + ((SceneLights_1.gObjectLights.data[_16884].attenuation.z * _19124) * _19124), 9.9999999747524270787835121154785e-07);
                        if (_19117 == 2)
                        {
                            float _19190 = dot(-_19130, SceneLights_1.gObjectLights.data[_16884].direction.xyz);
                            if (_19190 <= SceneLights_1.gObjectLights.data[_16884].spot.y)
                            {
                                break;
                            }
                            if (_19190 < SceneLights_1.gObjectLights.data[_16884].spot.x)
                            {
                                _19111 = _19148 * pow(max((_19190 - SceneLights_1.gObjectLights.data[_16884].spot.y) / max(SceneLights_1.gObjectLights.data[_16884].spot.x - SceneLights_1.gObjectLights.data[_16884].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16884].direction.w);
                            }
                            else
                            {
                                _19111 = _19148;
                            }
                            _19110 = 0.0;
                        }
                        else
                        {
                            if (_19117 == 4)
                            {
                                vec3 _19155 = -_19122;
                                float _19158 = dot(_19155, SceneLights_1.gObjectLights.data[_16884].direction.xyz);
                                if (_19158 <= SceneLights_1.gObjectLights.data[_16884].attenuation.w)
                                {
                                    break;
                                }
                                float _19170 = sqrt(SceneLights_1.gObjectLights.data[_16884].attenuation.w * 0.5);
                                if (_19170 > 0.0)
                                {
                                    _19110 = smoothstep(SceneLights_1.gObjectLights.data[_16884].attenuation.w, SceneLights_1.gObjectLights.data[_16884].attenuation.w + _19170, _19158);
                                }
                                else
                                {
                                    _19110 = 1.0;
                                }
                                float _19178 = dot(_19155, cross(SceneLights_1.gObjectLights.data[_16884].direction.xyz, SceneLights_1.gObjectLights.data[_16884].up.xyz) * SceneLights_1.gObjectLights.data[_16884].up.w) / _19158;
                                float _19180 = dot(_19155, SceneLights_1.gObjectLights.data[_16884].up.xyz) / _19158;
                                float _19261 = SceneLights_1.gObjectLights.data[_16884].beam.y + (SceneLights_1.gObjectLights.data[_16884].beam.w * clamp(_19178 / SceneLights_1.gObjectLights.data[_16884].shape.z, 0.0, 1.0));
                                float _19278 = SceneLights_1.gObjectLights.data[_16884].spot.y / max(abs(_19180 - SceneLights_1.gObjectLights.data[_16884].spot.x), SceneLights_1.gObjectLights.data[_16884].spot.y);
                                float _19182 = _19110;
                                _19110 = max(0.0, SceneLights_1.gObjectLights.data[_16884].direction.w);
                                _19111 = _19148 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16884].shape.x, SceneLights_1.gObjectLights.data[_16884].beam.x, abs(_19178))) * (1.0 - smoothstep(_19261 - SceneLights_1.gObjectLights.data[_16884].spot.w, _19261 + SceneLights_1.gObjectLights.data[_16884].spot.w, _19180))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16884].shape.y, SceneLights_1.gObjectLights.data[_16884].beam.z, -_19180))) * mix(SceneLights_1.gObjectLights.data[_16884].shape.w, 1.0, _19278 * _19278)) * _19182);
                            }
                            else
                            {
                                _19110 = 0.0;
                                _19111 = _19148;
                            }
                        }
                        _19112 = _19130;
                    }
                    float _19216 = _19111 * _16885;
                    float _19218 = dot(_5353, _19112);
                    float _19223 = (_19218 + _19110) / (1.0 + _19110);
                    if (_19223 <= 0.0)
                    {
                        break;
                    }
                    _16881 += ((SceneLights_1.gObjectLights.data[_16884].color.xyz * _19223) * _19216);
                    if (_19218 <= 0.0)
                    {
                        break;
                    }
                    _16882 += ((SceneLights_1.gObjectLights.data[_16884].color.xyz * pow(max(dot(_5353, normalize(_19112 + _16930)), 0.0), _16934)) * _19216);
                    break;
                } while(false);
                _16884++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16885 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16885 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16879 = max(_17282 - (_17237 * ((1.0 - _16883) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16880 = _20197 * (1.0 - ((1.0 - _16883) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16879 = _17282;
                _16880 = _20197;
            }
            _16879 = (_16879 + (max(_17192 - _17237, vec3(0.0)) * min(_16881, vec3(1.0)))) + min(_16882 * _16885, vec3(1.0));
        }
        else
        {
            _16880 = _20197;
            _16879 = _17192;
        }
        vec3 _19290 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19292 = _19290 * vec3(0.077399380505084991455078125);
        vec3 _19297 = pow((_19290 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19285;
        if (_19290.x <= 0.040449999272823333740234375)
        {
            _19285 = _19292.x;
        }
        else
        {
            _19285 = _19297.x;
        }
        float _19286;
        if (_19290.y <= 0.040449999272823333740234375)
        {
            _19286 = _19292.y;
        }
        else
        {
            _19286 = _19297.y;
        }
        float _19287;
        if (_19290.z <= 0.040449999272823333740234375)
        {
            _19287 = _19292.z;
        }
        else
        {
            _19287 = _19297.z;
        }
        _16878 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19285, _19286, _19287), _16879 + _16880, vec3(_17038)), _20194.w);
        break;
    } while(false);
    rhi_FragColor = _16878;
}

