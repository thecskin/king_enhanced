#version 330
// Сгенерировано tools/shaders/build_shaders.py из SceneForwardHdr.slang (PSForwardHdrVariant SCENE_MOTION=1 SCENE_SURFACE=2), не править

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
    vec4 halo;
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
in vec4 vMotionCur;
in vec4 vMotionPrev;
layout(location = 0) out vec4 rhi_FragColor;
layout(location = 1) out vec4 rhi_FragColor1;

void main()
{
    bool _17560 = false;
    bool _14412 = false;
    bool _14205 = false;
    bool _13500 = false;
    bool _11683 = false;
    bool _11476 = false;
    bool _10771 = false;
    bool _8954 = false;
    bool _8747 = false;
    bool _8042 = false;
    vec3 _5449 = dFdx(vView.xyz);
    vec3 _5452 = dFdy(vView.xyz);
    vec3 _5424 = normalize(cross(_5449, _5452));
    vec3 _5418;
    if (dot(_5424, vView.xyz) > 0.0)
    {
        _5418 = -_5424;
    }
    else
    {
        _5418 = _5424;
    }
    float _5431 = length(vNormal.xyz);
    if (_5431 > 9.9999999747524270787835121154785e-07)
    {
        _5418 = vNormal.xyz / vec3(_5431);
    }
    else
    {
        _5418 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5418, _5418) < (-0.89999997615814208984375))
    {
        _5418 = -_5418;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5454;
    do
    {
        int _5455;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5455 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5455 = -1;
        }
        bool _5456;
        if (_5455 >= 0)
        {
            _5456 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5456 = false;
        }
        if (_5456)
        {
            float _5490 = (SceneMaterial_1.gMatParams.z * float(_5455)) * 0.0039215688593685626983642578125;
            float _5457;
            if (_5490 > 0.9900000095367431640625)
            {
                _5457 = 1.0;
            }
            else
            {
                _5457 = _5490;
            }
            _5454 = _5457;
            break;
        }
        _5454 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _207 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5454);
    bool _5519 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5726 = dFdx(vView.xyz);
    vec3 _5729 = dFdy(vView.xyz);
    vec3 _5524 = cross(_5726, _5729);
    bool _5525 = STAGES > 0;
    vec4 _5502;
    if (_5525)
    {
        if (S0_TEX != 0)
        {
            vec2 _5730;
            if (S0_UV == 1)
            {
                _5730 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5730 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5730 = vUv3;
                    }
                    else
                    {
                        _5730 = vUv0;
                    }
                }
            }
            _5502 = texture(tex0, _5730);
        }
        else
        {
            _5502 = vec4(1.0);
        }
    }
    else
    {
        _5502 = vec4(1.0);
    }
    bool _5537 = STAGES > 1;
    vec4 _5503;
    vec2 _5504;
    if (_5537)
    {
        if (S1_TEX != 0)
        {
            vec2 _5750;
            if (S1_UV == 1)
            {
                _5750 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5750 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5750 = vUv3;
                    }
                    else
                    {
                        _5750 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5770;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5789 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5792 = cos(_5789) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5794 = sin(_5789) * SceneMaterial_1.gStageBump.data[0].x;
                        _5770 = vec4(_5792, _5794, -_5794, _5792);
                    }
                    else
                    {
                        _5770 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5806 = ((_5502.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5808 = _5806.x;
                    float _5811 = _5806.y;
                    _5504 = _5750 + vec2((_5770.x * _5808) + (_5770.z * _5811), (_5770.y * _5808) + (_5770.w * _5811));
                }
                else
                {
                    _5504 = _5750;
                }
            }
            else
            {
                _5504 = _5750;
            }
            _5503 = texture(tex1, _5504);
        }
        else
        {
            _5503 = vec4(1.0);
        }
    }
    else
    {
        _5503 = vec4(1.0);
    }
    bool _5562 = STAGES > 2;
    vec4 _5505;
    if (_5562)
    {
        if (S2_TEX != 0)
        {
            vec2 _5820;
            if (S2_UV == 1)
            {
                _5820 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5820 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5820 = vUv3;
                    }
                    else
                    {
                        _5820 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5840;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5859 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5862 = cos(_5859) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5864 = sin(_5859) * SceneMaterial_1.gStageBump.data[1].x;
                        _5840 = vec4(_5862, _5864, -_5864, _5862);
                    }
                    else
                    {
                        _5840 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5876 = ((_5503.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5878 = _5876.x;
                    float _5881 = _5876.y;
                    _5504 = _5820 + vec2((_5840.x * _5878) + (_5840.z * _5881), (_5840.y * _5878) + (_5840.w * _5881));
                }
                else
                {
                    _5504 = _5820;
                }
            }
            else
            {
                _5504 = _5820;
            }
            _5505 = texture(tex2, _5504);
        }
        else
        {
            _5505 = vec4(1.0);
        }
    }
    else
    {
        _5505 = vec4(1.0);
    }
    bool _5587 = STAGES > 3;
    vec4 _5506;
    if (_5587)
    {
        if (S3_TEX != 0)
        {
            vec2 _5890;
            if (S3_UV == 1)
            {
                _5890 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5890 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5890 = vUv3;
                    }
                    else
                    {
                        _5890 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5910;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5929 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5932 = cos(_5929) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5934 = sin(_5929) * SceneMaterial_1.gStageBump.data[2].x;
                        _5910 = vec4(_5932, _5934, -_5934, _5932);
                    }
                    else
                    {
                        _5910 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5946 = ((_5505.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5948 = _5946.x;
                    float _5951 = _5946.y;
                    _5504 = _5890 + vec2((_5910.x * _5948) + (_5910.z * _5951), (_5910.y * _5948) + (_5910.w * _5951));
                }
                else
                {
                    _5504 = _5890;
                }
            }
            else
            {
                _5504 = _5890;
            }
            _5506 = texture(tex3, _5504);
        }
        else
        {
            _5506 = vec4(1.0);
        }
    }
    else
    {
        _5506 = vec4(1.0);
    }
    if (_5525)
    {
        if (S0_TEX == 2)
        {
            if (_5502.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5537)
    {
        if (S1_TEX == 2)
        {
            if (_5503.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5562)
    {
        if (S2_TEX == 2)
        {
            if (_5505.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5587)
    {
        if (S3_TEX == 2)
        {
            if (_5506.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5507;
    if (_5519)
    {
        _5507 = S0_COLOR_OP != 22;
    }
    else
    {
        _5507 = false;
    }
    vec4 _5960;
    if (_5507)
    {
        vec3 _6009 = clamp(_5502.xyz, vec3(0.0), vec3(1.0));
        vec3 _5977 = _6009 * 12.9200000762939453125;
        vec3 _5981 = (pow(_6009, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5971;
        if (_6009.x <= 0.003130800090730190277099609375)
        {
            _5971 = _5977.x;
        }
        else
        {
            _5971 = _5981.x;
        }
        float _5972;
        if (_6009.y <= 0.003130800090730190277099609375)
        {
            _5972 = _5977.y;
        }
        else
        {
            _5972 = _5981.y;
        }
        float _5973;
        if (_6009.z <= 0.003130800090730190277099609375)
        {
            _5973 = _5977.z;
        }
        else
        {
            _5973 = _5981.z;
        }
        _5960 = vec4(vec3(_5971, _5972, _5973), _5502.w);
    }
    else
    {
        _5960 = _5502;
    }
    bool _6010;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6010 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _6010 = false;
    }
    vec4 _6011;
    if (_6010)
    {
        _6011 = vec4(0.0, 0.0, 0.0, _5960.w);
    }
    else
    {
        _6011 = _5960;
    }
    if (_5519)
    {
        _5507 = S1_COLOR_OP != 22;
    }
    else
    {
        _5507 = false;
    }
    vec4 _6038;
    if (_5507)
    {
        vec3 _6087 = clamp(_5503.xyz, vec3(0.0), vec3(1.0));
        vec3 _6055 = _6087 * 12.9200000762939453125;
        vec3 _6059 = (pow(_6087, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6049;
        if (_6087.x <= 0.003130800090730190277099609375)
        {
            _6049 = _6055.x;
        }
        else
        {
            _6049 = _6059.x;
        }
        float _6050;
        if (_6087.y <= 0.003130800090730190277099609375)
        {
            _6050 = _6055.y;
        }
        else
        {
            _6050 = _6059.y;
        }
        float _6051;
        if (_6087.z <= 0.003130800090730190277099609375)
        {
            _6051 = _6055.z;
        }
        else
        {
            _6051 = _6059.z;
        }
        _6038 = vec4(vec3(_6049, _6050, _6051), _5503.w);
    }
    else
    {
        _6038 = _5503;
    }
    bool _6088;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6088 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6088 = false;
    }
    vec4 _6089;
    if (_6088)
    {
        _6089 = vec4(0.0, 0.0, 0.0, _6038.w);
    }
    else
    {
        _6089 = _6038;
    }
    vec4 _5508 = _6089;
    if (_5519)
    {
        _5507 = S2_COLOR_OP != 22;
    }
    else
    {
        _5507 = false;
    }
    vec4 _6116;
    if (_5507)
    {
        vec3 _6165 = clamp(_5505.xyz, vec3(0.0), vec3(1.0));
        vec3 _6133 = _6165 * 12.9200000762939453125;
        vec3 _6137 = (pow(_6165, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6127;
        if (_6165.x <= 0.003130800090730190277099609375)
        {
            _6127 = _6133.x;
        }
        else
        {
            _6127 = _6137.x;
        }
        float _6128;
        if (_6165.y <= 0.003130800090730190277099609375)
        {
            _6128 = _6133.y;
        }
        else
        {
            _6128 = _6137.y;
        }
        float _6129;
        if (_6165.z <= 0.003130800090730190277099609375)
        {
            _6129 = _6133.z;
        }
        else
        {
            _6129 = _6137.z;
        }
        _6116 = vec4(vec3(_6127, _6128, _6129), _5505.w);
    }
    else
    {
        _6116 = _5505;
    }
    bool _6166;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6166 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6166 = false;
    }
    vec4 _6167;
    if (_6166)
    {
        _6167 = vec4(0.0, 0.0, 0.0, _6116.w);
    }
    else
    {
        _6167 = _6116;
    }
    vec4 _5509 = _6167;
    vec4 _6194;
    if (_5519)
    {
        vec3 _6243 = clamp(_5506.xyz, vec3(0.0), vec3(1.0));
        vec3 _6211 = _6243 * 12.9200000762939453125;
        vec3 _6215 = (pow(_6243, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6205;
        if (_6243.x <= 0.003130800090730190277099609375)
        {
            _6205 = _6211.x;
        }
        else
        {
            _6205 = _6215.x;
        }
        float _6206;
        if (_6243.y <= 0.003130800090730190277099609375)
        {
            _6206 = _6211.y;
        }
        else
        {
            _6206 = _6215.y;
        }
        float _6207;
        if (_6243.z <= 0.003130800090730190277099609375)
        {
            _6207 = _6211.z;
        }
        else
        {
            _6207 = _6215.z;
        }
        _6194 = vec4(vec3(_6205, _6206, _6207), _5506.w);
    }
    else
    {
        _6194 = _5506;
    }
    bool _6244;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6244 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6244 = false;
    }
    vec4 _6245;
    if (_6244)
    {
        _6245 = vec4(0.0, 0.0, 0.0, _6194.w);
    }
    else
    {
        _6245 = _6194;
    }
    vec4 _5510 = _6245;
    vec3 _5511 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6288 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6273;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6356;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6375 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6378 = cos(_6375) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6380 = sin(_6375) * SceneMaterial_1.gStageBump.data[0].x;
                    _6356 = vec4(_6378, _6380, -_6380, _6378);
                }
                else
                {
                    _6356 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6392 = ((_5502.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6394 = _6392.x;
                float _6397 = _6392.y;
                _6273 = vec2((_6356.x * _6394) + (_6356.z * _6397), (_6356.y * _6394) + (_6356.w * _6397));
            }
            else
            {
                _6273 = vec2(0.0);
            }
        }
        else
        {
            _6273 = vec2(0.0);
        }
        vec2 _6274;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6406;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6425 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6428 = cos(_6425) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6430 = sin(_6425) * SceneMaterial_1.gStageBump.data[1].x;
                    _6406 = vec4(_6428, _6430, -_6430, _6428);
                }
                else
                {
                    _6406 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6442 = ((_5503.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6444 = _6442.x;
                float _6447 = _6442.y;
                _6274 = vec2((_6406.x * _6444) + (_6406.z * _6447), (_6406.y * _6444) + (_6406.w * _6447));
            }
            else
            {
                _6274 = vec2(0.0);
            }
        }
        else
        {
            _6274 = vec2(0.0);
        }
        vec2 _6275;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6456;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6475 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6478 = cos(_6475) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6480 = sin(_6475) * SceneMaterial_1.gStageBump.data[2].x;
                    _6456 = vec4(_6478, _6480, -_6480, _6478);
                }
                else
                {
                    _6456 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6492 = ((_5505.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6494 = _6492.x;
                float _6497 = _6492.y;
                _6275 = vec2((_6456.x * _6494) + (_6456.z * _6497), (_6456.y * _6494) + (_6456.w * _6497));
            }
            else
            {
                _6275 = vec2(0.0);
            }
        }
        else
        {
            _6275 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6288 == 1)
                {
                    vec3 _6506;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6506 = vNormal.xyz;
                    }
                    else
                    {
                        _6506 = _5524;
                    }
                    if (dot(_6506, vView.xyz) > 0.0)
                    {
                        _6506 = -_6506;
                    }
                    vec3 _6710 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6747 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6751 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6755 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6756 = cross(_6751, _6755);
                    vec3 _6765 = vec3(dot(_6710, _6756), dot(_6710, cross(_6755, _6747)), dot(_6710, cross(_6747, _6751))) / vec3(dot(_6747, _6756));
                    vec3 _6531 = -vView.xyz;
                    vec3 _6856 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6860 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6864 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6865 = cross(_6860, _6864);
                    vec3 _6533 = normalize(vec3(dot(_6531, _6865), dot(_6531, cross(_6864, _6856)), dot(_6531, cross(_6856, _6860))) / vec3(dot(_6856, _6865)));
                    vec3 _6965 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6969 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6973 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6974 = cross(_6969, _6973);
                    vec3 _6536 = normalize(vec3(dot(_6506, _6974), dot(_6506, cross(_6973, _6965)), dot(_6506, cross(_6965, _6969))) / vec3(dot(_6965, _6974)));
                    vec3 _6541 = normalize(vec3(_6536.xy * 0.00999999977648258209228515625, _6536.z));
                    vec3 _6507;
                    if (abs(_6541.z) < 0.89999997615814208984375)
                    {
                        _6507 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6507 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6550 = normalize(cross(_6507, _6541));
                    vec2 _6554 = _6273 * SceneWater_1.gWaterParams.x;
                    vec3 _6562 = normalize((_6541 + (_6550 * _6554.x)) + (cross(_6541, _6550) * _6554.y));
                    vec3 _6564 = reflect(-_6533, _6562);
                    float _6565 = dot(_6564, _6541);
                    vec3 _6508;
                    if (_6565 < 0.0)
                    {
                        _6508 = normalize(_6564 - (_6541 * (2.0 * _6565)));
                    }
                    else
                    {
                        _6508 = _6564;
                    }
                    float _7073 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7095 = vec4(_6765, 1.0);
                    vec3 _7103 = vec3(dot(_7095, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7095, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7095, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7142 = _7103 + (vec3(dot(_6541, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6541, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6541, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7103.z))));
                    vec3 _6589 = normalize(vec3(dot(_6508, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6508, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6508, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7180 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20149;
                    float _20150;
                    float _20151;
                    float _20152;
                    float _20153;
                    do
                    {
                        vec2 _20185 = vec2(0.0);
                        float _20186 = 0.0;
                        float _20187 = 0.0;
                        float _20188 = 0.0;
                        float _20189 = 0.0;
                        bool _7202;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7202 = true;
                        }
                        else
                        {
                            _7202 = _7073 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7202)
                        {
                            _7202 = true;
                        }
                        else
                        {
                            _7202 = _7142.z <= 0.0500000007450580596923828125;
                        }
                        if (_7202)
                        {
                            _20149 = _20185;
                            _20150 = _20186;
                            _20151 = _20187;
                            _20152 = _20188;
                            _20153 = _20189;
                            break;
                        }
                        float _7257 = _6589.z;
                        float _7203;
                        if (_7257 < 0.0)
                        {
                            _7203 = min(SceneWater_1.gWaterSsr.params.z, (_7142.z - 0.0500000007450580596923828125) / (-_7257));
                        }
                        else
                        {
                            _7203 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7203 <= 0.0)
                        {
                            _20149 = _20185;
                            _20150 = _20186;
                            _20151 = _20187;
                            _20152 = _20188;
                            _20153 = _20189;
                            break;
                        }
                        vec3 _7274 = _7142 + (_6589 * _7203);
                        float _7563 = _7142.z;
                        vec3 _7584 = vec3((((vec2(((_7142.x * SceneWater_1.gWaterSsr.projection.x) / _7563) + SceneWater_1.gWaterSsr.projection.z, -(((_7142.y * SceneWater_1.gWaterSsr.projection.y) / _7563) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7563);
                        float _7591 = _7274.z;
                        vec3 _7612 = vec3((((vec2(((_7274.x * SceneWater_1.gWaterSsr.projection.x) / _7591) + SceneWater_1.gWaterSsr.projection.z, -(((_7274.y * SceneWater_1.gWaterSsr.projection.y) / _7591) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7591);
                        vec2 _7284 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7286 = _7584.xy;
                        vec2 _7287 = _7612.xy - _7286;
                        float _7288 = length(_7287);
                        float _7616 = _7287.x;
                        float _7613;
                        if (_7616 > 0.0)
                        {
                            _7613 = min(1.0, (_7284.x - _7584.x) / _7616);
                        }
                        else
                        {
                            if (_7616 < 0.0)
                            {
                                _7613 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7584.x) / _7616);
                            }
                            else
                            {
                                _7613 = 1.0;
                            }
                        }
                        float _7635 = _7287.y;
                        if (_7635 > 0.0)
                        {
                            _7613 = min(_7613, (_7284.y - _7584.y) / _7635);
                        }
                        else
                        {
                            if (_7635 < 0.0)
                            {
                                _7613 = min(_7613, (SceneWater_1.gWaterSsr.viewport.y - _7584.y) / _7635);
                            }
                        }
                        float _7656 = max(_7613, 0.0);
                        if ((_7288 * _7656) < 1.5)
                        {
                            _20149 = _20185;
                            _20150 = _20186;
                            _20151 = _20187;
                            _20152 = _20188;
                            _20153 = _20189;
                            break;
                        }
                        int _7297 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7206 = -1.0;
                        _7202 = true;
                        bool _7204 = false;
                        float _7207 = _7142.z;
                        float _7208 = 0.0;
                        bool _7205 = true;
                        float _7209 = 0.0;
                        int _7210 = 0;
                        int _7211 = 0;
                        float _7299 = _7584.z;
                        float _7304 = float(_7297);
                        float _7308 = _7612.z - _7299;
                        float _7212;
                        float _7213;
                        bool _7214;
                        bool _7215;
                        bool _7216;
                        bool _7217;
                        bool _7218;
                        bool _7219;
                        bool _7220;
                        bool _7224;
                        float _7225;
                        float _7226;
                        for (;;)
                        {
                            if (!(_7210 < 128))
                            {
                                _7212 = -1.0;
                                break;
                            }
                            if (_7211 >= _7297)
                            {
                                _7212 = -1.0;
                                break;
                            }
                            float _7327 = (((float(_7211) + 1.0) - _7180) / _7304) * _7656;
                            float _7329 = 1.0 / mix(_7299, _7612.z, _7327);
                            float _7332 = (_7206 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7202)
                            {
                                _7214 = !_7204;
                            }
                            else
                            {
                                _7214 = false;
                            }
                            if (_7214)
                            {
                                _7215 = _7206 > 0.0;
                            }
                            else
                            {
                                _7215 = false;
                            }
                            if (_7215)
                            {
                                _7216 = _7207 < _7332;
                            }
                            else
                            {
                                _7216 = false;
                            }
                            if (_7216)
                            {
                                _7217 = _7332 < _7329;
                            }
                            else
                            {
                                _7217 = false;
                            }
                            if (_7217)
                            {
                                float _7362 = ((1.0 / _7332) - _7299) / _7308;
                                if (_7362 > _7208)
                                {
                                    _7218 = _7362 < _7327;
                                }
                                else
                                {
                                    _7218 = false;
                                }
                                if (_7218)
                                {
                                    _7212 = _7362;
                                    _7213 = _7332;
                                }
                                else
                                {
                                    _7212 = _7327;
                                    _7213 = _7329;
                                }
                            }
                            else
                            {
                                _7218 = _7217;
                                _7212 = _7327;
                                _7213 = _7329;
                            }
                            if (!_7218)
                            {
                                _7211++;
                            }
                            if ((_7212 * _7288) >= 1.5)
                            {
                                float _7384 = _7212;
                                vec2 _7386 = mix(_7286, _7612.xy, vec2(_7384));
                                vec4 _7666 = texelFetch(tex11, ivec2(int(_7386.x), int(_7386.y)), 0);
                                float _7668 = _7666.w;
                                float _7389 = _7213 - _7668;
                                if (_7389 > 0.0)
                                {
                                    _7219 = _7202;
                                }
                                else
                                {
                                    _7219 = false;
                                }
                                if (_7219)
                                {
                                    _7220 = _7389 < (SceneWater_1.gWaterSsr.params.y + abs(_7213 - _7207));
                                }
                                else
                                {
                                    _7220 = false;
                                }
                                if (_7220)
                                {
                                    float _7221 = _7208;
                                    float _7222 = _7212;
                                    int _7223 = 0;
                                    for (;;)
                                    {
                                        if (!(_7223 < 5))
                                        {
                                            break;
                                        }
                                        float _7420 = (_7221 + _7222) * 0.5;
                                        vec2 _7424 = mix(_7286, _7612.xy, vec2(_7420));
                                        if ((1.0 / mix(_7299, _7612.z, _7420)) > texelFetch(tex11, ivec2(int(_7424.x), int(_7424.y)), 0).w)
                                        {
                                            _7225 = _7221;
                                            _7226 = _7420;
                                        }
                                        else
                                        {
                                            _7225 = _7420;
                                            _7226 = _7222;
                                        }
                                        _7221 = _7225;
                                        _7222 = _7226;
                                        _7223++;
                                        continue;
                                    }
                                    float _7442 = 1.0 / mix(_7299, _7612.z, _7221);
                                    float _7445 = 1.0 / mix(_7299, _7612.z, _7222);
                                    vec2 _7450 = mix(_7286, _7612.xy, vec2(_7222));
                                    if ((_7445 - texelFetch(tex11, ivec2(int(_7450.x), int(_7450.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7445 - _7442)))
                                    {
                                        vec2 _7696 = mix(_7286, _7612.xy, vec2(_7221)) - vec2(0.5);
                                        vec2 _7697 = floor(_7696);
                                        vec2 _7698 = _7696 - _7697;
                                        vec2 _7700 = _7697 + vec2(0.5);
                                        vec2 _7702 = _7697 + vec2(1.5, 0.5);
                                        float _7704 = _7698.x;
                                        vec2 _7706 = _7697 + vec2(0.5, 1.5);
                                        vec2 _7708 = _7697 + vec2(1.5);
                                        float _7460 = _7442 - mix(mix(texelFetch(tex11, ivec2(int(_7700.x), int(_7700.y)), 0).w, texelFetch(tex11, ivec2(int(_7702.x), int(_7702.y)), 0).w, _7704), mix(texelFetch(tex11, ivec2(int(_7706.x), int(_7706.y)), 0).w, texelFetch(tex11, ivec2(int(_7708.x), int(_7708.y)), 0).w, _7704), _7698.y);
                                        vec2 _7764 = mix(_7286, _7612.xy, vec2(_7222)) - vec2(0.5);
                                        vec2 _7765 = floor(_7764);
                                        vec2 _7766 = _7764 - _7765;
                                        vec2 _7768 = _7765 + vec2(0.5);
                                        vec2 _7770 = _7765 + vec2(1.5, 0.5);
                                        float _7772 = _7766.x;
                                        vec2 _7774 = _7765 + vec2(0.5, 1.5);
                                        vec2 _7776 = _7765 + vec2(1.5);
                                        float _7465 = _7445 - mix(mix(texelFetch(tex11, ivec2(int(_7768.x), int(_7768.y)), 0).w, texelFetch(tex11, ivec2(int(_7770.x), int(_7770.y)), 0).w, _7772), mix(texelFetch(tex11, ivec2(int(_7774.x), int(_7774.y)), 0).w, texelFetch(tex11, ivec2(int(_7776.x), int(_7776.y)), 0).w, _7772), _7766.y);
                                        if (_7465 > _7460)
                                        {
                                            _7206 = max(_7221 + ((_7222 - _7221) * clamp((-_7460) / (_7465 - _7460), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7206 = _7222;
                                        }
                                        _7212 = _7206;
                                        break;
                                    }
                                }
                                bool _7485 = _7389 <= 0.0;
                                if (_7205)
                                {
                                    _7224 = _7485;
                                }
                                else
                                {
                                    _7224 = false;
                                }
                                _7205 = _7224;
                                _7206 = _7668;
                                _7202 = _7485;
                            }
                            if (_7205)
                            {
                                _7209 = _7212;
                            }
                            _7204 = _7218;
                            _7207 = _7213;
                            _7208 = _7212;
                            _7210++;
                            continue;
                        }
                        if (_7212 < 0.0)
                        {
                            float _7835 = _7142.z;
                            float _7836 = _7274.z - _7835;
                            float _7829;
                            if (abs(_7836) > 9.9999997473787516355514526367188e-05)
                            {
                                _7829 = clamp(((1.0 / mix(_7299, _7612.z, _7209)) - _7835) / _7836, 0.0, 1.0);
                            }
                            else
                            {
                                _7829 = _7209;
                            }
                            float _7846 = _7829 * _7203;
                            _20189 = _7846;
                            _20149 = _20185;
                            _20150 = _20186;
                            _20151 = _20187;
                            _20152 = _20188;
                            _20153 = _7846;
                            break;
                        }
                        vec2 _20214 = mix(_7286, _7612.xy, vec2(_7212));
                        float _20215 = 1.0 / mix(_7299, _7612.z, _7212);
                        float _7853 = _7142.z;
                        float _7854 = _7274.z - _7853;
                        float _7847;
                        if (abs(_7854) > 9.9999997473787516355514526367188e-05)
                        {
                            _7847 = clamp(((1.0 / mix(_7299, _7612.z, _7212)) - _7853) / _7854, 0.0, 1.0);
                        }
                        else
                        {
                            _7847 = _7212;
                        }
                        float _7864 = _7847 * _7203;
                        float _20216 = _7864;
                        float _20218 = _7864;
                        vec2 _7531 = min(_20214 - SceneWater_1.gWaterSsr.viewport.xy, _7284 - _20214) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7213 = clamp(min(_7531.x, _7531.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7213 = 1.0;
                        }
                        _20149 = _20214;
                        _20150 = _20215;
                        _20151 = _20216;
                        _20152 = ((_7213 * clamp((_7257 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20216 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7073));
                        _20153 = _20218;
                        break;
                    } while(false);
                    vec3 _20115;
                    bool _20116;
                    do
                    {
                        vec3 _20128 = _6508;
                        bool _20129 = false;
                        if (_20151 > 0.0)
                        {
                            vec3 _7878 = (_6765 + (_6508 * _20151)) - SceneWater_1.gWaterProbe.xyz;
                            float _7879 = length(_7878);
                            if (_7879 > 0.5)
                            {
                                vec3 _7883 = _7878 / vec3(_7879);
                                _20128 = _7883;
                                _20115 = _7883;
                                _20116 = _20129;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7911;
                            do
                            {
                                vec3 _7912 = _6765;
                                int _7921 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7921 == 1)
                                {
                                    vec3 _7931 = _7912;
                                    vec2 _7937 = abs(_7931.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7942 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7937.x, _7937.y));
                                    if (_7942 <= 0.0)
                                    {
                                        _7911 = _6508;
                                        break;
                                    }
                                    vec3 _7947 = _7912;
                                    _7947.z = clamp(_7947.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7912 = _7947;
                                    float _7913;
                                    if (abs(_6508.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7913 = _6508.x;
                                    }
                                    else
                                    {
                                        _7913 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7914;
                                    if (abs(_6508.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7914 = _6508.y;
                                    }
                                    else
                                    {
                                        _7914 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7915;
                                    if (abs(_6508.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7915 = _6508.z;
                                    }
                                    else
                                    {
                                        _7915 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7972 = _7913;
                                    vec3 _7975 = vec3(_7972, _7914, _7915);
                                    vec3 _7982 = max((SceneWater_1.gWaterBoxMax.xyz - _7912) / _7975, (SceneWater_1.gWaterBoxMin.xyz - _7912) / _7975);
                                    float _7987 = min(_7982.x, min(_7982.y, _7982.z));
                                    if (_7987 <= 0.0)
                                    {
                                        _7911 = _6508;
                                        break;
                                    }
                                    vec3 _7995 = normalize((_7912 + (_6508 * _7987)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6508.z > 0.0)
                                    {
                                        _7913 = _7942 * clamp((_7995.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7913 = _7942;
                                    }
                                    _7911 = normalize(mix(_6508, _7995, vec3(_7913)));
                                    break;
                                }
                                if (_7921 == 2)
                                {
                                    vec3 _8019;
                                    do
                                    {
                                        vec3 _8023 = _7912 - SceneWater_1.gWaterProbe.xyz;
                                        float _8024 = dot(_8023, _6508);
                                        float _8027 = dot(_8023, _8023) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_8027 >= 0.0)
                                        {
                                            _8019 = _6508;
                                            break;
                                        }
                                        _8019 = normalize(_8023 + (_6508 * ((-_8024) + sqrt(max((_8024 * _8024) - _8027, 0.0)))));
                                        break;
                                    } while(false);
                                    _7911 = _8019;
                                    break;
                                }
                                _7911 = _6508;
                                break;
                            } while(false);
                            _20128 = _7911;
                            _20115 = _7911;
                            _20116 = _20129;
                            break;
                        }
                        _8042 = false;
                        vec3 _7868;
                        bool _8043;
                        do
                        {
                            _7868 = _6508;
                            float _8193 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _8057 = _6765 - SceneWater_1.gWaterProbe.xyz;
                            float _8059 = max(length(_8057), 0.5);
                            float _8044;
                            if (length(_8057) > 0.5)
                            {
                                _8044 = length(_8057) - textureLod(tex10, vec3(_8057.xzy), 0.0).w;
                            }
                            else
                            {
                                _8044 = -1.0;
                            }
                            float _8045;
                            if (_20153 > 0.0)
                            {
                                vec3 _8071 = _8057 + (_6508 * _20153);
                                vec3 _8224 = vec3(_8071.xzy);
                                vec3 _8226;
                                do
                                {
                                    vec3 _8230 = abs(_8224);
                                    float _8231 = _8230.x;
                                    float _8232 = _8230.y;
                                    float _8235 = max(_8231, max(_8232, _8230.z));
                                    vec3 _8237 = _8224 / vec3(_8235);
                                    vec3 _8252 = (((min(floor(((_8237 * 0.5) + vec3(0.5)) * _8193), vec3(_8193 - 1.0)) + vec3(0.5)) / vec3(_8193)) * 2.0) - vec3(1.0);
                                    if (_8231 >= _8235)
                                    {
                                        _8226 = vec3(_8237.x, _8252.yz);
                                        break;
                                    }
                                    if (_8232 >= _8235)
                                    {
                                        _8226 = vec3(_8252.x, _8237.y, _8252.z);
                                        break;
                                    }
                                    _8226 = vec3(_8252.xy, _8237.z);
                                    break;
                                } while(false);
                                _8044 = _20153;
                                _8045 = length(_8071) - textureLod(tex10, _8226, 0.0).w;
                            }
                            else
                            {
                                float _8068 = _8044;
                                _8044 = 0.0;
                                _8045 = _8068;
                            }
                            int _8046 = 1;
                            bool _8047;
                            float _8052;
                            vec3 _8290;
                            vec3 _8354;
                            for (;;)
                            {
                                bool _8076_ladder_break = false;
                                do
                                {
                                    if (!(_8046 <= 12))
                                    {
                                        _8076_ladder_break = true;
                                        break;
                                    }
                                    float _8085 = float(_8046) * 0.07916666567325592041015625;
                                    float _8088 = (_8059 * _8085) / (1.0 - _8085);
                                    if (_8088 <= _8044)
                                    {
                                        break;
                                    }
                                    vec3 _8094 = _8057 + (_6508 * _8088);
                                    vec3 _8288 = vec3(_8094.xzy);
                                    do
                                    {
                                        vec3 _8294 = abs(_8288);
                                        float _8295 = _8294.x;
                                        float _8296 = _8294.y;
                                        float _8299 = max(_8295, max(_8296, _8294.z));
                                        vec3 _8301 = _8288 / vec3(_8299);
                                        vec3 _8316 = (((min(floor(((_8301 * 0.5) + vec3(0.5)) * _8193), vec3(_8193 - 1.0)) + vec3(0.5)) / vec3(_8193)) * 2.0) - vec3(1.0);
                                        if (_8295 >= _8299)
                                        {
                                            _8290 = vec3(_8301.x, _8316.yz);
                                            break;
                                        }
                                        if (_8296 >= _8299)
                                        {
                                            _8290 = vec3(_8316.x, _8301.y, _8316.z);
                                            break;
                                        }
                                        _8290 = vec3(_8316.xy, _8301.z);
                                        break;
                                    } while(false);
                                    float _8282 = length(_8094) - textureLod(tex10, _8290, 0.0).w;
                                    if (_8282 >= 0.0)
                                    {
                                        _8047 = _8045 < 0.0;
                                    }
                                    else
                                    {
                                        _8047 = false;
                                    }
                                    if (_8047)
                                    {
                                        float _8048 = _8044;
                                        float _8049 = _8088;
                                        float _8050 = _8282;
                                        int _8051 = 0;
                                        for (;;)
                                        {
                                            if (!(_8051 < 5))
                                            {
                                                break;
                                            }
                                            float _8114 = _8049;
                                            float _8116 = (_8048 + _8114) * 0.5;
                                            vec3 _8118 = _8057 + (_6508 * _8116);
                                            vec3 _8352 = vec3(_8118.xzy);
                                            do
                                            {
                                                vec3 _8358 = abs(_8352);
                                                float _8359 = _8358.x;
                                                float _8360 = _8358.y;
                                                float _8363 = max(_8359, max(_8360, _8358.z));
                                                vec3 _8365 = _8352 / vec3(_8363);
                                                vec3 _8380 = (((min(floor(((_8365 * 0.5) + vec3(0.5)) * _8193), vec3(_8193 - 1.0)) + vec3(0.5)) / vec3(_8193)) * 2.0) - vec3(1.0);
                                                if (_8359 >= _8363)
                                                {
                                                    _8354 = vec3(_8365.x, _8380.yz);
                                                    break;
                                                }
                                                if (_8360 >= _8363)
                                                {
                                                    _8354 = vec3(_8380.x, _8365.y, _8380.z);
                                                    break;
                                                }
                                                _8354 = vec3(_8380.xy, _8365.z);
                                                break;
                                            } while(false);
                                            float _8346 = length(_8118) - textureLod(tex10, _8354, 0.0).w;
                                            if (_8346 >= 0.0)
                                            {
                                                _8049 = _8116;
                                                _8050 = _8346;
                                            }
                                            else
                                            {
                                                _8048 = _8116;
                                            }
                                            _8051++;
                                            continue;
                                        }
                                        vec3 _8132 = _8057 + (_6508 * _8049);
                                        if (_8050 <= ((0.5 + ((length(_8132) * 12.0) / _8193)) + (_8049 - _8048)))
                                        {
                                            vec3 _8147 = _8057 + (_6508 * _8048);
                                            float _8409 = length(_8147) - textureLod(tex10, vec3(_8147.xzy), 0.0).w;
                                            float _8424 = length(_8132) - textureLod(tex10, vec3(_8132.xzy), 0.0).w;
                                            if (_8424 > _8409)
                                            {
                                                _8052 = max(_8048 + ((_8049 - _8048) * clamp((-_8409) / (_8424 - _8409), -1.0, 2.0)), 0.5 * _8049);
                                            }
                                            else
                                            {
                                                _8052 = _8049;
                                            }
                                            _7868 = _8057 + (_6508 * _8052);
                                            _8042 = true;
                                            _8043 = true;
                                            _8076_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _8044 = _8088;
                                    _8045 = _8282;
                                    break;
                                } while(false);
                                if (_8076_ladder_break)
                                {
                                    break;
                                }
                                _8046++;
                                continue;
                            }
                            if (_8042)
                            {
                                break;
                            }
                            _8042 = true;
                            _8043 = false;
                            break;
                        } while(false);
                        if (_8043)
                        {
                            vec3 _7898 = normalize(_7868);
                            _20128 = _7898;
                            _20115 = _7898;
                            _20116 = _20129;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _20129 = true;
                            vec3 _8432;
                            do
                            {
                                vec3 _8436 = _6765 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8437 = dot(_8436, _6508);
                                float _8440 = dot(_8436, _8436) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8440 >= 0.0)
                                {
                                    _8432 = _6508;
                                    break;
                                }
                                _8432 = normalize(_8436 + (_6508 * ((-_8437) + sqrt(max((_8437 * _8437) - _8440, 0.0)))));
                                break;
                            } while(false);
                            _20128 = _8432;
                        }
                        _20115 = _20128;
                        _20116 = _20129;
                        break;
                    } while(false);
                    vec3 _8460 = vec3(_20115.xzy);
                    float _8475 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8477;
                    do
                    {
                        if (_20116)
                        {
                            _8477 = textureLod(tex14, _8460, _8475);
                            break;
                        }
                        _8477 = textureLod(tex10, _8460, _8475);
                        break;
                    } while(false);
                    vec3 _6509;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8497 = vec2(max(_7073, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _20088 = _6508;
                        vec3 _20089 = _6541;
                        vec2 _20092 = _8497 * _8497;
                        vec3 _8504 = _6541 - (_6508 * dot(_6541, _6508));
                        float _8505 = length(_8504);
                        vec3 _8492;
                        if (_8505 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6508.z) < 0.89999997615814208984375)
                            {
                                _8492 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8492 = vec3(1.0, 0.0, 0.0);
                            }
                            _8492 = normalize(cross(cross(_6508, _8492), _6508));
                        }
                        else
                        {
                            _8492 = _8504 / vec3(_8505);
                        }
                        vec3 _8526 = cross(_6508, _8492);
                        int _6510 = 0;
                        _6509 = _8477.xyz;
                        vec3 _8536;
                        bool _8537;
                        vec3 _8538;
                        for (;;)
                        {
                            if (!(_6510 < 32))
                            {
                                break;
                            }
                            if (_6510 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8543 = SceneWater_1.gWaterLights.data[_6510].xyz - _6765;
                                float _8544 = length(_8543);
                                if (_8544 < 0.00999999977648258209228515625)
                                {
                                    _8536 = vec3(0.0);
                                    break;
                                }
                                vec3 _8549 = _8543 / vec3(_8544);
                                float _8551 = dot(_8549, _20088);
                                float _8555 = clamp(dot(_8549, _20089) * 20.0, 0.0, 1.0);
                                if (_8551 < 0.001000000047497451305389404296875)
                                {
                                    _8537 = true;
                                }
                                else
                                {
                                    _8537 = _8555 <= 0.0;
                                }
                                if (_8537)
                                {
                                    _8536 = vec3(0.0);
                                    break;
                                }
                                float _8567 = atan(SceneWater_1.gWaterLights.data[_6510].w / max(_8544, 5.0));
                                float _8568 = _8567 * _8567;
                                vec2 _8571 = _20092 + vec2(_8568);
                                vec2 _8578 = vec2(dot(_8549, _8526), dot(_8549, _8492)) / vec2(_8551);
                                float _8579 = _8578.x;
                                float _8581 = _8571.x;
                                float _8584 = _8578.y;
                                float _8586 = _8571.y;
                                float _8588 = (1.0 + ((_8579 * _8579) / _8581)) + ((_8584 * _8584) / _8586);
                                vec3 _8599 = SceneWater_1.gWaterLightColors.data[_6510].xyz * ((_8568 * _8555) / (((((sqrt(_8581 * _8586) * _8588) * _8588) * _8551) * _8551) * _8551));
                                if (max(_8599.x, max(_8599.y, _8599.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8536 = vec3(0.0);
                                    break;
                                }
                                vec3 _8608 = SceneWater_1.gWaterLights.data[_6510].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8609 = length(_8608);
                                if (_8609 > 0.00999999977648258209228515625)
                                {
                                    _8538 = _8599 * clamp(((textureLod(tex10, vec3((_8608 / vec3(_8609)).xzy), 0.0).w - _8609) / max(SceneWater_1.gWaterLightColors.data[_6510].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8538 = _8599;
                                }
                                _8536 = _8538;
                                break;
                            } while(false);
                            _6510++;
                            _6509 += _8536;
                            continue;
                        }
                    }
                    else
                    {
                        _6509 = _8477.xyz;
                    }
                    vec4 _8656;
                    do
                    {
                        if (_20152 <= 0.0)
                        {
                            _8656 = vec4(0.0);
                            break;
                        }
                        float _8673 = ((_7073 * SceneWater_1.gWaterSsr.fade.y) * _20151) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20150, 0.0500000007450580596923828125)));
                        vec3 _8657;
                        if (false)
                        {
                            float _8689 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8698 = clamp(log2(max(max(_8673, _8673 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8658 = 0;
                            _8657 = vec3(0.0);
                            vec3 _8955;
                            float _9110;
                            float _9127;
                            float _9144;
                            for (;;)
                            {
                                if (!(_8658 < 4))
                                {
                                    break;
                                }
                                vec2 _8719 = vec2(_20149.x, clamp(_20149.y + ((((float(_8658) + _7180) * 0.5) - 1.0) * _8673), SceneWater_1.gWaterSsr.viewport.y, _8689));
                                _8954 = false;
                                do
                                {
                                    float _8968 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20150, 0.0500000007450580596923828125)));
                                    vec2 _8971 = _8719 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8956 = 0;
                                    float _8957 = _8698;
                                    float _8958 = 1.0;
                                    vec3 _8959 = vec3(0.0);
                                    vec2 _8973 = _8719 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8956 < 8))
                                        {
                                            break;
                                        }
                                        if (_8957 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8987 = _8957;
                                        vec4 _8988 = textureLod(tex11, _8971, _8987);
                                        float _9115 = (0.25 + (0.0500000007450580596923828125 * _20150)) + (exp2(_8987) * _8968);
                                        float _9117 = abs(_8988.w - _20150);
                                        if (_9117 < (2.0 * _9115))
                                        {
                                            _9110 = clamp(2.0 - (_9117 / _9115), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9110 = 0.0;
                                        }
                                        float _8995 = _8958;
                                        float _8996 = _9110 * _8995;
                                        vec3 _9000 = _8959 + (_8988.xyz * _8996);
                                        float _9002 = _8995 - _8996;
                                        if (_9002 <= 0.001000000047497451305389404296875)
                                        {
                                            _8954 = true;
                                            _8955 = _9000;
                                            break;
                                        }
                                        _8956++;
                                        _8957 -= 1.0;
                                        _8958 = _9002;
                                        _8959 = _9000;
                                        continue;
                                    }
                                    if (_8954)
                                    {
                                        break;
                                    }
                                    vec4 _9017 = textureLod(tex11, _8971, 0.0);
                                    vec4 _8960 = _9017;
                                    float _9132 = (0.25 + (0.0500000007450580596923828125 * _20150)) + _8968;
                                    float _9134 = abs(_9017.w - _20150);
                                    if (_9134 < (2.0 * _9132))
                                    {
                                        _9127 = clamp(2.0 - (_9134 / _9132), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9127 = 0.0;
                                    }
                                    if (_9127 < 1.0)
                                    {
                                        vec2 _9023 = floor(_8973);
                                        vec2 _9024 = _8973 - _9023;
                                        int _8961 = 0;
                                        vec3 _8963 = vec3(0.0);
                                        float _8962 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8961 < 4))
                                            {
                                                break;
                                            }
                                            int _9033 = _8961;
                                            vec2 _9039 = vec2(float(_9033 & 1), float(_9033 >> 1));
                                            vec2 _9042 = (_9023 + _9039) + vec2(0.5);
                                            vec4 _9050 = texelFetch(tex11, ivec2(int(_9042.x), int(_9042.y)), 0);
                                            vec2 _9054 = mix(vec2(1.0) - _9024, _9024, _9039);
                                            float _9149 = (0.25 + (0.0500000007450580596923828125 * _20150)) + _8968;
                                            float _9151 = abs(_9050.w - _20150);
                                            if (_9151 < (2.0 * _9149))
                                            {
                                                _9144 = clamp(2.0 - (_9151 / _9149), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9144 = 0.0;
                                            }
                                            float _9060 = (_9054.x * _9054.y) * _9144;
                                            _8961++;
                                            _8963 += (_9050.xyz * _9060);
                                            _8962 += _9060;
                                            continue;
                                        }
                                        if (_8962 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9080 = _8960;
                                            vec3 _9083 = mix(_8963 / vec3(_8962), _9080.xyz, vec3(_9127));
                                            vec4 _20493 = _9080;
                                            _20493.x = _9083.x;
                                            _20493.y = _9083.y;
                                            _20493.z = _9083.z;
                                            _8960 = _20493;
                                        }
                                    }
                                    _8954 = true;
                                    _8955 = _8959 + (_8960.xyz * _8958);
                                    break;
                                } while(false);
                                _8658++;
                                _8657 += _8955;
                                continue;
                            }
                            _8657 *= vec3(0.25);
                        }
                        else
                        {
                            _8747 = false;
                            vec3 _8748;
                            do
                            {
                                float _8761 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20150, 0.0500000007450580596923828125)));
                                vec2 _8764 = _20149 / SceneWater_1.gWaterSsr.target.xy;
                                int _8749 = 0;
                                float _8750 = clamp(log2(max(_8673, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8751 = 1.0;
                                vec3 _8752 = vec3(0.0);
                                vec2 _8766 = _20149 - vec2(0.5);
                                float _8903;
                                for (;;)
                                {
                                    if (!(_8749 < 8))
                                    {
                                        break;
                                    }
                                    if (_8750 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8780 = _8750;
                                    vec4 _8781 = textureLod(tex11, _8764, _8780);
                                    float _8908 = (0.25 + (0.0500000007450580596923828125 * _20150)) + (exp2(_8780) * _8761);
                                    float _8910 = abs(_8781.w - _20150);
                                    if (_8910 < (2.0 * _8908))
                                    {
                                        _8903 = clamp(2.0 - (_8910 / _8908), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8903 = 0.0;
                                    }
                                    float _8788 = _8751;
                                    float _8789 = _8903 * _8788;
                                    vec3 _8793 = _8752 + (_8781.xyz * _8789);
                                    float _8795 = _8788 - _8789;
                                    if (_8795 <= 0.001000000047497451305389404296875)
                                    {
                                        _8747 = true;
                                        _8748 = _8793;
                                        break;
                                    }
                                    _8749++;
                                    _8750 -= 1.0;
                                    _8751 = _8795;
                                    _8752 = _8793;
                                    continue;
                                }
                                if (_8747)
                                {
                                    break;
                                }
                                vec4 _8810 = textureLod(tex11, _8764, 0.0);
                                vec4 _8753 = _8810;
                                float _8925 = (0.25 + (0.0500000007450580596923828125 * _20150)) + _8761;
                                float _8927 = abs(_8810.w - _20150);
                                float _8920;
                                if (_8927 < (2.0 * _8925))
                                {
                                    _8920 = clamp(2.0 - (_8927 / _8925), 0.0, 1.0);
                                }
                                else
                                {
                                    _8920 = 0.0;
                                }
                                if (_8920 < 1.0)
                                {
                                    vec2 _8816 = floor(_8766);
                                    vec2 _8817 = _8766 - _8816;
                                    int _8754 = 0;
                                    vec3 _8756 = vec3(0.0);
                                    float _8755 = 0.0;
                                    float _8937;
                                    for (;;)
                                    {
                                        if (!(_8754 < 4))
                                        {
                                            break;
                                        }
                                        int _8826 = _8754;
                                        vec2 _8832 = vec2(float(_8826 & 1), float(_8826 >> 1));
                                        vec2 _8835 = (_8816 + _8832) + vec2(0.5);
                                        vec4 _8843 = texelFetch(tex11, ivec2(int(_8835.x), int(_8835.y)), 0);
                                        vec2 _8847 = mix(vec2(1.0) - _8817, _8817, _8832);
                                        float _8942 = (0.25 + (0.0500000007450580596923828125 * _20150)) + _8761;
                                        float _8944 = abs(_8843.w - _20150);
                                        if (_8944 < (2.0 * _8942))
                                        {
                                            _8937 = clamp(2.0 - (_8944 / _8942), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8937 = 0.0;
                                        }
                                        float _8853 = (_8847.x * _8847.y) * _8937;
                                        _8754++;
                                        _8756 += (_8843.xyz * _8853);
                                        _8755 += _8853;
                                        continue;
                                    }
                                    if (_8755 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8873 = _8753;
                                        vec3 _8876 = mix(_8756 / vec3(_8755), _8873.xyz, vec3(_8920));
                                        vec4 _20487 = _8873;
                                        _20487.x = _8876.x;
                                        _20487.y = _8876.y;
                                        _20487.z = _8876.z;
                                        _8753 = _20487;
                                    }
                                }
                                _8747 = true;
                                _8748 = _8752 + (_8753.xyz * _8751);
                                break;
                            } while(false);
                            _8657 = _8748;
                        }
                        _8656 = vec4(_8657, _20152);
                        break;
                    } while(false);
                    vec3 _9180;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9180 = _8656.xyz * _8656.w;
                            break;
                        }
                        _9180 = mix(_6509, _8656.xyz, vec3(_8656.w));
                        break;
                    } while(false);
                    float _6672 = 1.0 - clamp(dot(_6562, _6533), 0.0, 1.0);
                    float _6673 = _6672 * _6672;
                    float _6511;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6511 = 1.0;
                    }
                    else
                    {
                        _6511 = _5508.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6673) * _6673) * _6672), SceneWater_1.gWaterParams.y);
                    }
                    _5511 = max(_9180 - vec3(1.0), vec3(0.0)) * _6511;
                    vec3 _9236 = clamp(_9180, vec3(0.0), vec3(1.0));
                    vec3 _9204 = _9236 * 12.9200000762939453125;
                    vec3 _9208 = (pow(_9236, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9198;
                    if (_9236.x <= 0.003130800090730190277099609375)
                    {
                        _9198 = _9204.x;
                    }
                    else
                    {
                        _9198 = _9208.x;
                    }
                    float _9199;
                    if (_9236.y <= 0.003130800090730190277099609375)
                    {
                        _9199 = _9204.y;
                    }
                    else
                    {
                        _9199 = _9208.y;
                    }
                    float _9200;
                    if (_9236.z <= 0.003130800090730190277099609375)
                    {
                        _9200 = _9204.z;
                    }
                    else
                    {
                        _9200 = _9208.z;
                    }
                    _5508 = vec4(vec3(_9198, _9199, _9200), _6511);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6288 == 2)
                {
                    vec3 _9237;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9237 = vNormal.xyz;
                    }
                    else
                    {
                        _9237 = _5524;
                    }
                    if (dot(_9237, vView.xyz) > 0.0)
                    {
                        _9237 = -_9237;
                    }
                    vec3 _9441 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9477 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9481 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9485 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9486 = cross(_9481, _9485);
                    vec3 _9495 = vec3(dot(_9441, _9486), dot(_9441, cross(_9485, _9477)), dot(_9441, cross(_9477, _9481))) / vec3(dot(_9477, _9486));
                    vec3 _9262 = -vView.xyz;
                    vec3 _9586 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9590 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9594 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9595 = cross(_9590, _9594);
                    vec3 _9264 = normalize(vec3(dot(_9262, _9595), dot(_9262, cross(_9594, _9586)), dot(_9262, cross(_9586, _9590))) / vec3(dot(_9586, _9595)));
                    vec3 _9695 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9699 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9703 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9704 = cross(_9699, _9703);
                    vec3 _9267 = normalize(vec3(dot(_9237, _9704), dot(_9237, cross(_9703, _9695)), dot(_9237, cross(_9695, _9699))) / vec3(dot(_9695, _9704)));
                    vec3 _9272 = normalize(vec3(_9267.xy * 0.00999999977648258209228515625, _9267.z));
                    vec3 _9238;
                    if (abs(_9272.z) < 0.89999997615814208984375)
                    {
                        _9238 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9238 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9281 = normalize(cross(_9238, _9272));
                    vec2 _9285 = _6274 * SceneWater_1.gWaterParams.x;
                    vec3 _9293 = normalize((_9272 + (_9281 * _9285.x)) + (cross(_9272, _9281) * _9285.y));
                    vec3 _9295 = reflect(-_9264, _9293);
                    float _9296 = dot(_9295, _9272);
                    vec3 _9239;
                    if (_9296 < 0.0)
                    {
                        _9239 = normalize(_9295 - (_9272 * (2.0 * _9296)));
                    }
                    else
                    {
                        _9239 = _9295;
                    }
                    float _9803 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9824 = vec4(_9495, 1.0);
                    vec3 _9832 = vec3(dot(_9824, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9824, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9824, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9871 = _9832 + (vec3(dot(_9272, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9272, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9272, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9832.z))));
                    vec3 _9320 = normalize(vec3(dot(_9239, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9239, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9239, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9909 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19891;
                    float _19892;
                    float _19893;
                    float _19894;
                    float _19895;
                    do
                    {
                        vec2 _19927 = vec2(0.0);
                        float _19928 = 0.0;
                        float _19929 = 0.0;
                        float _19930 = 0.0;
                        float _19931 = 0.0;
                        bool _9931;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9931 = true;
                        }
                        else
                        {
                            _9931 = _9803 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9931)
                        {
                            _9931 = true;
                        }
                        else
                        {
                            _9931 = _9871.z <= 0.0500000007450580596923828125;
                        }
                        if (_9931)
                        {
                            _19891 = _19927;
                            _19892 = _19928;
                            _19893 = _19929;
                            _19894 = _19930;
                            _19895 = _19931;
                            break;
                        }
                        float _9986 = _9320.z;
                        float _9932;
                        if (_9986 < 0.0)
                        {
                            _9932 = min(SceneWater_1.gWaterSsr.params.z, (_9871.z - 0.0500000007450580596923828125) / (-_9986));
                        }
                        else
                        {
                            _9932 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9932 <= 0.0)
                        {
                            _19891 = _19927;
                            _19892 = _19928;
                            _19893 = _19929;
                            _19894 = _19930;
                            _19895 = _19931;
                            break;
                        }
                        vec3 _10003 = _9871 + (_9320 * _9932);
                        float _10292 = _9871.z;
                        vec3 _10313 = vec3((((vec2(((_9871.x * SceneWater_1.gWaterSsr.projection.x) / _10292) + SceneWater_1.gWaterSsr.projection.z, -(((_9871.y * SceneWater_1.gWaterSsr.projection.y) / _10292) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10292);
                        float _10320 = _10003.z;
                        vec3 _10341 = vec3((((vec2(((_10003.x * SceneWater_1.gWaterSsr.projection.x) / _10320) + SceneWater_1.gWaterSsr.projection.z, -(((_10003.y * SceneWater_1.gWaterSsr.projection.y) / _10320) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10320);
                        vec2 _10013 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _10015 = _10313.xy;
                        vec2 _10016 = _10341.xy - _10015;
                        float _10017 = length(_10016);
                        float _10345 = _10016.x;
                        float _10342;
                        if (_10345 > 0.0)
                        {
                            _10342 = min(1.0, (_10013.x - _10313.x) / _10345);
                        }
                        else
                        {
                            if (_10345 < 0.0)
                            {
                                _10342 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10313.x) / _10345);
                            }
                            else
                            {
                                _10342 = 1.0;
                            }
                        }
                        float _10364 = _10016.y;
                        if (_10364 > 0.0)
                        {
                            _10342 = min(_10342, (_10013.y - _10313.y) / _10364);
                        }
                        else
                        {
                            if (_10364 < 0.0)
                            {
                                _10342 = min(_10342, (SceneWater_1.gWaterSsr.viewport.y - _10313.y) / _10364);
                            }
                        }
                        float _10385 = max(_10342, 0.0);
                        if ((_10017 * _10385) < 1.5)
                        {
                            _19891 = _19927;
                            _19892 = _19928;
                            _19893 = _19929;
                            _19894 = _19930;
                            _19895 = _19931;
                            break;
                        }
                        int _10026 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9935 = -1.0;
                        _9931 = true;
                        bool _9933 = false;
                        float _9936 = _9871.z;
                        float _9937 = 0.0;
                        bool _9934 = true;
                        float _9938 = 0.0;
                        int _9939 = 0;
                        int _9940 = 0;
                        float _10028 = _10313.z;
                        float _10033 = float(_10026);
                        float _10037 = _10341.z - _10028;
                        float _9941;
                        float _9942;
                        bool _9943;
                        bool _9944;
                        bool _9945;
                        bool _9946;
                        bool _9947;
                        bool _9948;
                        bool _9949;
                        bool _9953;
                        float _9954;
                        float _9955;
                        for (;;)
                        {
                            if (!(_9939 < 128))
                            {
                                _9941 = -1.0;
                                break;
                            }
                            if (_9940 >= _10026)
                            {
                                _9941 = -1.0;
                                break;
                            }
                            float _10056 = (((float(_9940) + 1.0) - _9909) / _10033) * _10385;
                            float _10058 = 1.0 / mix(_10028, _10341.z, _10056);
                            float _10061 = (_9935 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9931)
                            {
                                _9943 = !_9933;
                            }
                            else
                            {
                                _9943 = false;
                            }
                            if (_9943)
                            {
                                _9944 = _9935 > 0.0;
                            }
                            else
                            {
                                _9944 = false;
                            }
                            if (_9944)
                            {
                                _9945 = _9936 < _10061;
                            }
                            else
                            {
                                _9945 = false;
                            }
                            if (_9945)
                            {
                                _9946 = _10061 < _10058;
                            }
                            else
                            {
                                _9946 = false;
                            }
                            if (_9946)
                            {
                                float _10091 = ((1.0 / _10061) - _10028) / _10037;
                                if (_10091 > _9937)
                                {
                                    _9947 = _10091 < _10056;
                                }
                                else
                                {
                                    _9947 = false;
                                }
                                if (_9947)
                                {
                                    _9941 = _10091;
                                    _9942 = _10061;
                                }
                                else
                                {
                                    _9941 = _10056;
                                    _9942 = _10058;
                                }
                            }
                            else
                            {
                                _9947 = _9946;
                                _9941 = _10056;
                                _9942 = _10058;
                            }
                            if (!_9947)
                            {
                                _9940++;
                            }
                            if ((_9941 * _10017) >= 1.5)
                            {
                                float _10113 = _9941;
                                vec2 _10115 = mix(_10015, _10341.xy, vec2(_10113));
                                vec4 _10395 = texelFetch(tex11, ivec2(int(_10115.x), int(_10115.y)), 0);
                                float _10397 = _10395.w;
                                float _10118 = _9942 - _10397;
                                if (_10118 > 0.0)
                                {
                                    _9948 = _9931;
                                }
                                else
                                {
                                    _9948 = false;
                                }
                                if (_9948)
                                {
                                    _9949 = _10118 < (SceneWater_1.gWaterSsr.params.y + abs(_9942 - _9936));
                                }
                                else
                                {
                                    _9949 = false;
                                }
                                if (_9949)
                                {
                                    float _9950 = _9937;
                                    float _9951 = _9941;
                                    int _9952 = 0;
                                    for (;;)
                                    {
                                        if (!(_9952 < 5))
                                        {
                                            break;
                                        }
                                        float _10149 = (_9950 + _9951) * 0.5;
                                        vec2 _10153 = mix(_10015, _10341.xy, vec2(_10149));
                                        if ((1.0 / mix(_10028, _10341.z, _10149)) > texelFetch(tex11, ivec2(int(_10153.x), int(_10153.y)), 0).w)
                                        {
                                            _9954 = _9950;
                                            _9955 = _10149;
                                        }
                                        else
                                        {
                                            _9954 = _10149;
                                            _9955 = _9951;
                                        }
                                        _9950 = _9954;
                                        _9951 = _9955;
                                        _9952++;
                                        continue;
                                    }
                                    float _10171 = 1.0 / mix(_10028, _10341.z, _9950);
                                    float _10174 = 1.0 / mix(_10028, _10341.z, _9951);
                                    vec2 _10179 = mix(_10015, _10341.xy, vec2(_9951));
                                    if ((_10174 - texelFetch(tex11, ivec2(int(_10179.x), int(_10179.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10174 - _10171)))
                                    {
                                        vec2 _10425 = mix(_10015, _10341.xy, vec2(_9950)) - vec2(0.5);
                                        vec2 _10426 = floor(_10425);
                                        vec2 _10427 = _10425 - _10426;
                                        vec2 _10429 = _10426 + vec2(0.5);
                                        vec2 _10431 = _10426 + vec2(1.5, 0.5);
                                        float _10433 = _10427.x;
                                        vec2 _10435 = _10426 + vec2(0.5, 1.5);
                                        vec2 _10437 = _10426 + vec2(1.5);
                                        float _10189 = _10171 - mix(mix(texelFetch(tex11, ivec2(int(_10429.x), int(_10429.y)), 0).w, texelFetch(tex11, ivec2(int(_10431.x), int(_10431.y)), 0).w, _10433), mix(texelFetch(tex11, ivec2(int(_10435.x), int(_10435.y)), 0).w, texelFetch(tex11, ivec2(int(_10437.x), int(_10437.y)), 0).w, _10433), _10427.y);
                                        vec2 _10493 = mix(_10015, _10341.xy, vec2(_9951)) - vec2(0.5);
                                        vec2 _10494 = floor(_10493);
                                        vec2 _10495 = _10493 - _10494;
                                        vec2 _10497 = _10494 + vec2(0.5);
                                        vec2 _10499 = _10494 + vec2(1.5, 0.5);
                                        float _10501 = _10495.x;
                                        vec2 _10503 = _10494 + vec2(0.5, 1.5);
                                        vec2 _10505 = _10494 + vec2(1.5);
                                        float _10194 = _10174 - mix(mix(texelFetch(tex11, ivec2(int(_10497.x), int(_10497.y)), 0).w, texelFetch(tex11, ivec2(int(_10499.x), int(_10499.y)), 0).w, _10501), mix(texelFetch(tex11, ivec2(int(_10503.x), int(_10503.y)), 0).w, texelFetch(tex11, ivec2(int(_10505.x), int(_10505.y)), 0).w, _10501), _10495.y);
                                        if (_10194 > _10189)
                                        {
                                            _9935 = max(_9950 + ((_9951 - _9950) * clamp((-_10189) / (_10194 - _10189), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9935 = _9951;
                                        }
                                        _9941 = _9935;
                                        break;
                                    }
                                }
                                bool _10214 = _10118 <= 0.0;
                                if (_9934)
                                {
                                    _9953 = _10214;
                                }
                                else
                                {
                                    _9953 = false;
                                }
                                _9934 = _9953;
                                _9935 = _10397;
                                _9931 = _10214;
                            }
                            if (_9934)
                            {
                                _9938 = _9941;
                            }
                            _9933 = _9947;
                            _9936 = _9942;
                            _9937 = _9941;
                            _9939++;
                            continue;
                        }
                        if (_9941 < 0.0)
                        {
                            float _10564 = _9871.z;
                            float _10565 = _10003.z - _10564;
                            float _10558;
                            if (abs(_10565) > 9.9999997473787516355514526367188e-05)
                            {
                                _10558 = clamp(((1.0 / mix(_10028, _10341.z, _9938)) - _10564) / _10565, 0.0, 1.0);
                            }
                            else
                            {
                                _10558 = _9938;
                            }
                            float _10575 = _10558 * _9932;
                            _19931 = _10575;
                            _19891 = _19927;
                            _19892 = _19928;
                            _19893 = _19929;
                            _19894 = _19930;
                            _19895 = _10575;
                            break;
                        }
                        vec2 _19956 = mix(_10015, _10341.xy, vec2(_9941));
                        float _19957 = 1.0 / mix(_10028, _10341.z, _9941);
                        float _10582 = _9871.z;
                        float _10583 = _10003.z - _10582;
                        float _10576;
                        if (abs(_10583) > 9.9999997473787516355514526367188e-05)
                        {
                            _10576 = clamp(((1.0 / mix(_10028, _10341.z, _9941)) - _10582) / _10583, 0.0, 1.0);
                        }
                        else
                        {
                            _10576 = _9941;
                        }
                        float _10593 = _10576 * _9932;
                        float _19958 = _10593;
                        float _19960 = _10593;
                        vec2 _10260 = min(_19956 - SceneWater_1.gWaterSsr.viewport.xy, _10013 - _19956) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9942 = clamp(min(_10260.x, _10260.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9942 = 1.0;
                        }
                        _19891 = _19956;
                        _19892 = _19957;
                        _19893 = _19958;
                        _19894 = ((_9942 * clamp((_9986 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19958 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9803));
                        _19895 = _19960;
                        break;
                    } while(false);
                    vec3 _19857;
                    bool _19858;
                    do
                    {
                        vec3 _19870 = _9239;
                        bool _19871 = false;
                        if (_19893 > 0.0)
                        {
                            vec3 _10607 = (_9495 + (_9239 * _19893)) - SceneWater_1.gWaterProbe.xyz;
                            float _10608 = length(_10607);
                            if (_10608 > 0.5)
                            {
                                vec3 _10612 = _10607 / vec3(_10608);
                                _19870 = _10612;
                                _19857 = _10612;
                                _19858 = _19871;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10640;
                            do
                            {
                                vec3 _10641 = _9495;
                                int _10650 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10650 == 1)
                                {
                                    vec3 _10660 = _10641;
                                    vec2 _10666 = abs(_10660.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10671 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10666.x, _10666.y));
                                    if (_10671 <= 0.0)
                                    {
                                        _10640 = _9239;
                                        break;
                                    }
                                    vec3 _10676 = _10641;
                                    _10676.z = clamp(_10676.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10641 = _10676;
                                    float _10642;
                                    if (abs(_9239.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10642 = _9239.x;
                                    }
                                    else
                                    {
                                        _10642 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10643;
                                    if (abs(_9239.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10643 = _9239.y;
                                    }
                                    else
                                    {
                                        _10643 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10644;
                                    if (abs(_9239.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10644 = _9239.z;
                                    }
                                    else
                                    {
                                        _10644 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10701 = _10642;
                                    vec3 _10704 = vec3(_10701, _10643, _10644);
                                    vec3 _10711 = max((SceneWater_1.gWaterBoxMax.xyz - _10641) / _10704, (SceneWater_1.gWaterBoxMin.xyz - _10641) / _10704);
                                    float _10716 = min(_10711.x, min(_10711.y, _10711.z));
                                    if (_10716 <= 0.0)
                                    {
                                        _10640 = _9239;
                                        break;
                                    }
                                    vec3 _10724 = normalize((_10641 + (_9239 * _10716)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9239.z > 0.0)
                                    {
                                        _10642 = _10671 * clamp((_10724.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10642 = _10671;
                                    }
                                    _10640 = normalize(mix(_9239, _10724, vec3(_10642)));
                                    break;
                                }
                                if (_10650 == 2)
                                {
                                    vec3 _10748;
                                    do
                                    {
                                        vec3 _10752 = _10641 - SceneWater_1.gWaterProbe.xyz;
                                        float _10753 = dot(_10752, _9239);
                                        float _10756 = dot(_10752, _10752) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10756 >= 0.0)
                                        {
                                            _10748 = _9239;
                                            break;
                                        }
                                        _10748 = normalize(_10752 + (_9239 * ((-_10753) + sqrt(max((_10753 * _10753) - _10756, 0.0)))));
                                        break;
                                    } while(false);
                                    _10640 = _10748;
                                    break;
                                }
                                _10640 = _9239;
                                break;
                            } while(false);
                            _19870 = _10640;
                            _19857 = _10640;
                            _19858 = _19871;
                            break;
                        }
                        _10771 = false;
                        vec3 _10597;
                        bool _10772;
                        do
                        {
                            _10597 = _9239;
                            float _10922 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10786 = _9495 - SceneWater_1.gWaterProbe.xyz;
                            float _10788 = max(length(_10786), 0.5);
                            float _10773;
                            if (length(_10786) > 0.5)
                            {
                                _10773 = length(_10786) - textureLod(tex10, vec3(_10786.xzy), 0.0).w;
                            }
                            else
                            {
                                _10773 = -1.0;
                            }
                            float _10774;
                            if (_19895 > 0.0)
                            {
                                vec3 _10800 = _10786 + (_9239 * _19895);
                                vec3 _10953 = vec3(_10800.xzy);
                                vec3 _10955;
                                do
                                {
                                    vec3 _10959 = abs(_10953);
                                    float _10960 = _10959.x;
                                    float _10961 = _10959.y;
                                    float _10964 = max(_10960, max(_10961, _10959.z));
                                    vec3 _10966 = _10953 / vec3(_10964);
                                    vec3 _10981 = (((min(floor(((_10966 * 0.5) + vec3(0.5)) * _10922), vec3(_10922 - 1.0)) + vec3(0.5)) / vec3(_10922)) * 2.0) - vec3(1.0);
                                    if (_10960 >= _10964)
                                    {
                                        _10955 = vec3(_10966.x, _10981.yz);
                                        break;
                                    }
                                    if (_10961 >= _10964)
                                    {
                                        _10955 = vec3(_10981.x, _10966.y, _10981.z);
                                        break;
                                    }
                                    _10955 = vec3(_10981.xy, _10966.z);
                                    break;
                                } while(false);
                                _10773 = _19895;
                                _10774 = length(_10800) - textureLod(tex10, _10955, 0.0).w;
                            }
                            else
                            {
                                float _10797 = _10773;
                                _10773 = 0.0;
                                _10774 = _10797;
                            }
                            int _10775 = 1;
                            bool _10776;
                            float _10781;
                            vec3 _11019;
                            vec3 _11083;
                            for (;;)
                            {
                                bool _10805_ladder_break = false;
                                do
                                {
                                    if (!(_10775 <= 12))
                                    {
                                        _10805_ladder_break = true;
                                        break;
                                    }
                                    float _10814 = float(_10775) * 0.07916666567325592041015625;
                                    float _10817 = (_10788 * _10814) / (1.0 - _10814);
                                    if (_10817 <= _10773)
                                    {
                                        break;
                                    }
                                    vec3 _10823 = _10786 + (_9239 * _10817);
                                    vec3 _11017 = vec3(_10823.xzy);
                                    do
                                    {
                                        vec3 _11023 = abs(_11017);
                                        float _11024 = _11023.x;
                                        float _11025 = _11023.y;
                                        float _11028 = max(_11024, max(_11025, _11023.z));
                                        vec3 _11030 = _11017 / vec3(_11028);
                                        vec3 _11045 = (((min(floor(((_11030 * 0.5) + vec3(0.5)) * _10922), vec3(_10922 - 1.0)) + vec3(0.5)) / vec3(_10922)) * 2.0) - vec3(1.0);
                                        if (_11024 >= _11028)
                                        {
                                            _11019 = vec3(_11030.x, _11045.yz);
                                            break;
                                        }
                                        if (_11025 >= _11028)
                                        {
                                            _11019 = vec3(_11045.x, _11030.y, _11045.z);
                                            break;
                                        }
                                        _11019 = vec3(_11045.xy, _11030.z);
                                        break;
                                    } while(false);
                                    float _11011 = length(_10823) - textureLod(tex10, _11019, 0.0).w;
                                    if (_11011 >= 0.0)
                                    {
                                        _10776 = _10774 < 0.0;
                                    }
                                    else
                                    {
                                        _10776 = false;
                                    }
                                    if (_10776)
                                    {
                                        float _10777 = _10773;
                                        float _10778 = _10817;
                                        float _10779 = _11011;
                                        int _10780 = 0;
                                        for (;;)
                                        {
                                            if (!(_10780 < 5))
                                            {
                                                break;
                                            }
                                            float _10843 = _10778;
                                            float _10845 = (_10777 + _10843) * 0.5;
                                            vec3 _10847 = _10786 + (_9239 * _10845);
                                            vec3 _11081 = vec3(_10847.xzy);
                                            do
                                            {
                                                vec3 _11087 = abs(_11081);
                                                float _11088 = _11087.x;
                                                float _11089 = _11087.y;
                                                float _11092 = max(_11088, max(_11089, _11087.z));
                                                vec3 _11094 = _11081 / vec3(_11092);
                                                vec3 _11109 = (((min(floor(((_11094 * 0.5) + vec3(0.5)) * _10922), vec3(_10922 - 1.0)) + vec3(0.5)) / vec3(_10922)) * 2.0) - vec3(1.0);
                                                if (_11088 >= _11092)
                                                {
                                                    _11083 = vec3(_11094.x, _11109.yz);
                                                    break;
                                                }
                                                if (_11089 >= _11092)
                                                {
                                                    _11083 = vec3(_11109.x, _11094.y, _11109.z);
                                                    break;
                                                }
                                                _11083 = vec3(_11109.xy, _11094.z);
                                                break;
                                            } while(false);
                                            float _11075 = length(_10847) - textureLod(tex10, _11083, 0.0).w;
                                            if (_11075 >= 0.0)
                                            {
                                                _10778 = _10845;
                                                _10779 = _11075;
                                            }
                                            else
                                            {
                                                _10777 = _10845;
                                            }
                                            _10780++;
                                            continue;
                                        }
                                        vec3 _10861 = _10786 + (_9239 * _10778);
                                        if (_10779 <= ((0.5 + ((length(_10861) * 12.0) / _10922)) + (_10778 - _10777)))
                                        {
                                            vec3 _10876 = _10786 + (_9239 * _10777);
                                            float _11138 = length(_10876) - textureLod(tex10, vec3(_10876.xzy), 0.0).w;
                                            float _11153 = length(_10861) - textureLod(tex10, vec3(_10861.xzy), 0.0).w;
                                            if (_11153 > _11138)
                                            {
                                                _10781 = max(_10777 + ((_10778 - _10777) * clamp((-_11138) / (_11153 - _11138), -1.0, 2.0)), 0.5 * _10778);
                                            }
                                            else
                                            {
                                                _10781 = _10778;
                                            }
                                            _10597 = _10786 + (_9239 * _10781);
                                            _10771 = true;
                                            _10772 = true;
                                            _10805_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10773 = _10817;
                                    _10774 = _11011;
                                    break;
                                } while(false);
                                if (_10805_ladder_break)
                                {
                                    break;
                                }
                                _10775++;
                                continue;
                            }
                            if (_10771)
                            {
                                break;
                            }
                            _10771 = true;
                            _10772 = false;
                            break;
                        } while(false);
                        if (_10772)
                        {
                            vec3 _10627 = normalize(_10597);
                            _19870 = _10627;
                            _19857 = _10627;
                            _19858 = _19871;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19871 = true;
                            vec3 _11161;
                            do
                            {
                                vec3 _11165 = _9495 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11166 = dot(_11165, _9239);
                                float _11169 = dot(_11165, _11165) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11169 >= 0.0)
                                {
                                    _11161 = _9239;
                                    break;
                                }
                                _11161 = normalize(_11165 + (_9239 * ((-_11166) + sqrt(max((_11166 * _11166) - _11169, 0.0)))));
                                break;
                            } while(false);
                            _19870 = _11161;
                        }
                        _19857 = _19870;
                        _19858 = _19871;
                        break;
                    } while(false);
                    vec3 _11189 = vec3(_19857.xzy);
                    float _11204 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11206;
                    do
                    {
                        if (_19858)
                        {
                            _11206 = textureLod(tex14, _11189, _11204);
                            break;
                        }
                        _11206 = textureLod(tex10, _11189, _11204);
                        break;
                    } while(false);
                    vec3 _9240;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11226 = vec2(max(_9803, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19830 = _9239;
                        vec3 _19831 = _9272;
                        vec2 _19834 = _11226 * _11226;
                        vec3 _11233 = _9272 - (_9239 * dot(_9272, _9239));
                        float _11234 = length(_11233);
                        vec3 _11221;
                        if (_11234 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9239.z) < 0.89999997615814208984375)
                            {
                                _11221 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11221 = vec3(1.0, 0.0, 0.0);
                            }
                            _11221 = normalize(cross(cross(_9239, _11221), _9239));
                        }
                        else
                        {
                            _11221 = _11233 / vec3(_11234);
                        }
                        vec3 _11255 = cross(_9239, _11221);
                        int _9241 = 0;
                        _9240 = _11206.xyz;
                        vec3 _11265;
                        bool _11266;
                        vec3 _11267;
                        for (;;)
                        {
                            if (!(_9241 < 32))
                            {
                                break;
                            }
                            if (_9241 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11272 = SceneWater_1.gWaterLights.data[_9241].xyz - _9495;
                                float _11273 = length(_11272);
                                if (_11273 < 0.00999999977648258209228515625)
                                {
                                    _11265 = vec3(0.0);
                                    break;
                                }
                                vec3 _11278 = _11272 / vec3(_11273);
                                float _11280 = dot(_11278, _19830);
                                float _11284 = clamp(dot(_11278, _19831) * 20.0, 0.0, 1.0);
                                if (_11280 < 0.001000000047497451305389404296875)
                                {
                                    _11266 = true;
                                }
                                else
                                {
                                    _11266 = _11284 <= 0.0;
                                }
                                if (_11266)
                                {
                                    _11265 = vec3(0.0);
                                    break;
                                }
                                float _11296 = atan(SceneWater_1.gWaterLights.data[_9241].w / max(_11273, 5.0));
                                float _11297 = _11296 * _11296;
                                vec2 _11300 = _19834 + vec2(_11297);
                                vec2 _11307 = vec2(dot(_11278, _11255), dot(_11278, _11221)) / vec2(_11280);
                                float _11308 = _11307.x;
                                float _11310 = _11300.x;
                                float _11313 = _11307.y;
                                float _11315 = _11300.y;
                                float _11317 = (1.0 + ((_11308 * _11308) / _11310)) + ((_11313 * _11313) / _11315);
                                vec3 _11328 = SceneWater_1.gWaterLightColors.data[_9241].xyz * ((_11297 * _11284) / (((((sqrt(_11310 * _11315) * _11317) * _11317) * _11280) * _11280) * _11280));
                                if (max(_11328.x, max(_11328.y, _11328.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11265 = vec3(0.0);
                                    break;
                                }
                                vec3 _11337 = SceneWater_1.gWaterLights.data[_9241].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11338 = length(_11337);
                                if (_11338 > 0.00999999977648258209228515625)
                                {
                                    _11267 = _11328 * clamp(((textureLod(tex10, vec3((_11337 / vec3(_11338)).xzy), 0.0).w - _11338) / max(SceneWater_1.gWaterLightColors.data[_9241].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11267 = _11328;
                                }
                                _11265 = _11267;
                                break;
                            } while(false);
                            _9241++;
                            _9240 += _11265;
                            continue;
                        }
                    }
                    else
                    {
                        _9240 = _11206.xyz;
                    }
                    vec4 _11385;
                    do
                    {
                        if (_19894 <= 0.0)
                        {
                            _11385 = vec4(0.0);
                            break;
                        }
                        float _11402 = ((_9803 * SceneWater_1.gWaterSsr.fade.y) * _19893) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19892, 0.0500000007450580596923828125)));
                        vec3 _11386;
                        if (false)
                        {
                            float _11418 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11427 = clamp(log2(max(max(_11402, _11402 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11387 = 0;
                            _11386 = vec3(0.0);
                            vec3 _11684;
                            float _11839;
                            float _11856;
                            float _11873;
                            for (;;)
                            {
                                if (!(_11387 < 4))
                                {
                                    break;
                                }
                                vec2 _11448 = vec2(_19891.x, clamp(_19891.y + ((((float(_11387) + _9909) * 0.5) - 1.0) * _11402), SceneWater_1.gWaterSsr.viewport.y, _11418));
                                _11683 = false;
                                do
                                {
                                    float _11697 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19892, 0.0500000007450580596923828125)));
                                    vec2 _11700 = _11448 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11685 = 0;
                                    float _11686 = _11427;
                                    float _11687 = 1.0;
                                    vec3 _11688 = vec3(0.0);
                                    vec2 _11702 = _11448 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11685 < 8))
                                        {
                                            break;
                                        }
                                        if (_11686 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11716 = _11686;
                                        vec4 _11717 = textureLod(tex11, _11700, _11716);
                                        float _11844 = (0.25 + (0.0500000007450580596923828125 * _19892)) + (exp2(_11716) * _11697);
                                        float _11846 = abs(_11717.w - _19892);
                                        if (_11846 < (2.0 * _11844))
                                        {
                                            _11839 = clamp(2.0 - (_11846 / _11844), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11839 = 0.0;
                                        }
                                        float _11724 = _11687;
                                        float _11725 = _11839 * _11724;
                                        vec3 _11729 = _11688 + (_11717.xyz * _11725);
                                        float _11731 = _11724 - _11725;
                                        if (_11731 <= 0.001000000047497451305389404296875)
                                        {
                                            _11683 = true;
                                            _11684 = _11729;
                                            break;
                                        }
                                        _11685++;
                                        _11686 -= 1.0;
                                        _11687 = _11731;
                                        _11688 = _11729;
                                        continue;
                                    }
                                    if (_11683)
                                    {
                                        break;
                                    }
                                    vec4 _11746 = textureLod(tex11, _11700, 0.0);
                                    vec4 _11689 = _11746;
                                    float _11861 = (0.25 + (0.0500000007450580596923828125 * _19892)) + _11697;
                                    float _11863 = abs(_11746.w - _19892);
                                    if (_11863 < (2.0 * _11861))
                                    {
                                        _11856 = clamp(2.0 - (_11863 / _11861), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11856 = 0.0;
                                    }
                                    if (_11856 < 1.0)
                                    {
                                        vec2 _11752 = floor(_11702);
                                        vec2 _11753 = _11702 - _11752;
                                        int _11690 = 0;
                                        vec3 _11692 = vec3(0.0);
                                        float _11691 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11690 < 4))
                                            {
                                                break;
                                            }
                                            int _11762 = _11690;
                                            vec2 _11768 = vec2(float(_11762 & 1), float(_11762 >> 1));
                                            vec2 _11771 = (_11752 + _11768) + vec2(0.5);
                                            vec4 _11779 = texelFetch(tex11, ivec2(int(_11771.x), int(_11771.y)), 0);
                                            vec2 _11783 = mix(vec2(1.0) - _11753, _11753, _11768);
                                            float _11878 = (0.25 + (0.0500000007450580596923828125 * _19892)) + _11697;
                                            float _11880 = abs(_11779.w - _19892);
                                            if (_11880 < (2.0 * _11878))
                                            {
                                                _11873 = clamp(2.0 - (_11880 / _11878), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11873 = 0.0;
                                            }
                                            float _11789 = (_11783.x * _11783.y) * _11873;
                                            _11690++;
                                            _11692 += (_11779.xyz * _11789);
                                            _11691 += _11789;
                                            continue;
                                        }
                                        if (_11691 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11809 = _11689;
                                            vec3 _11812 = mix(_11692 / vec3(_11691), _11809.xyz, vec3(_11856));
                                            vec4 _20507 = _11809;
                                            _20507.x = _11812.x;
                                            _20507.y = _11812.y;
                                            _20507.z = _11812.z;
                                            _11689 = _20507;
                                        }
                                    }
                                    _11683 = true;
                                    _11684 = _11688 + (_11689.xyz * _11687);
                                    break;
                                } while(false);
                                _11387++;
                                _11386 += _11684;
                                continue;
                            }
                            _11386 *= vec3(0.25);
                        }
                        else
                        {
                            _11476 = false;
                            vec3 _11477;
                            do
                            {
                                float _11490 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19892, 0.0500000007450580596923828125)));
                                vec2 _11493 = _19891 / SceneWater_1.gWaterSsr.target.xy;
                                int _11478 = 0;
                                float _11479 = clamp(log2(max(_11402, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11480 = 1.0;
                                vec3 _11481 = vec3(0.0);
                                vec2 _11495 = _19891 - vec2(0.5);
                                float _11632;
                                for (;;)
                                {
                                    if (!(_11478 < 8))
                                    {
                                        break;
                                    }
                                    if (_11479 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11509 = _11479;
                                    vec4 _11510 = textureLod(tex11, _11493, _11509);
                                    float _11637 = (0.25 + (0.0500000007450580596923828125 * _19892)) + (exp2(_11509) * _11490);
                                    float _11639 = abs(_11510.w - _19892);
                                    if (_11639 < (2.0 * _11637))
                                    {
                                        _11632 = clamp(2.0 - (_11639 / _11637), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11632 = 0.0;
                                    }
                                    float _11517 = _11480;
                                    float _11518 = _11632 * _11517;
                                    vec3 _11522 = _11481 + (_11510.xyz * _11518);
                                    float _11524 = _11517 - _11518;
                                    if (_11524 <= 0.001000000047497451305389404296875)
                                    {
                                        _11476 = true;
                                        _11477 = _11522;
                                        break;
                                    }
                                    _11478++;
                                    _11479 -= 1.0;
                                    _11480 = _11524;
                                    _11481 = _11522;
                                    continue;
                                }
                                if (_11476)
                                {
                                    break;
                                }
                                vec4 _11539 = textureLod(tex11, _11493, 0.0);
                                vec4 _11482 = _11539;
                                float _11654 = (0.25 + (0.0500000007450580596923828125 * _19892)) + _11490;
                                float _11656 = abs(_11539.w - _19892);
                                float _11649;
                                if (_11656 < (2.0 * _11654))
                                {
                                    _11649 = clamp(2.0 - (_11656 / _11654), 0.0, 1.0);
                                }
                                else
                                {
                                    _11649 = 0.0;
                                }
                                if (_11649 < 1.0)
                                {
                                    vec2 _11545 = floor(_11495);
                                    vec2 _11546 = _11495 - _11545;
                                    int _11483 = 0;
                                    vec3 _11485 = vec3(0.0);
                                    float _11484 = 0.0;
                                    float _11666;
                                    for (;;)
                                    {
                                        if (!(_11483 < 4))
                                        {
                                            break;
                                        }
                                        int _11555 = _11483;
                                        vec2 _11561 = vec2(float(_11555 & 1), float(_11555 >> 1));
                                        vec2 _11564 = (_11545 + _11561) + vec2(0.5);
                                        vec4 _11572 = texelFetch(tex11, ivec2(int(_11564.x), int(_11564.y)), 0);
                                        vec2 _11576 = mix(vec2(1.0) - _11546, _11546, _11561);
                                        float _11671 = (0.25 + (0.0500000007450580596923828125 * _19892)) + _11490;
                                        float _11673 = abs(_11572.w - _19892);
                                        if (_11673 < (2.0 * _11671))
                                        {
                                            _11666 = clamp(2.0 - (_11673 / _11671), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11666 = 0.0;
                                        }
                                        float _11582 = (_11576.x * _11576.y) * _11666;
                                        _11483++;
                                        _11485 += (_11572.xyz * _11582);
                                        _11484 += _11582;
                                        continue;
                                    }
                                    if (_11484 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11602 = _11482;
                                        vec3 _11605 = mix(_11485 / vec3(_11484), _11602.xyz, vec3(_11649));
                                        vec4 _20501 = _11602;
                                        _20501.x = _11605.x;
                                        _20501.y = _11605.y;
                                        _20501.z = _11605.z;
                                        _11482 = _20501;
                                    }
                                }
                                _11476 = true;
                                _11477 = _11481 + (_11482.xyz * _11480);
                                break;
                            } while(false);
                            _11386 = _11477;
                        }
                        _11385 = vec4(_11386, _19894);
                        break;
                    } while(false);
                    vec3 _11909;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11909 = _11385.xyz * _11385.w;
                            break;
                        }
                        _11909 = mix(_9240, _11385.xyz, vec3(_11385.w));
                        break;
                    } while(false);
                    float _9403 = 1.0 - clamp(dot(_9293, _9264), 0.0, 1.0);
                    float _9404 = _9403 * _9403;
                    float _9242;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9242 = 1.0;
                    }
                    else
                    {
                        _9242 = _5509.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9404) * _9404) * _9403), SceneWater_1.gWaterParams.y);
                    }
                    _5511 = max(_11909 - vec3(1.0), vec3(0.0)) * _9242;
                    vec3 _11965 = clamp(_11909, vec3(0.0), vec3(1.0));
                    vec3 _11933 = _11965 * 12.9200000762939453125;
                    vec3 _11937 = (pow(_11965, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11927;
                    if (_11965.x <= 0.003130800090730190277099609375)
                    {
                        _11927 = _11933.x;
                    }
                    else
                    {
                        _11927 = _11937.x;
                    }
                    float _11928;
                    if (_11965.y <= 0.003130800090730190277099609375)
                    {
                        _11928 = _11933.y;
                    }
                    else
                    {
                        _11928 = _11937.y;
                    }
                    float _11929;
                    if (_11965.z <= 0.003130800090730190277099609375)
                    {
                        _11929 = _11933.z;
                    }
                    else
                    {
                        _11929 = _11937.z;
                    }
                    _5509 = vec4(vec3(_11927, _11928, _11929), _9242);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6288 == 3)
                {
                    vec3 _11966;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11966 = vNormal.xyz;
                    }
                    else
                    {
                        _11966 = _5524;
                    }
                    if (dot(_11966, vView.xyz) > 0.0)
                    {
                        _11966 = -_11966;
                    }
                    vec3 _12170 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12206 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12210 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12214 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12215 = cross(_12210, _12214);
                    vec3 _12224 = vec3(dot(_12170, _12215), dot(_12170, cross(_12214, _12206)), dot(_12170, cross(_12206, _12210))) / vec3(dot(_12206, _12215));
                    vec3 _11991 = -vView.xyz;
                    vec3 _12315 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12319 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12323 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12324 = cross(_12319, _12323);
                    vec3 _11993 = normalize(vec3(dot(_11991, _12324), dot(_11991, cross(_12323, _12315)), dot(_11991, cross(_12315, _12319))) / vec3(dot(_12315, _12324)));
                    vec3 _12424 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12428 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12432 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12433 = cross(_12428, _12432);
                    vec3 _11996 = normalize(vec3(dot(_11966, _12433), dot(_11966, cross(_12432, _12424)), dot(_11966, cross(_12424, _12428))) / vec3(dot(_12424, _12433)));
                    vec3 _12001 = normalize(vec3(_11996.xy * 0.00999999977648258209228515625, _11996.z));
                    vec3 _11967;
                    if (abs(_12001.z) < 0.89999997615814208984375)
                    {
                        _11967 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11967 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _12010 = normalize(cross(_11967, _12001));
                    vec2 _12014 = _6275 * SceneWater_1.gWaterParams.x;
                    vec3 _12022 = normalize((_12001 + (_12010 * _12014.x)) + (cross(_12001, _12010) * _12014.y));
                    vec3 _12024 = reflect(-_11993, _12022);
                    float _12025 = dot(_12024, _12001);
                    vec3 _11968;
                    if (_12025 < 0.0)
                    {
                        _11968 = normalize(_12024 - (_12001 * (2.0 * _12025)));
                    }
                    else
                    {
                        _11968 = _12024;
                    }
                    float _12532 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12553 = vec4(_12224, 1.0);
                    vec3 _12561 = vec3(dot(_12553, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12553, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12553, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12600 = _12561 + (vec3(dot(_12001, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_12001, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_12001, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12561.z))));
                    vec3 _12049 = normalize(vec3(dot(_11968, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11968, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11968, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12638 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19633;
                    float _19634;
                    float _19635;
                    float _19636;
                    float _19637;
                    do
                    {
                        vec2 _19669 = vec2(0.0);
                        float _19670 = 0.0;
                        float _19671 = 0.0;
                        float _19672 = 0.0;
                        float _19673 = 0.0;
                        bool _12660;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12660 = true;
                        }
                        else
                        {
                            _12660 = _12532 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12660)
                        {
                            _12660 = true;
                        }
                        else
                        {
                            _12660 = _12600.z <= 0.0500000007450580596923828125;
                        }
                        if (_12660)
                        {
                            _19633 = _19669;
                            _19634 = _19670;
                            _19635 = _19671;
                            _19636 = _19672;
                            _19637 = _19673;
                            break;
                        }
                        float _12715 = _12049.z;
                        float _12661;
                        if (_12715 < 0.0)
                        {
                            _12661 = min(SceneWater_1.gWaterSsr.params.z, (_12600.z - 0.0500000007450580596923828125) / (-_12715));
                        }
                        else
                        {
                            _12661 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12661 <= 0.0)
                        {
                            _19633 = _19669;
                            _19634 = _19670;
                            _19635 = _19671;
                            _19636 = _19672;
                            _19637 = _19673;
                            break;
                        }
                        vec3 _12732 = _12600 + (_12049 * _12661);
                        float _13021 = _12600.z;
                        vec3 _13042 = vec3((((vec2(((_12600.x * SceneWater_1.gWaterSsr.projection.x) / _13021) + SceneWater_1.gWaterSsr.projection.z, -(((_12600.y * SceneWater_1.gWaterSsr.projection.y) / _13021) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13021);
                        float _13049 = _12732.z;
                        vec3 _13070 = vec3((((vec2(((_12732.x * SceneWater_1.gWaterSsr.projection.x) / _13049) + SceneWater_1.gWaterSsr.projection.z, -(((_12732.y * SceneWater_1.gWaterSsr.projection.y) / _13049) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _13049);
                        vec2 _12742 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12744 = _13042.xy;
                        vec2 _12745 = _13070.xy - _12744;
                        float _12746 = length(_12745);
                        float _13074 = _12745.x;
                        float _13071;
                        if (_13074 > 0.0)
                        {
                            _13071 = min(1.0, (_12742.x - _13042.x) / _13074);
                        }
                        else
                        {
                            if (_13074 < 0.0)
                            {
                                _13071 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _13042.x) / _13074);
                            }
                            else
                            {
                                _13071 = 1.0;
                            }
                        }
                        float _13093 = _12745.y;
                        if (_13093 > 0.0)
                        {
                            _13071 = min(_13071, (_12742.y - _13042.y) / _13093);
                        }
                        else
                        {
                            if (_13093 < 0.0)
                            {
                                _13071 = min(_13071, (SceneWater_1.gWaterSsr.viewport.y - _13042.y) / _13093);
                            }
                        }
                        float _13114 = max(_13071, 0.0);
                        if ((_12746 * _13114) < 1.5)
                        {
                            _19633 = _19669;
                            _19634 = _19670;
                            _19635 = _19671;
                            _19636 = _19672;
                            _19637 = _19673;
                            break;
                        }
                        int _12755 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12664 = -1.0;
                        _12660 = true;
                        bool _12662 = false;
                        float _12665 = _12600.z;
                        float _12666 = 0.0;
                        bool _12663 = true;
                        float _12667 = 0.0;
                        int _12668 = 0;
                        int _12669 = 0;
                        float _12757 = _13042.z;
                        float _12762 = float(_12755);
                        float _12766 = _13070.z - _12757;
                        float _12670;
                        float _12671;
                        bool _12672;
                        bool _12673;
                        bool _12674;
                        bool _12675;
                        bool _12676;
                        bool _12677;
                        bool _12678;
                        bool _12682;
                        float _12683;
                        float _12684;
                        for (;;)
                        {
                            if (!(_12668 < 128))
                            {
                                _12670 = -1.0;
                                break;
                            }
                            if (_12669 >= _12755)
                            {
                                _12670 = -1.0;
                                break;
                            }
                            float _12785 = (((float(_12669) + 1.0) - _12638) / _12762) * _13114;
                            float _12787 = 1.0 / mix(_12757, _13070.z, _12785);
                            float _12790 = (_12664 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12660)
                            {
                                _12672 = !_12662;
                            }
                            else
                            {
                                _12672 = false;
                            }
                            if (_12672)
                            {
                                _12673 = _12664 > 0.0;
                            }
                            else
                            {
                                _12673 = false;
                            }
                            if (_12673)
                            {
                                _12674 = _12665 < _12790;
                            }
                            else
                            {
                                _12674 = false;
                            }
                            if (_12674)
                            {
                                _12675 = _12790 < _12787;
                            }
                            else
                            {
                                _12675 = false;
                            }
                            if (_12675)
                            {
                                float _12820 = ((1.0 / _12790) - _12757) / _12766;
                                if (_12820 > _12666)
                                {
                                    _12676 = _12820 < _12785;
                                }
                                else
                                {
                                    _12676 = false;
                                }
                                if (_12676)
                                {
                                    _12670 = _12820;
                                    _12671 = _12790;
                                }
                                else
                                {
                                    _12670 = _12785;
                                    _12671 = _12787;
                                }
                            }
                            else
                            {
                                _12676 = _12675;
                                _12670 = _12785;
                                _12671 = _12787;
                            }
                            if (!_12676)
                            {
                                _12669++;
                            }
                            if ((_12670 * _12746) >= 1.5)
                            {
                                float _12842 = _12670;
                                vec2 _12844 = mix(_12744, _13070.xy, vec2(_12842));
                                vec4 _13124 = texelFetch(tex11, ivec2(int(_12844.x), int(_12844.y)), 0);
                                float _13126 = _13124.w;
                                float _12847 = _12671 - _13126;
                                if (_12847 > 0.0)
                                {
                                    _12677 = _12660;
                                }
                                else
                                {
                                    _12677 = false;
                                }
                                if (_12677)
                                {
                                    _12678 = _12847 < (SceneWater_1.gWaterSsr.params.y + abs(_12671 - _12665));
                                }
                                else
                                {
                                    _12678 = false;
                                }
                                if (_12678)
                                {
                                    float _12679 = _12666;
                                    float _12680 = _12670;
                                    int _12681 = 0;
                                    for (;;)
                                    {
                                        if (!(_12681 < 5))
                                        {
                                            break;
                                        }
                                        float _12878 = (_12679 + _12680) * 0.5;
                                        vec2 _12882 = mix(_12744, _13070.xy, vec2(_12878));
                                        if ((1.0 / mix(_12757, _13070.z, _12878)) > texelFetch(tex11, ivec2(int(_12882.x), int(_12882.y)), 0).w)
                                        {
                                            _12683 = _12679;
                                            _12684 = _12878;
                                        }
                                        else
                                        {
                                            _12683 = _12878;
                                            _12684 = _12680;
                                        }
                                        _12679 = _12683;
                                        _12680 = _12684;
                                        _12681++;
                                        continue;
                                    }
                                    float _12900 = 1.0 / mix(_12757, _13070.z, _12679);
                                    float _12903 = 1.0 / mix(_12757, _13070.z, _12680);
                                    vec2 _12908 = mix(_12744, _13070.xy, vec2(_12680));
                                    if ((_12903 - texelFetch(tex11, ivec2(int(_12908.x), int(_12908.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12903 - _12900)))
                                    {
                                        vec2 _13154 = mix(_12744, _13070.xy, vec2(_12679)) - vec2(0.5);
                                        vec2 _13155 = floor(_13154);
                                        vec2 _13156 = _13154 - _13155;
                                        vec2 _13158 = _13155 + vec2(0.5);
                                        vec2 _13160 = _13155 + vec2(1.5, 0.5);
                                        float _13162 = _13156.x;
                                        vec2 _13164 = _13155 + vec2(0.5, 1.5);
                                        vec2 _13166 = _13155 + vec2(1.5);
                                        float _12918 = _12900 - mix(mix(texelFetch(tex11, ivec2(int(_13158.x), int(_13158.y)), 0).w, texelFetch(tex11, ivec2(int(_13160.x), int(_13160.y)), 0).w, _13162), mix(texelFetch(tex11, ivec2(int(_13164.x), int(_13164.y)), 0).w, texelFetch(tex11, ivec2(int(_13166.x), int(_13166.y)), 0).w, _13162), _13156.y);
                                        vec2 _13222 = mix(_12744, _13070.xy, vec2(_12680)) - vec2(0.5);
                                        vec2 _13223 = floor(_13222);
                                        vec2 _13224 = _13222 - _13223;
                                        vec2 _13226 = _13223 + vec2(0.5);
                                        vec2 _13228 = _13223 + vec2(1.5, 0.5);
                                        float _13230 = _13224.x;
                                        vec2 _13232 = _13223 + vec2(0.5, 1.5);
                                        vec2 _13234 = _13223 + vec2(1.5);
                                        float _12923 = _12903 - mix(mix(texelFetch(tex11, ivec2(int(_13226.x), int(_13226.y)), 0).w, texelFetch(tex11, ivec2(int(_13228.x), int(_13228.y)), 0).w, _13230), mix(texelFetch(tex11, ivec2(int(_13232.x), int(_13232.y)), 0).w, texelFetch(tex11, ivec2(int(_13234.x), int(_13234.y)), 0).w, _13230), _13224.y);
                                        if (_12923 > _12918)
                                        {
                                            _12664 = max(_12679 + ((_12680 - _12679) * clamp((-_12918) / (_12923 - _12918), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12664 = _12680;
                                        }
                                        _12670 = _12664;
                                        break;
                                    }
                                }
                                bool _12943 = _12847 <= 0.0;
                                if (_12663)
                                {
                                    _12682 = _12943;
                                }
                                else
                                {
                                    _12682 = false;
                                }
                                _12663 = _12682;
                                _12664 = _13126;
                                _12660 = _12943;
                            }
                            if (_12663)
                            {
                                _12667 = _12670;
                            }
                            _12662 = _12676;
                            _12665 = _12671;
                            _12666 = _12670;
                            _12668++;
                            continue;
                        }
                        if (_12670 < 0.0)
                        {
                            float _13293 = _12600.z;
                            float _13294 = _12732.z - _13293;
                            float _13287;
                            if (abs(_13294) > 9.9999997473787516355514526367188e-05)
                            {
                                _13287 = clamp(((1.0 / mix(_12757, _13070.z, _12667)) - _13293) / _13294, 0.0, 1.0);
                            }
                            else
                            {
                                _13287 = _12667;
                            }
                            float _13304 = _13287 * _12661;
                            _19673 = _13304;
                            _19633 = _19669;
                            _19634 = _19670;
                            _19635 = _19671;
                            _19636 = _19672;
                            _19637 = _13304;
                            break;
                        }
                        vec2 _19698 = mix(_12744, _13070.xy, vec2(_12670));
                        float _19699 = 1.0 / mix(_12757, _13070.z, _12670);
                        float _13311 = _12600.z;
                        float _13312 = _12732.z - _13311;
                        float _13305;
                        if (abs(_13312) > 9.9999997473787516355514526367188e-05)
                        {
                            _13305 = clamp(((1.0 / mix(_12757, _13070.z, _12670)) - _13311) / _13312, 0.0, 1.0);
                        }
                        else
                        {
                            _13305 = _12670;
                        }
                        float _13322 = _13305 * _12661;
                        float _19700 = _13322;
                        float _19702 = _13322;
                        vec2 _12989 = min(_19698 - SceneWater_1.gWaterSsr.viewport.xy, _12742 - _19698) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12671 = clamp(min(_12989.x, _12989.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12671 = 1.0;
                        }
                        _19633 = _19698;
                        _19634 = _19699;
                        _19635 = _19700;
                        _19636 = ((_12671 * clamp((_12715 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19700 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12532));
                        _19637 = _19702;
                        break;
                    } while(false);
                    vec3 _19599;
                    bool _19600;
                    do
                    {
                        vec3 _19612 = _11968;
                        bool _19613 = false;
                        if (_19635 > 0.0)
                        {
                            vec3 _13336 = (_12224 + (_11968 * _19635)) - SceneWater_1.gWaterProbe.xyz;
                            float _13337 = length(_13336);
                            if (_13337 > 0.5)
                            {
                                vec3 _13341 = _13336 / vec3(_13337);
                                _19612 = _13341;
                                _19599 = _13341;
                                _19600 = _19613;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13369;
                            do
                            {
                                vec3 _13370 = _12224;
                                int _13379 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13379 == 1)
                                {
                                    vec3 _13389 = _13370;
                                    vec2 _13395 = abs(_13389.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13400 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13395.x, _13395.y));
                                    if (_13400 <= 0.0)
                                    {
                                        _13369 = _11968;
                                        break;
                                    }
                                    vec3 _13405 = _13370;
                                    _13405.z = clamp(_13405.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13370 = _13405;
                                    float _13371;
                                    if (abs(_11968.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13371 = _11968.x;
                                    }
                                    else
                                    {
                                        _13371 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13372;
                                    if (abs(_11968.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13372 = _11968.y;
                                    }
                                    else
                                    {
                                        _13372 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13373;
                                    if (abs(_11968.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13373 = _11968.z;
                                    }
                                    else
                                    {
                                        _13373 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13430 = _13371;
                                    vec3 _13433 = vec3(_13430, _13372, _13373);
                                    vec3 _13440 = max((SceneWater_1.gWaterBoxMax.xyz - _13370) / _13433, (SceneWater_1.gWaterBoxMin.xyz - _13370) / _13433);
                                    float _13445 = min(_13440.x, min(_13440.y, _13440.z));
                                    if (_13445 <= 0.0)
                                    {
                                        _13369 = _11968;
                                        break;
                                    }
                                    vec3 _13453 = normalize((_13370 + (_11968 * _13445)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11968.z > 0.0)
                                    {
                                        _13371 = _13400 * clamp((_13453.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13371 = _13400;
                                    }
                                    _13369 = normalize(mix(_11968, _13453, vec3(_13371)));
                                    break;
                                }
                                if (_13379 == 2)
                                {
                                    vec3 _13477;
                                    do
                                    {
                                        vec3 _13481 = _13370 - SceneWater_1.gWaterProbe.xyz;
                                        float _13482 = dot(_13481, _11968);
                                        float _13485 = dot(_13481, _13481) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13485 >= 0.0)
                                        {
                                            _13477 = _11968;
                                            break;
                                        }
                                        _13477 = normalize(_13481 + (_11968 * ((-_13482) + sqrt(max((_13482 * _13482) - _13485, 0.0)))));
                                        break;
                                    } while(false);
                                    _13369 = _13477;
                                    break;
                                }
                                _13369 = _11968;
                                break;
                            } while(false);
                            _19612 = _13369;
                            _19599 = _13369;
                            _19600 = _19613;
                            break;
                        }
                        _13500 = false;
                        vec3 _13326;
                        bool _13501;
                        do
                        {
                            _13326 = _11968;
                            float _13651 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13515 = _12224 - SceneWater_1.gWaterProbe.xyz;
                            float _13517 = max(length(_13515), 0.5);
                            float _13502;
                            if (length(_13515) > 0.5)
                            {
                                _13502 = length(_13515) - textureLod(tex10, vec3(_13515.xzy), 0.0).w;
                            }
                            else
                            {
                                _13502 = -1.0;
                            }
                            float _13503;
                            if (_19637 > 0.0)
                            {
                                vec3 _13529 = _13515 + (_11968 * _19637);
                                vec3 _13682 = vec3(_13529.xzy);
                                vec3 _13684;
                                do
                                {
                                    vec3 _13688 = abs(_13682);
                                    float _13689 = _13688.x;
                                    float _13690 = _13688.y;
                                    float _13693 = max(_13689, max(_13690, _13688.z));
                                    vec3 _13695 = _13682 / vec3(_13693);
                                    vec3 _13710 = (((min(floor(((_13695 * 0.5) + vec3(0.5)) * _13651), vec3(_13651 - 1.0)) + vec3(0.5)) / vec3(_13651)) * 2.0) - vec3(1.0);
                                    if (_13689 >= _13693)
                                    {
                                        _13684 = vec3(_13695.x, _13710.yz);
                                        break;
                                    }
                                    if (_13690 >= _13693)
                                    {
                                        _13684 = vec3(_13710.x, _13695.y, _13710.z);
                                        break;
                                    }
                                    _13684 = vec3(_13710.xy, _13695.z);
                                    break;
                                } while(false);
                                _13502 = _19637;
                                _13503 = length(_13529) - textureLod(tex10, _13684, 0.0).w;
                            }
                            else
                            {
                                float _13526 = _13502;
                                _13502 = 0.0;
                                _13503 = _13526;
                            }
                            int _13504 = 1;
                            bool _13505;
                            float _13510;
                            vec3 _13748;
                            vec3 _13812;
                            for (;;)
                            {
                                bool _13534_ladder_break = false;
                                do
                                {
                                    if (!(_13504 <= 12))
                                    {
                                        _13534_ladder_break = true;
                                        break;
                                    }
                                    float _13543 = float(_13504) * 0.07916666567325592041015625;
                                    float _13546 = (_13517 * _13543) / (1.0 - _13543);
                                    if (_13546 <= _13502)
                                    {
                                        break;
                                    }
                                    vec3 _13552 = _13515 + (_11968 * _13546);
                                    vec3 _13746 = vec3(_13552.xzy);
                                    do
                                    {
                                        vec3 _13752 = abs(_13746);
                                        float _13753 = _13752.x;
                                        float _13754 = _13752.y;
                                        float _13757 = max(_13753, max(_13754, _13752.z));
                                        vec3 _13759 = _13746 / vec3(_13757);
                                        vec3 _13774 = (((min(floor(((_13759 * 0.5) + vec3(0.5)) * _13651), vec3(_13651 - 1.0)) + vec3(0.5)) / vec3(_13651)) * 2.0) - vec3(1.0);
                                        if (_13753 >= _13757)
                                        {
                                            _13748 = vec3(_13759.x, _13774.yz);
                                            break;
                                        }
                                        if (_13754 >= _13757)
                                        {
                                            _13748 = vec3(_13774.x, _13759.y, _13774.z);
                                            break;
                                        }
                                        _13748 = vec3(_13774.xy, _13759.z);
                                        break;
                                    } while(false);
                                    float _13740 = length(_13552) - textureLod(tex10, _13748, 0.0).w;
                                    if (_13740 >= 0.0)
                                    {
                                        _13505 = _13503 < 0.0;
                                    }
                                    else
                                    {
                                        _13505 = false;
                                    }
                                    if (_13505)
                                    {
                                        float _13506 = _13502;
                                        float _13507 = _13546;
                                        float _13508 = _13740;
                                        int _13509 = 0;
                                        for (;;)
                                        {
                                            if (!(_13509 < 5))
                                            {
                                                break;
                                            }
                                            float _13572 = _13507;
                                            float _13574 = (_13506 + _13572) * 0.5;
                                            vec3 _13576 = _13515 + (_11968 * _13574);
                                            vec3 _13810 = vec3(_13576.xzy);
                                            do
                                            {
                                                vec3 _13816 = abs(_13810);
                                                float _13817 = _13816.x;
                                                float _13818 = _13816.y;
                                                float _13821 = max(_13817, max(_13818, _13816.z));
                                                vec3 _13823 = _13810 / vec3(_13821);
                                                vec3 _13838 = (((min(floor(((_13823 * 0.5) + vec3(0.5)) * _13651), vec3(_13651 - 1.0)) + vec3(0.5)) / vec3(_13651)) * 2.0) - vec3(1.0);
                                                if (_13817 >= _13821)
                                                {
                                                    _13812 = vec3(_13823.x, _13838.yz);
                                                    break;
                                                }
                                                if (_13818 >= _13821)
                                                {
                                                    _13812 = vec3(_13838.x, _13823.y, _13838.z);
                                                    break;
                                                }
                                                _13812 = vec3(_13838.xy, _13823.z);
                                                break;
                                            } while(false);
                                            float _13804 = length(_13576) - textureLod(tex10, _13812, 0.0).w;
                                            if (_13804 >= 0.0)
                                            {
                                                _13507 = _13574;
                                                _13508 = _13804;
                                            }
                                            else
                                            {
                                                _13506 = _13574;
                                            }
                                            _13509++;
                                            continue;
                                        }
                                        vec3 _13590 = _13515 + (_11968 * _13507);
                                        if (_13508 <= ((0.5 + ((length(_13590) * 12.0) / _13651)) + (_13507 - _13506)))
                                        {
                                            vec3 _13605 = _13515 + (_11968 * _13506);
                                            float _13867 = length(_13605) - textureLod(tex10, vec3(_13605.xzy), 0.0).w;
                                            float _13882 = length(_13590) - textureLod(tex10, vec3(_13590.xzy), 0.0).w;
                                            if (_13882 > _13867)
                                            {
                                                _13510 = max(_13506 + ((_13507 - _13506) * clamp((-_13867) / (_13882 - _13867), -1.0, 2.0)), 0.5 * _13507);
                                            }
                                            else
                                            {
                                                _13510 = _13507;
                                            }
                                            _13326 = _13515 + (_11968 * _13510);
                                            _13500 = true;
                                            _13501 = true;
                                            _13534_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13502 = _13546;
                                    _13503 = _13740;
                                    break;
                                } while(false);
                                if (_13534_ladder_break)
                                {
                                    break;
                                }
                                _13504++;
                                continue;
                            }
                            if (_13500)
                            {
                                break;
                            }
                            _13500 = true;
                            _13501 = false;
                            break;
                        } while(false);
                        if (_13501)
                        {
                            vec3 _13356 = normalize(_13326);
                            _19612 = _13356;
                            _19599 = _13356;
                            _19600 = _19613;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19613 = true;
                            vec3 _13890;
                            do
                            {
                                vec3 _13894 = _12224 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13895 = dot(_13894, _11968);
                                float _13898 = dot(_13894, _13894) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13898 >= 0.0)
                                {
                                    _13890 = _11968;
                                    break;
                                }
                                _13890 = normalize(_13894 + (_11968 * ((-_13895) + sqrt(max((_13895 * _13895) - _13898, 0.0)))));
                                break;
                            } while(false);
                            _19612 = _13890;
                        }
                        _19599 = _19612;
                        _19600 = _19613;
                        break;
                    } while(false);
                    vec3 _13918 = vec3(_19599.xzy);
                    float _13933 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13935;
                    do
                    {
                        if (_19600)
                        {
                            _13935 = textureLod(tex14, _13918, _13933);
                            break;
                        }
                        _13935 = textureLod(tex10, _13918, _13933);
                        break;
                    } while(false);
                    vec3 _11969;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13955 = vec2(max(_12532, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19572 = _11968;
                        vec3 _19573 = _12001;
                        vec2 _19576 = _13955 * _13955;
                        vec3 _13962 = _12001 - (_11968 * dot(_12001, _11968));
                        float _13963 = length(_13962);
                        vec3 _13950;
                        if (_13963 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11968.z) < 0.89999997615814208984375)
                            {
                                _13950 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13950 = vec3(1.0, 0.0, 0.0);
                            }
                            _13950 = normalize(cross(cross(_11968, _13950), _11968));
                        }
                        else
                        {
                            _13950 = _13962 / vec3(_13963);
                        }
                        vec3 _13984 = cross(_11968, _13950);
                        int _11970 = 0;
                        _11969 = _13935.xyz;
                        vec3 _13994;
                        bool _13995;
                        vec3 _13996;
                        for (;;)
                        {
                            if (!(_11970 < 32))
                            {
                                break;
                            }
                            if (_11970 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _14001 = SceneWater_1.gWaterLights.data[_11970].xyz - _12224;
                                float _14002 = length(_14001);
                                if (_14002 < 0.00999999977648258209228515625)
                                {
                                    _13994 = vec3(0.0);
                                    break;
                                }
                                vec3 _14007 = _14001 / vec3(_14002);
                                float _14009 = dot(_14007, _19572);
                                float _14013 = clamp(dot(_14007, _19573) * 20.0, 0.0, 1.0);
                                if (_14009 < 0.001000000047497451305389404296875)
                                {
                                    _13995 = true;
                                }
                                else
                                {
                                    _13995 = _14013 <= 0.0;
                                }
                                if (_13995)
                                {
                                    _13994 = vec3(0.0);
                                    break;
                                }
                                float _14025 = atan(SceneWater_1.gWaterLights.data[_11970].w / max(_14002, 5.0));
                                float _14026 = _14025 * _14025;
                                vec2 _14029 = _19576 + vec2(_14026);
                                vec2 _14036 = vec2(dot(_14007, _13984), dot(_14007, _13950)) / vec2(_14009);
                                float _14037 = _14036.x;
                                float _14039 = _14029.x;
                                float _14042 = _14036.y;
                                float _14044 = _14029.y;
                                float _14046 = (1.0 + ((_14037 * _14037) / _14039)) + ((_14042 * _14042) / _14044);
                                vec3 _14057 = SceneWater_1.gWaterLightColors.data[_11970].xyz * ((_14026 * _14013) / (((((sqrt(_14039 * _14044) * _14046) * _14046) * _14009) * _14009) * _14009));
                                if (max(_14057.x, max(_14057.y, _14057.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13994 = vec3(0.0);
                                    break;
                                }
                                vec3 _14066 = SceneWater_1.gWaterLights.data[_11970].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _14067 = length(_14066);
                                if (_14067 > 0.00999999977648258209228515625)
                                {
                                    _13996 = _14057 * clamp(((textureLod(tex10, vec3((_14066 / vec3(_14067)).xzy), 0.0).w - _14067) / max(SceneWater_1.gWaterLightColors.data[_11970].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13996 = _14057;
                                }
                                _13994 = _13996;
                                break;
                            } while(false);
                            _11970++;
                            _11969 += _13994;
                            continue;
                        }
                    }
                    else
                    {
                        _11969 = _13935.xyz;
                    }
                    vec4 _14114;
                    do
                    {
                        if (_19636 <= 0.0)
                        {
                            _14114 = vec4(0.0);
                            break;
                        }
                        float _14131 = ((_12532 * SceneWater_1.gWaterSsr.fade.y) * _19635) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19634, 0.0500000007450580596923828125)));
                        vec3 _14115;
                        if (false)
                        {
                            float _14147 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14156 = clamp(log2(max(max(_14131, _14131 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14116 = 0;
                            _14115 = vec3(0.0);
                            vec3 _14413;
                            float _14568;
                            float _14585;
                            float _14602;
                            for (;;)
                            {
                                if (!(_14116 < 4))
                                {
                                    break;
                                }
                                vec2 _14177 = vec2(_19633.x, clamp(_19633.y + ((((float(_14116) + _12638) * 0.5) - 1.0) * _14131), SceneWater_1.gWaterSsr.viewport.y, _14147));
                                _14412 = false;
                                do
                                {
                                    float _14426 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19634, 0.0500000007450580596923828125)));
                                    vec2 _14429 = _14177 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14414 = 0;
                                    float _14415 = _14156;
                                    float _14416 = 1.0;
                                    vec3 _14417 = vec3(0.0);
                                    vec2 _14431 = _14177 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14414 < 8))
                                        {
                                            break;
                                        }
                                        if (_14415 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14445 = _14415;
                                        vec4 _14446 = textureLod(tex11, _14429, _14445);
                                        float _14573 = (0.25 + (0.0500000007450580596923828125 * _19634)) + (exp2(_14445) * _14426);
                                        float _14575 = abs(_14446.w - _19634);
                                        if (_14575 < (2.0 * _14573))
                                        {
                                            _14568 = clamp(2.0 - (_14575 / _14573), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14568 = 0.0;
                                        }
                                        float _14453 = _14416;
                                        float _14454 = _14568 * _14453;
                                        vec3 _14458 = _14417 + (_14446.xyz * _14454);
                                        float _14460 = _14453 - _14454;
                                        if (_14460 <= 0.001000000047497451305389404296875)
                                        {
                                            _14412 = true;
                                            _14413 = _14458;
                                            break;
                                        }
                                        _14414++;
                                        _14415 -= 1.0;
                                        _14416 = _14460;
                                        _14417 = _14458;
                                        continue;
                                    }
                                    if (_14412)
                                    {
                                        break;
                                    }
                                    vec4 _14475 = textureLod(tex11, _14429, 0.0);
                                    vec4 _14418 = _14475;
                                    float _14590 = (0.25 + (0.0500000007450580596923828125 * _19634)) + _14426;
                                    float _14592 = abs(_14475.w - _19634);
                                    if (_14592 < (2.0 * _14590))
                                    {
                                        _14585 = clamp(2.0 - (_14592 / _14590), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14585 = 0.0;
                                    }
                                    if (_14585 < 1.0)
                                    {
                                        vec2 _14481 = floor(_14431);
                                        vec2 _14482 = _14431 - _14481;
                                        int _14419 = 0;
                                        vec3 _14421 = vec3(0.0);
                                        float _14420 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14419 < 4))
                                            {
                                                break;
                                            }
                                            int _14491 = _14419;
                                            vec2 _14497 = vec2(float(_14491 & 1), float(_14491 >> 1));
                                            vec2 _14500 = (_14481 + _14497) + vec2(0.5);
                                            vec4 _14508 = texelFetch(tex11, ivec2(int(_14500.x), int(_14500.y)), 0);
                                            vec2 _14512 = mix(vec2(1.0) - _14482, _14482, _14497);
                                            float _14607 = (0.25 + (0.0500000007450580596923828125 * _19634)) + _14426;
                                            float _14609 = abs(_14508.w - _19634);
                                            if (_14609 < (2.0 * _14607))
                                            {
                                                _14602 = clamp(2.0 - (_14609 / _14607), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14602 = 0.0;
                                            }
                                            float _14518 = (_14512.x * _14512.y) * _14602;
                                            _14419++;
                                            _14421 += (_14508.xyz * _14518);
                                            _14420 += _14518;
                                            continue;
                                        }
                                        if (_14420 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14538 = _14418;
                                            vec3 _14541 = mix(_14421 / vec3(_14420), _14538.xyz, vec3(_14585));
                                            vec4 _20521 = _14538;
                                            _20521.x = _14541.x;
                                            _20521.y = _14541.y;
                                            _20521.z = _14541.z;
                                            _14418 = _20521;
                                        }
                                    }
                                    _14412 = true;
                                    _14413 = _14417 + (_14418.xyz * _14416);
                                    break;
                                } while(false);
                                _14116++;
                                _14115 += _14413;
                                continue;
                            }
                            _14115 *= vec3(0.25);
                        }
                        else
                        {
                            _14205 = false;
                            vec3 _14206;
                            do
                            {
                                float _14219 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19634, 0.0500000007450580596923828125)));
                                vec2 _14222 = _19633 / SceneWater_1.gWaterSsr.target.xy;
                                int _14207 = 0;
                                float _14208 = clamp(log2(max(_14131, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14209 = 1.0;
                                vec3 _14210 = vec3(0.0);
                                vec2 _14224 = _19633 - vec2(0.5);
                                float _14361;
                                for (;;)
                                {
                                    if (!(_14207 < 8))
                                    {
                                        break;
                                    }
                                    if (_14208 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14238 = _14208;
                                    vec4 _14239 = textureLod(tex11, _14222, _14238);
                                    float _14366 = (0.25 + (0.0500000007450580596923828125 * _19634)) + (exp2(_14238) * _14219);
                                    float _14368 = abs(_14239.w - _19634);
                                    if (_14368 < (2.0 * _14366))
                                    {
                                        _14361 = clamp(2.0 - (_14368 / _14366), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14361 = 0.0;
                                    }
                                    float _14246 = _14209;
                                    float _14247 = _14361 * _14246;
                                    vec3 _14251 = _14210 + (_14239.xyz * _14247);
                                    float _14253 = _14246 - _14247;
                                    if (_14253 <= 0.001000000047497451305389404296875)
                                    {
                                        _14205 = true;
                                        _14206 = _14251;
                                        break;
                                    }
                                    _14207++;
                                    _14208 -= 1.0;
                                    _14209 = _14253;
                                    _14210 = _14251;
                                    continue;
                                }
                                if (_14205)
                                {
                                    break;
                                }
                                vec4 _14268 = textureLod(tex11, _14222, 0.0);
                                vec4 _14211 = _14268;
                                float _14383 = (0.25 + (0.0500000007450580596923828125 * _19634)) + _14219;
                                float _14385 = abs(_14268.w - _19634);
                                float _14378;
                                if (_14385 < (2.0 * _14383))
                                {
                                    _14378 = clamp(2.0 - (_14385 / _14383), 0.0, 1.0);
                                }
                                else
                                {
                                    _14378 = 0.0;
                                }
                                if (_14378 < 1.0)
                                {
                                    vec2 _14274 = floor(_14224);
                                    vec2 _14275 = _14224 - _14274;
                                    int _14212 = 0;
                                    vec3 _14214 = vec3(0.0);
                                    float _14213 = 0.0;
                                    float _14395;
                                    for (;;)
                                    {
                                        if (!(_14212 < 4))
                                        {
                                            break;
                                        }
                                        int _14284 = _14212;
                                        vec2 _14290 = vec2(float(_14284 & 1), float(_14284 >> 1));
                                        vec2 _14293 = (_14274 + _14290) + vec2(0.5);
                                        vec4 _14301 = texelFetch(tex11, ivec2(int(_14293.x), int(_14293.y)), 0);
                                        vec2 _14305 = mix(vec2(1.0) - _14275, _14275, _14290);
                                        float _14400 = (0.25 + (0.0500000007450580596923828125 * _19634)) + _14219;
                                        float _14402 = abs(_14301.w - _19634);
                                        if (_14402 < (2.0 * _14400))
                                        {
                                            _14395 = clamp(2.0 - (_14402 / _14400), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14395 = 0.0;
                                        }
                                        float _14311 = (_14305.x * _14305.y) * _14395;
                                        _14212++;
                                        _14214 += (_14301.xyz * _14311);
                                        _14213 += _14311;
                                        continue;
                                    }
                                    if (_14213 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14331 = _14211;
                                        vec3 _14334 = mix(_14214 / vec3(_14213), _14331.xyz, vec3(_14378));
                                        vec4 _20515 = _14331;
                                        _20515.x = _14334.x;
                                        _20515.y = _14334.y;
                                        _20515.z = _14334.z;
                                        _14211 = _20515;
                                    }
                                }
                                _14205 = true;
                                _14206 = _14210 + (_14211.xyz * _14209);
                                break;
                            } while(false);
                            _14115 = _14206;
                        }
                        _14114 = vec4(_14115, _19636);
                        break;
                    } while(false);
                    vec3 _14638;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14638 = _14114.xyz * _14114.w;
                            break;
                        }
                        _14638 = mix(_11969, _14114.xyz, vec3(_14114.w));
                        break;
                    } while(false);
                    float _12132 = 1.0 - clamp(dot(_12022, _11993), 0.0, 1.0);
                    float _12133 = _12132 * _12132;
                    float _11971;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11971 = 1.0;
                    }
                    else
                    {
                        _11971 = _5510.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12133) * _12133) * _12132), SceneWater_1.gWaterParams.y);
                    }
                    _5511 = max(_14638 - vec3(1.0), vec3(0.0)) * _11971;
                    vec3 _14694 = clamp(_14638, vec3(0.0), vec3(1.0));
                    vec3 _14662 = _14694 * 12.9200000762939453125;
                    vec3 _14666 = (pow(_14694, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14656;
                    if (_14694.x <= 0.003130800090730190277099609375)
                    {
                        _14656 = _14662.x;
                    }
                    else
                    {
                        _14656 = _14666.x;
                    }
                    float _14657;
                    if (_14694.y <= 0.003130800090730190277099609375)
                    {
                        _14657 = _14662.y;
                    }
                    else
                    {
                        _14657 = _14666.y;
                    }
                    float _14658;
                    if (_14694.z <= 0.003130800090730190277099609375)
                    {
                        _14658 = _14662.z;
                    }
                    else
                    {
                        _14658 = _14666.z;
                    }
                    _5510 = vec4(vec3(_14656, _14657, _14658), _11971);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5502 = _207;
    }
    else
    {
        _5502 = vDiffuse;
    }
    vec4 _14695;
    if (STAGES > 0)
    {
        int _14735 = S0_COLOR_ARG1 & 15;
        vec4 _14732;
        if (_14735 == 0)
        {
            _14732 = _5502;
        }
        else
        {
            if (_14735 == 2)
            {
                _14732 = _6011;
            }
            else
            {
                if (_14735 == 3)
                {
                    _14732 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14732 = _5502;
                }
            }
        }
        int _14752 = S0_COLOR_ARG2 & 15;
        vec4 _14749;
        if (_14752 == 0)
        {
            _14749 = _5502;
        }
        else
        {
            if (_14752 == 2)
            {
                _14749 = _6011;
            }
            else
            {
                if (_14752 == 3)
                {
                    _14749 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14749 = _5502;
                }
            }
        }
        vec4 _14766;
        if (S0_COLOR_OP == 2)
        {
            _14766 = _14732;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14766 = _14749;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14766 = _14732 * _14749;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14766 = (_14732 * _14749) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14766 = _14732 + _14749;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14766 = mix(_14749, _14732, vec4(_6011.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14766 = mix(_14749, _14732, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14766 = mix(_14749, _14732, vec4(_5502.w));
                                    }
                                    else
                                    {
                                        _14766 = _5502;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14818 = S0_ALPHA_ARG1 & 15;
        vec4 _14815;
        if (_14818 == 0)
        {
            _14815 = _5502;
        }
        else
        {
            if (_14818 == 2)
            {
                _14815 = _6011;
            }
            else
            {
                if (_14818 == 3)
                {
                    _14815 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14815 = _5502;
                }
            }
        }
        int _14835 = S0_ALPHA_ARG2 & 15;
        vec4 _14832;
        if (_14835 == 0)
        {
            _14832 = _5502;
        }
        else
        {
            if (_14835 == 2)
            {
                _14832 = _6011;
            }
            else
            {
                if (_14835 == 3)
                {
                    _14832 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14832 = _5502;
                }
            }
        }
        vec4 _14849;
        if (S0_ALPHA_OP == 2)
        {
            _14849 = _14815;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14849 = _14832;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14849 = _14815 * _14832;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14849 = (_14815 * _14832) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14849 = _14815 + _14832;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14849 = mix(_14832, _14815, vec4(_6011.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14849 = mix(_14832, _14815, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14849 = mix(_14832, _14815, vec4(_5502.w));
                                    }
                                    else
                                    {
                                        _14849 = _5502;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14695 = vec4(_14766.xyz, _14849.w);
    }
    else
    {
        _14695 = _5502;
    }
    if (STAGES > 1)
    {
        int _14912 = S1_COLOR_ARG1 & 15;
        vec4 _14909;
        if (_14912 == 0)
        {
            _14909 = _5502;
        }
        else
        {
            if (_14912 == 2)
            {
                _14909 = _5508;
            }
            else
            {
                if (_14912 == 3)
                {
                    _14909 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14909 = _14695;
                }
            }
        }
        int _14929 = S1_COLOR_ARG2 & 15;
        vec4 _14926;
        if (_14929 == 0)
        {
            _14926 = _5502;
        }
        else
        {
            if (_14929 == 2)
            {
                _14926 = _5508;
            }
            else
            {
                if (_14929 == 3)
                {
                    _14926 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14926 = _14695;
                }
            }
        }
        vec4 _14943;
        if (S1_COLOR_OP == 2)
        {
            _14943 = _14909;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14943 = _14926;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14943 = _14909 * _14926;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14943 = (_14909 * _14926) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14943 = _14909 + _14926;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14943 = mix(_14926, _14909, vec4(_5508.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14943 = mix(_14926, _14909, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14943 = mix(_14926, _14909, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _14943 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14995 = S1_ALPHA_ARG1 & 15;
        vec4 _14992;
        if (_14995 == 0)
        {
            _14992 = _5502;
        }
        else
        {
            if (_14995 == 2)
            {
                _14992 = _5508;
            }
            else
            {
                if (_14995 == 3)
                {
                    _14992 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14992 = _14695;
                }
            }
        }
        int _15012 = S1_ALPHA_ARG2 & 15;
        vec4 _15009;
        if (_15012 == 0)
        {
            _15009 = _5502;
        }
        else
        {
            if (_15012 == 2)
            {
                _15009 = _5508;
            }
            else
            {
                if (_15012 == 3)
                {
                    _15009 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15009 = _14695;
                }
            }
        }
        vec4 _15026;
        if (S1_ALPHA_OP == 2)
        {
            _15026 = _14992;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _15026 = _15009;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _15026 = _14992 * _15009;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _15026 = (_14992 * _15009) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _15026 = _14992 + _15009;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _15026 = mix(_15009, _14992, vec4(_5508.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _15026 = mix(_15009, _14992, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _15026 = mix(_15009, _14992, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _15026 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14695 = vec4(_14943.xyz, _15026.w);
    }
    if (STAGES > 2)
    {
        int _15089 = S2_COLOR_ARG1 & 15;
        vec4 _15086;
        if (_15089 == 0)
        {
            _15086 = _5502;
        }
        else
        {
            if (_15089 == 2)
            {
                _15086 = _5509;
            }
            else
            {
                if (_15089 == 3)
                {
                    _15086 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15086 = _14695;
                }
            }
        }
        int _15106 = S2_COLOR_ARG2 & 15;
        vec4 _15103;
        if (_15106 == 0)
        {
            _15103 = _5502;
        }
        else
        {
            if (_15106 == 2)
            {
                _15103 = _5509;
            }
            else
            {
                if (_15106 == 3)
                {
                    _15103 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15103 = _14695;
                }
            }
        }
        vec4 _15120;
        if (S2_COLOR_OP == 2)
        {
            _15120 = _15086;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15120 = _15103;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15120 = _15086 * _15103;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15120 = (_15086 * _15103) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15120 = _15086 + _15103;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15120 = mix(_15103, _15086, vec4(_5509.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15120 = mix(_15103, _15086, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15120 = mix(_15103, _15086, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _15120 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15172 = S2_ALPHA_ARG1 & 15;
        vec4 _15169;
        if (_15172 == 0)
        {
            _15169 = _5502;
        }
        else
        {
            if (_15172 == 2)
            {
                _15169 = _5509;
            }
            else
            {
                if (_15172 == 3)
                {
                    _15169 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15169 = _14695;
                }
            }
        }
        int _15189 = S2_ALPHA_ARG2 & 15;
        vec4 _15186;
        if (_15189 == 0)
        {
            _15186 = _5502;
        }
        else
        {
            if (_15189 == 2)
            {
                _15186 = _5509;
            }
            else
            {
                if (_15189 == 3)
                {
                    _15186 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15186 = _14695;
                }
            }
        }
        vec4 _15203;
        if (S2_ALPHA_OP == 2)
        {
            _15203 = _15169;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15203 = _15186;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15203 = _15169 * _15186;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15203 = (_15169 * _15186) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15203 = _15169 + _15186;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15203 = mix(_15186, _15169, vec4(_5509.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15203 = mix(_15186, _15169, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15203 = mix(_15186, _15169, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _15203 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14695 = vec4(_15120.xyz, _15203.w);
    }
    if (STAGES > 3)
    {
        int _15266 = S3_COLOR_ARG1 & 15;
        vec4 _15263;
        if (_15266 == 0)
        {
            _15263 = _5502;
        }
        else
        {
            if (_15266 == 2)
            {
                _15263 = _5510;
            }
            else
            {
                if (_15266 == 3)
                {
                    _15263 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15263 = _14695;
                }
            }
        }
        int _15283 = S3_COLOR_ARG2 & 15;
        vec4 _15280;
        if (_15283 == 0)
        {
            _15280 = _5502;
        }
        else
        {
            if (_15283 == 2)
            {
                _15280 = _5510;
            }
            else
            {
                if (_15283 == 3)
                {
                    _15280 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15280 = _14695;
                }
            }
        }
        vec4 _15297;
        if (S3_COLOR_OP == 2)
        {
            _15297 = _15263;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15297 = _15280;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15297 = _15263 * _15280;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15297 = (_15263 * _15280) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15297 = _15263 + _15280;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15297 = mix(_15280, _15263, vec4(_5510.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15297 = mix(_15280, _15263, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15297 = mix(_15280, _15263, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _15297 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15349 = S3_ALPHA_ARG1 & 15;
        vec4 _15346;
        if (_15349 == 0)
        {
            _15346 = _5502;
        }
        else
        {
            if (_15349 == 2)
            {
                _15346 = _5510;
            }
            else
            {
                if (_15349 == 3)
                {
                    _15346 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15346 = _14695;
                }
            }
        }
        int _15366 = S3_ALPHA_ARG2 & 15;
        vec4 _15363;
        if (_15366 == 0)
        {
            _15363 = _5502;
        }
        else
        {
            if (_15366 == 2)
            {
                _15363 = _5510;
            }
            else
            {
                if (_15366 == 3)
                {
                    _15363 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15363 = _14695;
                }
            }
        }
        vec4 _15380;
        if (S3_ALPHA_OP == 2)
        {
            _15380 = _15346;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15380 = _15363;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15380 = _15346 * _15363;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15380 = (_15346 * _15363) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15380 = _15346 + _15363;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15380 = mix(_15363, _15346, vec4(_5510.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15380 = mix(_15363, _15346, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15380 = mix(_15363, _15346, vec4(_14695.w));
                                    }
                                    else
                                    {
                                        _15380 = _14695;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14695 = vec4(_15297.xyz, _15380.w);
    }
    vec4 _20309 = _14695;
    vec4 _20310 = _14695;
    vec4 _20311 = _14695;
    vec3 _20312 = _5511;
    if (lit)
    {
        vec4 _5700 = vec4(0.0, 0.0, 0.0, _5454);
        vec4 _15429;
        if (STAGES > 0)
        {
            int _15469 = S0_COLOR_ARG1 & 15;
            vec4 _15466;
            if (_15469 == 0)
            {
                _15466 = _5700;
            }
            else
            {
                if (_15469 == 2)
                {
                    _15466 = _6011;
                }
                else
                {
                    if (_15469 == 3)
                    {
                        _15466 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15466 = _5700;
                    }
                }
            }
            int _15486 = S0_COLOR_ARG2 & 15;
            vec4 _15483;
            if (_15486 == 0)
            {
                _15483 = _5700;
            }
            else
            {
                if (_15486 == 2)
                {
                    _15483 = _6011;
                }
                else
                {
                    if (_15486 == 3)
                    {
                        _15483 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15483 = _5700;
                    }
                }
            }
            vec4 _15500;
            if (S0_COLOR_OP == 2)
            {
                _15500 = _15466;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15500 = _15483;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15500 = _15466 * _15483;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15500 = (_15466 * _15483) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15500 = _15466 + _15483;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15500 = mix(_15483, _15466, vec4(_6011.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15500 = mix(_15483, _15466, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15500 = mix(_15483, _15466, vec4(_5454));
                                        }
                                        else
                                        {
                                            _15500 = _5700;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15552 = S0_ALPHA_ARG1 & 15;
            vec4 _15549;
            if (_15552 == 0)
            {
                _15549 = _5700;
            }
            else
            {
                if (_15552 == 2)
                {
                    _15549 = _6011;
                }
                else
                {
                    if (_15552 == 3)
                    {
                        _15549 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15549 = _5700;
                    }
                }
            }
            int _15569 = S0_ALPHA_ARG2 & 15;
            vec4 _15566;
            if (_15569 == 0)
            {
                _15566 = _5700;
            }
            else
            {
                if (_15569 == 2)
                {
                    _15566 = _6011;
                }
                else
                {
                    if (_15569 == 3)
                    {
                        _15566 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15566 = _5700;
                    }
                }
            }
            vec4 _15583;
            if (S0_ALPHA_OP == 2)
            {
                _15583 = _15549;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15583 = _15566;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15583 = _15549 * _15566;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15583 = (_15549 * _15566) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15583 = _15549 + _15566;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15583 = mix(_15566, _15549, vec4(_6011.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15583 = mix(_15566, _15549, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15583 = mix(_15566, _15549, vec4(_5454));
                                        }
                                        else
                                        {
                                            _15583 = _5700;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15429 = vec4(_15500.xyz, _15583.w);
        }
        else
        {
            _15429 = _5700;
        }
        if (STAGES > 1)
        {
            int _15646 = S1_COLOR_ARG1 & 15;
            vec4 _15643;
            if (_15646 == 0)
            {
                _15643 = _5700;
            }
            else
            {
                if (_15646 == 2)
                {
                    _15643 = _5508;
                }
                else
                {
                    if (_15646 == 3)
                    {
                        _15643 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15643 = _15429;
                    }
                }
            }
            int _15663 = S1_COLOR_ARG2 & 15;
            vec4 _15660;
            if (_15663 == 0)
            {
                _15660 = _5700;
            }
            else
            {
                if (_15663 == 2)
                {
                    _15660 = _5508;
                }
                else
                {
                    if (_15663 == 3)
                    {
                        _15660 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15660 = _15429;
                    }
                }
            }
            vec4 _15677;
            if (S1_COLOR_OP == 2)
            {
                _15677 = _15643;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15677 = _15660;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15677 = _15643 * _15660;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15677 = (_15643 * _15660) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15677 = _15643 + _15660;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15677 = mix(_15660, _15643, vec4(_5508.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15677 = mix(_15660, _15643, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15677 = mix(_15660, _15643, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _15677 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15729 = S1_ALPHA_ARG1 & 15;
            vec4 _15726;
            if (_15729 == 0)
            {
                _15726 = _5700;
            }
            else
            {
                if (_15729 == 2)
                {
                    _15726 = _5508;
                }
                else
                {
                    if (_15729 == 3)
                    {
                        _15726 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15726 = _15429;
                    }
                }
            }
            int _15746 = S1_ALPHA_ARG2 & 15;
            vec4 _15743;
            if (_15746 == 0)
            {
                _15743 = _5700;
            }
            else
            {
                if (_15746 == 2)
                {
                    _15743 = _5508;
                }
                else
                {
                    if (_15746 == 3)
                    {
                        _15743 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15743 = _15429;
                    }
                }
            }
            vec4 _15760;
            if (S1_ALPHA_OP == 2)
            {
                _15760 = _15726;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15760 = _15743;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15760 = _15726 * _15743;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15760 = (_15726 * _15743) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15760 = _15726 + _15743;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15760 = mix(_15743, _15726, vec4(_5508.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15760 = mix(_15743, _15726, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15760 = mix(_15743, _15726, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _15760 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15429 = vec4(_15677.xyz, _15760.w);
        }
        if (STAGES > 2)
        {
            int _15823 = S2_COLOR_ARG1 & 15;
            vec4 _15820;
            if (_15823 == 0)
            {
                _15820 = _5700;
            }
            else
            {
                if (_15823 == 2)
                {
                    _15820 = _5509;
                }
                else
                {
                    if (_15823 == 3)
                    {
                        _15820 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15820 = _15429;
                    }
                }
            }
            int _15840 = S2_COLOR_ARG2 & 15;
            vec4 _15837;
            if (_15840 == 0)
            {
                _15837 = _5700;
            }
            else
            {
                if (_15840 == 2)
                {
                    _15837 = _5509;
                }
                else
                {
                    if (_15840 == 3)
                    {
                        _15837 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15837 = _15429;
                    }
                }
            }
            vec4 _15854;
            if (S2_COLOR_OP == 2)
            {
                _15854 = _15820;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15854 = _15837;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15854 = _15820 * _15837;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15854 = (_15820 * _15837) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15854 = _15820 + _15837;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15854 = mix(_15837, _15820, vec4(_5509.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15854 = mix(_15837, _15820, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15854 = mix(_15837, _15820, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _15854 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15906 = S2_ALPHA_ARG1 & 15;
            vec4 _15903;
            if (_15906 == 0)
            {
                _15903 = _5700;
            }
            else
            {
                if (_15906 == 2)
                {
                    _15903 = _5509;
                }
                else
                {
                    if (_15906 == 3)
                    {
                        _15903 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15903 = _15429;
                    }
                }
            }
            int _15923 = S2_ALPHA_ARG2 & 15;
            vec4 _15920;
            if (_15923 == 0)
            {
                _15920 = _5700;
            }
            else
            {
                if (_15923 == 2)
                {
                    _15920 = _5509;
                }
                else
                {
                    if (_15923 == 3)
                    {
                        _15920 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15920 = _15429;
                    }
                }
            }
            vec4 _15937;
            if (S2_ALPHA_OP == 2)
            {
                _15937 = _15903;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15937 = _15920;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15937 = _15903 * _15920;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15937 = (_15903 * _15920) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15937 = _15903 + _15920;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15937 = mix(_15920, _15903, vec4(_5509.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15937 = mix(_15920, _15903, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15937 = mix(_15920, _15903, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _15937 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15429 = vec4(_15854.xyz, _15937.w);
        }
        if (STAGES > 3)
        {
            int _16000 = S3_COLOR_ARG1 & 15;
            vec4 _15997;
            if (_16000 == 0)
            {
                _15997 = _5700;
            }
            else
            {
                if (_16000 == 2)
                {
                    _15997 = _5510;
                }
                else
                {
                    if (_16000 == 3)
                    {
                        _15997 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15997 = _15429;
                    }
                }
            }
            int _16017 = S3_COLOR_ARG2 & 15;
            vec4 _16014;
            if (_16017 == 0)
            {
                _16014 = _5700;
            }
            else
            {
                if (_16017 == 2)
                {
                    _16014 = _5510;
                }
                else
                {
                    if (_16017 == 3)
                    {
                        _16014 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16014 = _15429;
                    }
                }
            }
            vec4 _16031;
            if (S3_COLOR_OP == 2)
            {
                _16031 = _15997;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16031 = _16014;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16031 = _15997 * _16014;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16031 = (_15997 * _16014) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16031 = _15997 + _16014;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16031 = mix(_16014, _15997, vec4(_5510.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16031 = mix(_16014, _15997, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16031 = mix(_16014, _15997, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _16031 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16083 = S3_ALPHA_ARG1 & 15;
            vec4 _16080;
            if (_16083 == 0)
            {
                _16080 = _5700;
            }
            else
            {
                if (_16083 == 2)
                {
                    _16080 = _5510;
                }
                else
                {
                    if (_16083 == 3)
                    {
                        _16080 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16080 = _15429;
                    }
                }
            }
            int _16100 = S3_ALPHA_ARG2 & 15;
            vec4 _16097;
            if (_16100 == 0)
            {
                _16097 = _5700;
            }
            else
            {
                if (_16100 == 2)
                {
                    _16097 = _5510;
                }
                else
                {
                    if (_16100 == 3)
                    {
                        _16097 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16097 = _15429;
                    }
                }
            }
            vec4 _16114;
            if (S3_ALPHA_OP == 2)
            {
                _16114 = _16080;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16114 = _16097;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16114 = _16080 * _16097;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16114 = (_16080 * _16097) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16114 = _16080 + _16097;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16114 = mix(_16097, _16080, vec4(_5510.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16114 = mix(_16097, _16080, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16114 = mix(_16097, _16080, vec4(_15429.w));
                                        }
                                        else
                                        {
                                            _16114 = _15429;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15429 = vec4(_16031.xyz, _16114.w);
        }
        _20310 = _15429;
        vec4 _16164;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16164 = vec4(clamp(_207.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5454);
                break;
            }
            _16164 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5454);
            break;
        } while(false);
        vec4 _16208;
        if (STAGES > 0)
        {
            int _16248 = S0_COLOR_ARG1 & 15;
            vec4 _16245;
            if (_16248 == 0)
            {
                _16245 = _16164;
            }
            else
            {
                if (_16248 == 2)
                {
                    _16245 = _6011;
                }
                else
                {
                    if (_16248 == 3)
                    {
                        _16245 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16245 = _16164;
                    }
                }
            }
            int _16265 = S0_COLOR_ARG2 & 15;
            vec4 _16262;
            if (_16265 == 0)
            {
                _16262 = _16164;
            }
            else
            {
                if (_16265 == 2)
                {
                    _16262 = _6011;
                }
                else
                {
                    if (_16265 == 3)
                    {
                        _16262 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16262 = _16164;
                    }
                }
            }
            vec4 _16279;
            if (S0_COLOR_OP == 2)
            {
                _16279 = _16245;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16279 = _16262;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16279 = _16245 * _16262;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16279 = (_16245 * _16262) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16279 = _16245 + _16262;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16279 = mix(_16262, _16245, vec4(_6011.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16279 = mix(_16262, _16245, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16279 = mix(_16262, _16245, vec4(_16164.w));
                                        }
                                        else
                                        {
                                            _16279 = _16164;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16331 = S0_ALPHA_ARG1 & 15;
            vec4 _16328;
            if (_16331 == 0)
            {
                _16328 = _16164;
            }
            else
            {
                if (_16331 == 2)
                {
                    _16328 = _6011;
                }
                else
                {
                    if (_16331 == 3)
                    {
                        _16328 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16328 = _16164;
                    }
                }
            }
            int _16348 = S0_ALPHA_ARG2 & 15;
            vec4 _16345;
            if (_16348 == 0)
            {
                _16345 = _16164;
            }
            else
            {
                if (_16348 == 2)
                {
                    _16345 = _6011;
                }
                else
                {
                    if (_16348 == 3)
                    {
                        _16345 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16345 = _16164;
                    }
                }
            }
            vec4 _16362;
            if (S0_ALPHA_OP == 2)
            {
                _16362 = _16328;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16362 = _16345;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16362 = _16328 * _16345;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16362 = (_16328 * _16345) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16362 = _16328 + _16345;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16362 = mix(_16345, _16328, vec4(_6011.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16362 = mix(_16345, _16328, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16362 = mix(_16345, _16328, vec4(_16164.w));
                                        }
                                        else
                                        {
                                            _16362 = _16164;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16208 = vec4(_16279.xyz, _16362.w);
        }
        else
        {
            _16208 = _16164;
        }
        if (STAGES > 1)
        {
            int _16425 = S1_COLOR_ARG1 & 15;
            vec4 _16422;
            if (_16425 == 0)
            {
                _16422 = _16164;
            }
            else
            {
                if (_16425 == 2)
                {
                    _16422 = _5508;
                }
                else
                {
                    if (_16425 == 3)
                    {
                        _16422 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16422 = _16208;
                    }
                }
            }
            int _16442 = S1_COLOR_ARG2 & 15;
            vec4 _16439;
            if (_16442 == 0)
            {
                _16439 = _16164;
            }
            else
            {
                if (_16442 == 2)
                {
                    _16439 = _5508;
                }
                else
                {
                    if (_16442 == 3)
                    {
                        _16439 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16439 = _16208;
                    }
                }
            }
            vec4 _16456;
            if (S1_COLOR_OP == 2)
            {
                _16456 = _16422;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16456 = _16439;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16456 = _16422 * _16439;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16456 = (_16422 * _16439) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16456 = _16422 + _16439;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16456 = mix(_16439, _16422, vec4(_5508.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16456 = mix(_16439, _16422, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16456 = mix(_16439, _16422, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16456 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16508 = S1_ALPHA_ARG1 & 15;
            vec4 _16505;
            if (_16508 == 0)
            {
                _16505 = _16164;
            }
            else
            {
                if (_16508 == 2)
                {
                    _16505 = _5508;
                }
                else
                {
                    if (_16508 == 3)
                    {
                        _16505 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16505 = _16208;
                    }
                }
            }
            int _16525 = S1_ALPHA_ARG2 & 15;
            vec4 _16522;
            if (_16525 == 0)
            {
                _16522 = _16164;
            }
            else
            {
                if (_16525 == 2)
                {
                    _16522 = _5508;
                }
                else
                {
                    if (_16525 == 3)
                    {
                        _16522 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16522 = _16208;
                    }
                }
            }
            vec4 _16539;
            if (S1_ALPHA_OP == 2)
            {
                _16539 = _16505;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16539 = _16522;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16539 = _16505 * _16522;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16539 = (_16505 * _16522) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16539 = _16505 + _16522;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16539 = mix(_16522, _16505, vec4(_5508.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16539 = mix(_16522, _16505, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16539 = mix(_16522, _16505, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16539 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16208 = vec4(_16456.xyz, _16539.w);
        }
        if (STAGES > 2)
        {
            int _16602 = S2_COLOR_ARG1 & 15;
            vec4 _16599;
            if (_16602 == 0)
            {
                _16599 = _16164;
            }
            else
            {
                if (_16602 == 2)
                {
                    _16599 = _5509;
                }
                else
                {
                    if (_16602 == 3)
                    {
                        _16599 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16599 = _16208;
                    }
                }
            }
            int _16619 = S2_COLOR_ARG2 & 15;
            vec4 _16616;
            if (_16619 == 0)
            {
                _16616 = _16164;
            }
            else
            {
                if (_16619 == 2)
                {
                    _16616 = _5509;
                }
                else
                {
                    if (_16619 == 3)
                    {
                        _16616 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16616 = _16208;
                    }
                }
            }
            vec4 _16633;
            if (S2_COLOR_OP == 2)
            {
                _16633 = _16599;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16633 = _16616;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16633 = _16599 * _16616;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16633 = (_16599 * _16616) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16633 = _16599 + _16616;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16633 = mix(_16616, _16599, vec4(_5509.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16633 = mix(_16616, _16599, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16633 = mix(_16616, _16599, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16633 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16685 = S2_ALPHA_ARG1 & 15;
            vec4 _16682;
            if (_16685 == 0)
            {
                _16682 = _16164;
            }
            else
            {
                if (_16685 == 2)
                {
                    _16682 = _5509;
                }
                else
                {
                    if (_16685 == 3)
                    {
                        _16682 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16682 = _16208;
                    }
                }
            }
            int _16702 = S2_ALPHA_ARG2 & 15;
            vec4 _16699;
            if (_16702 == 0)
            {
                _16699 = _16164;
            }
            else
            {
                if (_16702 == 2)
                {
                    _16699 = _5509;
                }
                else
                {
                    if (_16702 == 3)
                    {
                        _16699 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16699 = _16208;
                    }
                }
            }
            vec4 _16716;
            if (S2_ALPHA_OP == 2)
            {
                _16716 = _16682;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16716 = _16699;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16716 = _16682 * _16699;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16716 = (_16682 * _16699) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16716 = _16682 + _16699;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16716 = mix(_16699, _16682, vec4(_5509.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16716 = mix(_16699, _16682, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16716 = mix(_16699, _16682, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16716 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16208 = vec4(_16633.xyz, _16716.w);
        }
        if (STAGES > 3)
        {
            int _16779 = S3_COLOR_ARG1 & 15;
            vec4 _16776;
            if (_16779 == 0)
            {
                _16776 = _16164;
            }
            else
            {
                if (_16779 == 2)
                {
                    _16776 = _5510;
                }
                else
                {
                    if (_16779 == 3)
                    {
                        _16776 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16776 = _16208;
                    }
                }
            }
            int _16796 = S3_COLOR_ARG2 & 15;
            vec4 _16793;
            if (_16796 == 0)
            {
                _16793 = _16164;
            }
            else
            {
                if (_16796 == 2)
                {
                    _16793 = _5510;
                }
                else
                {
                    if (_16796 == 3)
                    {
                        _16793 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16793 = _16208;
                    }
                }
            }
            vec4 _16810;
            if (S3_COLOR_OP == 2)
            {
                _16810 = _16776;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16810 = _16793;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16810 = _16776 * _16793;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16810 = (_16776 * _16793) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16810 = _16776 + _16793;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16810 = mix(_16793, _16776, vec4(_5510.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16810 = mix(_16793, _16776, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16810 = mix(_16793, _16776, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16810 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16862 = S3_ALPHA_ARG1 & 15;
            vec4 _16859;
            if (_16862 == 0)
            {
                _16859 = _16164;
            }
            else
            {
                if (_16862 == 2)
                {
                    _16859 = _5510;
                }
                else
                {
                    if (_16862 == 3)
                    {
                        _16859 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16859 = _16208;
                    }
                }
            }
            int _16879 = S3_ALPHA_ARG2 & 15;
            vec4 _16876;
            if (_16879 == 0)
            {
                _16876 = _16164;
            }
            else
            {
                if (_16879 == 2)
                {
                    _16876 = _5510;
                }
                else
                {
                    if (_16879 == 3)
                    {
                        _16876 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16876 = _16208;
                    }
                }
            }
            vec4 _16893;
            if (S3_ALPHA_OP == 2)
            {
                _16893 = _16859;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16893 = _16876;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16893 = _16859 * _16876;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16893 = (_16859 * _16876) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16893 = _16859 + _16876;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16893 = mix(_16876, _16859, vec4(_5510.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16893 = mix(_16876, _16859, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16893 = mix(_16876, _16859, vec4(_16208.w));
                                        }
                                        else
                                        {
                                            _16893 = _16208;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16208 = vec4(_16810.xyz, _16893.w);
        }
        _20311 = _16208;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20309.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20318 = _20309;
    vec4 _20319 = _20310;
    vec4 _20320 = _20311;
    vec3 _20321 = _20312;
    vec4 _16943;
    do
    {
        float _17103;
        if (vView.w != 0.0)
        {
            _17103 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17103 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17128 = clamp(_20318.xyz, vec3(0.0), vec3(1.0));
            vec3 _16966 = _17128 * clamp(_20318.w, 0.0, 1.0);
            vec3 _17134 = abs(_16966);
            vec3 _17136 = _17134 * vec3(0.077399380505084991455078125);
            vec3 _17141 = pow((_17134 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17129;
            if (_17134.x <= 0.040449999272823333740234375)
            {
                _17129 = _17136.x;
            }
            else
            {
                _17129 = _17141.x;
            }
            float _17130;
            if (_17134.y <= 0.040449999272823333740234375)
            {
                _17130 = _17136.y;
            }
            else
            {
                _17130 = _17141.y;
            }
            float _17131;
            if (_17134.z <= 0.040449999272823333740234375)
            {
                _17131 = _17136.z;
            }
            else
            {
                _17131 = _17141.z;
            }
            vec3 _17176 = abs(_17128);
            vec3 _17178 = _17176 * vec3(0.077399380505084991455078125);
            vec3 _17183 = pow((_17176 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17171;
            if (_17176.x <= 0.040449999272823333740234375)
            {
                _17171 = _17178.x;
            }
            else
            {
                _17171 = _17183.x;
            }
            float _17172;
            if (_17176.y <= 0.040449999272823333740234375)
            {
                _17172 = _17178.y;
            }
            else
            {
                _17172 = _17183.y;
            }
            float _17173;
            if (_17176.z <= 0.040449999272823333740234375)
            {
                _17173 = _17178.z;
            }
            else
            {
                _17173 = _17183.z;
            }
            _16943 = vec4(min((vec3(ivec3(sign(_16966))) * vec3(_17129, _17130, _17131)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17128))) * vec3(_17171, _17172, _17173)) * _17103, 1.0);
            break;
        }
        vec3 _17215 = clamp(_20318.xyz, vec3(0.0), vec3(1.0));
        vec3 _17221 = abs(_17215);
        vec3 _17223 = _17221 * vec3(0.077399380505084991455078125);
        vec3 _17228 = pow((_17221 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17216;
        if (_17221.x <= 0.040449999272823333740234375)
        {
            _17216 = _17223.x;
        }
        else
        {
            _17216 = _17228.x;
        }
        float _17217;
        if (_17221.y <= 0.040449999272823333740234375)
        {
            _17217 = _17223.y;
        }
        else
        {
            _17217 = _17228.y;
        }
        float _17218;
        if (_17221.z <= 0.040449999272823333740234375)
        {
            _17218 = _17223.z;
        }
        else
        {
            _17218 = _17228.z;
        }
        vec3 _17257 = vec3(ivec3(sign(_17215))) * vec3(_17216, _17217, _17218);
        vec3 _16944;
        vec3 _16945;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17260 = clamp(_20319.xyz, vec3(0.0), vec3(1.0));
            vec3 _17266 = abs(_17260);
            vec3 _17268 = _17266 * vec3(0.077399380505084991455078125);
            vec3 _17273 = pow((_17266 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17261;
            if (_17266.x <= 0.040449999272823333740234375)
            {
                _17261 = _17268.x;
            }
            else
            {
                _17261 = _17273.x;
            }
            float _17262;
            if (_17266.y <= 0.040449999272823333740234375)
            {
                _17262 = _17268.y;
            }
            else
            {
                _17262 = _17273.y;
            }
            float _17263;
            if (_17266.z <= 0.040449999272823333740234375)
            {
                _17263 = _17268.z;
            }
            else
            {
                _17263 = _17273.z;
            }
            vec3 _17302 = vec3(ivec3(sign(_17260))) * vec3(_17261, _17262, _17263);
            vec3 _16995 = normalize(-vView.xyz);
            float _16999 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16946 = vec3(0.0);
            vec3 _16947 = vec3(0.0);
            float _16948 = 1.0;
            int _16949 = 0;
            vec3 _17305 = clamp(_20320.xyz, vec3(0.0), vec3(1.0));
            vec3 _17311 = abs(_17305);
            vec3 _17313 = _17311 * vec3(0.077399380505084991455078125);
            vec3 _17318 = pow((_17311 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17306;
            if (_17311.x <= 0.040449999272823333740234375)
            {
                _17306 = _17313.x;
            }
            else
            {
                _17306 = _17318.x;
            }
            float _17307;
            if (_17311.y <= 0.040449999272823333740234375)
            {
                _17307 = _17313.y;
            }
            else
            {
                _17307 = _17318.y;
            }
            float _17308;
            if (_17311.z <= 0.040449999272823333740234375)
            {
                _17308 = _17313.z;
            }
            else
            {
                _17308 = _17318.z;
            }
            vec3 _17347 = vec3(ivec3(sign(_17305))) * vec3(_17306, _17307, _17308);
            float _16950;
            float _17363;
            bool _17367;
            float _17368;
            float _17518;
            bool _17519;
            float _17548;
            bool _17561;
            bool _17563;
            float _17564;
            float _17656;
            bool _17675;
            int _17676;
            float _17677;
            float _17762;
            bool _17763;
            float _17807;
            bool _17808;
            float _17837;
            bool _17878;
            int _17879;
            float _17880;
            float _17965;
            bool _17966;
            float _18010;
            bool _18011;
            float _18040;
            float _18082;
            float _18099;
            bool _18100;
            float _18200;
            float _18222;
            float _18244;
            float _18266;
            float _18288;
            vec4 _18309;
            vec4 _18310;
            vec4 _18311;
            vec4 _18312;
            float _18511;
            float _18585;
            float _18607;
            float _18629;
            float _18646;
            bool _18647;
            float _18747;
            float _18769;
            float _18791;
            float _18813;
            float _18835;
            vec4 _18856;
            vec4 _18857;
            vec4 _18858;
            vec4 _18859;
            float _19058;
            float _19132;
            float _19154;
            float _19176;
            float _19177;
            vec3 _19178;
            vec2 _19451;
            float _19452;
            int _19453;
            float _19454;
            float _19455;
            vec2 _19478;
            float _19479;
            int _19480;
            float _19481;
            float _19482;
            vec4 _20331;
            float _20332;
            float _20333;
            vec4 _20352;
            float _20353;
            float _20354;
            for (;;)
            {
                if (!(_16949 < 10))
                {
                    break;
                }
                if (_16949 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16949].shadow.x > 0.5)
                {
                    do
                    {
                        int _17376 = int(SceneLights_1.gObjectLights.data[_16949].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16949].shadow.y <= 0.0)
                        {
                            _17363 = 1.0;
                            break;
                        }
                        float _17366 = 0.0;
                        if (_17376 == 16)
                        {
                            _17560 = false;
                            do
                            {
                                int _17572 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17366 = 0.0;
                                int _17562 = 0;
                                for (;;)
                                {
                                    bool _17580_ladder_break = false;
                                    do
                                    {
                                        if (!(_17562 < 4))
                                        {
                                            _17580_ladder_break = true;
                                            break;
                                        }
                                        if (_17562 >= _17572)
                                        {
                                            _17580_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17656 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17562].xyz);
                                        }
                                        else
                                        {
                                            _17656 = vView.z;
                                        }
                                        if (_17656 > DeferredShadows_1.gCascadeSplit[_17562])
                                        {
                                            _17563 = true;
                                        }
                                        else
                                        {
                                            int _17684 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17763 = true;
                                                }
                                                else
                                                {
                                                    _17763 = DeferredShadows_1.gCascadeTexel[_17562] <= 0.0;
                                                }
                                                if (_17763)
                                                {
                                                    _17762 = 1.0;
                                                    break;
                                                }
                                                _17762 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17562]);
                                                break;
                                            } while(false);
                                            if (_17684 >= 3)
                                            {
                                                _17675 = _17684 <= 5;
                                            }
                                            else
                                            {
                                                _17675 = false;
                                            }
                                            if (_17675)
                                            {
                                                _17676 = clamp(int(floor((((float(3 + (2 * (_17684 - 3))) * _17762) - 1.0) * 0.5) + 0.5)), 1, _17684 + (-2)) + 2;
                                                _17677 = 1.0;
                                            }
                                            else
                                            {
                                                _17676 = _17684;
                                                _17677 = _17762;
                                            }
                                            do
                                            {
                                                if (_17676 == 1)
                                                {
                                                    _17807 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17676 == 2)
                                                {
                                                    _17808 = true;
                                                }
                                                else
                                                {
                                                    _17808 = _17676 == 6;
                                                }
                                                if (_17808)
                                                {
                                                    _17807 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17676 >= 3)
                                                {
                                                    _17808 = _17676 <= 5;
                                                }
                                                else
                                                {
                                                    _17808 = false;
                                                }
                                                if (_17808)
                                                {
                                                    _17807 = float(_17676 - 3) + 1.5;
                                                    break;
                                                }
                                                _17807 = 0.0;
                                                break;
                                            } while(false);
                                            float _17700 = _17677;
                                            float _17701 = _17807 * _17700;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17837 = max(1.0, _17701);
                                            }
                                            else
                                            {
                                                _17837 = 1.0;
                                            }
                                            vec3 _17709 = vView.xyz + (_5418 * ((SceneLights_1.gObjectLights.data[_16949].shadow.z * _17837) * DeferredShadows_1.gCascadeTexel[_17562]));
                                            int _17851 = _17562 * 4;
                                            vec3 _17877 = (((DeferredShadows_1.gCascadeMatrix.data[_17851].xyz * _17709.x) + (DeferredShadows_1.gCascadeMatrix.data[_17851 + 1].xyz * _17709.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17851 + 2].xyz * _17709.z)) + DeferredShadows_1.gCascadeMatrix.data[_17851 + 3].xyz;
                                            float _17715 = (_17701 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17716 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17718 = 1.0 - _17716;
                                            float _17721 = _17877.z;
                                            _20331 = vec4(_17716, _17716, _17718, _17718);
                                            _20332 = float(_17562);
                                            _20333 = _17721;
                                            _19451 = _17877.xy;
                                            _19452 = DeferredShadows_1.gCascadeParams.z * _17677;
                                            _19453 = _17676;
                                            _19454 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17721 >= 1.0)
                                            {
                                                _17677 = 1.0;
                                            }
                                            else
                                            {
                                                _17677 = -1.0;
                                            }
                                            _19455 = _17677;
                                            float _17739 = _17877.x;
                                            if (_17739 < _17715)
                                            {
                                                _17675 = true;
                                            }
                                            else
                                            {
                                                _17675 = _17877.y < _17715;
                                            }
                                            if (_17675)
                                            {
                                                _17675 = true;
                                            }
                                            else
                                            {
                                                _17675 = _17739 > (1.0 - _17715);
                                            }
                                            if (_17675)
                                            {
                                                _17675 = true;
                                            }
                                            else
                                            {
                                                _17675 = _17877.y > (1.0 - _17715);
                                            }
                                            _17563 = !(!_17675);
                                        }
                                        if (_17563)
                                        {
                                            break;
                                        }
                                        _20352 = _20331;
                                        _20353 = _20332;
                                        _20354 = _20333;
                                        _19478 = _19451;
                                        _19479 = _19452;
                                        _19480 = _19453;
                                        _19481 = _19454;
                                        _19482 = _19455;
                                        if (_17562 > 0)
                                        {
                                            _17564 = DeferredShadows_1.gCascadeSplit[_17562 - 1];
                                        }
                                        else
                                        {
                                            _17564 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17621 = (DeferredShadows_1.gCascadeSplit[_17562] - _17564) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17621 > 0.0)
                                        {
                                            _17564 = clamp((_17656 - (DeferredShadows_1.gCascadeSplit[_17562] - _17621)) / _17621, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17564 = 0.0;
                                        }
                                        _17366 = _17564;
                                        if (_17564 > 0.0)
                                        {
                                            if ((_17562 + 1) >= _17572)
                                            {
                                                _19482 = 1.0;
                                            }
                                            else
                                            {
                                                int _17638 = _17562 + 1;
                                                int _17887 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17966 = true;
                                                    }
                                                    else
                                                    {
                                                        _17966 = DeferredShadows_1.gCascadeTexel[_17638] <= 0.0;
                                                    }
                                                    if (_17966)
                                                    {
                                                        _17965 = 1.0;
                                                        break;
                                                    }
                                                    _17965 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17638]);
                                                    break;
                                                } while(false);
                                                if (_17887 >= 3)
                                                {
                                                    _17878 = _17887 <= 5;
                                                }
                                                else
                                                {
                                                    _17878 = false;
                                                }
                                                if (_17878)
                                                {
                                                    _17879 = clamp(int(floor((((float(3 + (2 * (_17887 - 3))) * _17965) - 1.0) * 0.5) + 0.5)), 1, _17887 + (-2)) + 2;
                                                    _17880 = 1.0;
                                                }
                                                else
                                                {
                                                    _17879 = _17887;
                                                    _17880 = _17965;
                                                }
                                                do
                                                {
                                                    if (_17879 == 1)
                                                    {
                                                        _18010 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17879 == 2)
                                                    {
                                                        _18011 = true;
                                                    }
                                                    else
                                                    {
                                                        _18011 = _17879 == 6;
                                                    }
                                                    if (_18011)
                                                    {
                                                        _18010 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17879 >= 3)
                                                    {
                                                        _18011 = _17879 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _18011 = false;
                                                    }
                                                    if (_18011)
                                                    {
                                                        _18010 = float(_17879 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _18010 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17903 = _17880;
                                                float _17904 = _18010 * _17903;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _18040 = max(1.0, _17904);
                                                }
                                                else
                                                {
                                                    _18040 = 1.0;
                                                }
                                                vec3 _17912 = vView.xyz + (_5418 * ((SceneLights_1.gObjectLights.data[_16949].shadow.z * _18040) * DeferredShadows_1.gCascadeTexel[_17638]));
                                                int _18054 = _17638 * 4;
                                                vec3 _18080 = (((DeferredShadows_1.gCascadeMatrix.data[_18054].xyz * _17912.x) + (DeferredShadows_1.gCascadeMatrix.data[_18054 + 1].xyz * _17912.y)) + (DeferredShadows_1.gCascadeMatrix.data[_18054 + 2].xyz * _17912.z)) + DeferredShadows_1.gCascadeMatrix.data[_18054 + 3].xyz;
                                                float _17918 = (_17904 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17919 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17921 = 1.0 - _17919;
                                                float _17924 = _18080.z;
                                                _20352 = vec4(_17919, _17919, _17921, _17921);
                                                _20353 = float(_17638);
                                                _20354 = _17924;
                                                _19478 = _18080.xy;
                                                _19479 = DeferredShadows_1.gCascadeParams.z * _17880;
                                                _19480 = _17879;
                                                _19481 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17924 >= 1.0)
                                                {
                                                    _17880 = 1.0;
                                                }
                                                else
                                                {
                                                    _17880 = -1.0;
                                                }
                                                _19482 = _17880;
                                                float _17942 = _18080.x;
                                                if (_17942 < _17918)
                                                {
                                                    _17878 = true;
                                                }
                                                else
                                                {
                                                    _17878 = _18080.y < _17918;
                                                }
                                                if (_17878)
                                                {
                                                    _17878 = true;
                                                }
                                                else
                                                {
                                                    _17878 = _17942 > (1.0 - _17918);
                                                }
                                                if (_17878)
                                                {
                                                    _17878 = true;
                                                }
                                                else
                                                {
                                                    _17878 = _18080.y > (1.0 - _17918);
                                                }
                                                if (!(!_17878))
                                                {
                                                    _17366 = 0.0;
                                                }
                                            }
                                        }
                                        _17560 = true;
                                        _17561 = true;
                                        _17580_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17580_ladder_break)
                                    {
                                        break;
                                    }
                                    _17562++;
                                    continue;
                                }
                                if (_17560)
                                {
                                    break;
                                }
                                _17560 = true;
                                _17561 = false;
                                break;
                            } while(false);
                            if (!_17561)
                            {
                                _17363 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17376 < 0)
                            {
                                _17367 = true;
                            }
                            else
                            {
                                _17367 = _17376 >= 16;
                            }
                            if (_17367)
                            {
                                _17363 = 1.0;
                                break;
                            }
                            int _17395 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17395 == 1)
                                {
                                    _17518 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17395 == 2)
                                {
                                    _17519 = true;
                                }
                                else
                                {
                                    _17519 = _17395 == 6;
                                }
                                if (_17519)
                                {
                                    _17518 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17395 >= 3)
                                {
                                    _17519 = _17395 <= 5;
                                }
                                else
                                {
                                    _17519 = false;
                                }
                                if (_17519)
                                {
                                    _17518 = float(_17395 - 3) + 1.5;
                                    break;
                                }
                                _17518 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17548 = max(1.0, _17518);
                            }
                            else
                            {
                                _17548 = 1.0;
                            }
                            vec3 _17408 = vView.xyz + (_5418 * ((SceneLights_1.gObjectLights.data[_16949].shadow.z * _17548) * length(SceneLights_1.gObjectLights.data[_16949].position.xyz - vView.xyz)));
                            int _17409 = _17376 * 4;
                            vec4 _17431 = (((DeferredShadows_1.gShadowMatrix.data[_17409] * _17408.x) + (DeferredShadows_1.gShadowMatrix.data[_17409 + 1] * _17408.y)) + (DeferredShadows_1.gShadowMatrix.data[_17409 + 2] * _17408.z)) + DeferredShadows_1.gShadowMatrix.data[_17409 + 3];
                            float _17432 = _17431.w;
                            if (_17432 <= 0.0)
                            {
                                _17363 = 1.0;
                                break;
                            }
                            vec3 _17438 = _17431.xyz / vec3(_17432);
                            float _17443 = _17438.z;
                            if (_17443 >= 1.0)
                            {
                                _17367 = true;
                            }
                            else
                            {
                                _17367 = _17438.x < DeferredShadows_1.gShadowRect.data[_17376].x;
                            }
                            if (_17367)
                            {
                                _17367 = true;
                            }
                            else
                            {
                                _17367 = _17438.y < DeferredShadows_1.gShadowRect.data[_17376].y;
                            }
                            if (_17367)
                            {
                                _17367 = true;
                            }
                            else
                            {
                                _17367 = _17438.x > DeferredShadows_1.gShadowRect.data[_17376].z;
                            }
                            if (_17367)
                            {
                                _17367 = true;
                            }
                            else
                            {
                                _17367 = _17438.y > DeferredShadows_1.gShadowRect.data[_17376].w;
                            }
                            if (_17367)
                            {
                                _17363 = 1.0;
                                break;
                            }
                            float _17477 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17485 = vec4(DeferredShadows_1.gShadowRect.data[_17376].xy + vec2(_17477), DeferredShadows_1.gShadowRect.data[_17376].zw - vec2(_17477));
                            _20331 = _17485;
                            _20332 = -1.0;
                            _20333 = _17443;
                            vec2 _17488 = _17438.xy;
                            _19451 = _17488;
                            _19452 = DeferredShadows_1.gShadowParams.x;
                            _19453 = _17395;
                            _19454 = DeferredShadows_1.gShadowParams.z;
                            _19455 = -1.0;
                            _20352 = _17485;
                            _20353 = -1.0;
                            _20354 = _17443;
                            _19478 = _17488;
                            _19479 = DeferredShadows_1.gShadowParams.x;
                            _19480 = _17395;
                            _19481 = DeferredShadows_1.gShadowParams.z;
                            _19482 = -1.0;
                        }
                        do
                        {
                            if (_19455 >= 0.0)
                            {
                                _18082 = _19455;
                                break;
                            }
                            do
                            {
                                if (_19453 == 1)
                                {
                                    float _18109 = _19454 * _19452;
                                    float _18110 = _18109 * 0.5;
                                    float _18111 = _18109 * (-0.5);
                                    do
                                    {
                                        vec2 _18207 = clamp(_19451 + vec2(_18111), _20331.xy, _20331.zw);
                                        if (_20332 < 0.0)
                                        {
                                            _18200 = texture(tex8, vec3(_18207, _20333));
                                            break;
                                        }
                                        _18200 = texture(tex9, vec4(vec3(_18207, _20332), _20333));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18229 = clamp(_19451 + vec2(_18110, _18111), _20331.xy, _20331.zw);
                                        if (_20332 < 0.0)
                                        {
                                            _18222 = texture(tex8, vec3(_18229, _20333));
                                            break;
                                        }
                                        _18222 = texture(tex9, vec4(vec3(_18229, _20332), _20333));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18251 = clamp(_19451 + vec2(_18111, _18110), _20331.xy, _20331.zw);
                                        if (_20332 < 0.0)
                                        {
                                            _18244 = texture(tex8, vec3(_18251, _20333));
                                            break;
                                        }
                                        _18244 = texture(tex9, vec4(vec3(_18251, _20332), _20333));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18273 = clamp(_19451 + vec2(_18110), _20331.xy, _20331.zw);
                                        if (_20332 < 0.0)
                                        {
                                            _18266 = texture(tex8, vec3(_18273, _20333));
                                            break;
                                        }
                                        _18266 = texture(tex9, vec4(vec3(_18273, _20332), _20333));
                                        break;
                                    } while(false);
                                    _18099 = (((_18200 + _18222) + _18244) + _18266) * 0.25;
                                    break;
                                }
                                if (_19453 == 2)
                                {
                                    int _18101 = -1;
                                    float _18102 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18101 <= 1))
                                        {
                                            break;
                                        }
                                        int _18103 = -1;
                                        for (;;)
                                        {
                                            if (!(_18103 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18295 = clamp(_19451 + (vec2(float(_18103), float(_18101)) * (_19454 * _19452)), _20331.xy, _20331.zw);
                                                if (_20332 < 0.0)
                                                {
                                                    _18288 = texture(tex8, vec3(_18295, _20333));
                                                    break;
                                                }
                                                _18288 = texture(tex9, vec4(vec3(_18295, _20332), _20333));
                                                break;
                                            } while(false);
                                            _18103++;
                                            _18102 += _18288;
                                            continue;
                                        }
                                        _18101++;
                                        continue;
                                    }
                                    _18099 = _18102 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19453 >= 3)
                                {
                                    _18100 = _19453 <= 5;
                                }
                                else
                                {
                                    _18100 = false;
                                }
                                if (_18100)
                                {
                                    int _18182 = 3 + (2 * (_19453 - 3));
                                    vec2 _18321 = (_19451 / vec2(_19452)) + vec2(0.5);
                                    vec2 _18322 = floor(_18321);
                                    vec2 _18323 = _18321 - _18322;
                                    vec2 _18326 = (_18322 - vec2(0.5)) * _19452;
                                    float _18327 = _18323.x;
                                    if (_18182 == 3)
                                    {
                                        float _18442 = 2.0 * _18327;
                                        float _18443 = 3.0 - _18442;
                                        float _18444 = 1.0 + _18442;
                                        _18309 = vec4(_18443, _18444, 0.0, 0.0);
                                        _18310 = vec4(((2.0 - _18327) / _18443) - 1.0, (_18327 / _18444) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18182 == 5)
                                        {
                                            float _18427 = 3.0 * _18327;
                                            float _18428 = 4.0 - _18427;
                                            float _18429 = 1.0 + _18427;
                                            _18309 = vec4(_18428, 7.0, _18429, 0.0);
                                            _18310 = vec4(((3.0 - (2.0 * _18327)) / _18428) - 2.0, (3.0 + _18327) * 0.14285714924335479736328125, (_18327 / _18429) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18401 = 5.0 * _18327;
                                            float _18402 = _18401 - 6.0;
                                            float _18403 = 11.0 * _18327;
                                            float _18404 = _18403 - 28.0;
                                            float _18406 = (-17.0) - _18403;
                                            float _18408 = (-1.0) - _18401;
                                            _18309 = vec4(_18402, _18404, _18406, _18408);
                                            float _18410 = 4.0 * _18327;
                                            _18310 = vec4(((_18410 - 5.0) / _18402) - 3.0, ((_18410 - 16.0) / _18404) - 1.0, (((-5.0) - (7.0 * _18327)) / _18406) + 1.0, ((-_18327) / _18408) + 3.0);
                                        }
                                    }
                                    float _18329 = _18323.y;
                                    if (_18182 == 3)
                                    {
                                        float _18499 = 2.0 * _18329;
                                        float _18500 = 3.0 - _18499;
                                        float _18501 = 1.0 + _18499;
                                        _18311 = vec4(_18500, _18501, 0.0, 0.0);
                                        _18312 = vec4(((2.0 - _18329) / _18500) - 1.0, (_18329 / _18501) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18182 == 5)
                                        {
                                            float _18484 = 3.0 * _18329;
                                            float _18485 = 4.0 - _18484;
                                            float _18486 = 1.0 + _18484;
                                            _18311 = vec4(_18485, 7.0, _18486, 0.0);
                                            _18312 = vec4(((3.0 - (2.0 * _18329)) / _18485) - 2.0, (3.0 + _18329) * 0.14285714924335479736328125, (_18329 / _18486) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18458 = 5.0 * _18329;
                                            float _18459 = _18458 - 6.0;
                                            float _18460 = 11.0 * _18329;
                                            float _18461 = _18460 - 28.0;
                                            float _18463 = (-17.0) - _18460;
                                            float _18465 = (-1.0) - _18458;
                                            _18311 = vec4(_18459, _18461, _18463, _18465);
                                            float _18467 = 4.0 * _18329;
                                            _18312 = vec4(((_18467 - 5.0) / _18459) - 3.0, ((_18467 - 16.0) / _18461) - 1.0, (((-5.0) - (7.0 * _18329)) / _18463) + 1.0, ((-_18329) / _18465) + 3.0);
                                        }
                                    }
                                    int _18332 = (_18182 / 2) + 1;
                                    int _18313 = 0;
                                    float _18314 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18313 < 4))
                                        {
                                            break;
                                        }
                                        if (_18313 >= _18332)
                                        {
                                            break;
                                        }
                                        int _18315 = 0;
                                        for (;;)
                                        {
                                            if (!(_18315 < 4))
                                            {
                                                break;
                                            }
                                            if (_18315 >= _18332)
                                            {
                                                break;
                                            }
                                            int _18357 = _18315;
                                            do
                                            {
                                                vec2 _18518 = clamp(_18326 + (vec2(_18310[_18357], _18312[_18313]) * _19452), _20331.xy, _20331.zw);
                                                if (_20332 < 0.0)
                                                {
                                                    _18511 = texture(tex8, vec3(_18518, _20333));
                                                    break;
                                                }
                                                _18511 = texture(tex9, vec4(vec3(_18518, _20332), _20333));
                                                break;
                                            } while(false);
                                            _18315++;
                                            _18314 += ((_18309[_18357] * _18311[_18313]) * _18511);
                                            continue;
                                        }
                                        _18313++;
                                        continue;
                                    }
                                    _18099 = _18314 / (dot(_18309, vec4(1.0)) * dot(_18311, vec4(1.0)));
                                    break;
                                }
                                if (_19453 == 6)
                                {
                                    int _18192 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18193 = _19454 * _19452;
                                    float _18537 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18532 = 0;
                                    float _18533 = 0.0;
                                    float _18538 = float(_18192);
                                    for (;;)
                                    {
                                        if (!(_18532 < 32))
                                        {
                                            break;
                                        }
                                        if (_18532 >= _18192)
                                        {
                                            break;
                                        }
                                        float _18559 = (float(_18532) * 2.3999631404876708984375) + _18537;
                                        do
                                        {
                                            vec2 _18592 = clamp(_19451 + (vec2(cos(_18559), sin(_18559)) * (sqrt((float(_18532) + 0.5) / _18538) * _18193)), _20331.xy, _20331.zw);
                                            if (_20332 < 0.0)
                                            {
                                                _18585 = texture(tex8, vec3(_18592, _20333));
                                                break;
                                            }
                                            _18585 = texture(tex9, vec4(vec3(_18592, _20332), _20333));
                                            break;
                                        } while(false);
                                        _18532++;
                                        _18533 += _18585;
                                        continue;
                                    }
                                    _18099 = _18533 / _18538;
                                    break;
                                }
                                do
                                {
                                    vec2 _18614 = clamp(_19451, _20331.xy, _20331.zw);
                                    if (_20332 < 0.0)
                                    {
                                        _18607 = texture(tex8, vec3(_18614, _20333));
                                        break;
                                    }
                                    _18607 = texture(tex9, vec4(vec3(_18614, _20332), _20333));
                                    break;
                                } while(false);
                                _18099 = _18607;
                                break;
                            } while(false);
                            _18082 = _18099;
                            break;
                        } while(false);
                        if (_17366 > 0.0)
                        {
                            do
                            {
                                if (_19482 >= 0.0)
                                {
                                    _18629 = _19482;
                                    break;
                                }
                                do
                                {
                                    if (_19480 == 1)
                                    {
                                        float _18656 = _19481 * _19479;
                                        float _18657 = _18656 * 0.5;
                                        float _18658 = _18656 * (-0.5);
                                        do
                                        {
                                            vec2 _18754 = clamp(_19478 + vec2(_18658), _20352.xy, _20352.zw);
                                            if (_20353 < 0.0)
                                            {
                                                _18747 = texture(tex8, vec3(_18754, _20354));
                                                break;
                                            }
                                            _18747 = texture(tex9, vec4(vec3(_18754, _20353), _20354));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18776 = clamp(_19478 + vec2(_18657, _18658), _20352.xy, _20352.zw);
                                            if (_20353 < 0.0)
                                            {
                                                _18769 = texture(tex8, vec3(_18776, _20354));
                                                break;
                                            }
                                            _18769 = texture(tex9, vec4(vec3(_18776, _20353), _20354));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18798 = clamp(_19478 + vec2(_18658, _18657), _20352.xy, _20352.zw);
                                            if (_20353 < 0.0)
                                            {
                                                _18791 = texture(tex8, vec3(_18798, _20354));
                                                break;
                                            }
                                            _18791 = texture(tex9, vec4(vec3(_18798, _20353), _20354));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18820 = clamp(_19478 + vec2(_18657), _20352.xy, _20352.zw);
                                            if (_20353 < 0.0)
                                            {
                                                _18813 = texture(tex8, vec3(_18820, _20354));
                                                break;
                                            }
                                            _18813 = texture(tex9, vec4(vec3(_18820, _20353), _20354));
                                            break;
                                        } while(false);
                                        _18646 = (((_18747 + _18769) + _18791) + _18813) * 0.25;
                                        break;
                                    }
                                    if (_19480 == 2)
                                    {
                                        int _18648 = -1;
                                        float _18649 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18648 <= 1))
                                            {
                                                break;
                                            }
                                            int _18650 = -1;
                                            for (;;)
                                            {
                                                if (!(_18650 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18842 = clamp(_19478 + (vec2(float(_18650), float(_18648)) * (_19481 * _19479)), _20352.xy, _20352.zw);
                                                    if (_20353 < 0.0)
                                                    {
                                                        _18835 = texture(tex8, vec3(_18842, _20354));
                                                        break;
                                                    }
                                                    _18835 = texture(tex9, vec4(vec3(_18842, _20353), _20354));
                                                    break;
                                                } while(false);
                                                _18650++;
                                                _18649 += _18835;
                                                continue;
                                            }
                                            _18648++;
                                            continue;
                                        }
                                        _18646 = _18649 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19480 >= 3)
                                    {
                                        _18647 = _19480 <= 5;
                                    }
                                    else
                                    {
                                        _18647 = false;
                                    }
                                    if (_18647)
                                    {
                                        int _18729 = 3 + (2 * (_19480 - 3));
                                        vec2 _18868 = (_19478 / vec2(_19479)) + vec2(0.5);
                                        vec2 _18869 = floor(_18868);
                                        vec2 _18870 = _18868 - _18869;
                                        vec2 _18873 = (_18869 - vec2(0.5)) * _19479;
                                        float _18874 = _18870.x;
                                        if (_18729 == 3)
                                        {
                                            float _18989 = 2.0 * _18874;
                                            float _18990 = 3.0 - _18989;
                                            float _18991 = 1.0 + _18989;
                                            _18856 = vec4(_18990, _18991, 0.0, 0.0);
                                            _18857 = vec4(((2.0 - _18874) / _18990) - 1.0, (_18874 / _18991) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18729 == 5)
                                            {
                                                float _18974 = 3.0 * _18874;
                                                float _18975 = 4.0 - _18974;
                                                float _18976 = 1.0 + _18974;
                                                _18856 = vec4(_18975, 7.0, _18976, 0.0);
                                                _18857 = vec4(((3.0 - (2.0 * _18874)) / _18975) - 2.0, (3.0 + _18874) * 0.14285714924335479736328125, (_18874 / _18976) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18948 = 5.0 * _18874;
                                                float _18949 = _18948 - 6.0;
                                                float _18950 = 11.0 * _18874;
                                                float _18951 = _18950 - 28.0;
                                                float _18953 = (-17.0) - _18950;
                                                float _18955 = (-1.0) - _18948;
                                                _18856 = vec4(_18949, _18951, _18953, _18955);
                                                float _18957 = 4.0 * _18874;
                                                _18857 = vec4(((_18957 - 5.0) / _18949) - 3.0, ((_18957 - 16.0) / _18951) - 1.0, (((-5.0) - (7.0 * _18874)) / _18953) + 1.0, ((-_18874) / _18955) + 3.0);
                                            }
                                        }
                                        float _18876 = _18870.y;
                                        if (_18729 == 3)
                                        {
                                            float _19046 = 2.0 * _18876;
                                            float _19047 = 3.0 - _19046;
                                            float _19048 = 1.0 + _19046;
                                            _18858 = vec4(_19047, _19048, 0.0, 0.0);
                                            _18859 = vec4(((2.0 - _18876) / _19047) - 1.0, (_18876 / _19048) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18729 == 5)
                                            {
                                                float _19031 = 3.0 * _18876;
                                                float _19032 = 4.0 - _19031;
                                                float _19033 = 1.0 + _19031;
                                                _18858 = vec4(_19032, 7.0, _19033, 0.0);
                                                _18859 = vec4(((3.0 - (2.0 * _18876)) / _19032) - 2.0, (3.0 + _18876) * 0.14285714924335479736328125, (_18876 / _19033) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _19005 = 5.0 * _18876;
                                                float _19006 = _19005 - 6.0;
                                                float _19007 = 11.0 * _18876;
                                                float _19008 = _19007 - 28.0;
                                                float _19010 = (-17.0) - _19007;
                                                float _19012 = (-1.0) - _19005;
                                                _18858 = vec4(_19006, _19008, _19010, _19012);
                                                float _19014 = 4.0 * _18876;
                                                _18859 = vec4(((_19014 - 5.0) / _19006) - 3.0, ((_19014 - 16.0) / _19008) - 1.0, (((-5.0) - (7.0 * _18876)) / _19010) + 1.0, ((-_18876) / _19012) + 3.0);
                                            }
                                        }
                                        int _18879 = (_18729 / 2) + 1;
                                        int _18860 = 0;
                                        float _18861 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18860 < 4))
                                            {
                                                break;
                                            }
                                            if (_18860 >= _18879)
                                            {
                                                break;
                                            }
                                            int _18862 = 0;
                                            for (;;)
                                            {
                                                if (!(_18862 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18862 >= _18879)
                                                {
                                                    break;
                                                }
                                                int _18904 = _18862;
                                                do
                                                {
                                                    vec2 _19065 = clamp(_18873 + (vec2(_18857[_18904], _18859[_18860]) * _19479), _20352.xy, _20352.zw);
                                                    if (_20353 < 0.0)
                                                    {
                                                        _19058 = texture(tex8, vec3(_19065, _20354));
                                                        break;
                                                    }
                                                    _19058 = texture(tex9, vec4(vec3(_19065, _20353), _20354));
                                                    break;
                                                } while(false);
                                                _18862++;
                                                _18861 += ((_18856[_18904] * _18858[_18860]) * _19058);
                                                continue;
                                            }
                                            _18860++;
                                            continue;
                                        }
                                        _18646 = _18861 / (dot(_18856, vec4(1.0)) * dot(_18858, vec4(1.0)));
                                        break;
                                    }
                                    if (_19480 == 6)
                                    {
                                        int _18739 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18740 = _19481 * _19479;
                                        float _19084 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19079 = 0;
                                        float _19080 = 0.0;
                                        float _19085 = float(_18739);
                                        for (;;)
                                        {
                                            if (!(_19079 < 32))
                                            {
                                                break;
                                            }
                                            if (_19079 >= _18739)
                                            {
                                                break;
                                            }
                                            float _19106 = (float(_19079) * 2.3999631404876708984375) + _19084;
                                            do
                                            {
                                                vec2 _19139 = clamp(_19478 + (vec2(cos(_19106), sin(_19106)) * (sqrt((float(_19079) + 0.5) / _19085) * _18740)), _20352.xy, _20352.zw);
                                                if (_20353 < 0.0)
                                                {
                                                    _19132 = texture(tex8, vec3(_19139, _20354));
                                                    break;
                                                }
                                                _19132 = texture(tex9, vec4(vec3(_19139, _20353), _20354));
                                                break;
                                            } while(false);
                                            _19079++;
                                            _19080 += _19132;
                                            continue;
                                        }
                                        _18646 = _19080 / _19085;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19161 = clamp(_19478, _20352.xy, _20352.zw);
                                        if (_20353 < 0.0)
                                        {
                                            _19154 = texture(tex8, vec3(_19161, _20354));
                                            break;
                                        }
                                        _19154 = texture(tex9, vec4(vec3(_19161, _20353), _20354));
                                        break;
                                    } while(false);
                                    _18646 = _19154;
                                    break;
                                } while(false);
                                _18629 = _18646;
                                break;
                            } while(false);
                            _17368 = mix(_18082, _18629, _17366);
                        }
                        else
                        {
                            _17368 = _18082;
                        }
                        _17363 = mix(1.0, _17368, SceneLights_1.gObjectLights.data[_16949].shadow.y);
                        break;
                    } while(false);
                    _16950 = _17363;
                }
                else
                {
                    _16950 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16949].shadow.x + 0.5) - 1) == 16)
                {
                    _16948 = _16950;
                }
                do
                {
                    int _19183 = int(SceneLights_1.gObjectLights.data[_16949].color.w);
                    if (_19183 == 3)
                    {
                        _19178 = -SceneLights_1.gObjectLights.data[_16949].direction.xyz;
                        _19176 = 0.0;
                        _19177 = 1.0;
                    }
                    else
                    {
                        vec3 _19188 = SceneLights_1.gObjectLights.data[_16949].position.xyz - vView.xyz;
                        float _19190 = max(length(_19188), 9.9999999747524270787835121154785e-07);
                        if (_19190 >= SceneLights_1.gObjectLights.data[_16949].position.w)
                        {
                            break;
                        }
                        vec3 _19196 = _19188 / vec3(_19190);
                        float _19197 = _19190 / SceneLights_1.gObjectLights.data[_16949].position.w;
                        float _19202 = clamp(1.0 - (((_19197 * _19197) * _19197) * _19197), 0.0, 1.0);
                        float _19214 = (_19202 * _19202) / max((SceneLights_1.gObjectLights.data[_16949].attenuation.x + (SceneLights_1.gObjectLights.data[_16949].attenuation.y * _19190)) + ((SceneLights_1.gObjectLights.data[_16949].attenuation.z * _19190) * _19190), 9.9999999747524270787835121154785e-07);
                        if (_19183 == 2)
                        {
                            float _19256 = dot(-_19196, SceneLights_1.gObjectLights.data[_16949].direction.xyz);
                            if (_19256 <= SceneLights_1.gObjectLights.data[_16949].spot.y)
                            {
                                break;
                            }
                            if (_19256 < SceneLights_1.gObjectLights.data[_16949].spot.x)
                            {
                                _19177 = _19214 * pow(max((_19256 - SceneLights_1.gObjectLights.data[_16949].spot.y) / max(SceneLights_1.gObjectLights.data[_16949].spot.x - SceneLights_1.gObjectLights.data[_16949].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16949].direction.w);
                            }
                            else
                            {
                                _19177 = _19214;
                            }
                            _19176 = 0.0;
                        }
                        else
                        {
                            if (_19183 == 4)
                            {
                                vec3 _19221 = -_19188;
                                float _19224 = dot(_19221, SceneLights_1.gObjectLights.data[_16949].direction.xyz);
                                if (_19224 <= SceneLights_1.gObjectLights.data[_16949].attenuation.w)
                                {
                                    break;
                                }
                                float _19236 = sqrt(SceneLights_1.gObjectLights.data[_16949].attenuation.w * 0.5);
                                if (_19236 > 0.0)
                                {
                                    _19176 = smoothstep(SceneLights_1.gObjectLights.data[_16949].attenuation.w, SceneLights_1.gObjectLights.data[_16949].attenuation.w + _19236, _19224);
                                }
                                else
                                {
                                    _19176 = 1.0;
                                }
                                float _19244 = dot(_19221, cross(SceneLights_1.gObjectLights.data[_16949].direction.xyz, SceneLights_1.gObjectLights.data[_16949].up.xyz) * SceneLights_1.gObjectLights.data[_16949].up.w) / _19224;
                                float _19246 = dot(_19221, SceneLights_1.gObjectLights.data[_16949].up.xyz) / _19224;
                                float _19327 = SceneLights_1.gObjectLights.data[_16949].beam.y + (SceneLights_1.gObjectLights.data[_16949].beam.w * clamp(_19244 / SceneLights_1.gObjectLights.data[_16949].shape.z, 0.0, 1.0));
                                float _19333 = 1.0 - smoothstep(_19327 - SceneLights_1.gObjectLights.data[_16949].spot.w, _19327 + SceneLights_1.gObjectLights.data[_16949].spot.w, _19246);
                                float _19336 = -_19246;
                                float _19344 = SceneLights_1.gObjectLights.data[_16949].spot.y / max(abs(_19246 - SceneLights_1.gObjectLights.data[_16949].spot.x), SceneLights_1.gObjectLights.data[_16949].spot.y);
                                float _19248 = _19176;
                                _19176 = max(0.0, SceneLights_1.gObjectLights.data[_16949].direction.w);
                                _19177 = _19214 * (max((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16949].shape.x, SceneLights_1.gObjectLights.data[_16949].beam.x, abs(_19244))) * _19333) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16949].shape.y, SceneLights_1.gObjectLights.data[_16949].beam.z, _19336))) * mix(SceneLights_1.gObjectLights.data[_16949].shape.w, 1.0, _19344 * _19344), SceneLights_1.gObjectLights.data[_16949].halo.x * (((1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16949].halo.y, abs(_19244))) * (1.0 - smoothstep(0.0, SceneLights_1.gObjectLights.data[_16949].halo.y, _19336))) * _19333)) * _19248);
                            }
                            else
                            {
                                _19176 = 0.0;
                                _19177 = _19214;
                            }
                        }
                        _19178 = _19196;
                    }
                    float _19282 = _19177 * _16950;
                    float _19284 = dot(_5418, _19178);
                    float _19289 = (_19284 + _19176) / (1.0 + _19176);
                    if (_19289 <= 0.0)
                    {
                        break;
                    }
                    _16946 += ((SceneLights_1.gObjectLights.data[_16949].color.xyz * _19289) * _19282);
                    if (_19284 <= 0.0)
                    {
                        break;
                    }
                    _16947 += ((SceneLights_1.gObjectLights.data[_16949].color.xyz * pow(max(dot(_5418, normalize(_19178 + _16995)), 0.0), _16999)) * _19282);
                    break;
                } while(false);
                _16949++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16950 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16950 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16944 = max(_17347 - (_17302 * ((1.0 - _16948) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16945 = _20321 * (1.0 - ((1.0 - _16948) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16944 = _17347;
                _16945 = _20321;
            }
            _16944 = (_16944 + (max(_17257 - _17302, vec3(0.0)) * min(_16946, vec3(1.0)))) + min(_16947 * _16950, vec3(1.0));
        }
        else
        {
            _16945 = _20321;
            _16944 = _17257;
        }
        vec3 _19368 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19370 = _19368 * vec3(0.077399380505084991455078125);
        vec3 _19375 = pow((_19368 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19363;
        if (_19368.x <= 0.040449999272823333740234375)
        {
            _19363 = _19370.x;
        }
        else
        {
            _19363 = _19375.x;
        }
        float _19364;
        if (_19368.y <= 0.040449999272823333740234375)
        {
            _19364 = _19370.y;
        }
        else
        {
            _19364 = _19375.y;
        }
        float _19365;
        if (_19368.z <= 0.040449999272823333740234375)
        {
            _19365 = _19370.z;
        }
        else
        {
            _19365 = _19375.z;
        }
        _16943 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19363, _19364, _19365), _16944 + _16945, vec3(_17103)), _20318.w);
        break;
    } while(false);
    rhi_FragColor = _16943;
    rhi_FragColor1 = vec4(((vMotionCur.xy / vec2(max(vMotionCur.w, 9.9999997473787516355514526367188e-05))) - (vMotionPrev.xy / vec2(max(vMotionPrev.w, 9.9999997473787516355514526367188e-05)))) * vec2(0.5, -0.5), 1.0 + SceneView_1.gViewMotion.z, SceneObject_1.gObjectMotion.x * _16943.w);
}

