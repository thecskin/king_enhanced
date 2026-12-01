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
    bool _17489 = false;
    bool _14342 = false;
    bool _14135 = false;
    bool _13430 = false;
    bool _11613 = false;
    bool _11406 = false;
    bool _10701 = false;
    bool _8884 = false;
    bool _8677 = false;
    bool _7972 = false;
    vec3 _5379 = dFdx(vView.xyz);
    vec3 _5382 = dFdy(vView.xyz);
    vec3 _5354 = normalize(cross(_5379, _5382));
    vec3 _5348;
    if (dot(_5354, vView.xyz) > 0.0)
    {
        _5348 = -_5354;
    }
    else
    {
        _5348 = _5354;
    }
    float _5361 = length(vNormal.xyz);
    if (_5361 > 9.9999999747524270787835121154785e-07)
    {
        _5348 = vNormal.xyz / vec3(_5361);
    }
    else
    {
        _5348 = vec3(0.0, 0.0, -1.0);
    }
    if (dot(_5348, _5348) < (-0.89999997615814208984375))
    {
        _5348 = -_5348;
    }
    bool lit = (SceneObject_1.gObjectFlags.x & 2) != 0;
    float _5384;
    do
    {
        int _5385;
        if ((SceneObject_1.gObjectFlags.w & 4) != 0)
        {
            _5385 = (SceneObject_1.gObjectFlags.w >> 8) & 255;
        }
        else
        {
            _5385 = -1;
        }
        bool _5386;
        if (_5385 >= 0)
        {
            _5386 = SceneMaterial_1.gMatSources.x == 0;
        }
        else
        {
            _5386 = false;
        }
        if (_5386)
        {
            float _5420 = (SceneMaterial_1.gMatParams.z * float(_5385)) * 0.0039215688593685626983642578125;
            float _5387;
            if (_5420 > 0.9900000095367431640625)
            {
                _5387 = 1.0;
            }
            else
            {
                _5387 = _5420;
            }
            _5384 = _5387;
            break;
        }
        _5384 = SceneMaterial_1.gMatDiffuse.w;
        break;
    } while(false);
    vec4 _203 = vec4(SceneMaterial_1.gMatDiffuse.xyz, _5384);
    bool _5449 = (SceneObject_1.gObjectFlags.x & 1) == 0;
    vec3 _5656 = dFdx(vView.xyz);
    vec3 _5659 = dFdy(vView.xyz);
    vec3 _5454 = cross(_5656, _5659);
    bool _5455 = STAGES > 0;
    vec4 _5432;
    if (_5455)
    {
        if (S0_TEX != 0)
        {
            vec2 _5660;
            if (S0_UV == 1)
            {
                _5660 = vUv1;
            }
            else
            {
                if (S0_UV == 2)
                {
                    _5660 = vUv2;
                }
                else
                {
                    if (S0_UV == 3)
                    {
                        _5660 = vUv3;
                    }
                    else
                    {
                        _5660 = vUv0;
                    }
                }
            }
            _5432 = texture(tex0, _5660);
        }
        else
        {
            _5432 = vec4(1.0);
        }
    }
    else
    {
        _5432 = vec4(1.0);
    }
    bool _5467 = STAGES > 1;
    vec4 _5433;
    vec2 _5434;
    if (_5467)
    {
        if (S1_TEX != 0)
        {
            vec2 _5680;
            if (S1_UV == 1)
            {
                _5680 = vUv1;
            }
            else
            {
                if (S1_UV == 2)
                {
                    _5680 = vUv2;
                }
                else
                {
                    if (S1_UV == 3)
                    {
                        _5680 = vUv3;
                    }
                    else
                    {
                        _5680 = vUv0;
                    }
                }
            }
            if (S0_COLOR_OP == 22)
            {
                if (S0_TEX != 0)
                {
                    vec4 _5700;
                    if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                    {
                        float _5719 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                        float _5722 = cos(_5719) * SceneMaterial_1.gStageBump.data[0].x;
                        float _5724 = sin(_5719) * SceneMaterial_1.gStageBump.data[0].x;
                        _5700 = vec4(_5722, _5724, -_5724, _5722);
                    }
                    else
                    {
                        _5700 = SceneMaterial_1.gStageBump.data[0];
                    }
                    vec2 _5736 = ((_5432.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5738 = _5736.x;
                    float _5741 = _5736.y;
                    _5434 = _5680 + vec2((_5700.x * _5738) + (_5700.z * _5741), (_5700.y * _5738) + (_5700.w * _5741));
                }
                else
                {
                    _5434 = _5680;
                }
            }
            else
            {
                _5434 = _5680;
            }
            _5433 = texture(tex1, _5434);
        }
        else
        {
            _5433 = vec4(1.0);
        }
    }
    else
    {
        _5433 = vec4(1.0);
    }
    bool _5492 = STAGES > 2;
    vec4 _5435;
    if (_5492)
    {
        if (S2_TEX != 0)
        {
            vec2 _5750;
            if (S2_UV == 1)
            {
                _5750 = vUv1;
            }
            else
            {
                if (S2_UV == 2)
                {
                    _5750 = vUv2;
                }
                else
                {
                    if (S2_UV == 3)
                    {
                        _5750 = vUv3;
                    }
                    else
                    {
                        _5750 = vUv0;
                    }
                }
            }
            if (S1_COLOR_OP == 22)
            {
                if (S1_TEX != 0)
                {
                    vec4 _5770;
                    if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                    {
                        float _5789 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                        float _5792 = cos(_5789) * SceneMaterial_1.gStageBump.data[1].x;
                        float _5794 = sin(_5789) * SceneMaterial_1.gStageBump.data[1].x;
                        _5770 = vec4(_5792, _5794, -_5794, _5792);
                    }
                    else
                    {
                        _5770 = SceneMaterial_1.gStageBump.data[1];
                    }
                    vec2 _5806 = ((_5433.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5808 = _5806.x;
                    float _5811 = _5806.y;
                    _5434 = _5750 + vec2((_5770.x * _5808) + (_5770.z * _5811), (_5770.y * _5808) + (_5770.w * _5811));
                }
                else
                {
                    _5434 = _5750;
                }
            }
            else
            {
                _5434 = _5750;
            }
            _5435 = texture(tex2, _5434);
        }
        else
        {
            _5435 = vec4(1.0);
        }
    }
    else
    {
        _5435 = vec4(1.0);
    }
    bool _5517 = STAGES > 3;
    vec4 _5436;
    if (_5517)
    {
        if (S3_TEX != 0)
        {
            vec2 _5820;
            if (S3_UV == 1)
            {
                _5820 = vUv1;
            }
            else
            {
                if (S3_UV == 2)
                {
                    _5820 = vUv2;
                }
                else
                {
                    if (S3_UV == 3)
                    {
                        _5820 = vUv3;
                    }
                    else
                    {
                        _5820 = vUv0;
                    }
                }
            }
            if (S2_COLOR_OP == 22)
            {
                if (S2_TEX != 0)
                {
                    vec4 _5840;
                    if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                    {
                        float _5859 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                        float _5862 = cos(_5859) * SceneMaterial_1.gStageBump.data[2].x;
                        float _5864 = sin(_5859) * SceneMaterial_1.gStageBump.data[2].x;
                        _5840 = vec4(_5862, _5864, -_5864, _5862);
                    }
                    else
                    {
                        _5840 = SceneMaterial_1.gStageBump.data[2];
                    }
                    vec2 _5876 = ((_5435.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                    float _5878 = _5876.x;
                    float _5881 = _5876.y;
                    _5434 = _5820 + vec2((_5840.x * _5878) + (_5840.z * _5881), (_5840.y * _5878) + (_5840.w * _5881));
                }
                else
                {
                    _5434 = _5820;
                }
            }
            else
            {
                _5434 = _5820;
            }
            _5436 = texture(tex3, _5434);
        }
        else
        {
            _5436 = vec4(1.0);
        }
    }
    else
    {
        _5436 = vec4(1.0);
    }
    if (_5455)
    {
        if (S0_TEX == 2)
        {
            if (_5432.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5467)
    {
        if (S1_TEX == 2)
        {
            if (_5433.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5492)
    {
        if (S2_TEX == 2)
        {
            if (_5435.w < 0.5)
            {
                discard;
            }
        }
    }
    if (_5517)
    {
        if (S3_TEX == 2)
        {
            if (_5436.w < 0.5)
            {
                discard;
            }
        }
    }
    bool _5437;
    if (_5449)
    {
        _5437 = S0_COLOR_OP != 22;
    }
    else
    {
        _5437 = false;
    }
    vec4 _5890;
    if (_5437)
    {
        vec3 _5939 = clamp(_5432.xyz, vec3(0.0), vec3(1.0));
        vec3 _5907 = _5939 * 12.9200000762939453125;
        vec3 _5911 = (pow(_5939, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5901;
        if (_5939.x <= 0.003130800090730190277099609375)
        {
            _5901 = _5907.x;
        }
        else
        {
            _5901 = _5911.x;
        }
        float _5902;
        if (_5939.y <= 0.003130800090730190277099609375)
        {
            _5902 = _5907.y;
        }
        else
        {
            _5902 = _5911.y;
        }
        float _5903;
        if (_5939.z <= 0.003130800090730190277099609375)
        {
            _5903 = _5907.z;
        }
        else
        {
            _5903 = _5911.z;
        }
        _5890 = vec4(vec3(_5901, _5902, _5903), _5432.w);
    }
    else
    {
        _5890 = _5432;
    }
    bool _5940;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _5940 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 0;
    }
    else
    {
        _5940 = false;
    }
    vec4 _5941;
    if (_5940)
    {
        _5941 = vec4(0.0, 0.0, 0.0, _5890.w);
    }
    else
    {
        _5941 = _5890;
    }
    if (_5449)
    {
        _5437 = S1_COLOR_OP != 22;
    }
    else
    {
        _5437 = false;
    }
    vec4 _5968;
    if (_5437)
    {
        vec3 _6017 = clamp(_5433.xyz, vec3(0.0), vec3(1.0));
        vec3 _5985 = _6017 * 12.9200000762939453125;
        vec3 _5989 = (pow(_6017, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _5979;
        if (_6017.x <= 0.003130800090730190277099609375)
        {
            _5979 = _5985.x;
        }
        else
        {
            _5979 = _5989.x;
        }
        float _5980;
        if (_6017.y <= 0.003130800090730190277099609375)
        {
            _5980 = _5985.y;
        }
        else
        {
            _5980 = _5989.y;
        }
        float _5981;
        if (_6017.z <= 0.003130800090730190277099609375)
        {
            _5981 = _5985.z;
        }
        else
        {
            _5981 = _5989.z;
        }
        _5968 = vec4(vec3(_5979, _5980, _5981), _5433.w);
    }
    else
    {
        _5968 = _5433;
    }
    bool _6018;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6018 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 1;
    }
    else
    {
        _6018 = false;
    }
    vec4 _6019;
    if (_6018)
    {
        _6019 = vec4(0.0, 0.0, 0.0, _5968.w);
    }
    else
    {
        _6019 = _5968;
    }
    vec4 _5438 = _6019;
    if (_5449)
    {
        _5437 = S2_COLOR_OP != 22;
    }
    else
    {
        _5437 = false;
    }
    vec4 _6046;
    if (_5437)
    {
        vec3 _6095 = clamp(_5435.xyz, vec3(0.0), vec3(1.0));
        vec3 _6063 = _6095 * 12.9200000762939453125;
        vec3 _6067 = (pow(_6095, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6057;
        if (_6095.x <= 0.003130800090730190277099609375)
        {
            _6057 = _6063.x;
        }
        else
        {
            _6057 = _6067.x;
        }
        float _6058;
        if (_6095.y <= 0.003130800090730190277099609375)
        {
            _6058 = _6063.y;
        }
        else
        {
            _6058 = _6067.y;
        }
        float _6059;
        if (_6095.z <= 0.003130800090730190277099609375)
        {
            _6059 = _6063.z;
        }
        else
        {
            _6059 = _6067.z;
        }
        _6046 = vec4(vec3(_6057, _6058, _6059), _5435.w);
    }
    else
    {
        _6046 = _5435;
    }
    bool _6096;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6096 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 2;
    }
    else
    {
        _6096 = false;
    }
    vec4 _6097;
    if (_6096)
    {
        _6097 = vec4(0.0, 0.0, 0.0, _6046.w);
    }
    else
    {
        _6097 = _6046;
    }
    vec4 _5439 = _6097;
    vec4 _6124;
    if (_5449)
    {
        vec3 _6173 = clamp(_5436.xyz, vec3(0.0), vec3(1.0));
        vec3 _6141 = _6173 * 12.9200000762939453125;
        vec3 _6145 = (pow(_6173, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
        float _6135;
        if (_6173.x <= 0.003130800090730190277099609375)
        {
            _6135 = _6141.x;
        }
        else
        {
            _6135 = _6145.x;
        }
        float _6136;
        if (_6173.y <= 0.003130800090730190277099609375)
        {
            _6136 = _6141.y;
        }
        else
        {
            _6136 = _6145.y;
        }
        float _6137;
        if (_6173.z <= 0.003130800090730190277099609375)
        {
            _6137 = _6141.z;
        }
        else
        {
            _6137 = _6145.z;
        }
        _6124 = vec4(vec3(_6135, _6136, _6137), _5436.w);
    }
    else
    {
        _6124 = _5436;
    }
    bool _6174;
    if ((SceneObject_1.gObjectFlags.x & 64) != 0)
    {
        _6174 = ((SceneObject_1.gObjectFlags.x >> 16) & 3) == 3;
    }
    else
    {
        _6174 = false;
    }
    vec4 _6175;
    if (_6174)
    {
        _6175 = vec4(0.0, 0.0, 0.0, _6124.w);
    }
    else
    {
        _6175 = _6124;
    }
    vec4 _5440 = _6175;
    vec3 _5441 = vec3(0.0);
    do
    {
        if (SceneWater_1.gWaterProbe.w < 0.0)
        {
            break;
        }
        int _6218 = (SceneObject_1.gObjectFlags.x >> 16) & 3;
        vec2 _6203;
        if (S0_COLOR_OP == 22)
        {
            if (S0_TEX != 0)
            {
                vec4 _6286;
                if (((SceneMaterial_1.gMatFlags.w >> 0) & 1) != 0)
                {
                    float _6305 = SceneMaterial_1.gStageBump.data[0].y * SceneFrame_1.gFrameTime.x;
                    float _6308 = cos(_6305) * SceneMaterial_1.gStageBump.data[0].x;
                    float _6310 = sin(_6305) * SceneMaterial_1.gStageBump.data[0].x;
                    _6286 = vec4(_6308, _6310, -_6310, _6308);
                }
                else
                {
                    _6286 = SceneMaterial_1.gStageBump.data[0];
                }
                vec2 _6322 = ((_5432.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6324 = _6322.x;
                float _6327 = _6322.y;
                _6203 = vec2((_6286.x * _6324) + (_6286.z * _6327), (_6286.y * _6324) + (_6286.w * _6327));
            }
            else
            {
                _6203 = vec2(0.0);
            }
        }
        else
        {
            _6203 = vec2(0.0);
        }
        vec2 _6204;
        if (S1_COLOR_OP == 22)
        {
            if (S1_TEX != 0)
            {
                vec4 _6336;
                if (((SceneMaterial_1.gMatFlags.w >> 1) & 1) != 0)
                {
                    float _6355 = SceneMaterial_1.gStageBump.data[1].y * SceneFrame_1.gFrameTime.x;
                    float _6358 = cos(_6355) * SceneMaterial_1.gStageBump.data[1].x;
                    float _6360 = sin(_6355) * SceneMaterial_1.gStageBump.data[1].x;
                    _6336 = vec4(_6358, _6360, -_6360, _6358);
                }
                else
                {
                    _6336 = SceneMaterial_1.gStageBump.data[1];
                }
                vec2 _6372 = ((_5433.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6374 = _6372.x;
                float _6377 = _6372.y;
                _6204 = vec2((_6336.x * _6374) + (_6336.z * _6377), (_6336.y * _6374) + (_6336.w * _6377));
            }
            else
            {
                _6204 = vec2(0.0);
            }
        }
        else
        {
            _6204 = vec2(0.0);
        }
        vec2 _6205;
        if (S2_COLOR_OP == 22)
        {
            if (S2_TEX != 0)
            {
                vec4 _6386;
                if (((SceneMaterial_1.gMatFlags.w >> 2) & 1) != 0)
                {
                    float _6405 = SceneMaterial_1.gStageBump.data[2].y * SceneFrame_1.gFrameTime.x;
                    float _6408 = cos(_6405) * SceneMaterial_1.gStageBump.data[2].x;
                    float _6410 = sin(_6405) * SceneMaterial_1.gStageBump.data[2].x;
                    _6386 = vec4(_6408, _6410, -_6410, _6408);
                }
                else
                {
                    _6386 = SceneMaterial_1.gStageBump.data[2];
                }
                vec2 _6422 = ((_5435.xy * 255.0) - vec2(128.0)) * vec2(0.0078125);
                float _6424 = _6422.x;
                float _6427 = _6422.y;
                _6205 = vec2((_6386.x * _6424) + (_6386.z * _6427), (_6386.y * _6424) + (_6386.w * _6427));
            }
            else
            {
                _6205 = vec2(0.0);
            }
        }
        else
        {
            _6205 = vec2(0.0);
        }
        if (STAGES > 1)
        {
            if (S1_TEX != 0)
            {
                if (_6218 == 1)
                {
                    vec3 _6436;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _6436 = vNormal.xyz;
                    }
                    else
                    {
                        _6436 = _5454;
                    }
                    if (dot(_6436, vView.xyz) > 0.0)
                    {
                        _6436 = -_6436;
                    }
                    vec3 _6640 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6677 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6681 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6685 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6686 = cross(_6681, _6685);
                    vec3 _6695 = vec3(dot(_6640, _6686), dot(_6640, cross(_6685, _6677)), dot(_6640, cross(_6677, _6681))) / vec3(dot(_6677, _6686));
                    vec3 _6461 = -vView.xyz;
                    vec3 _6786 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6790 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6794 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6795 = cross(_6790, _6794);
                    vec3 _6463 = normalize(vec3(dot(_6461, _6795), dot(_6461, cross(_6794, _6786)), dot(_6461, cross(_6786, _6790))) / vec3(dot(_6786, _6795)));
                    vec3 _6895 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6899 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6903 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _6904 = cross(_6899, _6903);
                    vec3 _6466 = normalize(vec3(dot(_6436, _6904), dot(_6436, cross(_6903, _6895)), dot(_6436, cross(_6895, _6899))) / vec3(dot(_6895, _6904)));
                    vec3 _6471 = normalize(vec3(_6466.xy * 0.00999999977648258209228515625, _6466.z));
                    vec3 _6437;
                    if (abs(_6471.z) < 0.89999997615814208984375)
                    {
                        _6437 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _6437 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _6480 = normalize(cross(_6437, _6471));
                    vec2 _6484 = _6203 * SceneWater_1.gWaterParams.x;
                    vec3 _6492 = normalize((_6471 + (_6480 * _6484.x)) + (cross(_6471, _6480) * _6484.y));
                    vec3 _6494 = reflect(-_6463, _6492);
                    float _6495 = dot(_6494, _6471);
                    vec3 _6438;
                    if (_6495 < 0.0)
                    {
                        _6438 = normalize(_6494 - (_6471 * (2.0 * _6495)));
                    }
                    else
                    {
                        _6438 = _6494;
                    }
                    float _7003 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _7025 = vec4(_6695, 1.0);
                    vec3 _7033 = vec3(dot(_7025, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_7025, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_7025, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _7072 = _7033 + (vec3(dot(_6471, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6471, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6471, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_7033.z))));
                    vec3 _6519 = normalize(vec3(dot(_6438, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_6438, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_6438, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _7110 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _20018;
                    float _20019;
                    float _20020;
                    float _20021;
                    float _20022;
                    do
                    {
                        vec2 _20054 = vec2(0.0);
                        float _20055 = 0.0;
                        float _20056 = 0.0;
                        float _20057 = 0.0;
                        float _20058 = 0.0;
                        bool _7132;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _7132 = true;
                        }
                        else
                        {
                            _7132 = _7003 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_7132)
                        {
                            _7132 = true;
                        }
                        else
                        {
                            _7132 = _7072.z <= 0.0500000007450580596923828125;
                        }
                        if (_7132)
                        {
                            _20018 = _20054;
                            _20019 = _20055;
                            _20020 = _20056;
                            _20021 = _20057;
                            _20022 = _20058;
                            break;
                        }
                        float _7187 = _6519.z;
                        float _7133;
                        if (_7187 < 0.0)
                        {
                            _7133 = min(SceneWater_1.gWaterSsr.params.z, (_7072.z - 0.0500000007450580596923828125) / (-_7187));
                        }
                        else
                        {
                            _7133 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_7133 <= 0.0)
                        {
                            _20018 = _20054;
                            _20019 = _20055;
                            _20020 = _20056;
                            _20021 = _20057;
                            _20022 = _20058;
                            break;
                        }
                        vec3 _7204 = _7072 + (_6519 * _7133);
                        float _7493 = _7072.z;
                        vec3 _7514 = vec3((((vec2(((_7072.x * SceneWater_1.gWaterSsr.projection.x) / _7493) + SceneWater_1.gWaterSsr.projection.z, -(((_7072.y * SceneWater_1.gWaterSsr.projection.y) / _7493) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7493);
                        float _7521 = _7204.z;
                        vec3 _7542 = vec3((((vec2(((_7204.x * SceneWater_1.gWaterSsr.projection.x) / _7521) + SceneWater_1.gWaterSsr.projection.z, -(((_7204.y * SceneWater_1.gWaterSsr.projection.y) / _7521) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _7521);
                        vec2 _7214 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _7216 = _7514.xy;
                        vec2 _7217 = _7542.xy - _7216;
                        float _7218 = length(_7217);
                        float _7546 = _7217.x;
                        float _7543;
                        if (_7546 > 0.0)
                        {
                            _7543 = min(1.0, (_7214.x - _7514.x) / _7546);
                        }
                        else
                        {
                            if (_7546 < 0.0)
                            {
                                _7543 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _7514.x) / _7546);
                            }
                            else
                            {
                                _7543 = 1.0;
                            }
                        }
                        float _7565 = _7217.y;
                        if (_7565 > 0.0)
                        {
                            _7543 = min(_7543, (_7214.y - _7514.y) / _7565);
                        }
                        else
                        {
                            if (_7565 < 0.0)
                            {
                                _7543 = min(_7543, (SceneWater_1.gWaterSsr.viewport.y - _7514.y) / _7565);
                            }
                        }
                        float _7586 = max(_7543, 0.0);
                        if ((_7218 * _7586) < 1.5)
                        {
                            _20018 = _20054;
                            _20019 = _20055;
                            _20020 = _20056;
                            _20021 = _20057;
                            _20022 = _20058;
                            break;
                        }
                        int _7227 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _7136 = -1.0;
                        _7132 = true;
                        bool _7134 = false;
                        float _7137 = _7072.z;
                        float _7138 = 0.0;
                        bool _7135 = true;
                        float _7139 = 0.0;
                        int _7140 = 0;
                        int _7141 = 0;
                        float _7229 = _7514.z;
                        float _7234 = float(_7227);
                        float _7238 = _7542.z - _7229;
                        float _7142;
                        float _7143;
                        bool _7144;
                        bool _7145;
                        bool _7146;
                        bool _7147;
                        bool _7148;
                        bool _7149;
                        bool _7150;
                        bool _7154;
                        float _7155;
                        float _7156;
                        for (;;)
                        {
                            if (!(_7140 < 128))
                            {
                                _7142 = -1.0;
                                break;
                            }
                            if (_7141 >= _7227)
                            {
                                _7142 = -1.0;
                                break;
                            }
                            float _7257 = (((float(_7141) + 1.0) - _7110) / _7234) * _7586;
                            float _7259 = 1.0 / mix(_7229, _7542.z, _7257);
                            float _7262 = (_7136 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_7132)
                            {
                                _7144 = !_7134;
                            }
                            else
                            {
                                _7144 = false;
                            }
                            if (_7144)
                            {
                                _7145 = _7136 > 0.0;
                            }
                            else
                            {
                                _7145 = false;
                            }
                            if (_7145)
                            {
                                _7146 = _7137 < _7262;
                            }
                            else
                            {
                                _7146 = false;
                            }
                            if (_7146)
                            {
                                _7147 = _7262 < _7259;
                            }
                            else
                            {
                                _7147 = false;
                            }
                            if (_7147)
                            {
                                float _7292 = ((1.0 / _7262) - _7229) / _7238;
                                if (_7292 > _7138)
                                {
                                    _7148 = _7292 < _7257;
                                }
                                else
                                {
                                    _7148 = false;
                                }
                                if (_7148)
                                {
                                    _7142 = _7292;
                                    _7143 = _7262;
                                }
                                else
                                {
                                    _7142 = _7257;
                                    _7143 = _7259;
                                }
                            }
                            else
                            {
                                _7148 = _7147;
                                _7142 = _7257;
                                _7143 = _7259;
                            }
                            if (!_7148)
                            {
                                _7141++;
                            }
                            if ((_7142 * _7218) >= 1.5)
                            {
                                float _7314 = _7142;
                                vec2 _7316 = mix(_7216, _7542.xy, vec2(_7314));
                                vec4 _7596 = texelFetch(tex11, ivec2(int(_7316.x), int(_7316.y)), 0);
                                float _7598 = _7596.w;
                                float _7319 = _7143 - _7598;
                                if (_7319 > 0.0)
                                {
                                    _7149 = _7132;
                                }
                                else
                                {
                                    _7149 = false;
                                }
                                if (_7149)
                                {
                                    _7150 = _7319 < (SceneWater_1.gWaterSsr.params.y + abs(_7143 - _7137));
                                }
                                else
                                {
                                    _7150 = false;
                                }
                                if (_7150)
                                {
                                    float _7151 = _7138;
                                    float _7152 = _7142;
                                    int _7153 = 0;
                                    for (;;)
                                    {
                                        if (!(_7153 < 5))
                                        {
                                            break;
                                        }
                                        float _7350 = (_7151 + _7152) * 0.5;
                                        vec2 _7354 = mix(_7216, _7542.xy, vec2(_7350));
                                        if ((1.0 / mix(_7229, _7542.z, _7350)) > texelFetch(tex11, ivec2(int(_7354.x), int(_7354.y)), 0).w)
                                        {
                                            _7155 = _7151;
                                            _7156 = _7350;
                                        }
                                        else
                                        {
                                            _7155 = _7350;
                                            _7156 = _7152;
                                        }
                                        _7151 = _7155;
                                        _7152 = _7156;
                                        _7153++;
                                        continue;
                                    }
                                    float _7372 = 1.0 / mix(_7229, _7542.z, _7151);
                                    float _7375 = 1.0 / mix(_7229, _7542.z, _7152);
                                    vec2 _7380 = mix(_7216, _7542.xy, vec2(_7152));
                                    if ((_7375 - texelFetch(tex11, ivec2(int(_7380.x), int(_7380.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_7375 - _7372)))
                                    {
                                        vec2 _7626 = mix(_7216, _7542.xy, vec2(_7151)) - vec2(0.5);
                                        vec2 _7627 = floor(_7626);
                                        vec2 _7628 = _7626 - _7627;
                                        vec2 _7630 = _7627 + vec2(0.5);
                                        vec2 _7632 = _7627 + vec2(1.5, 0.5);
                                        float _7634 = _7628.x;
                                        vec2 _7636 = _7627 + vec2(0.5, 1.5);
                                        vec2 _7638 = _7627 + vec2(1.5);
                                        float _7390 = _7372 - mix(mix(texelFetch(tex11, ivec2(int(_7630.x), int(_7630.y)), 0).w, texelFetch(tex11, ivec2(int(_7632.x), int(_7632.y)), 0).w, _7634), mix(texelFetch(tex11, ivec2(int(_7636.x), int(_7636.y)), 0).w, texelFetch(tex11, ivec2(int(_7638.x), int(_7638.y)), 0).w, _7634), _7628.y);
                                        vec2 _7694 = mix(_7216, _7542.xy, vec2(_7152)) - vec2(0.5);
                                        vec2 _7695 = floor(_7694);
                                        vec2 _7696 = _7694 - _7695;
                                        vec2 _7698 = _7695 + vec2(0.5);
                                        vec2 _7700 = _7695 + vec2(1.5, 0.5);
                                        float _7702 = _7696.x;
                                        vec2 _7704 = _7695 + vec2(0.5, 1.5);
                                        vec2 _7706 = _7695 + vec2(1.5);
                                        float _7395 = _7375 - mix(mix(texelFetch(tex11, ivec2(int(_7698.x), int(_7698.y)), 0).w, texelFetch(tex11, ivec2(int(_7700.x), int(_7700.y)), 0).w, _7702), mix(texelFetch(tex11, ivec2(int(_7704.x), int(_7704.y)), 0).w, texelFetch(tex11, ivec2(int(_7706.x), int(_7706.y)), 0).w, _7702), _7696.y);
                                        if (_7395 > _7390)
                                        {
                                            _7136 = max(_7151 + ((_7152 - _7151) * clamp((-_7390) / (_7395 - _7390), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _7136 = _7152;
                                        }
                                        _7142 = _7136;
                                        break;
                                    }
                                }
                                bool _7415 = _7319 <= 0.0;
                                if (_7135)
                                {
                                    _7154 = _7415;
                                }
                                else
                                {
                                    _7154 = false;
                                }
                                _7135 = _7154;
                                _7136 = _7598;
                                _7132 = _7415;
                            }
                            if (_7135)
                            {
                                _7139 = _7142;
                            }
                            _7134 = _7148;
                            _7137 = _7143;
                            _7138 = _7142;
                            _7140++;
                            continue;
                        }
                        if (_7142 < 0.0)
                        {
                            float _7765 = _7072.z;
                            float _7766 = _7204.z - _7765;
                            float _7759;
                            if (abs(_7766) > 9.9999997473787516355514526367188e-05)
                            {
                                _7759 = clamp(((1.0 / mix(_7229, _7542.z, _7139)) - _7765) / _7766, 0.0, 1.0);
                            }
                            else
                            {
                                _7759 = _7139;
                            }
                            float _7776 = _7759 * _7133;
                            _20058 = _7776;
                            _20018 = _20054;
                            _20019 = _20055;
                            _20020 = _20056;
                            _20021 = _20057;
                            _20022 = _7776;
                            break;
                        }
                        vec2 _20083 = mix(_7216, _7542.xy, vec2(_7142));
                        float _20084 = 1.0 / mix(_7229, _7542.z, _7142);
                        float _7783 = _7072.z;
                        float _7784 = _7204.z - _7783;
                        float _7777;
                        if (abs(_7784) > 9.9999997473787516355514526367188e-05)
                        {
                            _7777 = clamp(((1.0 / mix(_7229, _7542.z, _7142)) - _7783) / _7784, 0.0, 1.0);
                        }
                        else
                        {
                            _7777 = _7142;
                        }
                        float _7794 = _7777 * _7133;
                        float _20085 = _7794;
                        float _20087 = _7794;
                        vec2 _7461 = min(_20083 - SceneWater_1.gWaterSsr.viewport.xy, _7214 - _20083) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _7143 = clamp(min(_7461.x, _7461.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _7143 = 1.0;
                        }
                        _20018 = _20083;
                        _20019 = _20084;
                        _20020 = _20085;
                        _20021 = ((_7143 * clamp((_7187 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_20085 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _7003));
                        _20022 = _20087;
                        break;
                    } while(false);
                    vec3 _19984;
                    bool _19985;
                    do
                    {
                        vec3 _19997 = _6438;
                        bool _19998 = false;
                        if (_20020 > 0.0)
                        {
                            vec3 _7808 = (_6695 + (_6438 * _20020)) - SceneWater_1.gWaterProbe.xyz;
                            float _7809 = length(_7808);
                            if (_7809 > 0.5)
                            {
                                vec3 _7813 = _7808 / vec3(_7809);
                                _19997 = _7813;
                                _19984 = _7813;
                                _19985 = _19998;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _7841;
                            do
                            {
                                vec3 _7842 = _6695;
                                int _7851 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_7851 == 1)
                                {
                                    vec3 _7861 = _7842;
                                    vec2 _7867 = abs(_7861.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _7872 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_7867.x, _7867.y));
                                    if (_7872 <= 0.0)
                                    {
                                        _7841 = _6438;
                                        break;
                                    }
                                    vec3 _7877 = _7842;
                                    _7877.z = clamp(_7877.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _7842 = _7877;
                                    float _7843;
                                    if (abs(_6438.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7843 = _6438.x;
                                    }
                                    else
                                    {
                                        _7843 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7844;
                                    if (abs(_6438.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7844 = _6438.y;
                                    }
                                    else
                                    {
                                        _7844 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7845;
                                    if (abs(_6438.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _7845 = _6438.z;
                                    }
                                    else
                                    {
                                        _7845 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _7902 = _7843;
                                    vec3 _7905 = vec3(_7902, _7844, _7845);
                                    vec3 _7912 = max((SceneWater_1.gWaterBoxMax.xyz - _7842) / _7905, (SceneWater_1.gWaterBoxMin.xyz - _7842) / _7905);
                                    float _7917 = min(_7912.x, min(_7912.y, _7912.z));
                                    if (_7917 <= 0.0)
                                    {
                                        _7841 = _6438;
                                        break;
                                    }
                                    vec3 _7925 = normalize((_7842 + (_6438 * _7917)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_6438.z > 0.0)
                                    {
                                        _7843 = _7872 * clamp((_7925.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _7843 = _7872;
                                    }
                                    _7841 = normalize(mix(_6438, _7925, vec3(_7843)));
                                    break;
                                }
                                if (_7851 == 2)
                                {
                                    vec3 _7949;
                                    do
                                    {
                                        vec3 _7953 = _7842 - SceneWater_1.gWaterProbe.xyz;
                                        float _7954 = dot(_7953, _6438);
                                        float _7957 = dot(_7953, _7953) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_7957 >= 0.0)
                                        {
                                            _7949 = _6438;
                                            break;
                                        }
                                        _7949 = normalize(_7953 + (_6438 * ((-_7954) + sqrt(max((_7954 * _7954) - _7957, 0.0)))));
                                        break;
                                    } while(false);
                                    _7841 = _7949;
                                    break;
                                }
                                _7841 = _6438;
                                break;
                            } while(false);
                            _19997 = _7841;
                            _19984 = _7841;
                            _19985 = _19998;
                            break;
                        }
                        _7972 = false;
                        vec3 _7798;
                        bool _7973;
                        do
                        {
                            _7798 = _6438;
                            float _8123 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _7987 = _6695 - SceneWater_1.gWaterProbe.xyz;
                            float _7989 = max(length(_7987), 0.5);
                            float _7974;
                            if (length(_7987) > 0.5)
                            {
                                _7974 = length(_7987) - textureLod(tex10, vec3(_7987.xzy), 0.0).w;
                            }
                            else
                            {
                                _7974 = -1.0;
                            }
                            float _7975;
                            if (_20022 > 0.0)
                            {
                                vec3 _8001 = _7987 + (_6438 * _20022);
                                vec3 _8154 = vec3(_8001.xzy);
                                vec3 _8156;
                                do
                                {
                                    vec3 _8160 = abs(_8154);
                                    float _8161 = _8160.x;
                                    float _8162 = _8160.y;
                                    float _8165 = max(_8161, max(_8162, _8160.z));
                                    vec3 _8167 = _8154 / vec3(_8165);
                                    vec3 _8182 = (((min(floor(((_8167 * 0.5) + vec3(0.5)) * _8123), vec3(_8123 - 1.0)) + vec3(0.5)) / vec3(_8123)) * 2.0) - vec3(1.0);
                                    if (_8161 >= _8165)
                                    {
                                        _8156 = vec3(_8167.x, _8182.yz);
                                        break;
                                    }
                                    if (_8162 >= _8165)
                                    {
                                        _8156 = vec3(_8182.x, _8167.y, _8182.z);
                                        break;
                                    }
                                    _8156 = vec3(_8182.xy, _8167.z);
                                    break;
                                } while(false);
                                _7974 = _20022;
                                _7975 = length(_8001) - textureLod(tex10, _8156, 0.0).w;
                            }
                            else
                            {
                                float _7998 = _7974;
                                _7974 = 0.0;
                                _7975 = _7998;
                            }
                            int _7976 = 1;
                            bool _7977;
                            float _7982;
                            vec3 _8220;
                            vec3 _8284;
                            for (;;)
                            {
                                bool _8006_ladder_break = false;
                                do
                                {
                                    if (!(_7976 <= 12))
                                    {
                                        _8006_ladder_break = true;
                                        break;
                                    }
                                    float _8015 = float(_7976) * 0.07916666567325592041015625;
                                    float _8018 = (_7989 * _8015) / (1.0 - _8015);
                                    if (_8018 <= _7974)
                                    {
                                        break;
                                    }
                                    vec3 _8024 = _7987 + (_6438 * _8018);
                                    vec3 _8218 = vec3(_8024.xzy);
                                    do
                                    {
                                        vec3 _8224 = abs(_8218);
                                        float _8225 = _8224.x;
                                        float _8226 = _8224.y;
                                        float _8229 = max(_8225, max(_8226, _8224.z));
                                        vec3 _8231 = _8218 / vec3(_8229);
                                        vec3 _8246 = (((min(floor(((_8231 * 0.5) + vec3(0.5)) * _8123), vec3(_8123 - 1.0)) + vec3(0.5)) / vec3(_8123)) * 2.0) - vec3(1.0);
                                        if (_8225 >= _8229)
                                        {
                                            _8220 = vec3(_8231.x, _8246.yz);
                                            break;
                                        }
                                        if (_8226 >= _8229)
                                        {
                                            _8220 = vec3(_8246.x, _8231.y, _8246.z);
                                            break;
                                        }
                                        _8220 = vec3(_8246.xy, _8231.z);
                                        break;
                                    } while(false);
                                    float _8212 = length(_8024) - textureLod(tex10, _8220, 0.0).w;
                                    if (_8212 >= 0.0)
                                    {
                                        _7977 = _7975 < 0.0;
                                    }
                                    else
                                    {
                                        _7977 = false;
                                    }
                                    if (_7977)
                                    {
                                        float _7978 = _7974;
                                        float _7979 = _8018;
                                        float _7980 = _8212;
                                        int _7981 = 0;
                                        for (;;)
                                        {
                                            if (!(_7981 < 5))
                                            {
                                                break;
                                            }
                                            float _8044 = _7979;
                                            float _8046 = (_7978 + _8044) * 0.5;
                                            vec3 _8048 = _7987 + (_6438 * _8046);
                                            vec3 _8282 = vec3(_8048.xzy);
                                            do
                                            {
                                                vec3 _8288 = abs(_8282);
                                                float _8289 = _8288.x;
                                                float _8290 = _8288.y;
                                                float _8293 = max(_8289, max(_8290, _8288.z));
                                                vec3 _8295 = _8282 / vec3(_8293);
                                                vec3 _8310 = (((min(floor(((_8295 * 0.5) + vec3(0.5)) * _8123), vec3(_8123 - 1.0)) + vec3(0.5)) / vec3(_8123)) * 2.0) - vec3(1.0);
                                                if (_8289 >= _8293)
                                                {
                                                    _8284 = vec3(_8295.x, _8310.yz);
                                                    break;
                                                }
                                                if (_8290 >= _8293)
                                                {
                                                    _8284 = vec3(_8310.x, _8295.y, _8310.z);
                                                    break;
                                                }
                                                _8284 = vec3(_8310.xy, _8295.z);
                                                break;
                                            } while(false);
                                            float _8276 = length(_8048) - textureLod(tex10, _8284, 0.0).w;
                                            if (_8276 >= 0.0)
                                            {
                                                _7979 = _8046;
                                                _7980 = _8276;
                                            }
                                            else
                                            {
                                                _7978 = _8046;
                                            }
                                            _7981++;
                                            continue;
                                        }
                                        vec3 _8062 = _7987 + (_6438 * _7979);
                                        if (_7980 <= ((0.5 + ((length(_8062) * 12.0) / _8123)) + (_7979 - _7978)))
                                        {
                                            vec3 _8077 = _7987 + (_6438 * _7978);
                                            float _8339 = length(_8077) - textureLod(tex10, vec3(_8077.xzy), 0.0).w;
                                            float _8354 = length(_8062) - textureLod(tex10, vec3(_8062.xzy), 0.0).w;
                                            if (_8354 > _8339)
                                            {
                                                _7982 = max(_7978 + ((_7979 - _7978) * clamp((-_8339) / (_8354 - _8339), -1.0, 2.0)), 0.5 * _7979);
                                            }
                                            else
                                            {
                                                _7982 = _7979;
                                            }
                                            _7798 = _7987 + (_6438 * _7982);
                                            _7972 = true;
                                            _7973 = true;
                                            _8006_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _7974 = _8018;
                                    _7975 = _8212;
                                    break;
                                } while(false);
                                if (_8006_ladder_break)
                                {
                                    break;
                                }
                                _7976++;
                                continue;
                            }
                            if (_7972)
                            {
                                break;
                            }
                            _7972 = true;
                            _7973 = false;
                            break;
                        } while(false);
                        if (_7973)
                        {
                            vec3 _7828 = normalize(_7798);
                            _19997 = _7828;
                            _19984 = _7828;
                            _19985 = _19998;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19998 = true;
                            vec3 _8362;
                            do
                            {
                                vec3 _8366 = _6695 - SceneWater_1.gWaterFarProbe.xyz;
                                float _8367 = dot(_8366, _6438);
                                float _8370 = dot(_8366, _8366) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_8370 >= 0.0)
                                {
                                    _8362 = _6438;
                                    break;
                                }
                                _8362 = normalize(_8366 + (_6438 * ((-_8367) + sqrt(max((_8367 * _8367) - _8370, 0.0)))));
                                break;
                            } while(false);
                            _19997 = _8362;
                        }
                        _19984 = _19997;
                        _19985 = _19998;
                        break;
                    } while(false);
                    vec3 _8390 = vec3(_19984.xzy);
                    float _8405 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _8407;
                    do
                    {
                        if (_19985)
                        {
                            _8407 = textureLod(tex14, _8390, _8405);
                            break;
                        }
                        _8407 = textureLod(tex10, _8390, _8405);
                        break;
                    } while(false);
                    vec3 _6439;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _8427 = vec2(max(_7003, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19957 = _6438;
                        vec3 _19958 = _6471;
                        vec2 _19961 = _8427 * _8427;
                        vec3 _8434 = _6471 - (_6438 * dot(_6471, _6438));
                        float _8435 = length(_8434);
                        vec3 _8422;
                        if (_8435 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_6438.z) < 0.89999997615814208984375)
                            {
                                _8422 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _8422 = vec3(1.0, 0.0, 0.0);
                            }
                            _8422 = normalize(cross(cross(_6438, _8422), _6438));
                        }
                        else
                        {
                            _8422 = _8434 / vec3(_8435);
                        }
                        vec3 _8456 = cross(_6438, _8422);
                        int _6440 = 0;
                        _6439 = _8407.xyz;
                        vec3 _8466;
                        bool _8467;
                        vec3 _8468;
                        for (;;)
                        {
                            if (!(_6440 < 32))
                            {
                                break;
                            }
                            if (_6440 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _8473 = SceneWater_1.gWaterLights.data[_6440].xyz - _6695;
                                float _8474 = length(_8473);
                                if (_8474 < 0.00999999977648258209228515625)
                                {
                                    _8466 = vec3(0.0);
                                    break;
                                }
                                vec3 _8479 = _8473 / vec3(_8474);
                                float _8481 = dot(_8479, _19957);
                                float _8485 = clamp(dot(_8479, _19958) * 20.0, 0.0, 1.0);
                                if (_8481 < 0.001000000047497451305389404296875)
                                {
                                    _8467 = true;
                                }
                                else
                                {
                                    _8467 = _8485 <= 0.0;
                                }
                                if (_8467)
                                {
                                    _8466 = vec3(0.0);
                                    break;
                                }
                                float _8497 = atan(SceneWater_1.gWaterLights.data[_6440].w / max(_8474, 5.0));
                                float _8498 = _8497 * _8497;
                                vec2 _8501 = _19961 + vec2(_8498);
                                vec2 _8508 = vec2(dot(_8479, _8456), dot(_8479, _8422)) / vec2(_8481);
                                float _8509 = _8508.x;
                                float _8511 = _8501.x;
                                float _8514 = _8508.y;
                                float _8516 = _8501.y;
                                float _8518 = (1.0 + ((_8509 * _8509) / _8511)) + ((_8514 * _8514) / _8516);
                                vec3 _8529 = SceneWater_1.gWaterLightColors.data[_6440].xyz * ((_8498 * _8485) / (((((sqrt(_8511 * _8516) * _8518) * _8518) * _8481) * _8481) * _8481));
                                if (max(_8529.x, max(_8529.y, _8529.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _8466 = vec3(0.0);
                                    break;
                                }
                                vec3 _8538 = SceneWater_1.gWaterLights.data[_6440].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _8539 = length(_8538);
                                if (_8539 > 0.00999999977648258209228515625)
                                {
                                    _8468 = _8529 * clamp(((textureLod(tex10, vec3((_8538 / vec3(_8539)).xzy), 0.0).w - _8539) / max(SceneWater_1.gWaterLightColors.data[_6440].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _8468 = _8529;
                                }
                                _8466 = _8468;
                                break;
                            } while(false);
                            _6440++;
                            _6439 += _8466;
                            continue;
                        }
                    }
                    else
                    {
                        _6439 = _8407.xyz;
                    }
                    vec4 _8586;
                    do
                    {
                        if (_20021 <= 0.0)
                        {
                            _8586 = vec4(0.0);
                            break;
                        }
                        float _8603 = ((_7003 * SceneWater_1.gWaterSsr.fade.y) * _20020) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20019, 0.0500000007450580596923828125)));
                        vec3 _8587;
                        if (false)
                        {
                            float _8619 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _8628 = clamp(log2(max(max(_8603, _8603 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _8588 = 0;
                            _8587 = vec3(0.0);
                            vec3 _8885;
                            float _9040;
                            float _9057;
                            float _9074;
                            for (;;)
                            {
                                if (!(_8588 < 4))
                                {
                                    break;
                                }
                                vec2 _8649 = vec2(_20018.x, clamp(_20018.y + ((((float(_8588) + _7110) * 0.5) - 1.0) * _8603), SceneWater_1.gWaterSsr.viewport.y, _8619));
                                _8884 = false;
                                do
                                {
                                    float _8898 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20019, 0.0500000007450580596923828125)));
                                    vec2 _8901 = _8649 / SceneWater_1.gWaterSsr.target.xy;
                                    int _8886 = 0;
                                    float _8887 = _8628;
                                    float _8888 = 1.0;
                                    vec3 _8889 = vec3(0.0);
                                    vec2 _8903 = _8649 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_8886 < 8))
                                        {
                                            break;
                                        }
                                        if (_8887 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _8917 = _8887;
                                        vec4 _8918 = textureLod(tex11, _8901, _8917);
                                        float _9045 = (0.25 + (0.0500000007450580596923828125 * _20019)) + (exp2(_8917) * _8898);
                                        float _9047 = abs(_8918.w - _20019);
                                        if (_9047 < (2.0 * _9045))
                                        {
                                            _9040 = clamp(2.0 - (_9047 / _9045), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _9040 = 0.0;
                                        }
                                        float _8925 = _8888;
                                        float _8926 = _9040 * _8925;
                                        vec3 _8930 = _8889 + (_8918.xyz * _8926);
                                        float _8932 = _8925 - _8926;
                                        if (_8932 <= 0.001000000047497451305389404296875)
                                        {
                                            _8884 = true;
                                            _8885 = _8930;
                                            break;
                                        }
                                        _8886++;
                                        _8887 -= 1.0;
                                        _8888 = _8932;
                                        _8889 = _8930;
                                        continue;
                                    }
                                    if (_8884)
                                    {
                                        break;
                                    }
                                    vec4 _8947 = textureLod(tex11, _8901, 0.0);
                                    vec4 _8890 = _8947;
                                    float _9062 = (0.25 + (0.0500000007450580596923828125 * _20019)) + _8898;
                                    float _9064 = abs(_8947.w - _20019);
                                    if (_9064 < (2.0 * _9062))
                                    {
                                        _9057 = clamp(2.0 - (_9064 / _9062), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _9057 = 0.0;
                                    }
                                    if (_9057 < 1.0)
                                    {
                                        vec2 _8953 = floor(_8903);
                                        vec2 _8954 = _8903 - _8953;
                                        int _8891 = 0;
                                        vec3 _8893 = vec3(0.0);
                                        float _8892 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_8891 < 4))
                                            {
                                                break;
                                            }
                                            int _8963 = _8891;
                                            vec2 _8969 = vec2(float(_8963 & 1), float(_8963 >> 1));
                                            vec2 _8972 = (_8953 + _8969) + vec2(0.5);
                                            vec4 _8980 = texelFetch(tex11, ivec2(int(_8972.x), int(_8972.y)), 0);
                                            vec2 _8984 = mix(vec2(1.0) - _8954, _8954, _8969);
                                            float _9079 = (0.25 + (0.0500000007450580596923828125 * _20019)) + _8898;
                                            float _9081 = abs(_8980.w - _20019);
                                            if (_9081 < (2.0 * _9079))
                                            {
                                                _9074 = clamp(2.0 - (_9081 / _9079), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _9074 = 0.0;
                                            }
                                            float _8990 = (_8984.x * _8984.y) * _9074;
                                            _8891++;
                                            _8893 += (_8980.xyz * _8990);
                                            _8892 += _8990;
                                            continue;
                                        }
                                        if (_8892 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _9010 = _8890;
                                            vec3 _9013 = mix(_8893 / vec3(_8892), _9010.xyz, vec3(_9057));
                                            vec4 _20363 = _9010;
                                            _20363.x = _9013.x;
                                            _20363.y = _9013.y;
                                            _20363.z = _9013.z;
                                            _8890 = _20363;
                                        }
                                    }
                                    _8884 = true;
                                    _8885 = _8889 + (_8890.xyz * _8888);
                                    break;
                                } while(false);
                                _8588++;
                                _8587 += _8885;
                                continue;
                            }
                            _8587 *= vec3(0.25);
                        }
                        else
                        {
                            _8677 = false;
                            vec3 _8678;
                            do
                            {
                                float _8691 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_20019, 0.0500000007450580596923828125)));
                                vec2 _8694 = _20018 / SceneWater_1.gWaterSsr.target.xy;
                                int _8679 = 0;
                                float _8680 = clamp(log2(max(_8603, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _8681 = 1.0;
                                vec3 _8682 = vec3(0.0);
                                vec2 _8696 = _20018 - vec2(0.5);
                                float _8833;
                                for (;;)
                                {
                                    if (!(_8679 < 8))
                                    {
                                        break;
                                    }
                                    if (_8680 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _8710 = _8680;
                                    vec4 _8711 = textureLod(tex11, _8694, _8710);
                                    float _8838 = (0.25 + (0.0500000007450580596923828125 * _20019)) + (exp2(_8710) * _8691);
                                    float _8840 = abs(_8711.w - _20019);
                                    if (_8840 < (2.0 * _8838))
                                    {
                                        _8833 = clamp(2.0 - (_8840 / _8838), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _8833 = 0.0;
                                    }
                                    float _8718 = _8681;
                                    float _8719 = _8833 * _8718;
                                    vec3 _8723 = _8682 + (_8711.xyz * _8719);
                                    float _8725 = _8718 - _8719;
                                    if (_8725 <= 0.001000000047497451305389404296875)
                                    {
                                        _8677 = true;
                                        _8678 = _8723;
                                        break;
                                    }
                                    _8679++;
                                    _8680 -= 1.0;
                                    _8681 = _8725;
                                    _8682 = _8723;
                                    continue;
                                }
                                if (_8677)
                                {
                                    break;
                                }
                                vec4 _8740 = textureLod(tex11, _8694, 0.0);
                                vec4 _8683 = _8740;
                                float _8855 = (0.25 + (0.0500000007450580596923828125 * _20019)) + _8691;
                                float _8857 = abs(_8740.w - _20019);
                                float _8850;
                                if (_8857 < (2.0 * _8855))
                                {
                                    _8850 = clamp(2.0 - (_8857 / _8855), 0.0, 1.0);
                                }
                                else
                                {
                                    _8850 = 0.0;
                                }
                                if (_8850 < 1.0)
                                {
                                    vec2 _8746 = floor(_8696);
                                    vec2 _8747 = _8696 - _8746;
                                    int _8684 = 0;
                                    vec3 _8686 = vec3(0.0);
                                    float _8685 = 0.0;
                                    float _8867;
                                    for (;;)
                                    {
                                        if (!(_8684 < 4))
                                        {
                                            break;
                                        }
                                        int _8756 = _8684;
                                        vec2 _8762 = vec2(float(_8756 & 1), float(_8756 >> 1));
                                        vec2 _8765 = (_8746 + _8762) + vec2(0.5);
                                        vec4 _8773 = texelFetch(tex11, ivec2(int(_8765.x), int(_8765.y)), 0);
                                        vec2 _8777 = mix(vec2(1.0) - _8747, _8747, _8762);
                                        float _8872 = (0.25 + (0.0500000007450580596923828125 * _20019)) + _8691;
                                        float _8874 = abs(_8773.w - _20019);
                                        if (_8874 < (2.0 * _8872))
                                        {
                                            _8867 = clamp(2.0 - (_8874 / _8872), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _8867 = 0.0;
                                        }
                                        float _8783 = (_8777.x * _8777.y) * _8867;
                                        _8684++;
                                        _8686 += (_8773.xyz * _8783);
                                        _8685 += _8783;
                                        continue;
                                    }
                                    if (_8685 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _8803 = _8683;
                                        vec3 _8806 = mix(_8686 / vec3(_8685), _8803.xyz, vec3(_8850));
                                        vec4 _20357 = _8803;
                                        _20357.x = _8806.x;
                                        _20357.y = _8806.y;
                                        _20357.z = _8806.z;
                                        _8683 = _20357;
                                    }
                                }
                                _8677 = true;
                                _8678 = _8682 + (_8683.xyz * _8681);
                                break;
                            } while(false);
                            _8587 = _8678;
                        }
                        _8586 = vec4(_8587, _20021);
                        break;
                    } while(false);
                    vec3 _9110;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _9110 = _8586.xyz * _8586.w;
                            break;
                        }
                        _9110 = mix(_6439, _8586.xyz, vec3(_8586.w));
                        break;
                    } while(false);
                    float _6602 = 1.0 - clamp(dot(_6492, _6463), 0.0, 1.0);
                    float _6603 = _6602 * _6602;
                    float _6441;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _6441 = 1.0;
                    }
                    else
                    {
                        _6441 = _5438.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _6603) * _6603) * _6602), SceneWater_1.gWaterParams.y);
                    }
                    _5441 = max(_9110 - vec3(1.0), vec3(0.0)) * _6441;
                    vec3 _9166 = clamp(_9110, vec3(0.0), vec3(1.0));
                    vec3 _9134 = _9166 * 12.9200000762939453125;
                    vec3 _9138 = (pow(_9166, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _9128;
                    if (_9166.x <= 0.003130800090730190277099609375)
                    {
                        _9128 = _9134.x;
                    }
                    else
                    {
                        _9128 = _9138.x;
                    }
                    float _9129;
                    if (_9166.y <= 0.003130800090730190277099609375)
                    {
                        _9129 = _9134.y;
                    }
                    else
                    {
                        _9129 = _9138.y;
                    }
                    float _9130;
                    if (_9166.z <= 0.003130800090730190277099609375)
                    {
                        _9130 = _9134.z;
                    }
                    else
                    {
                        _9130 = _9138.z;
                    }
                    _5438 = vec4(vec3(_9128, _9129, _9130), _6441);
                }
            }
        }
        if (STAGES > 2)
        {
            if (S2_TEX != 0)
            {
                if (_6218 == 2)
                {
                    vec3 _9167;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _9167 = vNormal.xyz;
                    }
                    else
                    {
                        _9167 = _5454;
                    }
                    if (dot(_9167, vView.xyz) > 0.0)
                    {
                        _9167 = -_9167;
                    }
                    vec3 _9371 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9407 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9411 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9415 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9416 = cross(_9411, _9415);
                    vec3 _9425 = vec3(dot(_9371, _9416), dot(_9371, cross(_9415, _9407)), dot(_9371, cross(_9407, _9411))) / vec3(dot(_9407, _9416));
                    vec3 _9192 = -vView.xyz;
                    vec3 _9516 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9520 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9524 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9525 = cross(_9520, _9524);
                    vec3 _9194 = normalize(vec3(dot(_9192, _9525), dot(_9192, cross(_9524, _9516)), dot(_9192, cross(_9516, _9520))) / vec3(dot(_9516, _9525)));
                    vec3 _9625 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9629 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9633 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _9634 = cross(_9629, _9633);
                    vec3 _9197 = normalize(vec3(dot(_9167, _9634), dot(_9167, cross(_9633, _9625)), dot(_9167, cross(_9625, _9629))) / vec3(dot(_9625, _9634)));
                    vec3 _9202 = normalize(vec3(_9197.xy * 0.00999999977648258209228515625, _9197.z));
                    vec3 _9168;
                    if (abs(_9202.z) < 0.89999997615814208984375)
                    {
                        _9168 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _9168 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _9211 = normalize(cross(_9168, _9202));
                    vec2 _9215 = _6204 * SceneWater_1.gWaterParams.x;
                    vec3 _9223 = normalize((_9202 + (_9211 * _9215.x)) + (cross(_9202, _9211) * _9215.y));
                    vec3 _9225 = reflect(-_9194, _9223);
                    float _9226 = dot(_9225, _9202);
                    vec3 _9169;
                    if (_9226 < 0.0)
                    {
                        _9169 = normalize(_9225 - (_9202 * (2.0 * _9226)));
                    }
                    else
                    {
                        _9169 = _9225;
                    }
                    float _9733 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _9754 = vec4(_9425, 1.0);
                    vec3 _9762 = vec3(dot(_9754, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_9754, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_9754, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _9801 = _9762 + (vec3(dot(_9202, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9202, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9202, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_9762.z))));
                    vec3 _9250 = normalize(vec3(dot(_9169, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_9169, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_9169, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _9839 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19760;
                    float _19761;
                    float _19762;
                    float _19763;
                    float _19764;
                    do
                    {
                        vec2 _19796 = vec2(0.0);
                        float _19797 = 0.0;
                        float _19798 = 0.0;
                        float _19799 = 0.0;
                        float _19800 = 0.0;
                        bool _9861;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _9861 = true;
                        }
                        else
                        {
                            _9861 = _9733 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_9861)
                        {
                            _9861 = true;
                        }
                        else
                        {
                            _9861 = _9801.z <= 0.0500000007450580596923828125;
                        }
                        if (_9861)
                        {
                            _19760 = _19796;
                            _19761 = _19797;
                            _19762 = _19798;
                            _19763 = _19799;
                            _19764 = _19800;
                            break;
                        }
                        float _9916 = _9250.z;
                        float _9862;
                        if (_9916 < 0.0)
                        {
                            _9862 = min(SceneWater_1.gWaterSsr.params.z, (_9801.z - 0.0500000007450580596923828125) / (-_9916));
                        }
                        else
                        {
                            _9862 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_9862 <= 0.0)
                        {
                            _19760 = _19796;
                            _19761 = _19797;
                            _19762 = _19798;
                            _19763 = _19799;
                            _19764 = _19800;
                            break;
                        }
                        vec3 _9933 = _9801 + (_9250 * _9862);
                        float _10222 = _9801.z;
                        vec3 _10243 = vec3((((vec2(((_9801.x * SceneWater_1.gWaterSsr.projection.x) / _10222) + SceneWater_1.gWaterSsr.projection.z, -(((_9801.y * SceneWater_1.gWaterSsr.projection.y) / _10222) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10222);
                        float _10250 = _9933.z;
                        vec3 _10271 = vec3((((vec2(((_9933.x * SceneWater_1.gWaterSsr.projection.x) / _10250) + SceneWater_1.gWaterSsr.projection.z, -(((_9933.y * SceneWater_1.gWaterSsr.projection.y) / _10250) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _10250);
                        vec2 _9943 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _9945 = _10243.xy;
                        vec2 _9946 = _10271.xy - _9945;
                        float _9947 = length(_9946);
                        float _10275 = _9946.x;
                        float _10272;
                        if (_10275 > 0.0)
                        {
                            _10272 = min(1.0, (_9943.x - _10243.x) / _10275);
                        }
                        else
                        {
                            if (_10275 < 0.0)
                            {
                                _10272 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _10243.x) / _10275);
                            }
                            else
                            {
                                _10272 = 1.0;
                            }
                        }
                        float _10294 = _9946.y;
                        if (_10294 > 0.0)
                        {
                            _10272 = min(_10272, (_9943.y - _10243.y) / _10294);
                        }
                        else
                        {
                            if (_10294 < 0.0)
                            {
                                _10272 = min(_10272, (SceneWater_1.gWaterSsr.viewport.y - _10243.y) / _10294);
                            }
                        }
                        float _10315 = max(_10272, 0.0);
                        if ((_9947 * _10315) < 1.5)
                        {
                            _19760 = _19796;
                            _19761 = _19797;
                            _19762 = _19798;
                            _19763 = _19799;
                            _19764 = _19800;
                            break;
                        }
                        int _9956 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _9865 = -1.0;
                        _9861 = true;
                        bool _9863 = false;
                        float _9866 = _9801.z;
                        float _9867 = 0.0;
                        bool _9864 = true;
                        float _9868 = 0.0;
                        int _9869 = 0;
                        int _9870 = 0;
                        float _9958 = _10243.z;
                        float _9963 = float(_9956);
                        float _9967 = _10271.z - _9958;
                        float _9871;
                        float _9872;
                        bool _9873;
                        bool _9874;
                        bool _9875;
                        bool _9876;
                        bool _9877;
                        bool _9878;
                        bool _9879;
                        bool _9883;
                        float _9884;
                        float _9885;
                        for (;;)
                        {
                            if (!(_9869 < 128))
                            {
                                _9871 = -1.0;
                                break;
                            }
                            if (_9870 >= _9956)
                            {
                                _9871 = -1.0;
                                break;
                            }
                            float _9986 = (((float(_9870) + 1.0) - _9839) / _9963) * _10315;
                            float _9988 = 1.0 / mix(_9958, _10271.z, _9986);
                            float _9991 = (_9865 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_9861)
                            {
                                _9873 = !_9863;
                            }
                            else
                            {
                                _9873 = false;
                            }
                            if (_9873)
                            {
                                _9874 = _9865 > 0.0;
                            }
                            else
                            {
                                _9874 = false;
                            }
                            if (_9874)
                            {
                                _9875 = _9866 < _9991;
                            }
                            else
                            {
                                _9875 = false;
                            }
                            if (_9875)
                            {
                                _9876 = _9991 < _9988;
                            }
                            else
                            {
                                _9876 = false;
                            }
                            if (_9876)
                            {
                                float _10021 = ((1.0 / _9991) - _9958) / _9967;
                                if (_10021 > _9867)
                                {
                                    _9877 = _10021 < _9986;
                                }
                                else
                                {
                                    _9877 = false;
                                }
                                if (_9877)
                                {
                                    _9871 = _10021;
                                    _9872 = _9991;
                                }
                                else
                                {
                                    _9871 = _9986;
                                    _9872 = _9988;
                                }
                            }
                            else
                            {
                                _9877 = _9876;
                                _9871 = _9986;
                                _9872 = _9988;
                            }
                            if (!_9877)
                            {
                                _9870++;
                            }
                            if ((_9871 * _9947) >= 1.5)
                            {
                                float _10043 = _9871;
                                vec2 _10045 = mix(_9945, _10271.xy, vec2(_10043));
                                vec4 _10325 = texelFetch(tex11, ivec2(int(_10045.x), int(_10045.y)), 0);
                                float _10327 = _10325.w;
                                float _10048 = _9872 - _10327;
                                if (_10048 > 0.0)
                                {
                                    _9878 = _9861;
                                }
                                else
                                {
                                    _9878 = false;
                                }
                                if (_9878)
                                {
                                    _9879 = _10048 < (SceneWater_1.gWaterSsr.params.y + abs(_9872 - _9866));
                                }
                                else
                                {
                                    _9879 = false;
                                }
                                if (_9879)
                                {
                                    float _9880 = _9867;
                                    float _9881 = _9871;
                                    int _9882 = 0;
                                    for (;;)
                                    {
                                        if (!(_9882 < 5))
                                        {
                                            break;
                                        }
                                        float _10079 = (_9880 + _9881) * 0.5;
                                        vec2 _10083 = mix(_9945, _10271.xy, vec2(_10079));
                                        if ((1.0 / mix(_9958, _10271.z, _10079)) > texelFetch(tex11, ivec2(int(_10083.x), int(_10083.y)), 0).w)
                                        {
                                            _9884 = _9880;
                                            _9885 = _10079;
                                        }
                                        else
                                        {
                                            _9884 = _10079;
                                            _9885 = _9881;
                                        }
                                        _9880 = _9884;
                                        _9881 = _9885;
                                        _9882++;
                                        continue;
                                    }
                                    float _10101 = 1.0 / mix(_9958, _10271.z, _9880);
                                    float _10104 = 1.0 / mix(_9958, _10271.z, _9881);
                                    vec2 _10109 = mix(_9945, _10271.xy, vec2(_9881));
                                    if ((_10104 - texelFetch(tex11, ivec2(int(_10109.x), int(_10109.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_10104 - _10101)))
                                    {
                                        vec2 _10355 = mix(_9945, _10271.xy, vec2(_9880)) - vec2(0.5);
                                        vec2 _10356 = floor(_10355);
                                        vec2 _10357 = _10355 - _10356;
                                        vec2 _10359 = _10356 + vec2(0.5);
                                        vec2 _10361 = _10356 + vec2(1.5, 0.5);
                                        float _10363 = _10357.x;
                                        vec2 _10365 = _10356 + vec2(0.5, 1.5);
                                        vec2 _10367 = _10356 + vec2(1.5);
                                        float _10119 = _10101 - mix(mix(texelFetch(tex11, ivec2(int(_10359.x), int(_10359.y)), 0).w, texelFetch(tex11, ivec2(int(_10361.x), int(_10361.y)), 0).w, _10363), mix(texelFetch(tex11, ivec2(int(_10365.x), int(_10365.y)), 0).w, texelFetch(tex11, ivec2(int(_10367.x), int(_10367.y)), 0).w, _10363), _10357.y);
                                        vec2 _10423 = mix(_9945, _10271.xy, vec2(_9881)) - vec2(0.5);
                                        vec2 _10424 = floor(_10423);
                                        vec2 _10425 = _10423 - _10424;
                                        vec2 _10427 = _10424 + vec2(0.5);
                                        vec2 _10429 = _10424 + vec2(1.5, 0.5);
                                        float _10431 = _10425.x;
                                        vec2 _10433 = _10424 + vec2(0.5, 1.5);
                                        vec2 _10435 = _10424 + vec2(1.5);
                                        float _10124 = _10104 - mix(mix(texelFetch(tex11, ivec2(int(_10427.x), int(_10427.y)), 0).w, texelFetch(tex11, ivec2(int(_10429.x), int(_10429.y)), 0).w, _10431), mix(texelFetch(tex11, ivec2(int(_10433.x), int(_10433.y)), 0).w, texelFetch(tex11, ivec2(int(_10435.x), int(_10435.y)), 0).w, _10431), _10425.y);
                                        if (_10124 > _10119)
                                        {
                                            _9865 = max(_9880 + ((_9881 - _9880) * clamp((-_10119) / (_10124 - _10119), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _9865 = _9881;
                                        }
                                        _9871 = _9865;
                                        break;
                                    }
                                }
                                bool _10144 = _10048 <= 0.0;
                                if (_9864)
                                {
                                    _9883 = _10144;
                                }
                                else
                                {
                                    _9883 = false;
                                }
                                _9864 = _9883;
                                _9865 = _10327;
                                _9861 = _10144;
                            }
                            if (_9864)
                            {
                                _9868 = _9871;
                            }
                            _9863 = _9877;
                            _9866 = _9872;
                            _9867 = _9871;
                            _9869++;
                            continue;
                        }
                        if (_9871 < 0.0)
                        {
                            float _10494 = _9801.z;
                            float _10495 = _9933.z - _10494;
                            float _10488;
                            if (abs(_10495) > 9.9999997473787516355514526367188e-05)
                            {
                                _10488 = clamp(((1.0 / mix(_9958, _10271.z, _9868)) - _10494) / _10495, 0.0, 1.0);
                            }
                            else
                            {
                                _10488 = _9868;
                            }
                            float _10505 = _10488 * _9862;
                            _19800 = _10505;
                            _19760 = _19796;
                            _19761 = _19797;
                            _19762 = _19798;
                            _19763 = _19799;
                            _19764 = _10505;
                            break;
                        }
                        vec2 _19825 = mix(_9945, _10271.xy, vec2(_9871));
                        float _19826 = 1.0 / mix(_9958, _10271.z, _9871);
                        float _10512 = _9801.z;
                        float _10513 = _9933.z - _10512;
                        float _10506;
                        if (abs(_10513) > 9.9999997473787516355514526367188e-05)
                        {
                            _10506 = clamp(((1.0 / mix(_9958, _10271.z, _9871)) - _10512) / _10513, 0.0, 1.0);
                        }
                        else
                        {
                            _10506 = _9871;
                        }
                        float _10523 = _10506 * _9862;
                        float _19827 = _10523;
                        float _19829 = _10523;
                        vec2 _10190 = min(_19825 - SceneWater_1.gWaterSsr.viewport.xy, _9943 - _19825) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _9872 = clamp(min(_10190.x, _10190.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _9872 = 1.0;
                        }
                        _19760 = _19825;
                        _19761 = _19826;
                        _19762 = _19827;
                        _19763 = ((_9872 * clamp((_9916 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19827 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _9733));
                        _19764 = _19829;
                        break;
                    } while(false);
                    vec3 _19726;
                    bool _19727;
                    do
                    {
                        vec3 _19739 = _9169;
                        bool _19740 = false;
                        if (_19762 > 0.0)
                        {
                            vec3 _10537 = (_9425 + (_9169 * _19762)) - SceneWater_1.gWaterProbe.xyz;
                            float _10538 = length(_10537);
                            if (_10538 > 0.5)
                            {
                                vec3 _10542 = _10537 / vec3(_10538);
                                _19739 = _10542;
                                _19726 = _10542;
                                _19727 = _19740;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _10570;
                            do
                            {
                                vec3 _10571 = _9425;
                                int _10580 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_10580 == 1)
                                {
                                    vec3 _10590 = _10571;
                                    vec2 _10596 = abs(_10590.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _10601 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_10596.x, _10596.y));
                                    if (_10601 <= 0.0)
                                    {
                                        _10570 = _9169;
                                        break;
                                    }
                                    vec3 _10606 = _10571;
                                    _10606.z = clamp(_10606.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _10571 = _10606;
                                    float _10572;
                                    if (abs(_9169.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10572 = _9169.x;
                                    }
                                    else
                                    {
                                        _10572 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10573;
                                    if (abs(_9169.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10573 = _9169.y;
                                    }
                                    else
                                    {
                                        _10573 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10574;
                                    if (abs(_9169.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _10574 = _9169.z;
                                    }
                                    else
                                    {
                                        _10574 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _10631 = _10572;
                                    vec3 _10634 = vec3(_10631, _10573, _10574);
                                    vec3 _10641 = max((SceneWater_1.gWaterBoxMax.xyz - _10571) / _10634, (SceneWater_1.gWaterBoxMin.xyz - _10571) / _10634);
                                    float _10646 = min(_10641.x, min(_10641.y, _10641.z));
                                    if (_10646 <= 0.0)
                                    {
                                        _10570 = _9169;
                                        break;
                                    }
                                    vec3 _10654 = normalize((_10571 + (_9169 * _10646)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_9169.z > 0.0)
                                    {
                                        _10572 = _10601 * clamp((_10654.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _10572 = _10601;
                                    }
                                    _10570 = normalize(mix(_9169, _10654, vec3(_10572)));
                                    break;
                                }
                                if (_10580 == 2)
                                {
                                    vec3 _10678;
                                    do
                                    {
                                        vec3 _10682 = _10571 - SceneWater_1.gWaterProbe.xyz;
                                        float _10683 = dot(_10682, _9169);
                                        float _10686 = dot(_10682, _10682) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_10686 >= 0.0)
                                        {
                                            _10678 = _9169;
                                            break;
                                        }
                                        _10678 = normalize(_10682 + (_9169 * ((-_10683) + sqrt(max((_10683 * _10683) - _10686, 0.0)))));
                                        break;
                                    } while(false);
                                    _10570 = _10678;
                                    break;
                                }
                                _10570 = _9169;
                                break;
                            } while(false);
                            _19739 = _10570;
                            _19726 = _10570;
                            _19727 = _19740;
                            break;
                        }
                        _10701 = false;
                        vec3 _10527;
                        bool _10702;
                        do
                        {
                            _10527 = _9169;
                            float _10852 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _10716 = _9425 - SceneWater_1.gWaterProbe.xyz;
                            float _10718 = max(length(_10716), 0.5);
                            float _10703;
                            if (length(_10716) > 0.5)
                            {
                                _10703 = length(_10716) - textureLod(tex10, vec3(_10716.xzy), 0.0).w;
                            }
                            else
                            {
                                _10703 = -1.0;
                            }
                            float _10704;
                            if (_19764 > 0.0)
                            {
                                vec3 _10730 = _10716 + (_9169 * _19764);
                                vec3 _10883 = vec3(_10730.xzy);
                                vec3 _10885;
                                do
                                {
                                    vec3 _10889 = abs(_10883);
                                    float _10890 = _10889.x;
                                    float _10891 = _10889.y;
                                    float _10894 = max(_10890, max(_10891, _10889.z));
                                    vec3 _10896 = _10883 / vec3(_10894);
                                    vec3 _10911 = (((min(floor(((_10896 * 0.5) + vec3(0.5)) * _10852), vec3(_10852 - 1.0)) + vec3(0.5)) / vec3(_10852)) * 2.0) - vec3(1.0);
                                    if (_10890 >= _10894)
                                    {
                                        _10885 = vec3(_10896.x, _10911.yz);
                                        break;
                                    }
                                    if (_10891 >= _10894)
                                    {
                                        _10885 = vec3(_10911.x, _10896.y, _10911.z);
                                        break;
                                    }
                                    _10885 = vec3(_10911.xy, _10896.z);
                                    break;
                                } while(false);
                                _10703 = _19764;
                                _10704 = length(_10730) - textureLod(tex10, _10885, 0.0).w;
                            }
                            else
                            {
                                float _10727 = _10703;
                                _10703 = 0.0;
                                _10704 = _10727;
                            }
                            int _10705 = 1;
                            bool _10706;
                            float _10711;
                            vec3 _10949;
                            vec3 _11013;
                            for (;;)
                            {
                                bool _10735_ladder_break = false;
                                do
                                {
                                    if (!(_10705 <= 12))
                                    {
                                        _10735_ladder_break = true;
                                        break;
                                    }
                                    float _10744 = float(_10705) * 0.07916666567325592041015625;
                                    float _10747 = (_10718 * _10744) / (1.0 - _10744);
                                    if (_10747 <= _10703)
                                    {
                                        break;
                                    }
                                    vec3 _10753 = _10716 + (_9169 * _10747);
                                    vec3 _10947 = vec3(_10753.xzy);
                                    do
                                    {
                                        vec3 _10953 = abs(_10947);
                                        float _10954 = _10953.x;
                                        float _10955 = _10953.y;
                                        float _10958 = max(_10954, max(_10955, _10953.z));
                                        vec3 _10960 = _10947 / vec3(_10958);
                                        vec3 _10975 = (((min(floor(((_10960 * 0.5) + vec3(0.5)) * _10852), vec3(_10852 - 1.0)) + vec3(0.5)) / vec3(_10852)) * 2.0) - vec3(1.0);
                                        if (_10954 >= _10958)
                                        {
                                            _10949 = vec3(_10960.x, _10975.yz);
                                            break;
                                        }
                                        if (_10955 >= _10958)
                                        {
                                            _10949 = vec3(_10975.x, _10960.y, _10975.z);
                                            break;
                                        }
                                        _10949 = vec3(_10975.xy, _10960.z);
                                        break;
                                    } while(false);
                                    float _10941 = length(_10753) - textureLod(tex10, _10949, 0.0).w;
                                    if (_10941 >= 0.0)
                                    {
                                        _10706 = _10704 < 0.0;
                                    }
                                    else
                                    {
                                        _10706 = false;
                                    }
                                    if (_10706)
                                    {
                                        float _10707 = _10703;
                                        float _10708 = _10747;
                                        float _10709 = _10941;
                                        int _10710 = 0;
                                        for (;;)
                                        {
                                            if (!(_10710 < 5))
                                            {
                                                break;
                                            }
                                            float _10773 = _10708;
                                            float _10775 = (_10707 + _10773) * 0.5;
                                            vec3 _10777 = _10716 + (_9169 * _10775);
                                            vec3 _11011 = vec3(_10777.xzy);
                                            do
                                            {
                                                vec3 _11017 = abs(_11011);
                                                float _11018 = _11017.x;
                                                float _11019 = _11017.y;
                                                float _11022 = max(_11018, max(_11019, _11017.z));
                                                vec3 _11024 = _11011 / vec3(_11022);
                                                vec3 _11039 = (((min(floor(((_11024 * 0.5) + vec3(0.5)) * _10852), vec3(_10852 - 1.0)) + vec3(0.5)) / vec3(_10852)) * 2.0) - vec3(1.0);
                                                if (_11018 >= _11022)
                                                {
                                                    _11013 = vec3(_11024.x, _11039.yz);
                                                    break;
                                                }
                                                if (_11019 >= _11022)
                                                {
                                                    _11013 = vec3(_11039.x, _11024.y, _11039.z);
                                                    break;
                                                }
                                                _11013 = vec3(_11039.xy, _11024.z);
                                                break;
                                            } while(false);
                                            float _11005 = length(_10777) - textureLod(tex10, _11013, 0.0).w;
                                            if (_11005 >= 0.0)
                                            {
                                                _10708 = _10775;
                                                _10709 = _11005;
                                            }
                                            else
                                            {
                                                _10707 = _10775;
                                            }
                                            _10710++;
                                            continue;
                                        }
                                        vec3 _10791 = _10716 + (_9169 * _10708);
                                        if (_10709 <= ((0.5 + ((length(_10791) * 12.0) / _10852)) + (_10708 - _10707)))
                                        {
                                            vec3 _10806 = _10716 + (_9169 * _10707);
                                            float _11068 = length(_10806) - textureLod(tex10, vec3(_10806.xzy), 0.0).w;
                                            float _11083 = length(_10791) - textureLod(tex10, vec3(_10791.xzy), 0.0).w;
                                            if (_11083 > _11068)
                                            {
                                                _10711 = max(_10707 + ((_10708 - _10707) * clamp((-_11068) / (_11083 - _11068), -1.0, 2.0)), 0.5 * _10708);
                                            }
                                            else
                                            {
                                                _10711 = _10708;
                                            }
                                            _10527 = _10716 + (_9169 * _10711);
                                            _10701 = true;
                                            _10702 = true;
                                            _10735_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _10703 = _10747;
                                    _10704 = _10941;
                                    break;
                                } while(false);
                                if (_10735_ladder_break)
                                {
                                    break;
                                }
                                _10705++;
                                continue;
                            }
                            if (_10701)
                            {
                                break;
                            }
                            _10701 = true;
                            _10702 = false;
                            break;
                        } while(false);
                        if (_10702)
                        {
                            vec3 _10557 = normalize(_10527);
                            _19739 = _10557;
                            _19726 = _10557;
                            _19727 = _19740;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19740 = true;
                            vec3 _11091;
                            do
                            {
                                vec3 _11095 = _9425 - SceneWater_1.gWaterFarProbe.xyz;
                                float _11096 = dot(_11095, _9169);
                                float _11099 = dot(_11095, _11095) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_11099 >= 0.0)
                                {
                                    _11091 = _9169;
                                    break;
                                }
                                _11091 = normalize(_11095 + (_9169 * ((-_11096) + sqrt(max((_11096 * _11096) - _11099, 0.0)))));
                                break;
                            } while(false);
                            _19739 = _11091;
                        }
                        _19726 = _19739;
                        _19727 = _19740;
                        break;
                    } while(false);
                    vec3 _11119 = vec3(_19726.xzy);
                    float _11134 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _11136;
                    do
                    {
                        if (_19727)
                        {
                            _11136 = textureLod(tex14, _11119, _11134);
                            break;
                        }
                        _11136 = textureLod(tex10, _11119, _11134);
                        break;
                    } while(false);
                    vec3 _9170;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _11156 = vec2(max(_9733, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19699 = _9169;
                        vec3 _19700 = _9202;
                        vec2 _19703 = _11156 * _11156;
                        vec3 _11163 = _9202 - (_9169 * dot(_9202, _9169));
                        float _11164 = length(_11163);
                        vec3 _11151;
                        if (_11164 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_9169.z) < 0.89999997615814208984375)
                            {
                                _11151 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _11151 = vec3(1.0, 0.0, 0.0);
                            }
                            _11151 = normalize(cross(cross(_9169, _11151), _9169));
                        }
                        else
                        {
                            _11151 = _11163 / vec3(_11164);
                        }
                        vec3 _11185 = cross(_9169, _11151);
                        int _9171 = 0;
                        _9170 = _11136.xyz;
                        vec3 _11195;
                        bool _11196;
                        vec3 _11197;
                        for (;;)
                        {
                            if (!(_9171 < 32))
                            {
                                break;
                            }
                            if (_9171 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _11202 = SceneWater_1.gWaterLights.data[_9171].xyz - _9425;
                                float _11203 = length(_11202);
                                if (_11203 < 0.00999999977648258209228515625)
                                {
                                    _11195 = vec3(0.0);
                                    break;
                                }
                                vec3 _11208 = _11202 / vec3(_11203);
                                float _11210 = dot(_11208, _19699);
                                float _11214 = clamp(dot(_11208, _19700) * 20.0, 0.0, 1.0);
                                if (_11210 < 0.001000000047497451305389404296875)
                                {
                                    _11196 = true;
                                }
                                else
                                {
                                    _11196 = _11214 <= 0.0;
                                }
                                if (_11196)
                                {
                                    _11195 = vec3(0.0);
                                    break;
                                }
                                float _11226 = atan(SceneWater_1.gWaterLights.data[_9171].w / max(_11203, 5.0));
                                float _11227 = _11226 * _11226;
                                vec2 _11230 = _19703 + vec2(_11227);
                                vec2 _11237 = vec2(dot(_11208, _11185), dot(_11208, _11151)) / vec2(_11210);
                                float _11238 = _11237.x;
                                float _11240 = _11230.x;
                                float _11243 = _11237.y;
                                float _11245 = _11230.y;
                                float _11247 = (1.0 + ((_11238 * _11238) / _11240)) + ((_11243 * _11243) / _11245);
                                vec3 _11258 = SceneWater_1.gWaterLightColors.data[_9171].xyz * ((_11227 * _11214) / (((((sqrt(_11240 * _11245) * _11247) * _11247) * _11210) * _11210) * _11210));
                                if (max(_11258.x, max(_11258.y, _11258.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _11195 = vec3(0.0);
                                    break;
                                }
                                vec3 _11267 = SceneWater_1.gWaterLights.data[_9171].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _11268 = length(_11267);
                                if (_11268 > 0.00999999977648258209228515625)
                                {
                                    _11197 = _11258 * clamp(((textureLod(tex10, vec3((_11267 / vec3(_11268)).xzy), 0.0).w - _11268) / max(SceneWater_1.gWaterLightColors.data[_9171].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _11197 = _11258;
                                }
                                _11195 = _11197;
                                break;
                            } while(false);
                            _9171++;
                            _9170 += _11195;
                            continue;
                        }
                    }
                    else
                    {
                        _9170 = _11136.xyz;
                    }
                    vec4 _11315;
                    do
                    {
                        if (_19763 <= 0.0)
                        {
                            _11315 = vec4(0.0);
                            break;
                        }
                        float _11332 = ((_9733 * SceneWater_1.gWaterSsr.fade.y) * _19762) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19761, 0.0500000007450580596923828125)));
                        vec3 _11316;
                        if (false)
                        {
                            float _11348 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _11357 = clamp(log2(max(max(_11332, _11332 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _11317 = 0;
                            _11316 = vec3(0.0);
                            vec3 _11614;
                            float _11769;
                            float _11786;
                            float _11803;
                            for (;;)
                            {
                                if (!(_11317 < 4))
                                {
                                    break;
                                }
                                vec2 _11378 = vec2(_19760.x, clamp(_19760.y + ((((float(_11317) + _9839) * 0.5) - 1.0) * _11332), SceneWater_1.gWaterSsr.viewport.y, _11348));
                                _11613 = false;
                                do
                                {
                                    float _11627 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19761, 0.0500000007450580596923828125)));
                                    vec2 _11630 = _11378 / SceneWater_1.gWaterSsr.target.xy;
                                    int _11615 = 0;
                                    float _11616 = _11357;
                                    float _11617 = 1.0;
                                    vec3 _11618 = vec3(0.0);
                                    vec2 _11632 = _11378 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_11615 < 8))
                                        {
                                            break;
                                        }
                                        if (_11616 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _11646 = _11616;
                                        vec4 _11647 = textureLod(tex11, _11630, _11646);
                                        float _11774 = (0.25 + (0.0500000007450580596923828125 * _19761)) + (exp2(_11646) * _11627);
                                        float _11776 = abs(_11647.w - _19761);
                                        if (_11776 < (2.0 * _11774))
                                        {
                                            _11769 = clamp(2.0 - (_11776 / _11774), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11769 = 0.0;
                                        }
                                        float _11654 = _11617;
                                        float _11655 = _11769 * _11654;
                                        vec3 _11659 = _11618 + (_11647.xyz * _11655);
                                        float _11661 = _11654 - _11655;
                                        if (_11661 <= 0.001000000047497451305389404296875)
                                        {
                                            _11613 = true;
                                            _11614 = _11659;
                                            break;
                                        }
                                        _11615++;
                                        _11616 -= 1.0;
                                        _11617 = _11661;
                                        _11618 = _11659;
                                        continue;
                                    }
                                    if (_11613)
                                    {
                                        break;
                                    }
                                    vec4 _11676 = textureLod(tex11, _11630, 0.0);
                                    vec4 _11619 = _11676;
                                    float _11791 = (0.25 + (0.0500000007450580596923828125 * _19761)) + _11627;
                                    float _11793 = abs(_11676.w - _19761);
                                    if (_11793 < (2.0 * _11791))
                                    {
                                        _11786 = clamp(2.0 - (_11793 / _11791), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11786 = 0.0;
                                    }
                                    if (_11786 < 1.0)
                                    {
                                        vec2 _11682 = floor(_11632);
                                        vec2 _11683 = _11632 - _11682;
                                        int _11620 = 0;
                                        vec3 _11622 = vec3(0.0);
                                        float _11621 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_11620 < 4))
                                            {
                                                break;
                                            }
                                            int _11692 = _11620;
                                            vec2 _11698 = vec2(float(_11692 & 1), float(_11692 >> 1));
                                            vec2 _11701 = (_11682 + _11698) + vec2(0.5);
                                            vec4 _11709 = texelFetch(tex11, ivec2(int(_11701.x), int(_11701.y)), 0);
                                            vec2 _11713 = mix(vec2(1.0) - _11683, _11683, _11698);
                                            float _11808 = (0.25 + (0.0500000007450580596923828125 * _19761)) + _11627;
                                            float _11810 = abs(_11709.w - _19761);
                                            if (_11810 < (2.0 * _11808))
                                            {
                                                _11803 = clamp(2.0 - (_11810 / _11808), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _11803 = 0.0;
                                            }
                                            float _11719 = (_11713.x * _11713.y) * _11803;
                                            _11620++;
                                            _11622 += (_11709.xyz * _11719);
                                            _11621 += _11719;
                                            continue;
                                        }
                                        if (_11621 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _11739 = _11619;
                                            vec3 _11742 = mix(_11622 / vec3(_11621), _11739.xyz, vec3(_11786));
                                            vec4 _20377 = _11739;
                                            _20377.x = _11742.x;
                                            _20377.y = _11742.y;
                                            _20377.z = _11742.z;
                                            _11619 = _20377;
                                        }
                                    }
                                    _11613 = true;
                                    _11614 = _11618 + (_11619.xyz * _11617);
                                    break;
                                } while(false);
                                _11317++;
                                _11316 += _11614;
                                continue;
                            }
                            _11316 *= vec3(0.25);
                        }
                        else
                        {
                            _11406 = false;
                            vec3 _11407;
                            do
                            {
                                float _11420 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19761, 0.0500000007450580596923828125)));
                                vec2 _11423 = _19760 / SceneWater_1.gWaterSsr.target.xy;
                                int _11408 = 0;
                                float _11409 = clamp(log2(max(_11332, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _11410 = 1.0;
                                vec3 _11411 = vec3(0.0);
                                vec2 _11425 = _19760 - vec2(0.5);
                                float _11562;
                                for (;;)
                                {
                                    if (!(_11408 < 8))
                                    {
                                        break;
                                    }
                                    if (_11409 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _11439 = _11409;
                                    vec4 _11440 = textureLod(tex11, _11423, _11439);
                                    float _11567 = (0.25 + (0.0500000007450580596923828125 * _19761)) + (exp2(_11439) * _11420);
                                    float _11569 = abs(_11440.w - _19761);
                                    if (_11569 < (2.0 * _11567))
                                    {
                                        _11562 = clamp(2.0 - (_11569 / _11567), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _11562 = 0.0;
                                    }
                                    float _11447 = _11410;
                                    float _11448 = _11562 * _11447;
                                    vec3 _11452 = _11411 + (_11440.xyz * _11448);
                                    float _11454 = _11447 - _11448;
                                    if (_11454 <= 0.001000000047497451305389404296875)
                                    {
                                        _11406 = true;
                                        _11407 = _11452;
                                        break;
                                    }
                                    _11408++;
                                    _11409 -= 1.0;
                                    _11410 = _11454;
                                    _11411 = _11452;
                                    continue;
                                }
                                if (_11406)
                                {
                                    break;
                                }
                                vec4 _11469 = textureLod(tex11, _11423, 0.0);
                                vec4 _11412 = _11469;
                                float _11584 = (0.25 + (0.0500000007450580596923828125 * _19761)) + _11420;
                                float _11586 = abs(_11469.w - _19761);
                                float _11579;
                                if (_11586 < (2.0 * _11584))
                                {
                                    _11579 = clamp(2.0 - (_11586 / _11584), 0.0, 1.0);
                                }
                                else
                                {
                                    _11579 = 0.0;
                                }
                                if (_11579 < 1.0)
                                {
                                    vec2 _11475 = floor(_11425);
                                    vec2 _11476 = _11425 - _11475;
                                    int _11413 = 0;
                                    vec3 _11415 = vec3(0.0);
                                    float _11414 = 0.0;
                                    float _11596;
                                    for (;;)
                                    {
                                        if (!(_11413 < 4))
                                        {
                                            break;
                                        }
                                        int _11485 = _11413;
                                        vec2 _11491 = vec2(float(_11485 & 1), float(_11485 >> 1));
                                        vec2 _11494 = (_11475 + _11491) + vec2(0.5);
                                        vec4 _11502 = texelFetch(tex11, ivec2(int(_11494.x), int(_11494.y)), 0);
                                        vec2 _11506 = mix(vec2(1.0) - _11476, _11476, _11491);
                                        float _11601 = (0.25 + (0.0500000007450580596923828125 * _19761)) + _11420;
                                        float _11603 = abs(_11502.w - _19761);
                                        if (_11603 < (2.0 * _11601))
                                        {
                                            _11596 = clamp(2.0 - (_11603 / _11601), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _11596 = 0.0;
                                        }
                                        float _11512 = (_11506.x * _11506.y) * _11596;
                                        _11413++;
                                        _11415 += (_11502.xyz * _11512);
                                        _11414 += _11512;
                                        continue;
                                    }
                                    if (_11414 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _11532 = _11412;
                                        vec3 _11535 = mix(_11415 / vec3(_11414), _11532.xyz, vec3(_11579));
                                        vec4 _20371 = _11532;
                                        _20371.x = _11535.x;
                                        _20371.y = _11535.y;
                                        _20371.z = _11535.z;
                                        _11412 = _20371;
                                    }
                                }
                                _11406 = true;
                                _11407 = _11411 + (_11412.xyz * _11410);
                                break;
                            } while(false);
                            _11316 = _11407;
                        }
                        _11315 = vec4(_11316, _19763);
                        break;
                    } while(false);
                    vec3 _11839;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _11839 = _11315.xyz * _11315.w;
                            break;
                        }
                        _11839 = mix(_9170, _11315.xyz, vec3(_11315.w));
                        break;
                    } while(false);
                    float _9333 = 1.0 - clamp(dot(_9223, _9194), 0.0, 1.0);
                    float _9334 = _9333 * _9333;
                    float _9172;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _9172 = 1.0;
                    }
                    else
                    {
                        _9172 = _5439.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _9334) * _9334) * _9333), SceneWater_1.gWaterParams.y);
                    }
                    _5441 = max(_11839 - vec3(1.0), vec3(0.0)) * _9172;
                    vec3 _11895 = clamp(_11839, vec3(0.0), vec3(1.0));
                    vec3 _11863 = _11895 * 12.9200000762939453125;
                    vec3 _11867 = (pow(_11895, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _11857;
                    if (_11895.x <= 0.003130800090730190277099609375)
                    {
                        _11857 = _11863.x;
                    }
                    else
                    {
                        _11857 = _11867.x;
                    }
                    float _11858;
                    if (_11895.y <= 0.003130800090730190277099609375)
                    {
                        _11858 = _11863.y;
                    }
                    else
                    {
                        _11858 = _11867.y;
                    }
                    float _11859;
                    if (_11895.z <= 0.003130800090730190277099609375)
                    {
                        _11859 = _11863.z;
                    }
                    else
                    {
                        _11859 = _11867.z;
                    }
                    _5439 = vec4(vec3(_11857, _11858, _11859), _9172);
                }
            }
        }
        if (STAGES > 3)
        {
            if (S3_TEX != 0)
            {
                if (_6218 == 3)
                {
                    vec3 _11896;
                    if (dot(vNormal.xyz, vNormal.xyz) > 9.9999999747524270787835121154785e-07)
                    {
                        _11896 = vNormal.xyz;
                    }
                    else
                    {
                        _11896 = _5454;
                    }
                    if (dot(_11896, vView.xyz) > 0.0)
                    {
                        _11896 = -_11896;
                    }
                    vec3 _12100 = vView.xyz - (vec4(0.0, 0.0, 0.0, 1.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12136 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12140 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12144 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12145 = cross(_12140, _12144);
                    vec3 _12154 = vec3(dot(_12100, _12145), dot(_12100, cross(_12144, _12136)), dot(_12100, cross(_12136, _12140))) / vec3(dot(_12136, _12145));
                    vec3 _11921 = -vView.xyz;
                    vec3 _12245 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12249 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12253 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12254 = cross(_12249, _12253);
                    vec3 _11923 = normalize(vec3(dot(_11921, _12254), dot(_11921, cross(_12253, _12245)), dot(_11921, cross(_12245, _12249))) / vec3(dot(_12245, _12254)));
                    vec3 _12354 = (vec4(1.0, 0.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12358 = (vec4(0.0, 1.0, 0.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12362 = (vec4(0.0, 0.0, 1.0, 0.0) * mat4(vec4(SceneView_1.gView.data[0].x, SceneView_1.gView.data[1].x, SceneView_1.gView.data[2].x, SceneView_1.gView.data[3].x), vec4(SceneView_1.gView.data[0].y, SceneView_1.gView.data[1].y, SceneView_1.gView.data[2].y, SceneView_1.gView.data[3].y), vec4(SceneView_1.gView.data[0].z, SceneView_1.gView.data[1].z, SceneView_1.gView.data[2].z, SceneView_1.gView.data[3].z), vec4(SceneView_1.gView.data[0].w, SceneView_1.gView.data[1].w, SceneView_1.gView.data[2].w, SceneView_1.gView.data[3].w))).xyz;
                    vec3 _12363 = cross(_12358, _12362);
                    vec3 _11926 = normalize(vec3(dot(_11896, _12363), dot(_11896, cross(_12362, _12354)), dot(_11896, cross(_12354, _12358))) / vec3(dot(_12354, _12363)));
                    vec3 _11931 = normalize(vec3(_11926.xy * 0.00999999977648258209228515625, _11926.z));
                    vec3 _11897;
                    if (abs(_11931.z) < 0.89999997615814208984375)
                    {
                        _11897 = vec3(0.0, 0.0, 1.0);
                    }
                    else
                    {
                        _11897 = vec3(1.0, 0.0, 0.0);
                    }
                    vec3 _11940 = normalize(cross(_11897, _11931));
                    vec2 _11944 = _6205 * SceneWater_1.gWaterParams.x;
                    vec3 _11952 = normalize((_11931 + (_11940 * _11944.x)) + (cross(_11931, _11940) * _11944.y));
                    vec3 _11954 = reflect(-_11923, _11952);
                    float _11955 = dot(_11954, _11931);
                    vec3 _11898;
                    if (_11955 < 0.0)
                    {
                        _11898 = normalize(_11954 - (_11931 * (2.0 * _11955)));
                    }
                    else
                    {
                        _11898 = _11954;
                    }
                    float _12462 = sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0));
                    vec4 _12483 = vec4(_12154, 1.0);
                    vec3 _12491 = vec3(dot(_12483, SceneWater_1.gWaterSsr.worldToView.data[0]), dot(_12483, SceneWater_1.gWaterSsr.worldToView.data[1]), dot(_12483, SceneWater_1.gWaterSsr.worldToView.data[2]));
                    vec3 _12530 = _12491 + (vec3(dot(_11931, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11931, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11931, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)) * (0.0199999995529651641845703125 + (0.00200000009499490261077880859375 * abs(_12491.z))));
                    vec3 _11979 = normalize(vec3(dot(_11898, SceneWater_1.gWaterSsr.worldToView.data[0].xyz), dot(_11898, SceneWater_1.gWaterSsr.worldToView.data[1].xyz), dot(_11898, SceneWater_1.gWaterSsr.worldToView.data[2].xyz)));
                    float _12568 = fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                    vec2 _19502;
                    float _19503;
                    float _19504;
                    float _19505;
                    float _19506;
                    do
                    {
                        vec2 _19538 = vec2(0.0);
                        float _19539 = 0.0;
                        float _19540 = 0.0;
                        float _19541 = 0.0;
                        float _19542 = 0.0;
                        bool _12590;
                        if (SceneWater_1.gWaterSsr.target.w <= 0.0)
                        {
                            _12590 = true;
                        }
                        else
                        {
                            _12590 = _12462 >= SceneWater_1.gWaterSsr.params.w;
                        }
                        if (_12590)
                        {
                            _12590 = true;
                        }
                        else
                        {
                            _12590 = _12530.z <= 0.0500000007450580596923828125;
                        }
                        if (_12590)
                        {
                            _19502 = _19538;
                            _19503 = _19539;
                            _19504 = _19540;
                            _19505 = _19541;
                            _19506 = _19542;
                            break;
                        }
                        float _12645 = _11979.z;
                        float _12591;
                        if (_12645 < 0.0)
                        {
                            _12591 = min(SceneWater_1.gWaterSsr.params.z, (_12530.z - 0.0500000007450580596923828125) / (-_12645));
                        }
                        else
                        {
                            _12591 = SceneWater_1.gWaterSsr.params.z;
                        }
                        if (_12591 <= 0.0)
                        {
                            _19502 = _19538;
                            _19503 = _19539;
                            _19504 = _19540;
                            _19505 = _19541;
                            _19506 = _19542;
                            break;
                        }
                        vec3 _12662 = _12530 + (_11979 * _12591);
                        float _12951 = _12530.z;
                        vec3 _12972 = vec3((((vec2(((_12530.x * SceneWater_1.gWaterSsr.projection.x) / _12951) + SceneWater_1.gWaterSsr.projection.z, -(((_12530.y * SceneWater_1.gWaterSsr.projection.y) / _12951) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12951);
                        float _12979 = _12662.z;
                        vec3 _13000 = vec3((((vec2(((_12662.x * SceneWater_1.gWaterSsr.projection.x) / _12979) + SceneWater_1.gWaterSsr.projection.z, -(((_12662.y * SceneWater_1.gWaterSsr.projection.y) / _12979) + SceneWater_1.gWaterSsr.projection.w)) * 0.5) + vec2(0.5)) / SceneWater_1.gWaterSsr.viewport.zw) + SceneWater_1.gWaterSsr.viewport.xy, 1.0 / _12979);
                        vec2 _12672 = (SceneWater_1.gWaterSsr.viewport.xy + (vec2(1.0) / SceneWater_1.gWaterSsr.viewport.zw)) - vec2(1.0);
                        vec2 _12674 = _12972.xy;
                        vec2 _12675 = _13000.xy - _12674;
                        float _12676 = length(_12675);
                        float _13004 = _12675.x;
                        float _13001;
                        if (_13004 > 0.0)
                        {
                            _13001 = min(1.0, (_12672.x - _12972.x) / _13004);
                        }
                        else
                        {
                            if (_13004 < 0.0)
                            {
                                _13001 = min(1.0, (SceneWater_1.gWaterSsr.viewport.x - _12972.x) / _13004);
                            }
                            else
                            {
                                _13001 = 1.0;
                            }
                        }
                        float _13023 = _12675.y;
                        if (_13023 > 0.0)
                        {
                            _13001 = min(_13001, (_12672.y - _12972.y) / _13023);
                        }
                        else
                        {
                            if (_13023 < 0.0)
                            {
                                _13001 = min(_13001, (SceneWater_1.gWaterSsr.viewport.y - _12972.y) / _13023);
                            }
                        }
                        float _13044 = max(_13001, 0.0);
                        if ((_12676 * _13044) < 1.5)
                        {
                            _19502 = _19538;
                            _19503 = _19539;
                            _19504 = _19540;
                            _19505 = _19541;
                            _19506 = _19542;
                            break;
                        }
                        int _12685 = clamp(int(SceneWater_1.gWaterSsr.params.x), 1, 64);
                        float _12594 = -1.0;
                        _12590 = true;
                        bool _12592 = false;
                        float _12595 = _12530.z;
                        float _12596 = 0.0;
                        bool _12593 = true;
                        float _12597 = 0.0;
                        int _12598 = 0;
                        int _12599 = 0;
                        float _12687 = _12972.z;
                        float _12692 = float(_12685);
                        float _12696 = _13000.z - _12687;
                        float _12600;
                        float _12601;
                        bool _12602;
                        bool _12603;
                        bool _12604;
                        bool _12605;
                        bool _12606;
                        bool _12607;
                        bool _12608;
                        bool _12612;
                        float _12613;
                        float _12614;
                        for (;;)
                        {
                            if (!(_12598 < 128))
                            {
                                _12600 = -1.0;
                                break;
                            }
                            if (_12599 >= _12685)
                            {
                                _12600 = -1.0;
                                break;
                            }
                            float _12715 = (((float(_12599) + 1.0) - _12568) / _12692) * _13044;
                            float _12717 = 1.0 / mix(_12687, _13000.z, _12715);
                            float _12720 = (_12594 * 1.00499999523162841796875) + 0.0199999995529651641845703125;
                            if (_12590)
                            {
                                _12602 = !_12592;
                            }
                            else
                            {
                                _12602 = false;
                            }
                            if (_12602)
                            {
                                _12603 = _12594 > 0.0;
                            }
                            else
                            {
                                _12603 = false;
                            }
                            if (_12603)
                            {
                                _12604 = _12595 < _12720;
                            }
                            else
                            {
                                _12604 = false;
                            }
                            if (_12604)
                            {
                                _12605 = _12720 < _12717;
                            }
                            else
                            {
                                _12605 = false;
                            }
                            if (_12605)
                            {
                                float _12750 = ((1.0 / _12720) - _12687) / _12696;
                                if (_12750 > _12596)
                                {
                                    _12606 = _12750 < _12715;
                                }
                                else
                                {
                                    _12606 = false;
                                }
                                if (_12606)
                                {
                                    _12600 = _12750;
                                    _12601 = _12720;
                                }
                                else
                                {
                                    _12600 = _12715;
                                    _12601 = _12717;
                                }
                            }
                            else
                            {
                                _12606 = _12605;
                                _12600 = _12715;
                                _12601 = _12717;
                            }
                            if (!_12606)
                            {
                                _12599++;
                            }
                            if ((_12600 * _12676) >= 1.5)
                            {
                                float _12772 = _12600;
                                vec2 _12774 = mix(_12674, _13000.xy, vec2(_12772));
                                vec4 _13054 = texelFetch(tex11, ivec2(int(_12774.x), int(_12774.y)), 0);
                                float _13056 = _13054.w;
                                float _12777 = _12601 - _13056;
                                if (_12777 > 0.0)
                                {
                                    _12607 = _12590;
                                }
                                else
                                {
                                    _12607 = false;
                                }
                                if (_12607)
                                {
                                    _12608 = _12777 < (SceneWater_1.gWaterSsr.params.y + abs(_12601 - _12595));
                                }
                                else
                                {
                                    _12608 = false;
                                }
                                if (_12608)
                                {
                                    float _12609 = _12596;
                                    float _12610 = _12600;
                                    int _12611 = 0;
                                    for (;;)
                                    {
                                        if (!(_12611 < 5))
                                        {
                                            break;
                                        }
                                        float _12808 = (_12609 + _12610) * 0.5;
                                        vec2 _12812 = mix(_12674, _13000.xy, vec2(_12808));
                                        if ((1.0 / mix(_12687, _13000.z, _12808)) > texelFetch(tex11, ivec2(int(_12812.x), int(_12812.y)), 0).w)
                                        {
                                            _12613 = _12609;
                                            _12614 = _12808;
                                        }
                                        else
                                        {
                                            _12613 = _12808;
                                            _12614 = _12610;
                                        }
                                        _12609 = _12613;
                                        _12610 = _12614;
                                        _12611++;
                                        continue;
                                    }
                                    float _12830 = 1.0 / mix(_12687, _13000.z, _12609);
                                    float _12833 = 1.0 / mix(_12687, _13000.z, _12610);
                                    vec2 _12838 = mix(_12674, _13000.xy, vec2(_12610));
                                    if ((_12833 - texelFetch(tex11, ivec2(int(_12838.x), int(_12838.y)), 0).w) <= (SceneWater_1.gWaterSsr.params.y + abs(_12833 - _12830)))
                                    {
                                        vec2 _13084 = mix(_12674, _13000.xy, vec2(_12609)) - vec2(0.5);
                                        vec2 _13085 = floor(_13084);
                                        vec2 _13086 = _13084 - _13085;
                                        vec2 _13088 = _13085 + vec2(0.5);
                                        vec2 _13090 = _13085 + vec2(1.5, 0.5);
                                        float _13092 = _13086.x;
                                        vec2 _13094 = _13085 + vec2(0.5, 1.5);
                                        vec2 _13096 = _13085 + vec2(1.5);
                                        float _12848 = _12830 - mix(mix(texelFetch(tex11, ivec2(int(_13088.x), int(_13088.y)), 0).w, texelFetch(tex11, ivec2(int(_13090.x), int(_13090.y)), 0).w, _13092), mix(texelFetch(tex11, ivec2(int(_13094.x), int(_13094.y)), 0).w, texelFetch(tex11, ivec2(int(_13096.x), int(_13096.y)), 0).w, _13092), _13086.y);
                                        vec2 _13152 = mix(_12674, _13000.xy, vec2(_12610)) - vec2(0.5);
                                        vec2 _13153 = floor(_13152);
                                        vec2 _13154 = _13152 - _13153;
                                        vec2 _13156 = _13153 + vec2(0.5);
                                        vec2 _13158 = _13153 + vec2(1.5, 0.5);
                                        float _13160 = _13154.x;
                                        vec2 _13162 = _13153 + vec2(0.5, 1.5);
                                        vec2 _13164 = _13153 + vec2(1.5);
                                        float _12853 = _12833 - mix(mix(texelFetch(tex11, ivec2(int(_13156.x), int(_13156.y)), 0).w, texelFetch(tex11, ivec2(int(_13158.x), int(_13158.y)), 0).w, _13160), mix(texelFetch(tex11, ivec2(int(_13162.x), int(_13162.y)), 0).w, texelFetch(tex11, ivec2(int(_13164.x), int(_13164.y)), 0).w, _13160), _13154.y);
                                        if (_12853 > _12848)
                                        {
                                            _12594 = max(_12609 + ((_12610 - _12609) * clamp((-_12848) / (_12853 - _12848), -1.0, 2.0)), 0.0);
                                        }
                                        else
                                        {
                                            _12594 = _12610;
                                        }
                                        _12600 = _12594;
                                        break;
                                    }
                                }
                                bool _12873 = _12777 <= 0.0;
                                if (_12593)
                                {
                                    _12612 = _12873;
                                }
                                else
                                {
                                    _12612 = false;
                                }
                                _12593 = _12612;
                                _12594 = _13056;
                                _12590 = _12873;
                            }
                            if (_12593)
                            {
                                _12597 = _12600;
                            }
                            _12592 = _12606;
                            _12595 = _12601;
                            _12596 = _12600;
                            _12598++;
                            continue;
                        }
                        if (_12600 < 0.0)
                        {
                            float _13223 = _12530.z;
                            float _13224 = _12662.z - _13223;
                            float _13217;
                            if (abs(_13224) > 9.9999997473787516355514526367188e-05)
                            {
                                _13217 = clamp(((1.0 / mix(_12687, _13000.z, _12597)) - _13223) / _13224, 0.0, 1.0);
                            }
                            else
                            {
                                _13217 = _12597;
                            }
                            float _13234 = _13217 * _12591;
                            _19542 = _13234;
                            _19502 = _19538;
                            _19503 = _19539;
                            _19504 = _19540;
                            _19505 = _19541;
                            _19506 = _13234;
                            break;
                        }
                        vec2 _19567 = mix(_12674, _13000.xy, vec2(_12600));
                        float _19568 = 1.0 / mix(_12687, _13000.z, _12600);
                        float _13241 = _12530.z;
                        float _13242 = _12662.z - _13241;
                        float _13235;
                        if (abs(_13242) > 9.9999997473787516355514526367188e-05)
                        {
                            _13235 = clamp(((1.0 / mix(_12687, _13000.z, _12600)) - _13241) / _13242, 0.0, 1.0);
                        }
                        else
                        {
                            _13235 = _12600;
                        }
                        float _13252 = _13235 * _12591;
                        float _19569 = _13252;
                        float _19571 = _13252;
                        vec2 _12919 = min(_19567 - SceneWater_1.gWaterSsr.viewport.xy, _12672 - _19567) * SceneWater_1.gWaterSsr.viewport.zw;
                        if (SceneWater_1.gWaterSsr.fade.x > 0.0)
                        {
                            _12601 = clamp(min(_12919.x, _12919.y) / SceneWater_1.gWaterSsr.fade.x, 0.0, 1.0);
                        }
                        else
                        {
                            _12601 = 1.0;
                        }
                        _19502 = _19567;
                        _19503 = _19568;
                        _19504 = _19569;
                        _19505 = ((_12601 * clamp((_12645 + 0.3499999940395355224609375) * 2.857142925262451171875, 0.0, 1.0)) * clamp((1.0 - (_19569 / SceneWater_1.gWaterSsr.params.z)) * 4.0, 0.0, 1.0)) * (1.0 - smoothstep(SceneWater_1.gWaterSsr.params.w * 0.60000002384185791015625, SceneWater_1.gWaterSsr.params.w, _12462));
                        _19506 = _19571;
                        break;
                    } while(false);
                    vec3 _19468;
                    bool _19469;
                    do
                    {
                        vec3 _19481 = _11898;
                        bool _19482 = false;
                        if (_19504 > 0.0)
                        {
                            vec3 _13266 = (_12154 + (_11898 * _19504)) - SceneWater_1.gWaterProbe.xyz;
                            float _13267 = length(_13266);
                            if (_13267 > 0.5)
                            {
                                vec3 _13271 = _13266 / vec3(_13267);
                                _19481 = _13271;
                                _19468 = _13271;
                                _19469 = _19482;
                                break;
                            }
                        }
                        if (int(SceneWater_1.gWaterBoxMin.w + 0.5) != 3)
                        {
                            vec3 _13299;
                            do
                            {
                                vec3 _13300 = _12154;
                                int _13309 = int(SceneWater_1.gWaterBoxMin.w + 0.5);
                                if (_13309 == 1)
                                {
                                    vec3 _13319 = _13300;
                                    vec2 _13325 = abs(_13319.xy - ((SceneWater_1.gWaterBoxMin.xyz + SceneWater_1.gWaterBoxMax.xyz) * 0.5).xy) / max((SceneWater_1.gWaterBoxMax.xyz - SceneWater_1.gWaterBoxMin.xyz) * 0.5, vec3(9.9999997473787516355514526367188e-06)).xy;
                                    float _13330 = 1.0 - smoothstep(0.3499999940395355224609375, 1.0, max(_13325.x, _13325.y));
                                    if (_13330 <= 0.0)
                                    {
                                        _13299 = _11898;
                                        break;
                                    }
                                    vec3 _13335 = _13300;
                                    _13335.z = clamp(_13335.z, SceneWater_1.gWaterBoxMin.z + 0.00999999977648258209228515625, SceneWater_1.gWaterBoxMax.z - 0.00999999977648258209228515625);
                                    _13300 = _13335;
                                    float _13301;
                                    if (abs(_11898.x) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13301 = _11898.x;
                                    }
                                    else
                                    {
                                        _13301 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13302;
                                    if (abs(_11898.y) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13302 = _11898.y;
                                    }
                                    else
                                    {
                                        _13302 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13303;
                                    if (abs(_11898.z) > 9.9999997473787516355514526367188e-06)
                                    {
                                        _13303 = _11898.z;
                                    }
                                    else
                                    {
                                        _13303 = 9.9999997473787516355514526367188e-06;
                                    }
                                    float _13360 = _13301;
                                    vec3 _13363 = vec3(_13360, _13302, _13303);
                                    vec3 _13370 = max((SceneWater_1.gWaterBoxMax.xyz - _13300) / _13363, (SceneWater_1.gWaterBoxMin.xyz - _13300) / _13363);
                                    float _13375 = min(_13370.x, min(_13370.y, _13370.z));
                                    if (_13375 <= 0.0)
                                    {
                                        _13299 = _11898;
                                        break;
                                    }
                                    vec3 _13383 = normalize((_13300 + (_11898 * _13375)) - SceneWater_1.gWaterProbe.xyz);
                                    if (_11898.z > 0.0)
                                    {
                                        _13301 = _13330 * clamp((_13383.z + 0.100000001490116119384765625) * 10.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _13301 = _13330;
                                    }
                                    _13299 = normalize(mix(_11898, _13383, vec3(_13301)));
                                    break;
                                }
                                if (_13309 == 2)
                                {
                                    vec3 _13407;
                                    do
                                    {
                                        vec3 _13411 = _13300 - SceneWater_1.gWaterProbe.xyz;
                                        float _13412 = dot(_13411, _11898);
                                        float _13415 = dot(_13411, _13411) - (SceneWater_1.gWaterBoxMax.w * SceneWater_1.gWaterBoxMax.w);
                                        if (_13415 >= 0.0)
                                        {
                                            _13407 = _11898;
                                            break;
                                        }
                                        _13407 = normalize(_13411 + (_11898 * ((-_13412) + sqrt(max((_13412 * _13412) - _13415, 0.0)))));
                                        break;
                                    } while(false);
                                    _13299 = _13407;
                                    break;
                                }
                                _13299 = _11898;
                                break;
                            } while(false);
                            _19481 = _13299;
                            _19468 = _13299;
                            _19469 = _19482;
                            break;
                        }
                        _13430 = false;
                        vec3 _13256;
                        bool _13431;
                        do
                        {
                            _13256 = _11898;
                            float _13581 = float(uvec2(textureSize(tex10, 0)).x);
                            vec3 _13445 = _12154 - SceneWater_1.gWaterProbe.xyz;
                            float _13447 = max(length(_13445), 0.5);
                            float _13432;
                            if (length(_13445) > 0.5)
                            {
                                _13432 = length(_13445) - textureLod(tex10, vec3(_13445.xzy), 0.0).w;
                            }
                            else
                            {
                                _13432 = -1.0;
                            }
                            float _13433;
                            if (_19506 > 0.0)
                            {
                                vec3 _13459 = _13445 + (_11898 * _19506);
                                vec3 _13612 = vec3(_13459.xzy);
                                vec3 _13614;
                                do
                                {
                                    vec3 _13618 = abs(_13612);
                                    float _13619 = _13618.x;
                                    float _13620 = _13618.y;
                                    float _13623 = max(_13619, max(_13620, _13618.z));
                                    vec3 _13625 = _13612 / vec3(_13623);
                                    vec3 _13640 = (((min(floor(((_13625 * 0.5) + vec3(0.5)) * _13581), vec3(_13581 - 1.0)) + vec3(0.5)) / vec3(_13581)) * 2.0) - vec3(1.0);
                                    if (_13619 >= _13623)
                                    {
                                        _13614 = vec3(_13625.x, _13640.yz);
                                        break;
                                    }
                                    if (_13620 >= _13623)
                                    {
                                        _13614 = vec3(_13640.x, _13625.y, _13640.z);
                                        break;
                                    }
                                    _13614 = vec3(_13640.xy, _13625.z);
                                    break;
                                } while(false);
                                _13432 = _19506;
                                _13433 = length(_13459) - textureLod(tex10, _13614, 0.0).w;
                            }
                            else
                            {
                                float _13456 = _13432;
                                _13432 = 0.0;
                                _13433 = _13456;
                            }
                            int _13434 = 1;
                            bool _13435;
                            float _13440;
                            vec3 _13678;
                            vec3 _13742;
                            for (;;)
                            {
                                bool _13464_ladder_break = false;
                                do
                                {
                                    if (!(_13434 <= 12))
                                    {
                                        _13464_ladder_break = true;
                                        break;
                                    }
                                    float _13473 = float(_13434) * 0.07916666567325592041015625;
                                    float _13476 = (_13447 * _13473) / (1.0 - _13473);
                                    if (_13476 <= _13432)
                                    {
                                        break;
                                    }
                                    vec3 _13482 = _13445 + (_11898 * _13476);
                                    vec3 _13676 = vec3(_13482.xzy);
                                    do
                                    {
                                        vec3 _13682 = abs(_13676);
                                        float _13683 = _13682.x;
                                        float _13684 = _13682.y;
                                        float _13687 = max(_13683, max(_13684, _13682.z));
                                        vec3 _13689 = _13676 / vec3(_13687);
                                        vec3 _13704 = (((min(floor(((_13689 * 0.5) + vec3(0.5)) * _13581), vec3(_13581 - 1.0)) + vec3(0.5)) / vec3(_13581)) * 2.0) - vec3(1.0);
                                        if (_13683 >= _13687)
                                        {
                                            _13678 = vec3(_13689.x, _13704.yz);
                                            break;
                                        }
                                        if (_13684 >= _13687)
                                        {
                                            _13678 = vec3(_13704.x, _13689.y, _13704.z);
                                            break;
                                        }
                                        _13678 = vec3(_13704.xy, _13689.z);
                                        break;
                                    } while(false);
                                    float _13670 = length(_13482) - textureLod(tex10, _13678, 0.0).w;
                                    if (_13670 >= 0.0)
                                    {
                                        _13435 = _13433 < 0.0;
                                    }
                                    else
                                    {
                                        _13435 = false;
                                    }
                                    if (_13435)
                                    {
                                        float _13436 = _13432;
                                        float _13437 = _13476;
                                        float _13438 = _13670;
                                        int _13439 = 0;
                                        for (;;)
                                        {
                                            if (!(_13439 < 5))
                                            {
                                                break;
                                            }
                                            float _13502 = _13437;
                                            float _13504 = (_13436 + _13502) * 0.5;
                                            vec3 _13506 = _13445 + (_11898 * _13504);
                                            vec3 _13740 = vec3(_13506.xzy);
                                            do
                                            {
                                                vec3 _13746 = abs(_13740);
                                                float _13747 = _13746.x;
                                                float _13748 = _13746.y;
                                                float _13751 = max(_13747, max(_13748, _13746.z));
                                                vec3 _13753 = _13740 / vec3(_13751);
                                                vec3 _13768 = (((min(floor(((_13753 * 0.5) + vec3(0.5)) * _13581), vec3(_13581 - 1.0)) + vec3(0.5)) / vec3(_13581)) * 2.0) - vec3(1.0);
                                                if (_13747 >= _13751)
                                                {
                                                    _13742 = vec3(_13753.x, _13768.yz);
                                                    break;
                                                }
                                                if (_13748 >= _13751)
                                                {
                                                    _13742 = vec3(_13768.x, _13753.y, _13768.z);
                                                    break;
                                                }
                                                _13742 = vec3(_13768.xy, _13753.z);
                                                break;
                                            } while(false);
                                            float _13734 = length(_13506) - textureLod(tex10, _13742, 0.0).w;
                                            if (_13734 >= 0.0)
                                            {
                                                _13437 = _13504;
                                                _13438 = _13734;
                                            }
                                            else
                                            {
                                                _13436 = _13504;
                                            }
                                            _13439++;
                                            continue;
                                        }
                                        vec3 _13520 = _13445 + (_11898 * _13437);
                                        if (_13438 <= ((0.5 + ((length(_13520) * 12.0) / _13581)) + (_13437 - _13436)))
                                        {
                                            vec3 _13535 = _13445 + (_11898 * _13436);
                                            float _13797 = length(_13535) - textureLod(tex10, vec3(_13535.xzy), 0.0).w;
                                            float _13812 = length(_13520) - textureLod(tex10, vec3(_13520.xzy), 0.0).w;
                                            if (_13812 > _13797)
                                            {
                                                _13440 = max(_13436 + ((_13437 - _13436) * clamp((-_13797) / (_13812 - _13797), -1.0, 2.0)), 0.5 * _13437);
                                            }
                                            else
                                            {
                                                _13440 = _13437;
                                            }
                                            _13256 = _13445 + (_11898 * _13440);
                                            _13430 = true;
                                            _13431 = true;
                                            _13464_ladder_break = true;
                                            break;
                                        }
                                    }
                                    _13432 = _13476;
                                    _13433 = _13670;
                                    break;
                                } while(false);
                                if (_13464_ladder_break)
                                {
                                    break;
                                }
                                _13434++;
                                continue;
                            }
                            if (_13430)
                            {
                                break;
                            }
                            _13430 = true;
                            _13431 = false;
                            break;
                        } while(false);
                        if (_13431)
                        {
                            vec3 _13286 = normalize(_13256);
                            _19481 = _13286;
                            _19468 = _13286;
                            _19469 = _19482;
                            break;
                        }
                        if (SceneWater_1.gWaterFarProbe.w > 0.0)
                        {
                            _19482 = true;
                            vec3 _13820;
                            do
                            {
                                vec3 _13824 = _12154 - SceneWater_1.gWaterFarProbe.xyz;
                                float _13825 = dot(_13824, _11898);
                                float _13828 = dot(_13824, _13824) - (SceneWater_1.gWaterFarProbe.w * SceneWater_1.gWaterFarProbe.w);
                                if (_13828 >= 0.0)
                                {
                                    _13820 = _11898;
                                    break;
                                }
                                _13820 = normalize(_13824 + (_11898 * ((-_13825) + sqrt(max((_13825 * _13825) - _13828, 0.0)))));
                                break;
                            } while(false);
                            _19481 = _13820;
                        }
                        _19468 = _19481;
                        _19469 = _19482;
                        break;
                    } while(false);
                    vec3 _13848 = vec3(_19468.xzy);
                    float _13863 = sqrt(clamp(sqrt(2.0 / (max(SceneWater_1.gWaterParams.w, 0.0) + 2.0)), 0.0, 1.0)) * SceneWater_1.gWaterProbe.w;
                    vec4 _13865;
                    do
                    {
                        if (_19469)
                        {
                            _13865 = textureLod(tex14, _13848, _13863);
                            break;
                        }
                        _13865 = textureLod(tex10, _13848, _13863);
                        break;
                    } while(false);
                    vec3 _11899;
                    if (SceneWater_1.gWaterLightCount.x > 0)
                    {
                        vec2 _13885 = vec2(max(_12462, 0.00200000009499490261077880859375)) * 2.0;
                        vec3 _19441 = _11898;
                        vec3 _19442 = _11931;
                        vec2 _19445 = _13885 * _13885;
                        vec3 _13892 = _11931 - (_11898 * dot(_11931, _11898));
                        float _13893 = length(_13892);
                        vec3 _13880;
                        if (_13893 < 9.9999997473787516355514526367188e-06)
                        {
                            if (abs(_11898.z) < 0.89999997615814208984375)
                            {
                                _13880 = vec3(0.0, 0.0, 1.0);
                            }
                            else
                            {
                                _13880 = vec3(1.0, 0.0, 0.0);
                            }
                            _13880 = normalize(cross(cross(_11898, _13880), _11898));
                        }
                        else
                        {
                            _13880 = _13892 / vec3(_13893);
                        }
                        vec3 _13914 = cross(_11898, _13880);
                        int _11900 = 0;
                        _11899 = _13865.xyz;
                        vec3 _13924;
                        bool _13925;
                        vec3 _13926;
                        for (;;)
                        {
                            if (!(_11900 < 32))
                            {
                                break;
                            }
                            if (_11900 >= SceneWater_1.gWaterLightCount.x)
                            {
                                break;
                            }
                            do
                            {
                                vec3 _13931 = SceneWater_1.gWaterLights.data[_11900].xyz - _12154;
                                float _13932 = length(_13931);
                                if (_13932 < 0.00999999977648258209228515625)
                                {
                                    _13924 = vec3(0.0);
                                    break;
                                }
                                vec3 _13937 = _13931 / vec3(_13932);
                                float _13939 = dot(_13937, _19441);
                                float _13943 = clamp(dot(_13937, _19442) * 20.0, 0.0, 1.0);
                                if (_13939 < 0.001000000047497451305389404296875)
                                {
                                    _13925 = true;
                                }
                                else
                                {
                                    _13925 = _13943 <= 0.0;
                                }
                                if (_13925)
                                {
                                    _13924 = vec3(0.0);
                                    break;
                                }
                                float _13955 = atan(SceneWater_1.gWaterLights.data[_11900].w / max(_13932, 5.0));
                                float _13956 = _13955 * _13955;
                                vec2 _13959 = _19445 + vec2(_13956);
                                vec2 _13966 = vec2(dot(_13937, _13914), dot(_13937, _13880)) / vec2(_13939);
                                float _13967 = _13966.x;
                                float _13969 = _13959.x;
                                float _13972 = _13966.y;
                                float _13974 = _13959.y;
                                float _13976 = (1.0 + ((_13967 * _13967) / _13969)) + ((_13972 * _13972) / _13974);
                                vec3 _13987 = SceneWater_1.gWaterLightColors.data[_11900].xyz * ((_13956 * _13943) / (((((sqrt(_13969 * _13974) * _13976) * _13976) * _13939) * _13939) * _13939));
                                if (max(_13987.x, max(_13987.y, _13987.z)) < 9.9999997473787516355514526367188e-05)
                                {
                                    _13924 = vec3(0.0);
                                    break;
                                }
                                vec3 _13996 = SceneWater_1.gWaterLights.data[_11900].xyz - SceneWater_1.gWaterProbe.xyz;
                                float _13997 = length(_13996);
                                if (_13997 > 0.00999999977648258209228515625)
                                {
                                    _13926 = _13987 * clamp(((textureLod(tex10, vec3((_13996 / vec3(_13997)).xzy), 0.0).w - _13997) / max(SceneWater_1.gWaterLightColors.data[_11900].w, 0.00999999977648258209228515625)) + 1.0, 0.0, 1.0);
                                }
                                else
                                {
                                    _13926 = _13987;
                                }
                                _13924 = _13926;
                                break;
                            } while(false);
                            _11900++;
                            _11899 += _13924;
                            continue;
                        }
                    }
                    else
                    {
                        _11899 = _13865.xyz;
                    }
                    vec4 _14044;
                    do
                    {
                        if (_19505 <= 0.0)
                        {
                            _14044 = vec4(0.0);
                            break;
                        }
                        float _14061 = ((_12462 * SceneWater_1.gWaterSsr.fade.y) * _19504) * ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19503, 0.0500000007450580596923828125)));
                        vec3 _14045;
                        if (false)
                        {
                            float _14077 = (SceneWater_1.gWaterSsr.viewport.y + (1.0 / SceneWater_1.gWaterSsr.viewport.w)) - 1.0;
                            float _14086 = clamp(log2(max(max(_14061, _14061 * 0.5), 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                            int _14046 = 0;
                            _14045 = vec3(0.0);
                            vec3 _14343;
                            float _14498;
                            float _14515;
                            float _14532;
                            for (;;)
                            {
                                if (!(_14046 < 4))
                                {
                                    break;
                                }
                                vec2 _14107 = vec2(_19502.x, clamp(_19502.y + ((((float(_14046) + _12568) * 0.5) - 1.0) * _14061), SceneWater_1.gWaterSsr.viewport.y, _14077));
                                _14342 = false;
                                do
                                {
                                    float _14356 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19503, 0.0500000007450580596923828125)));
                                    vec2 _14359 = _14107 / SceneWater_1.gWaterSsr.target.xy;
                                    int _14344 = 0;
                                    float _14345 = _14086;
                                    float _14346 = 1.0;
                                    vec3 _14347 = vec3(0.0);
                                    vec2 _14361 = _14107 - vec2(0.5);
                                    for (;;)
                                    {
                                        if (!(_14344 < 8))
                                        {
                                            break;
                                        }
                                        if (_14345 <= 0.0)
                                        {
                                            break;
                                        }
                                        float _14375 = _14345;
                                        vec4 _14376 = textureLod(tex11, _14359, _14375);
                                        float _14503 = (0.25 + (0.0500000007450580596923828125 * _19503)) + (exp2(_14375) * _14356);
                                        float _14505 = abs(_14376.w - _19503);
                                        if (_14505 < (2.0 * _14503))
                                        {
                                            _14498 = clamp(2.0 - (_14505 / _14503), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14498 = 0.0;
                                        }
                                        float _14383 = _14346;
                                        float _14384 = _14498 * _14383;
                                        vec3 _14388 = _14347 + (_14376.xyz * _14384);
                                        float _14390 = _14383 - _14384;
                                        if (_14390 <= 0.001000000047497451305389404296875)
                                        {
                                            _14342 = true;
                                            _14343 = _14388;
                                            break;
                                        }
                                        _14344++;
                                        _14345 -= 1.0;
                                        _14346 = _14390;
                                        _14347 = _14388;
                                        continue;
                                    }
                                    if (_14342)
                                    {
                                        break;
                                    }
                                    vec4 _14405 = textureLod(tex11, _14359, 0.0);
                                    vec4 _14348 = _14405;
                                    float _14520 = (0.25 + (0.0500000007450580596923828125 * _19503)) + _14356;
                                    float _14522 = abs(_14405.w - _19503);
                                    if (_14522 < (2.0 * _14520))
                                    {
                                        _14515 = clamp(2.0 - (_14522 / _14520), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14515 = 0.0;
                                    }
                                    if (_14515 < 1.0)
                                    {
                                        vec2 _14411 = floor(_14361);
                                        vec2 _14412 = _14361 - _14411;
                                        int _14349 = 0;
                                        vec3 _14351 = vec3(0.0);
                                        float _14350 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_14349 < 4))
                                            {
                                                break;
                                            }
                                            int _14421 = _14349;
                                            vec2 _14427 = vec2(float(_14421 & 1), float(_14421 >> 1));
                                            vec2 _14430 = (_14411 + _14427) + vec2(0.5);
                                            vec4 _14438 = texelFetch(tex11, ivec2(int(_14430.x), int(_14430.y)), 0);
                                            vec2 _14442 = mix(vec2(1.0) - _14412, _14412, _14427);
                                            float _14537 = (0.25 + (0.0500000007450580596923828125 * _19503)) + _14356;
                                            float _14539 = abs(_14438.w - _19503);
                                            if (_14539 < (2.0 * _14537))
                                            {
                                                _14532 = clamp(2.0 - (_14539 / _14537), 0.0, 1.0);
                                            }
                                            else
                                            {
                                                _14532 = 0.0;
                                            }
                                            float _14448 = (_14442.x * _14442.y) * _14532;
                                            _14349++;
                                            _14351 += (_14438.xyz * _14448);
                                            _14350 += _14448;
                                            continue;
                                        }
                                        if (_14350 > 0.001000000047497451305389404296875)
                                        {
                                            vec4 _14468 = _14348;
                                            vec3 _14471 = mix(_14351 / vec3(_14350), _14468.xyz, vec3(_14515));
                                            vec4 _20391 = _14468;
                                            _20391.x = _14471.x;
                                            _20391.y = _14471.y;
                                            _20391.z = _14471.z;
                                            _14348 = _20391;
                                        }
                                    }
                                    _14342 = true;
                                    _14343 = _14347 + (_14348.xyz * _14346);
                                    break;
                                } while(false);
                                _14046++;
                                _14045 += _14343;
                                continue;
                            }
                            _14045 *= vec3(0.25);
                        }
                        else
                        {
                            _14135 = false;
                            vec3 _14136;
                            do
                            {
                                float _14149 = 1.0 / ((SceneWater_1.gWaterSsr.projection.y * 0.5) / (SceneWater_1.gWaterSsr.viewport.w * max(_19503, 0.0500000007450580596923828125)));
                                vec2 _14152 = _19502 / SceneWater_1.gWaterSsr.target.xy;
                                int _14137 = 0;
                                float _14138 = clamp(log2(max(_14061, 1.0)), 0.0, SceneWater_1.gWaterSsr.target.z);
                                float _14139 = 1.0;
                                vec3 _14140 = vec3(0.0);
                                vec2 _14154 = _19502 - vec2(0.5);
                                float _14291;
                                for (;;)
                                {
                                    if (!(_14137 < 8))
                                    {
                                        break;
                                    }
                                    if (_14138 <= 0.0)
                                    {
                                        break;
                                    }
                                    float _14168 = _14138;
                                    vec4 _14169 = textureLod(tex11, _14152, _14168);
                                    float _14296 = (0.25 + (0.0500000007450580596923828125 * _19503)) + (exp2(_14168) * _14149);
                                    float _14298 = abs(_14169.w - _19503);
                                    if (_14298 < (2.0 * _14296))
                                    {
                                        _14291 = clamp(2.0 - (_14298 / _14296), 0.0, 1.0);
                                    }
                                    else
                                    {
                                        _14291 = 0.0;
                                    }
                                    float _14176 = _14139;
                                    float _14177 = _14291 * _14176;
                                    vec3 _14181 = _14140 + (_14169.xyz * _14177);
                                    float _14183 = _14176 - _14177;
                                    if (_14183 <= 0.001000000047497451305389404296875)
                                    {
                                        _14135 = true;
                                        _14136 = _14181;
                                        break;
                                    }
                                    _14137++;
                                    _14138 -= 1.0;
                                    _14139 = _14183;
                                    _14140 = _14181;
                                    continue;
                                }
                                if (_14135)
                                {
                                    break;
                                }
                                vec4 _14198 = textureLod(tex11, _14152, 0.0);
                                vec4 _14141 = _14198;
                                float _14313 = (0.25 + (0.0500000007450580596923828125 * _19503)) + _14149;
                                float _14315 = abs(_14198.w - _19503);
                                float _14308;
                                if (_14315 < (2.0 * _14313))
                                {
                                    _14308 = clamp(2.0 - (_14315 / _14313), 0.0, 1.0);
                                }
                                else
                                {
                                    _14308 = 0.0;
                                }
                                if (_14308 < 1.0)
                                {
                                    vec2 _14204 = floor(_14154);
                                    vec2 _14205 = _14154 - _14204;
                                    int _14142 = 0;
                                    vec3 _14144 = vec3(0.0);
                                    float _14143 = 0.0;
                                    float _14325;
                                    for (;;)
                                    {
                                        if (!(_14142 < 4))
                                        {
                                            break;
                                        }
                                        int _14214 = _14142;
                                        vec2 _14220 = vec2(float(_14214 & 1), float(_14214 >> 1));
                                        vec2 _14223 = (_14204 + _14220) + vec2(0.5);
                                        vec4 _14231 = texelFetch(tex11, ivec2(int(_14223.x), int(_14223.y)), 0);
                                        vec2 _14235 = mix(vec2(1.0) - _14205, _14205, _14220);
                                        float _14330 = (0.25 + (0.0500000007450580596923828125 * _19503)) + _14149;
                                        float _14332 = abs(_14231.w - _19503);
                                        if (_14332 < (2.0 * _14330))
                                        {
                                            _14325 = clamp(2.0 - (_14332 / _14330), 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _14325 = 0.0;
                                        }
                                        float _14241 = (_14235.x * _14235.y) * _14325;
                                        _14142++;
                                        _14144 += (_14231.xyz * _14241);
                                        _14143 += _14241;
                                        continue;
                                    }
                                    if (_14143 > 0.001000000047497451305389404296875)
                                    {
                                        vec4 _14261 = _14141;
                                        vec3 _14264 = mix(_14144 / vec3(_14143), _14261.xyz, vec3(_14308));
                                        vec4 _20385 = _14261;
                                        _20385.x = _14264.x;
                                        _20385.y = _14264.y;
                                        _20385.z = _14264.z;
                                        _14141 = _20385;
                                    }
                                }
                                _14135 = true;
                                _14136 = _14140 + (_14141.xyz * _14139);
                                break;
                            } while(false);
                            _14045 = _14136;
                        }
                        _14044 = vec4(_14045, _19505);
                        break;
                    } while(false);
                    vec3 _14568;
                    do
                    {
                        if (SceneWater_1.gWaterSsr.fade.z > 0.5)
                        {
                            _14568 = _14044.xyz * _14044.w;
                            break;
                        }
                        _14568 = mix(_11899, _14044.xyz, vec3(_14044.w));
                        break;
                    } while(false);
                    float _12062 = 1.0 - clamp(dot(_11952, _11923), 0.0, 1.0);
                    float _12063 = _12062 * _12062;
                    float _11901;
                    if (SceneWater_1.gWaterDebug.x > 0.5)
                    {
                        _11901 = 1.0;
                    }
                    else
                    {
                        _11901 = _5440.w * mix(1.0, SceneWater_1.gWaterParams.z + ((((1.0 - SceneWater_1.gWaterParams.z) * _12063) * _12063) * _12062), SceneWater_1.gWaterParams.y);
                    }
                    _5441 = max(_14568 - vec3(1.0), vec3(0.0)) * _11901;
                    vec3 _14624 = clamp(_14568, vec3(0.0), vec3(1.0));
                    vec3 _14592 = _14624 * 12.9200000762939453125;
                    vec3 _14596 = (pow(_14624, vec3(0.4166666567325592041015625)) * 1.05499994754791259765625) - vec3(0.054999999701976776123046875);
                    float _14586;
                    if (_14624.x <= 0.003130800090730190277099609375)
                    {
                        _14586 = _14592.x;
                    }
                    else
                    {
                        _14586 = _14596.x;
                    }
                    float _14587;
                    if (_14624.y <= 0.003130800090730190277099609375)
                    {
                        _14587 = _14592.y;
                    }
                    else
                    {
                        _14587 = _14596.y;
                    }
                    float _14588;
                    if (_14624.z <= 0.003130800090730190277099609375)
                    {
                        _14588 = _14592.z;
                    }
                    else
                    {
                        _14588 = _14596.z;
                    }
                    _5440 = vec4(vec3(_14586, _14587, _14588), _11901);
                }
            }
        }
        break;
    } while(false);
    if (lit)
    {
        _5432 = _203;
    }
    else
    {
        _5432 = vDiffuse;
    }
    vec4 _14625;
    if (STAGES > 0)
    {
        int _14665 = S0_COLOR_ARG1 & 15;
        vec4 _14662;
        if (_14665 == 0)
        {
            _14662 = _5432;
        }
        else
        {
            if (_14665 == 2)
            {
                _14662 = _5941;
            }
            else
            {
                if (_14665 == 3)
                {
                    _14662 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14662 = _5432;
                }
            }
        }
        int _14682 = S0_COLOR_ARG2 & 15;
        vec4 _14679;
        if (_14682 == 0)
        {
            _14679 = _5432;
        }
        else
        {
            if (_14682 == 2)
            {
                _14679 = _5941;
            }
            else
            {
                if (_14682 == 3)
                {
                    _14679 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14679 = _5432;
                }
            }
        }
        vec4 _14696;
        if (S0_COLOR_OP == 2)
        {
            _14696 = _14662;
        }
        else
        {
            if (S0_COLOR_OP == 3)
            {
                _14696 = _14679;
            }
            else
            {
                if (S0_COLOR_OP == 4)
                {
                    _14696 = _14662 * _14679;
                }
                else
                {
                    if (S0_COLOR_OP == 5)
                    {
                        _14696 = (_14662 * _14679) * 2.0;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 7)
                        {
                            _14696 = _14662 + _14679;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 13)
                            {
                                _14696 = mix(_14679, _14662, vec4(_5941.w));
                            }
                            else
                            {
                                if (S0_COLOR_OP == 14)
                                {
                                    _14696 = mix(_14679, _14662, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 16)
                                    {
                                        _14696 = mix(_14679, _14662, vec4(_5432.w));
                                    }
                                    else
                                    {
                                        _14696 = _5432;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14748 = S0_ALPHA_ARG1 & 15;
        vec4 _14745;
        if (_14748 == 0)
        {
            _14745 = _5432;
        }
        else
        {
            if (_14748 == 2)
            {
                _14745 = _5941;
            }
            else
            {
                if (_14748 == 3)
                {
                    _14745 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14745 = _5432;
                }
            }
        }
        int _14765 = S0_ALPHA_ARG2 & 15;
        vec4 _14762;
        if (_14765 == 0)
        {
            _14762 = _5432;
        }
        else
        {
            if (_14765 == 2)
            {
                _14762 = _5941;
            }
            else
            {
                if (_14765 == 3)
                {
                    _14762 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14762 = _5432;
                }
            }
        }
        vec4 _14779;
        if (S0_ALPHA_OP == 2)
        {
            _14779 = _14745;
        }
        else
        {
            if (S0_ALPHA_OP == 3)
            {
                _14779 = _14762;
            }
            else
            {
                if (S0_ALPHA_OP == 4)
                {
                    _14779 = _14745 * _14762;
                }
                else
                {
                    if (S0_ALPHA_OP == 5)
                    {
                        _14779 = (_14745 * _14762) * 2.0;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 7)
                        {
                            _14779 = _14745 + _14762;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 13)
                            {
                                _14779 = mix(_14762, _14745, vec4(_5941.w));
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 14)
                                {
                                    _14779 = mix(_14762, _14745, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 16)
                                    {
                                        _14779 = mix(_14762, _14745, vec4(_5432.w));
                                    }
                                    else
                                    {
                                        _14779 = _5432;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14625 = vec4(_14696.xyz, _14779.w);
    }
    else
    {
        _14625 = _5432;
    }
    if (STAGES > 1)
    {
        int _14842 = S1_COLOR_ARG1 & 15;
        vec4 _14839;
        if (_14842 == 0)
        {
            _14839 = _5432;
        }
        else
        {
            if (_14842 == 2)
            {
                _14839 = _5438;
            }
            else
            {
                if (_14842 == 3)
                {
                    _14839 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14839 = _14625;
                }
            }
        }
        int _14859 = S1_COLOR_ARG2 & 15;
        vec4 _14856;
        if (_14859 == 0)
        {
            _14856 = _5432;
        }
        else
        {
            if (_14859 == 2)
            {
                _14856 = _5438;
            }
            else
            {
                if (_14859 == 3)
                {
                    _14856 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14856 = _14625;
                }
            }
        }
        vec4 _14873;
        if (S1_COLOR_OP == 2)
        {
            _14873 = _14839;
        }
        else
        {
            if (S1_COLOR_OP == 3)
            {
                _14873 = _14856;
            }
            else
            {
                if (S1_COLOR_OP == 4)
                {
                    _14873 = _14839 * _14856;
                }
                else
                {
                    if (S1_COLOR_OP == 5)
                    {
                        _14873 = (_14839 * _14856) * 2.0;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 7)
                        {
                            _14873 = _14839 + _14856;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 13)
                            {
                                _14873 = mix(_14856, _14839, vec4(_5438.w));
                            }
                            else
                            {
                                if (S1_COLOR_OP == 14)
                                {
                                    _14873 = mix(_14856, _14839, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 16)
                                    {
                                        _14873 = mix(_14856, _14839, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _14873 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _14925 = S1_ALPHA_ARG1 & 15;
        vec4 _14922;
        if (_14925 == 0)
        {
            _14922 = _5432;
        }
        else
        {
            if (_14925 == 2)
            {
                _14922 = _5438;
            }
            else
            {
                if (_14925 == 3)
                {
                    _14922 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14922 = _14625;
                }
            }
        }
        int _14942 = S1_ALPHA_ARG2 & 15;
        vec4 _14939;
        if (_14942 == 0)
        {
            _14939 = _5432;
        }
        else
        {
            if (_14942 == 2)
            {
                _14939 = _5438;
            }
            else
            {
                if (_14942 == 3)
                {
                    _14939 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _14939 = _14625;
                }
            }
        }
        vec4 _14956;
        if (S1_ALPHA_OP == 2)
        {
            _14956 = _14922;
        }
        else
        {
            if (S1_ALPHA_OP == 3)
            {
                _14956 = _14939;
            }
            else
            {
                if (S1_ALPHA_OP == 4)
                {
                    _14956 = _14922 * _14939;
                }
                else
                {
                    if (S1_ALPHA_OP == 5)
                    {
                        _14956 = (_14922 * _14939) * 2.0;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 7)
                        {
                            _14956 = _14922 + _14939;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 13)
                            {
                                _14956 = mix(_14939, _14922, vec4(_5438.w));
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 14)
                                {
                                    _14956 = mix(_14939, _14922, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 16)
                                    {
                                        _14956 = mix(_14939, _14922, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _14956 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14625 = vec4(_14873.xyz, _14956.w);
    }
    if (STAGES > 2)
    {
        int _15019 = S2_COLOR_ARG1 & 15;
        vec4 _15016;
        if (_15019 == 0)
        {
            _15016 = _5432;
        }
        else
        {
            if (_15019 == 2)
            {
                _15016 = _5439;
            }
            else
            {
                if (_15019 == 3)
                {
                    _15016 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15016 = _14625;
                }
            }
        }
        int _15036 = S2_COLOR_ARG2 & 15;
        vec4 _15033;
        if (_15036 == 0)
        {
            _15033 = _5432;
        }
        else
        {
            if (_15036 == 2)
            {
                _15033 = _5439;
            }
            else
            {
                if (_15036 == 3)
                {
                    _15033 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15033 = _14625;
                }
            }
        }
        vec4 _15050;
        if (S2_COLOR_OP == 2)
        {
            _15050 = _15016;
        }
        else
        {
            if (S2_COLOR_OP == 3)
            {
                _15050 = _15033;
            }
            else
            {
                if (S2_COLOR_OP == 4)
                {
                    _15050 = _15016 * _15033;
                }
                else
                {
                    if (S2_COLOR_OP == 5)
                    {
                        _15050 = (_15016 * _15033) * 2.0;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 7)
                        {
                            _15050 = _15016 + _15033;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 13)
                            {
                                _15050 = mix(_15033, _15016, vec4(_5439.w));
                            }
                            else
                            {
                                if (S2_COLOR_OP == 14)
                                {
                                    _15050 = mix(_15033, _15016, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 16)
                                    {
                                        _15050 = mix(_15033, _15016, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _15050 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15102 = S2_ALPHA_ARG1 & 15;
        vec4 _15099;
        if (_15102 == 0)
        {
            _15099 = _5432;
        }
        else
        {
            if (_15102 == 2)
            {
                _15099 = _5439;
            }
            else
            {
                if (_15102 == 3)
                {
                    _15099 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15099 = _14625;
                }
            }
        }
        int _15119 = S2_ALPHA_ARG2 & 15;
        vec4 _15116;
        if (_15119 == 0)
        {
            _15116 = _5432;
        }
        else
        {
            if (_15119 == 2)
            {
                _15116 = _5439;
            }
            else
            {
                if (_15119 == 3)
                {
                    _15116 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15116 = _14625;
                }
            }
        }
        vec4 _15133;
        if (S2_ALPHA_OP == 2)
        {
            _15133 = _15099;
        }
        else
        {
            if (S2_ALPHA_OP == 3)
            {
                _15133 = _15116;
            }
            else
            {
                if (S2_ALPHA_OP == 4)
                {
                    _15133 = _15099 * _15116;
                }
                else
                {
                    if (S2_ALPHA_OP == 5)
                    {
                        _15133 = (_15099 * _15116) * 2.0;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 7)
                        {
                            _15133 = _15099 + _15116;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 13)
                            {
                                _15133 = mix(_15116, _15099, vec4(_5439.w));
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 14)
                                {
                                    _15133 = mix(_15116, _15099, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 16)
                                    {
                                        _15133 = mix(_15116, _15099, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _15133 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14625 = vec4(_15050.xyz, _15133.w);
    }
    if (STAGES > 3)
    {
        int _15196 = S3_COLOR_ARG1 & 15;
        vec4 _15193;
        if (_15196 == 0)
        {
            _15193 = _5432;
        }
        else
        {
            if (_15196 == 2)
            {
                _15193 = _5440;
            }
            else
            {
                if (_15196 == 3)
                {
                    _15193 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15193 = _14625;
                }
            }
        }
        int _15213 = S3_COLOR_ARG2 & 15;
        vec4 _15210;
        if (_15213 == 0)
        {
            _15210 = _5432;
        }
        else
        {
            if (_15213 == 2)
            {
                _15210 = _5440;
            }
            else
            {
                if (_15213 == 3)
                {
                    _15210 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15210 = _14625;
                }
            }
        }
        vec4 _15227;
        if (S3_COLOR_OP == 2)
        {
            _15227 = _15193;
        }
        else
        {
            if (S3_COLOR_OP == 3)
            {
                _15227 = _15210;
            }
            else
            {
                if (S3_COLOR_OP == 4)
                {
                    _15227 = _15193 * _15210;
                }
                else
                {
                    if (S3_COLOR_OP == 5)
                    {
                        _15227 = (_15193 * _15210) * 2.0;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 7)
                        {
                            _15227 = _15193 + _15210;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 13)
                            {
                                _15227 = mix(_15210, _15193, vec4(_5440.w));
                            }
                            else
                            {
                                if (S3_COLOR_OP == 14)
                                {
                                    _15227 = mix(_15210, _15193, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 16)
                                    {
                                        _15227 = mix(_15210, _15193, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _15227 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        int _15279 = S3_ALPHA_ARG1 & 15;
        vec4 _15276;
        if (_15279 == 0)
        {
            _15276 = _5432;
        }
        else
        {
            if (_15279 == 2)
            {
                _15276 = _5440;
            }
            else
            {
                if (_15279 == 3)
                {
                    _15276 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15276 = _14625;
                }
            }
        }
        int _15296 = S3_ALPHA_ARG2 & 15;
        vec4 _15293;
        if (_15296 == 0)
        {
            _15293 = _5432;
        }
        else
        {
            if (_15296 == 2)
            {
                _15293 = _5440;
            }
            else
            {
                if (_15296 == 3)
                {
                    _15293 = SceneMaterial_1.gTextureFactor;
                }
                else
                {
                    _15293 = _14625;
                }
            }
        }
        vec4 _15310;
        if (S3_ALPHA_OP == 2)
        {
            _15310 = _15276;
        }
        else
        {
            if (S3_ALPHA_OP == 3)
            {
                _15310 = _15293;
            }
            else
            {
                if (S3_ALPHA_OP == 4)
                {
                    _15310 = _15276 * _15293;
                }
                else
                {
                    if (S3_ALPHA_OP == 5)
                    {
                        _15310 = (_15276 * _15293) * 2.0;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 7)
                        {
                            _15310 = _15276 + _15293;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 13)
                            {
                                _15310 = mix(_15293, _15276, vec4(_5440.w));
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 14)
                                {
                                    _15310 = mix(_15293, _15276, vec4(SceneMaterial_1.gTextureFactor.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 16)
                                    {
                                        _15310 = mix(_15293, _15276, vec4(_14625.w));
                                    }
                                    else
                                    {
                                        _15310 = _14625;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        _14625 = vec4(_15227.xyz, _15310.w);
    }
    vec4 _20178 = _14625;
    vec4 _20179 = _14625;
    vec4 _20180 = _14625;
    vec3 _20181 = _5441;
    if (lit)
    {
        vec4 _5630 = vec4(0.0, 0.0, 0.0, _5384);
        vec4 _15359;
        if (STAGES > 0)
        {
            int _15399 = S0_COLOR_ARG1 & 15;
            vec4 _15396;
            if (_15399 == 0)
            {
                _15396 = _5630;
            }
            else
            {
                if (_15399 == 2)
                {
                    _15396 = _5941;
                }
                else
                {
                    if (_15399 == 3)
                    {
                        _15396 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15396 = _5630;
                    }
                }
            }
            int _15416 = S0_COLOR_ARG2 & 15;
            vec4 _15413;
            if (_15416 == 0)
            {
                _15413 = _5630;
            }
            else
            {
                if (_15416 == 2)
                {
                    _15413 = _5941;
                }
                else
                {
                    if (_15416 == 3)
                    {
                        _15413 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15413 = _5630;
                    }
                }
            }
            vec4 _15430;
            if (S0_COLOR_OP == 2)
            {
                _15430 = _15396;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _15430 = _15413;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _15430 = _15396 * _15413;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _15430 = (_15396 * _15413) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _15430 = _15396 + _15413;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _15430 = mix(_15413, _15396, vec4(_5941.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _15430 = mix(_15413, _15396, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _15430 = mix(_15413, _15396, vec4(_5384));
                                        }
                                        else
                                        {
                                            _15430 = _5630;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15482 = S0_ALPHA_ARG1 & 15;
            vec4 _15479;
            if (_15482 == 0)
            {
                _15479 = _5630;
            }
            else
            {
                if (_15482 == 2)
                {
                    _15479 = _5941;
                }
                else
                {
                    if (_15482 == 3)
                    {
                        _15479 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15479 = _5630;
                    }
                }
            }
            int _15499 = S0_ALPHA_ARG2 & 15;
            vec4 _15496;
            if (_15499 == 0)
            {
                _15496 = _5630;
            }
            else
            {
                if (_15499 == 2)
                {
                    _15496 = _5941;
                }
                else
                {
                    if (_15499 == 3)
                    {
                        _15496 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15496 = _5630;
                    }
                }
            }
            vec4 _15513;
            if (S0_ALPHA_OP == 2)
            {
                _15513 = _15479;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _15513 = _15496;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _15513 = _15479 * _15496;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _15513 = (_15479 * _15496) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _15513 = _15479 + _15496;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _15513 = mix(_15496, _15479, vec4(_5941.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _15513 = mix(_15496, _15479, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _15513 = mix(_15496, _15479, vec4(_5384));
                                        }
                                        else
                                        {
                                            _15513 = _5630;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15359 = vec4(_15430.xyz, _15513.w);
        }
        else
        {
            _15359 = _5630;
        }
        if (STAGES > 1)
        {
            int _15576 = S1_COLOR_ARG1 & 15;
            vec4 _15573;
            if (_15576 == 0)
            {
                _15573 = _5630;
            }
            else
            {
                if (_15576 == 2)
                {
                    _15573 = _5438;
                }
                else
                {
                    if (_15576 == 3)
                    {
                        _15573 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15573 = _15359;
                    }
                }
            }
            int _15593 = S1_COLOR_ARG2 & 15;
            vec4 _15590;
            if (_15593 == 0)
            {
                _15590 = _5630;
            }
            else
            {
                if (_15593 == 2)
                {
                    _15590 = _5438;
                }
                else
                {
                    if (_15593 == 3)
                    {
                        _15590 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15590 = _15359;
                    }
                }
            }
            vec4 _15607;
            if (S1_COLOR_OP == 2)
            {
                _15607 = _15573;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _15607 = _15590;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _15607 = _15573 * _15590;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _15607 = (_15573 * _15590) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _15607 = _15573 + _15590;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _15607 = mix(_15590, _15573, vec4(_5438.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _15607 = mix(_15590, _15573, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _15607 = mix(_15590, _15573, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _15607 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15659 = S1_ALPHA_ARG1 & 15;
            vec4 _15656;
            if (_15659 == 0)
            {
                _15656 = _5630;
            }
            else
            {
                if (_15659 == 2)
                {
                    _15656 = _5438;
                }
                else
                {
                    if (_15659 == 3)
                    {
                        _15656 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15656 = _15359;
                    }
                }
            }
            int _15676 = S1_ALPHA_ARG2 & 15;
            vec4 _15673;
            if (_15676 == 0)
            {
                _15673 = _5630;
            }
            else
            {
                if (_15676 == 2)
                {
                    _15673 = _5438;
                }
                else
                {
                    if (_15676 == 3)
                    {
                        _15673 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15673 = _15359;
                    }
                }
            }
            vec4 _15690;
            if (S1_ALPHA_OP == 2)
            {
                _15690 = _15656;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _15690 = _15673;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _15690 = _15656 * _15673;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _15690 = (_15656 * _15673) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _15690 = _15656 + _15673;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _15690 = mix(_15673, _15656, vec4(_5438.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _15690 = mix(_15673, _15656, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _15690 = mix(_15673, _15656, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _15690 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15359 = vec4(_15607.xyz, _15690.w);
        }
        if (STAGES > 2)
        {
            int _15753 = S2_COLOR_ARG1 & 15;
            vec4 _15750;
            if (_15753 == 0)
            {
                _15750 = _5630;
            }
            else
            {
                if (_15753 == 2)
                {
                    _15750 = _5439;
                }
                else
                {
                    if (_15753 == 3)
                    {
                        _15750 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15750 = _15359;
                    }
                }
            }
            int _15770 = S2_COLOR_ARG2 & 15;
            vec4 _15767;
            if (_15770 == 0)
            {
                _15767 = _5630;
            }
            else
            {
                if (_15770 == 2)
                {
                    _15767 = _5439;
                }
                else
                {
                    if (_15770 == 3)
                    {
                        _15767 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15767 = _15359;
                    }
                }
            }
            vec4 _15784;
            if (S2_COLOR_OP == 2)
            {
                _15784 = _15750;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _15784 = _15767;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _15784 = _15750 * _15767;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _15784 = (_15750 * _15767) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _15784 = _15750 + _15767;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _15784 = mix(_15767, _15750, vec4(_5439.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _15784 = mix(_15767, _15750, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _15784 = mix(_15767, _15750, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _15784 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _15836 = S2_ALPHA_ARG1 & 15;
            vec4 _15833;
            if (_15836 == 0)
            {
                _15833 = _5630;
            }
            else
            {
                if (_15836 == 2)
                {
                    _15833 = _5439;
                }
                else
                {
                    if (_15836 == 3)
                    {
                        _15833 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15833 = _15359;
                    }
                }
            }
            int _15853 = S2_ALPHA_ARG2 & 15;
            vec4 _15850;
            if (_15853 == 0)
            {
                _15850 = _5630;
            }
            else
            {
                if (_15853 == 2)
                {
                    _15850 = _5439;
                }
                else
                {
                    if (_15853 == 3)
                    {
                        _15850 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15850 = _15359;
                    }
                }
            }
            vec4 _15867;
            if (S2_ALPHA_OP == 2)
            {
                _15867 = _15833;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _15867 = _15850;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _15867 = _15833 * _15850;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _15867 = (_15833 * _15850) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _15867 = _15833 + _15850;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _15867 = mix(_15850, _15833, vec4(_5439.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _15867 = mix(_15850, _15833, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _15867 = mix(_15850, _15833, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _15867 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15359 = vec4(_15784.xyz, _15867.w);
        }
        if (STAGES > 3)
        {
            int _15930 = S3_COLOR_ARG1 & 15;
            vec4 _15927;
            if (_15930 == 0)
            {
                _15927 = _5630;
            }
            else
            {
                if (_15930 == 2)
                {
                    _15927 = _5440;
                }
                else
                {
                    if (_15930 == 3)
                    {
                        _15927 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15927 = _15359;
                    }
                }
            }
            int _15947 = S3_COLOR_ARG2 & 15;
            vec4 _15944;
            if (_15947 == 0)
            {
                _15944 = _5630;
            }
            else
            {
                if (_15947 == 2)
                {
                    _15944 = _5440;
                }
                else
                {
                    if (_15947 == 3)
                    {
                        _15944 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _15944 = _15359;
                    }
                }
            }
            vec4 _15961;
            if (S3_COLOR_OP == 2)
            {
                _15961 = _15927;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _15961 = _15944;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _15961 = _15927 * _15944;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _15961 = (_15927 * _15944) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _15961 = _15927 + _15944;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _15961 = mix(_15944, _15927, vec4(_5440.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _15961 = mix(_15944, _15927, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _15961 = mix(_15944, _15927, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _15961 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16013 = S3_ALPHA_ARG1 & 15;
            vec4 _16010;
            if (_16013 == 0)
            {
                _16010 = _5630;
            }
            else
            {
                if (_16013 == 2)
                {
                    _16010 = _5440;
                }
                else
                {
                    if (_16013 == 3)
                    {
                        _16010 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16010 = _15359;
                    }
                }
            }
            int _16030 = S3_ALPHA_ARG2 & 15;
            vec4 _16027;
            if (_16030 == 0)
            {
                _16027 = _5630;
            }
            else
            {
                if (_16030 == 2)
                {
                    _16027 = _5440;
                }
                else
                {
                    if (_16030 == 3)
                    {
                        _16027 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16027 = _15359;
                    }
                }
            }
            vec4 _16044;
            if (S3_ALPHA_OP == 2)
            {
                _16044 = _16010;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16044 = _16027;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16044 = _16010 * _16027;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16044 = (_16010 * _16027) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16044 = _16010 + _16027;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16044 = mix(_16027, _16010, vec4(_5440.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16044 = mix(_16027, _16010, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16044 = mix(_16027, _16010, vec4(_15359.w));
                                        }
                                        else
                                        {
                                            _16044 = _15359;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _15359 = vec4(_15961.xyz, _16044.w);
        }
        _20179 = _15359;
        vec4 _16094;
        do
        {
            if ((SceneObject_1.gObjectFlags.x & 16) != 0)
            {
                _16094 = vec4(clamp(_203.xyz * SceneEnvironment_1.gAmbient.xyz, vec3(0.0), vec3(1.0)), _5384);
                break;
            }
            _16094 = vec4(clamp(SceneMaterial_1.gMatEmissive.xyz + (SceneMaterial_1.gMatAmbient.xyz * SceneEnvironment_1.gAmbient.xyz), vec3(0.0), vec3(1.0)), _5384);
            break;
        } while(false);
        vec4 _16138;
        if (STAGES > 0)
        {
            int _16178 = S0_COLOR_ARG1 & 15;
            vec4 _16175;
            if (_16178 == 0)
            {
                _16175 = _16094;
            }
            else
            {
                if (_16178 == 2)
                {
                    _16175 = _5941;
                }
                else
                {
                    if (_16178 == 3)
                    {
                        _16175 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16175 = _16094;
                    }
                }
            }
            int _16195 = S0_COLOR_ARG2 & 15;
            vec4 _16192;
            if (_16195 == 0)
            {
                _16192 = _16094;
            }
            else
            {
                if (_16195 == 2)
                {
                    _16192 = _5941;
                }
                else
                {
                    if (_16195 == 3)
                    {
                        _16192 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16192 = _16094;
                    }
                }
            }
            vec4 _16209;
            if (S0_COLOR_OP == 2)
            {
                _16209 = _16175;
            }
            else
            {
                if (S0_COLOR_OP == 3)
                {
                    _16209 = _16192;
                }
                else
                {
                    if (S0_COLOR_OP == 4)
                    {
                        _16209 = _16175 * _16192;
                    }
                    else
                    {
                        if (S0_COLOR_OP == 5)
                        {
                            _16209 = (_16175 * _16192) * 2.0;
                        }
                        else
                        {
                            if (S0_COLOR_OP == 7)
                            {
                                _16209 = _16175 + _16192;
                            }
                            else
                            {
                                if (S0_COLOR_OP == 13)
                                {
                                    _16209 = mix(_16192, _16175, vec4(_5941.w));
                                }
                                else
                                {
                                    if (S0_COLOR_OP == 14)
                                    {
                                        _16209 = mix(_16192, _16175, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_COLOR_OP == 16)
                                        {
                                            _16209 = mix(_16192, _16175, vec4(_16094.w));
                                        }
                                        else
                                        {
                                            _16209 = _16094;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16261 = S0_ALPHA_ARG1 & 15;
            vec4 _16258;
            if (_16261 == 0)
            {
                _16258 = _16094;
            }
            else
            {
                if (_16261 == 2)
                {
                    _16258 = _5941;
                }
                else
                {
                    if (_16261 == 3)
                    {
                        _16258 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16258 = _16094;
                    }
                }
            }
            int _16278 = S0_ALPHA_ARG2 & 15;
            vec4 _16275;
            if (_16278 == 0)
            {
                _16275 = _16094;
            }
            else
            {
                if (_16278 == 2)
                {
                    _16275 = _5941;
                }
                else
                {
                    if (_16278 == 3)
                    {
                        _16275 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16275 = _16094;
                    }
                }
            }
            vec4 _16292;
            if (S0_ALPHA_OP == 2)
            {
                _16292 = _16258;
            }
            else
            {
                if (S0_ALPHA_OP == 3)
                {
                    _16292 = _16275;
                }
                else
                {
                    if (S0_ALPHA_OP == 4)
                    {
                        _16292 = _16258 * _16275;
                    }
                    else
                    {
                        if (S0_ALPHA_OP == 5)
                        {
                            _16292 = (_16258 * _16275) * 2.0;
                        }
                        else
                        {
                            if (S0_ALPHA_OP == 7)
                            {
                                _16292 = _16258 + _16275;
                            }
                            else
                            {
                                if (S0_ALPHA_OP == 13)
                                {
                                    _16292 = mix(_16275, _16258, vec4(_5941.w));
                                }
                                else
                                {
                                    if (S0_ALPHA_OP == 14)
                                    {
                                        _16292 = mix(_16275, _16258, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S0_ALPHA_OP == 16)
                                        {
                                            _16292 = mix(_16275, _16258, vec4(_16094.w));
                                        }
                                        else
                                        {
                                            _16292 = _16094;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16138 = vec4(_16209.xyz, _16292.w);
        }
        else
        {
            _16138 = _16094;
        }
        if (STAGES > 1)
        {
            int _16355 = S1_COLOR_ARG1 & 15;
            vec4 _16352;
            if (_16355 == 0)
            {
                _16352 = _16094;
            }
            else
            {
                if (_16355 == 2)
                {
                    _16352 = _5438;
                }
                else
                {
                    if (_16355 == 3)
                    {
                        _16352 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16352 = _16138;
                    }
                }
            }
            int _16372 = S1_COLOR_ARG2 & 15;
            vec4 _16369;
            if (_16372 == 0)
            {
                _16369 = _16094;
            }
            else
            {
                if (_16372 == 2)
                {
                    _16369 = _5438;
                }
                else
                {
                    if (_16372 == 3)
                    {
                        _16369 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16369 = _16138;
                    }
                }
            }
            vec4 _16386;
            if (S1_COLOR_OP == 2)
            {
                _16386 = _16352;
            }
            else
            {
                if (S1_COLOR_OP == 3)
                {
                    _16386 = _16369;
                }
                else
                {
                    if (S1_COLOR_OP == 4)
                    {
                        _16386 = _16352 * _16369;
                    }
                    else
                    {
                        if (S1_COLOR_OP == 5)
                        {
                            _16386 = (_16352 * _16369) * 2.0;
                        }
                        else
                        {
                            if (S1_COLOR_OP == 7)
                            {
                                _16386 = _16352 + _16369;
                            }
                            else
                            {
                                if (S1_COLOR_OP == 13)
                                {
                                    _16386 = mix(_16369, _16352, vec4(_5438.w));
                                }
                                else
                                {
                                    if (S1_COLOR_OP == 14)
                                    {
                                        _16386 = mix(_16369, _16352, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_COLOR_OP == 16)
                                        {
                                            _16386 = mix(_16369, _16352, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16386 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16438 = S1_ALPHA_ARG1 & 15;
            vec4 _16435;
            if (_16438 == 0)
            {
                _16435 = _16094;
            }
            else
            {
                if (_16438 == 2)
                {
                    _16435 = _5438;
                }
                else
                {
                    if (_16438 == 3)
                    {
                        _16435 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16435 = _16138;
                    }
                }
            }
            int _16455 = S1_ALPHA_ARG2 & 15;
            vec4 _16452;
            if (_16455 == 0)
            {
                _16452 = _16094;
            }
            else
            {
                if (_16455 == 2)
                {
                    _16452 = _5438;
                }
                else
                {
                    if (_16455 == 3)
                    {
                        _16452 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16452 = _16138;
                    }
                }
            }
            vec4 _16469;
            if (S1_ALPHA_OP == 2)
            {
                _16469 = _16435;
            }
            else
            {
                if (S1_ALPHA_OP == 3)
                {
                    _16469 = _16452;
                }
                else
                {
                    if (S1_ALPHA_OP == 4)
                    {
                        _16469 = _16435 * _16452;
                    }
                    else
                    {
                        if (S1_ALPHA_OP == 5)
                        {
                            _16469 = (_16435 * _16452) * 2.0;
                        }
                        else
                        {
                            if (S1_ALPHA_OP == 7)
                            {
                                _16469 = _16435 + _16452;
                            }
                            else
                            {
                                if (S1_ALPHA_OP == 13)
                                {
                                    _16469 = mix(_16452, _16435, vec4(_5438.w));
                                }
                                else
                                {
                                    if (S1_ALPHA_OP == 14)
                                    {
                                        _16469 = mix(_16452, _16435, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S1_ALPHA_OP == 16)
                                        {
                                            _16469 = mix(_16452, _16435, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16469 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16138 = vec4(_16386.xyz, _16469.w);
        }
        if (STAGES > 2)
        {
            int _16532 = S2_COLOR_ARG1 & 15;
            vec4 _16529;
            if (_16532 == 0)
            {
                _16529 = _16094;
            }
            else
            {
                if (_16532 == 2)
                {
                    _16529 = _5439;
                }
                else
                {
                    if (_16532 == 3)
                    {
                        _16529 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16529 = _16138;
                    }
                }
            }
            int _16549 = S2_COLOR_ARG2 & 15;
            vec4 _16546;
            if (_16549 == 0)
            {
                _16546 = _16094;
            }
            else
            {
                if (_16549 == 2)
                {
                    _16546 = _5439;
                }
                else
                {
                    if (_16549 == 3)
                    {
                        _16546 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16546 = _16138;
                    }
                }
            }
            vec4 _16563;
            if (S2_COLOR_OP == 2)
            {
                _16563 = _16529;
            }
            else
            {
                if (S2_COLOR_OP == 3)
                {
                    _16563 = _16546;
                }
                else
                {
                    if (S2_COLOR_OP == 4)
                    {
                        _16563 = _16529 * _16546;
                    }
                    else
                    {
                        if (S2_COLOR_OP == 5)
                        {
                            _16563 = (_16529 * _16546) * 2.0;
                        }
                        else
                        {
                            if (S2_COLOR_OP == 7)
                            {
                                _16563 = _16529 + _16546;
                            }
                            else
                            {
                                if (S2_COLOR_OP == 13)
                                {
                                    _16563 = mix(_16546, _16529, vec4(_5439.w));
                                }
                                else
                                {
                                    if (S2_COLOR_OP == 14)
                                    {
                                        _16563 = mix(_16546, _16529, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_COLOR_OP == 16)
                                        {
                                            _16563 = mix(_16546, _16529, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16563 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16615 = S2_ALPHA_ARG1 & 15;
            vec4 _16612;
            if (_16615 == 0)
            {
                _16612 = _16094;
            }
            else
            {
                if (_16615 == 2)
                {
                    _16612 = _5439;
                }
                else
                {
                    if (_16615 == 3)
                    {
                        _16612 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16612 = _16138;
                    }
                }
            }
            int _16632 = S2_ALPHA_ARG2 & 15;
            vec4 _16629;
            if (_16632 == 0)
            {
                _16629 = _16094;
            }
            else
            {
                if (_16632 == 2)
                {
                    _16629 = _5439;
                }
                else
                {
                    if (_16632 == 3)
                    {
                        _16629 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16629 = _16138;
                    }
                }
            }
            vec4 _16646;
            if (S2_ALPHA_OP == 2)
            {
                _16646 = _16612;
            }
            else
            {
                if (S2_ALPHA_OP == 3)
                {
                    _16646 = _16629;
                }
                else
                {
                    if (S2_ALPHA_OP == 4)
                    {
                        _16646 = _16612 * _16629;
                    }
                    else
                    {
                        if (S2_ALPHA_OP == 5)
                        {
                            _16646 = (_16612 * _16629) * 2.0;
                        }
                        else
                        {
                            if (S2_ALPHA_OP == 7)
                            {
                                _16646 = _16612 + _16629;
                            }
                            else
                            {
                                if (S2_ALPHA_OP == 13)
                                {
                                    _16646 = mix(_16629, _16612, vec4(_5439.w));
                                }
                                else
                                {
                                    if (S2_ALPHA_OP == 14)
                                    {
                                        _16646 = mix(_16629, _16612, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S2_ALPHA_OP == 16)
                                        {
                                            _16646 = mix(_16629, _16612, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16646 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16138 = vec4(_16563.xyz, _16646.w);
        }
        if (STAGES > 3)
        {
            int _16709 = S3_COLOR_ARG1 & 15;
            vec4 _16706;
            if (_16709 == 0)
            {
                _16706 = _16094;
            }
            else
            {
                if (_16709 == 2)
                {
                    _16706 = _5440;
                }
                else
                {
                    if (_16709 == 3)
                    {
                        _16706 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16706 = _16138;
                    }
                }
            }
            int _16726 = S3_COLOR_ARG2 & 15;
            vec4 _16723;
            if (_16726 == 0)
            {
                _16723 = _16094;
            }
            else
            {
                if (_16726 == 2)
                {
                    _16723 = _5440;
                }
                else
                {
                    if (_16726 == 3)
                    {
                        _16723 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16723 = _16138;
                    }
                }
            }
            vec4 _16740;
            if (S3_COLOR_OP == 2)
            {
                _16740 = _16706;
            }
            else
            {
                if (S3_COLOR_OP == 3)
                {
                    _16740 = _16723;
                }
                else
                {
                    if (S3_COLOR_OP == 4)
                    {
                        _16740 = _16706 * _16723;
                    }
                    else
                    {
                        if (S3_COLOR_OP == 5)
                        {
                            _16740 = (_16706 * _16723) * 2.0;
                        }
                        else
                        {
                            if (S3_COLOR_OP == 7)
                            {
                                _16740 = _16706 + _16723;
                            }
                            else
                            {
                                if (S3_COLOR_OP == 13)
                                {
                                    _16740 = mix(_16723, _16706, vec4(_5440.w));
                                }
                                else
                                {
                                    if (S3_COLOR_OP == 14)
                                    {
                                        _16740 = mix(_16723, _16706, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_COLOR_OP == 16)
                                        {
                                            _16740 = mix(_16723, _16706, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16740 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            int _16792 = S3_ALPHA_ARG1 & 15;
            vec4 _16789;
            if (_16792 == 0)
            {
                _16789 = _16094;
            }
            else
            {
                if (_16792 == 2)
                {
                    _16789 = _5440;
                }
                else
                {
                    if (_16792 == 3)
                    {
                        _16789 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16789 = _16138;
                    }
                }
            }
            int _16809 = S3_ALPHA_ARG2 & 15;
            vec4 _16806;
            if (_16809 == 0)
            {
                _16806 = _16094;
            }
            else
            {
                if (_16809 == 2)
                {
                    _16806 = _5440;
                }
                else
                {
                    if (_16809 == 3)
                    {
                        _16806 = SceneMaterial_1.gTextureFactor;
                    }
                    else
                    {
                        _16806 = _16138;
                    }
                }
            }
            vec4 _16823;
            if (S3_ALPHA_OP == 2)
            {
                _16823 = _16789;
            }
            else
            {
                if (S3_ALPHA_OP == 3)
                {
                    _16823 = _16806;
                }
                else
                {
                    if (S3_ALPHA_OP == 4)
                    {
                        _16823 = _16789 * _16806;
                    }
                    else
                    {
                        if (S3_ALPHA_OP == 5)
                        {
                            _16823 = (_16789 * _16806) * 2.0;
                        }
                        else
                        {
                            if (S3_ALPHA_OP == 7)
                            {
                                _16823 = _16789 + _16806;
                            }
                            else
                            {
                                if (S3_ALPHA_OP == 13)
                                {
                                    _16823 = mix(_16806, _16789, vec4(_5440.w));
                                }
                                else
                                {
                                    if (S3_ALPHA_OP == 14)
                                    {
                                        _16823 = mix(_16806, _16789, vec4(SceneMaterial_1.gTextureFactor.w));
                                    }
                                    else
                                    {
                                        if (S3_ALPHA_OP == 16)
                                        {
                                            _16823 = mix(_16806, _16789, vec4(_16138.w));
                                        }
                                        else
                                        {
                                            _16823 = _16138;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            _16138 = vec4(_16740.xyz, _16823.w);
        }
        _20180 = _16138;
    }
    if (ALPHA_TEST != 0)
    {
        if (_20178.w <= SceneMaterial_1.gAlphaRef.x)
        {
            discard;
        }
    }
    vec4 _20187 = _20178;
    vec4 _20188 = _20179;
    vec4 _20189 = _20180;
    vec3 _20190 = _20181;
    vec4 _16873;
    do
    {
        float _17033;
        if (vView.w != 0.0)
        {
            _17033 = clamp((SceneEnvironment_1.gFogRange.y - abs(vView.z)) / (SceneEnvironment_1.gFogRange.y - SceneEnvironment_1.gFogRange.x), 0.0, 1.0);
        }
        else
        {
            _17033 = 1.0;
        }
        if ((SceneObject_1.gObjectFlags.x & 8) != 0)
        {
            vec3 _17058 = clamp(_20187.xyz, vec3(0.0), vec3(1.0));
            vec3 _16896 = _17058 * clamp(_20187.w, 0.0, 1.0);
            vec3 _17064 = abs(_16896);
            vec3 _17066 = _17064 * vec3(0.077399380505084991455078125);
            vec3 _17071 = pow((_17064 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17059;
            if (_17064.x <= 0.040449999272823333740234375)
            {
                _17059 = _17066.x;
            }
            else
            {
                _17059 = _17071.x;
            }
            float _17060;
            if (_17064.y <= 0.040449999272823333740234375)
            {
                _17060 = _17066.y;
            }
            else
            {
                _17060 = _17071.y;
            }
            float _17061;
            if (_17064.z <= 0.040449999272823333740234375)
            {
                _17061 = _17066.z;
            }
            else
            {
                _17061 = _17071.z;
            }
            vec3 _17106 = abs(_17058);
            vec3 _17108 = _17106 * vec3(0.077399380505084991455078125);
            vec3 _17113 = pow((_17106 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17101;
            if (_17106.x <= 0.040449999272823333740234375)
            {
                _17101 = _17108.x;
            }
            else
            {
                _17101 = _17113.x;
            }
            float _17102;
            if (_17106.y <= 0.040449999272823333740234375)
            {
                _17102 = _17108.y;
            }
            else
            {
                _17102 = _17113.y;
            }
            float _17103;
            if (_17106.z <= 0.040449999272823333740234375)
            {
                _17103 = _17108.z;
            }
            else
            {
                _17103 = _17113.z;
            }
            _16873 = vec4(min((vec3(ivec3(sign(_16896))) * vec3(_17059, _17060, _17061)) * SceneLights_1.gLateParams.x, vec3(ivec3(sign(_17058))) * vec3(_17101, _17102, _17103)) * _17033, 1.0);
            break;
        }
        vec3 _17145 = clamp(_20187.xyz, vec3(0.0), vec3(1.0));
        vec3 _17151 = abs(_17145);
        vec3 _17153 = _17151 * vec3(0.077399380505084991455078125);
        vec3 _17158 = pow((_17151 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _17146;
        if (_17151.x <= 0.040449999272823333740234375)
        {
            _17146 = _17153.x;
        }
        else
        {
            _17146 = _17158.x;
        }
        float _17147;
        if (_17151.y <= 0.040449999272823333740234375)
        {
            _17147 = _17153.y;
        }
        else
        {
            _17147 = _17158.y;
        }
        float _17148;
        if (_17151.z <= 0.040449999272823333740234375)
        {
            _17148 = _17153.z;
        }
        else
        {
            _17148 = _17158.z;
        }
        vec3 _17187 = vec3(ivec3(sign(_17145))) * vec3(_17146, _17147, _17148);
        vec3 _16874;
        vec3 _16875;
        if ((SceneObject_1.gObjectFlags.x & 2) != 0)
        {
            vec3 _17190 = clamp(_20188.xyz, vec3(0.0), vec3(1.0));
            vec3 _17196 = abs(_17190);
            vec3 _17198 = _17196 * vec3(0.077399380505084991455078125);
            vec3 _17203 = pow((_17196 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17191;
            if (_17196.x <= 0.040449999272823333740234375)
            {
                _17191 = _17198.x;
            }
            else
            {
                _17191 = _17203.x;
            }
            float _17192;
            if (_17196.y <= 0.040449999272823333740234375)
            {
                _17192 = _17198.y;
            }
            else
            {
                _17192 = _17203.y;
            }
            float _17193;
            if (_17196.z <= 0.040449999272823333740234375)
            {
                _17193 = _17198.z;
            }
            else
            {
                _17193 = _17203.z;
            }
            vec3 _17232 = vec3(ivec3(sign(_17190))) * vec3(_17191, _17192, _17193);
            vec3 _16925 = normalize(-vView.xyz);
            float _16929 = clamp(SceneMaterial_1.gMatParams.x, 1.0, 256.0);
            vec3 _16876 = vec3(0.0);
            vec3 _16877 = vec3(0.0);
            float _16878 = 1.0;
            int _16879 = 0;
            vec3 _17235 = clamp(_20189.xyz, vec3(0.0), vec3(1.0));
            vec3 _17241 = abs(_17235);
            vec3 _17243 = _17241 * vec3(0.077399380505084991455078125);
            vec3 _17248 = pow((_17241 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
            float _17236;
            if (_17241.x <= 0.040449999272823333740234375)
            {
                _17236 = _17243.x;
            }
            else
            {
                _17236 = _17248.x;
            }
            float _17237;
            if (_17241.y <= 0.040449999272823333740234375)
            {
                _17237 = _17243.y;
            }
            else
            {
                _17237 = _17248.y;
            }
            float _17238;
            if (_17241.z <= 0.040449999272823333740234375)
            {
                _17238 = _17243.z;
            }
            else
            {
                _17238 = _17248.z;
            }
            vec3 _17277 = vec3(ivec3(sign(_17235))) * vec3(_17236, _17237, _17238);
            float _16880;
            float _17292;
            bool _17296;
            float _17297;
            float _17447;
            bool _17448;
            float _17477;
            bool _17490;
            bool _17492;
            float _17493;
            float _17585;
            bool _17604;
            int _17605;
            float _17606;
            float _17691;
            bool _17692;
            float _17736;
            bool _17737;
            float _17766;
            bool _17807;
            int _17808;
            float _17809;
            float _17894;
            bool _17895;
            float _17939;
            bool _17940;
            float _17969;
            float _18011;
            float _18028;
            bool _18029;
            float _18129;
            float _18151;
            float _18173;
            float _18195;
            float _18217;
            vec4 _18238;
            vec4 _18239;
            vec4 _18240;
            vec4 _18241;
            float _18440;
            float _18514;
            float _18536;
            float _18558;
            float _18575;
            bool _18576;
            float _18676;
            float _18698;
            float _18720;
            float _18742;
            float _18764;
            vec4 _18785;
            vec4 _18786;
            vec4 _18787;
            vec4 _18788;
            float _18987;
            float _19061;
            float _19083;
            float _19105;
            float _19106;
            vec3 _19107;
            vec2 _19323;
            float _19324;
            int _19325;
            float _19326;
            float _19327;
            vec2 _19350;
            float _19351;
            int _19352;
            float _19353;
            float _19354;
            vec4 _20200;
            float _20201;
            float _20202;
            vec4 _20221;
            float _20222;
            float _20223;
            for (;;)
            {
                if (!(_16879 < 10))
                {
                    break;
                }
                if (_16879 >= SceneLights_1.gObjectLightCount.x)
                {
                    break;
                }
                if (SceneLights_1.gObjectLights.data[_16879].shadow.x > 0.5)
                {
                    do
                    {
                        int _17305 = int(SceneLights_1.gObjectLights.data[_16879].shadow.x + 0.5) - 1;
                        if (SceneLights_1.gObjectLights.data[_16879].shadow.y <= 0.0)
                        {
                            _17292 = 1.0;
                            break;
                        }
                        float _17295 = 0.0;
                        if (_17305 == 16)
                        {
                            _17489 = false;
                            do
                            {
                                int _17501 = int(DeferredShadows_1.gCascadeParams.x + 0.5);
                                _17295 = 0.0;
                                int _17491 = 0;
                                for (;;)
                                {
                                    bool _17509_ladder_break = false;
                                    do
                                    {
                                        if (!(_17491 < 4))
                                        {
                                            _17509_ladder_break = true;
                                            break;
                                        }
                                        if (_17491 >= _17501)
                                        {
                                            _17509_ladder_break = true;
                                            break;
                                        }
                                        if (DeferredShadows_1.gCascadeParams.w > 0.5)
                                        {
                                            _17585 = length(vView.xyz - DeferredShadows_1.gCascadeCenter.data[_17491].xyz);
                                        }
                                        else
                                        {
                                            _17585 = vView.z;
                                        }
                                        if (_17585 > DeferredShadows_1.gCascadeSplit[_17491])
                                        {
                                            _17492 = true;
                                        }
                                        else
                                        {
                                            int _17613 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                            do
                                            {
                                                if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                {
                                                    _17692 = true;
                                                }
                                                else
                                                {
                                                    _17692 = DeferredShadows_1.gCascadeTexel[_17491] <= 0.0;
                                                }
                                                if (_17692)
                                                {
                                                    _17691 = 1.0;
                                                    break;
                                                }
                                                _17691 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17491]);
                                                break;
                                            } while(false);
                                            if (_17613 >= 3)
                                            {
                                                _17604 = _17613 <= 5;
                                            }
                                            else
                                            {
                                                _17604 = false;
                                            }
                                            if (_17604)
                                            {
                                                _17605 = clamp(int(floor((((float(3 + (2 * (_17613 - 3))) * _17691) - 1.0) * 0.5) + 0.5)), 1, _17613 + (-2)) + 2;
                                                _17606 = 1.0;
                                            }
                                            else
                                            {
                                                _17605 = _17613;
                                                _17606 = _17691;
                                            }
                                            do
                                            {
                                                if (_17605 == 1)
                                                {
                                                    _17736 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                    break;
                                                }
                                                if (_17605 == 2)
                                                {
                                                    _17737 = true;
                                                }
                                                else
                                                {
                                                    _17737 = _17605 == 6;
                                                }
                                                if (_17737)
                                                {
                                                    _17736 = DeferredShadows_1.gCascadePcf.y;
                                                    break;
                                                }
                                                if (_17605 >= 3)
                                                {
                                                    _17737 = _17605 <= 5;
                                                }
                                                else
                                                {
                                                    _17737 = false;
                                                }
                                                if (_17737)
                                                {
                                                    _17736 = float(_17605 - 3) + 1.5;
                                                    break;
                                                }
                                                _17736 = 0.0;
                                                break;
                                            } while(false);
                                            float _17629 = _17606;
                                            float _17630 = _17736 * _17629;
                                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                            {
                                                _17766 = max(1.0, _17630);
                                            }
                                            else
                                            {
                                                _17766 = 1.0;
                                            }
                                            vec3 _17638 = vView.xyz + (_5348 * ((SceneLights_1.gObjectLights.data[_16879].shadow.z * _17766) * DeferredShadows_1.gCascadeTexel[_17491]));
                                            int _17780 = _17491 * 4;
                                            vec3 _17806 = (((DeferredShadows_1.gCascadeMatrix.data[_17780].xyz * _17638.x) + (DeferredShadows_1.gCascadeMatrix.data[_17780 + 1].xyz * _17638.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17780 + 2].xyz * _17638.z)) + DeferredShadows_1.gCascadeMatrix.data[_17780 + 3].xyz;
                                            float _17644 = (_17630 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                            float _17645 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                            float _17647 = 1.0 - _17645;
                                            float _17650 = _17806.z;
                                            _20200 = vec4(_17645, _17645, _17647, _17647);
                                            _20201 = float(_17491);
                                            _20202 = _17650;
                                            _19323 = _17806.xy;
                                            _19324 = DeferredShadows_1.gCascadeParams.z * _17606;
                                            _19325 = _17605;
                                            _19326 = DeferredShadows_1.gCascadePcf.y;
                                            if (_17650 >= 1.0)
                                            {
                                                _17606 = 1.0;
                                            }
                                            else
                                            {
                                                _17606 = -1.0;
                                            }
                                            _19327 = _17606;
                                            float _17668 = _17806.x;
                                            if (_17668 < _17644)
                                            {
                                                _17604 = true;
                                            }
                                            else
                                            {
                                                _17604 = _17806.y < _17644;
                                            }
                                            if (_17604)
                                            {
                                                _17604 = true;
                                            }
                                            else
                                            {
                                                _17604 = _17668 > (1.0 - _17644);
                                            }
                                            if (_17604)
                                            {
                                                _17604 = true;
                                            }
                                            else
                                            {
                                                _17604 = _17806.y > (1.0 - _17644);
                                            }
                                            _17492 = !(!_17604);
                                        }
                                        if (_17492)
                                        {
                                            break;
                                        }
                                        _20221 = _20200;
                                        _20222 = _20201;
                                        _20223 = _20202;
                                        _19350 = _19323;
                                        _19351 = _19324;
                                        _19352 = _19325;
                                        _19353 = _19326;
                                        _19354 = _19327;
                                        if (_17491 > 0)
                                        {
                                            _17493 = DeferredShadows_1.gCascadeSplit[_17491 - 1];
                                        }
                                        else
                                        {
                                            _17493 = DeferredShadows_1.gCascadePcf.w;
                                        }
                                        float _17550 = (DeferredShadows_1.gCascadeSplit[_17491] - _17493) * DeferredShadows_1.gCascadeParams.y;
                                        if (_17550 > 0.0)
                                        {
                                            _17493 = clamp((_17585 - (DeferredShadows_1.gCascadeSplit[_17491] - _17550)) / _17550, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            _17493 = 0.0;
                                        }
                                        _17295 = _17493;
                                        if (_17493 > 0.0)
                                        {
                                            if ((_17491 + 1) >= _17501)
                                            {
                                                _19354 = 1.0;
                                            }
                                            else
                                            {
                                                int _17567 = _17491 + 1;
                                                int _17816 = int(DeferredShadows_1.gCascadePcf.x + 0.5);
                                                do
                                                {
                                                    if (DeferredShadows_1.gShadowFilter.z < 0.5)
                                                    {
                                                        _17895 = true;
                                                    }
                                                    else
                                                    {
                                                        _17895 = DeferredShadows_1.gCascadeTexel[_17567] <= 0.0;
                                                    }
                                                    if (_17895)
                                                    {
                                                        _17894 = 1.0;
                                                        break;
                                                    }
                                                    _17894 = min(1.0, DeferredShadows_1.gCascadeTexel.x / DeferredShadows_1.gCascadeTexel[_17567]);
                                                    break;
                                                } while(false);
                                                if (_17816 >= 3)
                                                {
                                                    _17807 = _17816 <= 5;
                                                }
                                                else
                                                {
                                                    _17807 = false;
                                                }
                                                if (_17807)
                                                {
                                                    _17808 = clamp(int(floor((((float(3 + (2 * (_17816 - 3))) * _17894) - 1.0) * 0.5) + 0.5)), 1, _17816 + (-2)) + 2;
                                                    _17809 = 1.0;
                                                }
                                                else
                                                {
                                                    _17808 = _17816;
                                                    _17809 = _17894;
                                                }
                                                do
                                                {
                                                    if (_17808 == 1)
                                                    {
                                                        _17939 = DeferredShadows_1.gCascadePcf.y * 0.5;
                                                        break;
                                                    }
                                                    if (_17808 == 2)
                                                    {
                                                        _17940 = true;
                                                    }
                                                    else
                                                    {
                                                        _17940 = _17808 == 6;
                                                    }
                                                    if (_17940)
                                                    {
                                                        _17939 = DeferredShadows_1.gCascadePcf.y;
                                                        break;
                                                    }
                                                    if (_17808 >= 3)
                                                    {
                                                        _17940 = _17808 <= 5;
                                                    }
                                                    else
                                                    {
                                                        _17940 = false;
                                                    }
                                                    if (_17940)
                                                    {
                                                        _17939 = float(_17808 - 3) + 1.5;
                                                        break;
                                                    }
                                                    _17939 = 0.0;
                                                    break;
                                                } while(false);
                                                float _17832 = _17809;
                                                float _17833 = _17939 * _17832;
                                                if (DeferredShadows_1.gShadowFilter.y > 0.5)
                                                {
                                                    _17969 = max(1.0, _17833);
                                                }
                                                else
                                                {
                                                    _17969 = 1.0;
                                                }
                                                vec3 _17841 = vView.xyz + (_5348 * ((SceneLights_1.gObjectLights.data[_16879].shadow.z * _17969) * DeferredShadows_1.gCascadeTexel[_17567]));
                                                int _17983 = _17567 * 4;
                                                vec3 _18009 = (((DeferredShadows_1.gCascadeMatrix.data[_17983].xyz * _17841.x) + (DeferredShadows_1.gCascadeMatrix.data[_17983 + 1].xyz * _17841.y)) + (DeferredShadows_1.gCascadeMatrix.data[_17983 + 2].xyz * _17841.z)) + DeferredShadows_1.gCascadeMatrix.data[_17983 + 3].xyz;
                                                float _17847 = (_17833 + 1.0) * DeferredShadows_1.gCascadeParams.z;
                                                float _17848 = DeferredShadows_1.gCascadeParams.z * 0.5;
                                                float _17850 = 1.0 - _17848;
                                                float _17853 = _18009.z;
                                                _20221 = vec4(_17848, _17848, _17850, _17850);
                                                _20222 = float(_17567);
                                                _20223 = _17853;
                                                _19350 = _18009.xy;
                                                _19351 = DeferredShadows_1.gCascadeParams.z * _17809;
                                                _19352 = _17808;
                                                _19353 = DeferredShadows_1.gCascadePcf.y;
                                                if (_17853 >= 1.0)
                                                {
                                                    _17809 = 1.0;
                                                }
                                                else
                                                {
                                                    _17809 = -1.0;
                                                }
                                                _19354 = _17809;
                                                float _17871 = _18009.x;
                                                if (_17871 < _17847)
                                                {
                                                    _17807 = true;
                                                }
                                                else
                                                {
                                                    _17807 = _18009.y < _17847;
                                                }
                                                if (_17807)
                                                {
                                                    _17807 = true;
                                                }
                                                else
                                                {
                                                    _17807 = _17871 > (1.0 - _17847);
                                                }
                                                if (_17807)
                                                {
                                                    _17807 = true;
                                                }
                                                else
                                                {
                                                    _17807 = _18009.y > (1.0 - _17847);
                                                }
                                                if (!(!_17807))
                                                {
                                                    _17295 = 0.0;
                                                }
                                            }
                                        }
                                        _17489 = true;
                                        _17490 = true;
                                        _17509_ladder_break = true;
                                        break;
                                    } while(false);
                                    if (_17509_ladder_break)
                                    {
                                        break;
                                    }
                                    _17491++;
                                    continue;
                                }
                                if (_17489)
                                {
                                    break;
                                }
                                _17489 = true;
                                _17490 = false;
                                break;
                            } while(false);
                            if (!_17490)
                            {
                                _17292 = 1.0;
                                break;
                            }
                        }
                        else
                        {
                            if (_17305 < 0)
                            {
                                _17296 = true;
                            }
                            else
                            {
                                _17296 = _17305 >= 16;
                            }
                            if (_17296)
                            {
                                _17292 = 1.0;
                                break;
                            }
                            int _17324 = int(DeferredShadows_1.gShadowParams.y + 0.5);
                            do
                            {
                                if (_17324 == 1)
                                {
                                    _17447 = DeferredShadows_1.gShadowParams.z * 0.5;
                                    break;
                                }
                                if (_17324 == 2)
                                {
                                    _17448 = true;
                                }
                                else
                                {
                                    _17448 = _17324 == 6;
                                }
                                if (_17448)
                                {
                                    _17447 = DeferredShadows_1.gShadowParams.z;
                                    break;
                                }
                                if (_17324 >= 3)
                                {
                                    _17448 = _17324 <= 5;
                                }
                                else
                                {
                                    _17448 = false;
                                }
                                if (_17448)
                                {
                                    _17447 = float(_17324 - 3) + 1.5;
                                    break;
                                }
                                _17447 = 0.0;
                                break;
                            } while(false);
                            if (DeferredShadows_1.gShadowFilter.y > 0.5)
                            {
                                _17477 = max(1.0, _17447);
                            }
                            else
                            {
                                _17477 = 1.0;
                            }
                            vec3 _17337 = vView.xyz + (_5348 * ((SceneLights_1.gObjectLights.data[_16879].shadow.z * _17477) * length(SceneLights_1.gObjectLights.data[_16879].position.xyz - vView.xyz)));
                            int _17338 = _17305 * 4;
                            vec4 _17360 = (((DeferredShadows_1.gShadowMatrix.data[_17338] * _17337.x) + (DeferredShadows_1.gShadowMatrix.data[_17338 + 1] * _17337.y)) + (DeferredShadows_1.gShadowMatrix.data[_17338 + 2] * _17337.z)) + DeferredShadows_1.gShadowMatrix.data[_17338 + 3];
                            float _17361 = _17360.w;
                            if (_17361 <= 0.0)
                            {
                                _17292 = 1.0;
                                break;
                            }
                            vec3 _17367 = _17360.xyz / vec3(_17361);
                            float _17372 = _17367.z;
                            if (_17372 >= 1.0)
                            {
                                _17296 = true;
                            }
                            else
                            {
                                _17296 = _17367.x < DeferredShadows_1.gShadowRect.data[_17305].x;
                            }
                            if (_17296)
                            {
                                _17296 = true;
                            }
                            else
                            {
                                _17296 = _17367.y < DeferredShadows_1.gShadowRect.data[_17305].y;
                            }
                            if (_17296)
                            {
                                _17296 = true;
                            }
                            else
                            {
                                _17296 = _17367.x > DeferredShadows_1.gShadowRect.data[_17305].z;
                            }
                            if (_17296)
                            {
                                _17296 = true;
                            }
                            else
                            {
                                _17296 = _17367.y > DeferredShadows_1.gShadowRect.data[_17305].w;
                            }
                            if (_17296)
                            {
                                _17292 = 1.0;
                                break;
                            }
                            float _17406 = DeferredShadows_1.gShadowParams.x * 0.5;
                            vec4 _17414 = vec4(DeferredShadows_1.gShadowRect.data[_17305].xy + vec2(_17406), DeferredShadows_1.gShadowRect.data[_17305].zw - vec2(_17406));
                            _20200 = _17414;
                            _20201 = -1.0;
                            _20202 = _17372;
                            vec2 _17417 = _17367.xy;
                            _19323 = _17417;
                            _19324 = DeferredShadows_1.gShadowParams.x;
                            _19325 = _17324;
                            _19326 = DeferredShadows_1.gShadowParams.z;
                            _19327 = -1.0;
                            _20221 = _17414;
                            _20222 = -1.0;
                            _20223 = _17372;
                            _19350 = _17417;
                            _19351 = DeferredShadows_1.gShadowParams.x;
                            _19352 = _17324;
                            _19353 = DeferredShadows_1.gShadowParams.z;
                            _19354 = -1.0;
                        }
                        do
                        {
                            if (_19327 >= 0.0)
                            {
                                _18011 = _19327;
                                break;
                            }
                            do
                            {
                                if (_19325 == 1)
                                {
                                    float _18038 = _19326 * _19324;
                                    float _18039 = _18038 * 0.5;
                                    float _18040 = _18038 * (-0.5);
                                    do
                                    {
                                        vec2 _18136 = clamp(_19323 + vec2(_18040), _20200.xy, _20200.zw);
                                        if (_20201 < 0.0)
                                        {
                                            _18129 = texture(tex8, vec3(_18136, _20202));
                                            break;
                                        }
                                        _18129 = texture(tex9, vec4(vec3(_18136, _20201), _20202));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18158 = clamp(_19323 + vec2(_18039, _18040), _20200.xy, _20200.zw);
                                        if (_20201 < 0.0)
                                        {
                                            _18151 = texture(tex8, vec3(_18158, _20202));
                                            break;
                                        }
                                        _18151 = texture(tex9, vec4(vec3(_18158, _20201), _20202));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18180 = clamp(_19323 + vec2(_18040, _18039), _20200.xy, _20200.zw);
                                        if (_20201 < 0.0)
                                        {
                                            _18173 = texture(tex8, vec3(_18180, _20202));
                                            break;
                                        }
                                        _18173 = texture(tex9, vec4(vec3(_18180, _20201), _20202));
                                        break;
                                    } while(false);
                                    do
                                    {
                                        vec2 _18202 = clamp(_19323 + vec2(_18039), _20200.xy, _20200.zw);
                                        if (_20201 < 0.0)
                                        {
                                            _18195 = texture(tex8, vec3(_18202, _20202));
                                            break;
                                        }
                                        _18195 = texture(tex9, vec4(vec3(_18202, _20201), _20202));
                                        break;
                                    } while(false);
                                    _18028 = (((_18129 + _18151) + _18173) + _18195) * 0.25;
                                    break;
                                }
                                if (_19325 == 2)
                                {
                                    int _18030 = -1;
                                    float _18031 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18030 <= 1))
                                        {
                                            break;
                                        }
                                        int _18032 = -1;
                                        for (;;)
                                        {
                                            if (!(_18032 <= 1))
                                            {
                                                break;
                                            }
                                            do
                                            {
                                                vec2 _18224 = clamp(_19323 + (vec2(float(_18032), float(_18030)) * (_19326 * _19324)), _20200.xy, _20200.zw);
                                                if (_20201 < 0.0)
                                                {
                                                    _18217 = texture(tex8, vec3(_18224, _20202));
                                                    break;
                                                }
                                                _18217 = texture(tex9, vec4(vec3(_18224, _20201), _20202));
                                                break;
                                            } while(false);
                                            _18032++;
                                            _18031 += _18217;
                                            continue;
                                        }
                                        _18030++;
                                        continue;
                                    }
                                    _18028 = _18031 * 0.111111111938953399658203125;
                                    break;
                                }
                                if (_19325 >= 3)
                                {
                                    _18029 = _19325 <= 5;
                                }
                                else
                                {
                                    _18029 = false;
                                }
                                if (_18029)
                                {
                                    int _18111 = 3 + (2 * (_19325 - 3));
                                    vec2 _18250 = (_19323 / vec2(_19324)) + vec2(0.5);
                                    vec2 _18251 = floor(_18250);
                                    vec2 _18252 = _18250 - _18251;
                                    vec2 _18255 = (_18251 - vec2(0.5)) * _19324;
                                    float _18256 = _18252.x;
                                    if (_18111 == 3)
                                    {
                                        float _18371 = 2.0 * _18256;
                                        float _18372 = 3.0 - _18371;
                                        float _18373 = 1.0 + _18371;
                                        _18238 = vec4(_18372, _18373, 0.0, 0.0);
                                        _18239 = vec4(((2.0 - _18256) / _18372) - 1.0, (_18256 / _18373) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18111 == 5)
                                        {
                                            float _18356 = 3.0 * _18256;
                                            float _18357 = 4.0 - _18356;
                                            float _18358 = 1.0 + _18356;
                                            _18238 = vec4(_18357, 7.0, _18358, 0.0);
                                            _18239 = vec4(((3.0 - (2.0 * _18256)) / _18357) - 2.0, (3.0 + _18256) * 0.14285714924335479736328125, (_18256 / _18358) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18330 = 5.0 * _18256;
                                            float _18331 = _18330 - 6.0;
                                            float _18332 = 11.0 * _18256;
                                            float _18333 = _18332 - 28.0;
                                            float _18335 = (-17.0) - _18332;
                                            float _18337 = (-1.0) - _18330;
                                            _18238 = vec4(_18331, _18333, _18335, _18337);
                                            float _18339 = 4.0 * _18256;
                                            _18239 = vec4(((_18339 - 5.0) / _18331) - 3.0, ((_18339 - 16.0) / _18333) - 1.0, (((-5.0) - (7.0 * _18256)) / _18335) + 1.0, ((-_18256) / _18337) + 3.0);
                                        }
                                    }
                                    float _18258 = _18252.y;
                                    if (_18111 == 3)
                                    {
                                        float _18428 = 2.0 * _18258;
                                        float _18429 = 3.0 - _18428;
                                        float _18430 = 1.0 + _18428;
                                        _18240 = vec4(_18429, _18430, 0.0, 0.0);
                                        _18241 = vec4(((2.0 - _18258) / _18429) - 1.0, (_18258 / _18430) + 1.0, 0.0, 0.0);
                                    }
                                    else
                                    {
                                        if (_18111 == 5)
                                        {
                                            float _18413 = 3.0 * _18258;
                                            float _18414 = 4.0 - _18413;
                                            float _18415 = 1.0 + _18413;
                                            _18240 = vec4(_18414, 7.0, _18415, 0.0);
                                            _18241 = vec4(((3.0 - (2.0 * _18258)) / _18414) - 2.0, (3.0 + _18258) * 0.14285714924335479736328125, (_18258 / _18415) + 2.0, 0.0);
                                        }
                                        else
                                        {
                                            float _18387 = 5.0 * _18258;
                                            float _18388 = _18387 - 6.0;
                                            float _18389 = 11.0 * _18258;
                                            float _18390 = _18389 - 28.0;
                                            float _18392 = (-17.0) - _18389;
                                            float _18394 = (-1.0) - _18387;
                                            _18240 = vec4(_18388, _18390, _18392, _18394);
                                            float _18396 = 4.0 * _18258;
                                            _18241 = vec4(((_18396 - 5.0) / _18388) - 3.0, ((_18396 - 16.0) / _18390) - 1.0, (((-5.0) - (7.0 * _18258)) / _18392) + 1.0, ((-_18258) / _18394) + 3.0);
                                        }
                                    }
                                    int _18261 = (_18111 / 2) + 1;
                                    int _18242 = 0;
                                    float _18243 = 0.0;
                                    for (;;)
                                    {
                                        if (!(_18242 < 4))
                                        {
                                            break;
                                        }
                                        if (_18242 >= _18261)
                                        {
                                            break;
                                        }
                                        int _18244 = 0;
                                        for (;;)
                                        {
                                            if (!(_18244 < 4))
                                            {
                                                break;
                                            }
                                            if (_18244 >= _18261)
                                            {
                                                break;
                                            }
                                            int _18286 = _18244;
                                            do
                                            {
                                                vec2 _18447 = clamp(_18255 + (vec2(_18239[_18286], _18241[_18242]) * _19324), _20200.xy, _20200.zw);
                                                if (_20201 < 0.0)
                                                {
                                                    _18440 = texture(tex8, vec3(_18447, _20202));
                                                    break;
                                                }
                                                _18440 = texture(tex9, vec4(vec3(_18447, _20201), _20202));
                                                break;
                                            } while(false);
                                            _18244++;
                                            _18243 += ((_18238[_18286] * _18240[_18242]) * _18440);
                                            continue;
                                        }
                                        _18242++;
                                        continue;
                                    }
                                    _18028 = _18243 / (dot(_18238, vec4(1.0)) * dot(_18240, vec4(1.0)));
                                    break;
                                }
                                if (_19325 == 6)
                                {
                                    int _18121 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                    float _18122 = _19326 * _19324;
                                    float _18466 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                    int _18461 = 0;
                                    float _18462 = 0.0;
                                    float _18467 = float(_18121);
                                    for (;;)
                                    {
                                        if (!(_18461 < 32))
                                        {
                                            break;
                                        }
                                        if (_18461 >= _18121)
                                        {
                                            break;
                                        }
                                        float _18488 = (float(_18461) * 2.3999631404876708984375) + _18466;
                                        do
                                        {
                                            vec2 _18521 = clamp(_19323 + (vec2(cos(_18488), sin(_18488)) * (sqrt((float(_18461) + 0.5) / _18467) * _18122)), _20200.xy, _20200.zw);
                                            if (_20201 < 0.0)
                                            {
                                                _18514 = texture(tex8, vec3(_18521, _20202));
                                                break;
                                            }
                                            _18514 = texture(tex9, vec4(vec3(_18521, _20201), _20202));
                                            break;
                                        } while(false);
                                        _18461++;
                                        _18462 += _18514;
                                        continue;
                                    }
                                    _18028 = _18462 / _18467;
                                    break;
                                }
                                do
                                {
                                    vec2 _18543 = clamp(_19323, _20200.xy, _20200.zw);
                                    if (_20201 < 0.0)
                                    {
                                        _18536 = texture(tex8, vec3(_18543, _20202));
                                        break;
                                    }
                                    _18536 = texture(tex9, vec4(vec3(_18543, _20201), _20202));
                                    break;
                                } while(false);
                                _18028 = _18536;
                                break;
                            } while(false);
                            _18011 = _18028;
                            break;
                        } while(false);
                        if (_17295 > 0.0)
                        {
                            do
                            {
                                if (_19354 >= 0.0)
                                {
                                    _18558 = _19354;
                                    break;
                                }
                                do
                                {
                                    if (_19352 == 1)
                                    {
                                        float _18585 = _19353 * _19351;
                                        float _18586 = _18585 * 0.5;
                                        float _18587 = _18585 * (-0.5);
                                        do
                                        {
                                            vec2 _18683 = clamp(_19350 + vec2(_18587), _20221.xy, _20221.zw);
                                            if (_20222 < 0.0)
                                            {
                                                _18676 = texture(tex8, vec3(_18683, _20223));
                                                break;
                                            }
                                            _18676 = texture(tex9, vec4(vec3(_18683, _20222), _20223));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18705 = clamp(_19350 + vec2(_18586, _18587), _20221.xy, _20221.zw);
                                            if (_20222 < 0.0)
                                            {
                                                _18698 = texture(tex8, vec3(_18705, _20223));
                                                break;
                                            }
                                            _18698 = texture(tex9, vec4(vec3(_18705, _20222), _20223));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18727 = clamp(_19350 + vec2(_18587, _18586), _20221.xy, _20221.zw);
                                            if (_20222 < 0.0)
                                            {
                                                _18720 = texture(tex8, vec3(_18727, _20223));
                                                break;
                                            }
                                            _18720 = texture(tex9, vec4(vec3(_18727, _20222), _20223));
                                            break;
                                        } while(false);
                                        do
                                        {
                                            vec2 _18749 = clamp(_19350 + vec2(_18586), _20221.xy, _20221.zw);
                                            if (_20222 < 0.0)
                                            {
                                                _18742 = texture(tex8, vec3(_18749, _20223));
                                                break;
                                            }
                                            _18742 = texture(tex9, vec4(vec3(_18749, _20222), _20223));
                                            break;
                                        } while(false);
                                        _18575 = (((_18676 + _18698) + _18720) + _18742) * 0.25;
                                        break;
                                    }
                                    if (_19352 == 2)
                                    {
                                        int _18577 = -1;
                                        float _18578 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18577 <= 1))
                                            {
                                                break;
                                            }
                                            int _18579 = -1;
                                            for (;;)
                                            {
                                                if (!(_18579 <= 1))
                                                {
                                                    break;
                                                }
                                                do
                                                {
                                                    vec2 _18771 = clamp(_19350 + (vec2(float(_18579), float(_18577)) * (_19353 * _19351)), _20221.xy, _20221.zw);
                                                    if (_20222 < 0.0)
                                                    {
                                                        _18764 = texture(tex8, vec3(_18771, _20223));
                                                        break;
                                                    }
                                                    _18764 = texture(tex9, vec4(vec3(_18771, _20222), _20223));
                                                    break;
                                                } while(false);
                                                _18579++;
                                                _18578 += _18764;
                                                continue;
                                            }
                                            _18577++;
                                            continue;
                                        }
                                        _18575 = _18578 * 0.111111111938953399658203125;
                                        break;
                                    }
                                    if (_19352 >= 3)
                                    {
                                        _18576 = _19352 <= 5;
                                    }
                                    else
                                    {
                                        _18576 = false;
                                    }
                                    if (_18576)
                                    {
                                        int _18658 = 3 + (2 * (_19352 - 3));
                                        vec2 _18797 = (_19350 / vec2(_19351)) + vec2(0.5);
                                        vec2 _18798 = floor(_18797);
                                        vec2 _18799 = _18797 - _18798;
                                        vec2 _18802 = (_18798 - vec2(0.5)) * _19351;
                                        float _18803 = _18799.x;
                                        if (_18658 == 3)
                                        {
                                            float _18918 = 2.0 * _18803;
                                            float _18919 = 3.0 - _18918;
                                            float _18920 = 1.0 + _18918;
                                            _18785 = vec4(_18919, _18920, 0.0, 0.0);
                                            _18786 = vec4(((2.0 - _18803) / _18919) - 1.0, (_18803 / _18920) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18658 == 5)
                                            {
                                                float _18903 = 3.0 * _18803;
                                                float _18904 = 4.0 - _18903;
                                                float _18905 = 1.0 + _18903;
                                                _18785 = vec4(_18904, 7.0, _18905, 0.0);
                                                _18786 = vec4(((3.0 - (2.0 * _18803)) / _18904) - 2.0, (3.0 + _18803) * 0.14285714924335479736328125, (_18803 / _18905) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18877 = 5.0 * _18803;
                                                float _18878 = _18877 - 6.0;
                                                float _18879 = 11.0 * _18803;
                                                float _18880 = _18879 - 28.0;
                                                float _18882 = (-17.0) - _18879;
                                                float _18884 = (-1.0) - _18877;
                                                _18785 = vec4(_18878, _18880, _18882, _18884);
                                                float _18886 = 4.0 * _18803;
                                                _18786 = vec4(((_18886 - 5.0) / _18878) - 3.0, ((_18886 - 16.0) / _18880) - 1.0, (((-5.0) - (7.0 * _18803)) / _18882) + 1.0, ((-_18803) / _18884) + 3.0);
                                            }
                                        }
                                        float _18805 = _18799.y;
                                        if (_18658 == 3)
                                        {
                                            float _18975 = 2.0 * _18805;
                                            float _18976 = 3.0 - _18975;
                                            float _18977 = 1.0 + _18975;
                                            _18787 = vec4(_18976, _18977, 0.0, 0.0);
                                            _18788 = vec4(((2.0 - _18805) / _18976) - 1.0, (_18805 / _18977) + 1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            if (_18658 == 5)
                                            {
                                                float _18960 = 3.0 * _18805;
                                                float _18961 = 4.0 - _18960;
                                                float _18962 = 1.0 + _18960;
                                                _18787 = vec4(_18961, 7.0, _18962, 0.0);
                                                _18788 = vec4(((3.0 - (2.0 * _18805)) / _18961) - 2.0, (3.0 + _18805) * 0.14285714924335479736328125, (_18805 / _18962) + 2.0, 0.0);
                                            }
                                            else
                                            {
                                                float _18934 = 5.0 * _18805;
                                                float _18935 = _18934 - 6.0;
                                                float _18936 = 11.0 * _18805;
                                                float _18937 = _18936 - 28.0;
                                                float _18939 = (-17.0) - _18936;
                                                float _18941 = (-1.0) - _18934;
                                                _18787 = vec4(_18935, _18937, _18939, _18941);
                                                float _18943 = 4.0 * _18805;
                                                _18788 = vec4(((_18943 - 5.0) / _18935) - 3.0, ((_18943 - 16.0) / _18937) - 1.0, (((-5.0) - (7.0 * _18805)) / _18939) + 1.0, ((-_18805) / _18941) + 3.0);
                                            }
                                        }
                                        int _18808 = (_18658 / 2) + 1;
                                        int _18789 = 0;
                                        float _18790 = 0.0;
                                        for (;;)
                                        {
                                            if (!(_18789 < 4))
                                            {
                                                break;
                                            }
                                            if (_18789 >= _18808)
                                            {
                                                break;
                                            }
                                            int _18791 = 0;
                                            for (;;)
                                            {
                                                if (!(_18791 < 4))
                                                {
                                                    break;
                                                }
                                                if (_18791 >= _18808)
                                                {
                                                    break;
                                                }
                                                int _18833 = _18791;
                                                do
                                                {
                                                    vec2 _18994 = clamp(_18802 + (vec2(_18786[_18833], _18788[_18789]) * _19351), _20221.xy, _20221.zw);
                                                    if (_20222 < 0.0)
                                                    {
                                                        _18987 = texture(tex8, vec3(_18994, _20223));
                                                        break;
                                                    }
                                                    _18987 = texture(tex9, vec4(vec3(_18994, _20222), _20223));
                                                    break;
                                                } while(false);
                                                _18791++;
                                                _18790 += ((_18785[_18833] * _18787[_18789]) * _18987);
                                                continue;
                                            }
                                            _18789++;
                                            continue;
                                        }
                                        _18575 = _18790 / (dot(_18785, vec4(1.0)) * dot(_18787, vec4(1.0)));
                                        break;
                                    }
                                    if (_19352 == 6)
                                    {
                                        int _18668 = clamp(int(DeferredShadows_1.gShadowFilter.x + 0.5), 1, 32);
                                        float _18669 = _19353 * _19351;
                                        float _19013 = 6.283185482025146484375 * fract(52.98291778564453125 * fract(dot(floor(gl_FragCoord.xy), vec2(0.067110560834407806396484375, 0.005837149918079376220703125))));
                                        int _19008 = 0;
                                        float _19009 = 0.0;
                                        float _19014 = float(_18668);
                                        for (;;)
                                        {
                                            if (!(_19008 < 32))
                                            {
                                                break;
                                            }
                                            if (_19008 >= _18668)
                                            {
                                                break;
                                            }
                                            float _19035 = (float(_19008) * 2.3999631404876708984375) + _19013;
                                            do
                                            {
                                                vec2 _19068 = clamp(_19350 + (vec2(cos(_19035), sin(_19035)) * (sqrt((float(_19008) + 0.5) / _19014) * _18669)), _20221.xy, _20221.zw);
                                                if (_20222 < 0.0)
                                                {
                                                    _19061 = texture(tex8, vec3(_19068, _20223));
                                                    break;
                                                }
                                                _19061 = texture(tex9, vec4(vec3(_19068, _20222), _20223));
                                                break;
                                            } while(false);
                                            _19008++;
                                            _19009 += _19061;
                                            continue;
                                        }
                                        _18575 = _19009 / _19014;
                                        break;
                                    }
                                    do
                                    {
                                        vec2 _19090 = clamp(_19350, _20221.xy, _20221.zw);
                                        if (_20222 < 0.0)
                                        {
                                            _19083 = texture(tex8, vec3(_19090, _20223));
                                            break;
                                        }
                                        _19083 = texture(tex9, vec4(vec3(_19090, _20222), _20223));
                                        break;
                                    } while(false);
                                    _18575 = _19083;
                                    break;
                                } while(false);
                                _18558 = _18575;
                                break;
                            } while(false);
                            _17297 = mix(_18011, _18558, _17295);
                        }
                        else
                        {
                            _17297 = _18011;
                        }
                        _17292 = mix(1.0, _17297, SceneLights_1.gObjectLights.data[_16879].shadow.y);
                        break;
                    } while(false);
                    _16880 = _17292;
                }
                else
                {
                    _16880 = 1.0;
                }
                if ((int(SceneLights_1.gObjectLights.data[_16879].shadow.x + 0.5) - 1) == 16)
                {
                    _16878 = _16880;
                }
                do
                {
                    int _19112 = int(SceneLights_1.gObjectLights.data[_16879].color.w);
                    if (_19112 == 3)
                    {
                        _19107 = -SceneLights_1.gObjectLights.data[_16879].direction.xyz;
                        _19105 = 0.0;
                        _19106 = 1.0;
                    }
                    else
                    {
                        vec3 _19117 = SceneLights_1.gObjectLights.data[_16879].position.xyz - vView.xyz;
                        float _19119 = max(length(_19117), 9.9999999747524270787835121154785e-07);
                        if (_19119 >= SceneLights_1.gObjectLights.data[_16879].position.w)
                        {
                            break;
                        }
                        vec3 _19125 = _19117 / vec3(_19119);
                        float _19126 = _19119 / SceneLights_1.gObjectLights.data[_16879].position.w;
                        float _19131 = clamp(1.0 - (((_19126 * _19126) * _19126) * _19126), 0.0, 1.0);
                        float _19143 = (_19131 * _19131) / max((SceneLights_1.gObjectLights.data[_16879].attenuation.x + (SceneLights_1.gObjectLights.data[_16879].attenuation.y * _19119)) + ((SceneLights_1.gObjectLights.data[_16879].attenuation.z * _19119) * _19119), 9.9999999747524270787835121154785e-07);
                        if (_19112 == 2)
                        {
                            float _19185 = dot(-_19125, SceneLights_1.gObjectLights.data[_16879].direction.xyz);
                            if (_19185 <= SceneLights_1.gObjectLights.data[_16879].spot.y)
                            {
                                break;
                            }
                            if (_19185 < SceneLights_1.gObjectLights.data[_16879].spot.x)
                            {
                                _19106 = _19143 * pow(max((_19185 - SceneLights_1.gObjectLights.data[_16879].spot.y) / max(SceneLights_1.gObjectLights.data[_16879].spot.x - SceneLights_1.gObjectLights.data[_16879].spot.y, 9.9999999747524270787835121154785e-07), 0.0), SceneLights_1.gObjectLights.data[_16879].direction.w);
                            }
                            else
                            {
                                _19106 = _19143;
                            }
                            _19105 = 0.0;
                        }
                        else
                        {
                            if (_19112 == 4)
                            {
                                vec3 _19150 = -_19117;
                                float _19153 = dot(_19150, SceneLights_1.gObjectLights.data[_16879].direction.xyz);
                                if (_19153 <= SceneLights_1.gObjectLights.data[_16879].attenuation.w)
                                {
                                    break;
                                }
                                float _19165 = sqrt(SceneLights_1.gObjectLights.data[_16879].attenuation.w * 0.5);
                                if (_19165 > 0.0)
                                {
                                    _19105 = smoothstep(SceneLights_1.gObjectLights.data[_16879].attenuation.w, SceneLights_1.gObjectLights.data[_16879].attenuation.w + _19165, _19153);
                                }
                                else
                                {
                                    _19105 = 1.0;
                                }
                                float _19173 = dot(_19150, cross(SceneLights_1.gObjectLights.data[_16879].direction.xyz, SceneLights_1.gObjectLights.data[_16879].up.xyz) * SceneLights_1.gObjectLights.data[_16879].up.w) / _19153;
                                float _19175 = dot(_19150, SceneLights_1.gObjectLights.data[_16879].up.xyz) / _19153;
                                float _19256 = SceneLights_1.gObjectLights.data[_16879].beam.y + (SceneLights_1.gObjectLights.data[_16879].beam.w * clamp(_19173 / SceneLights_1.gObjectLights.data[_16879].shape.z, 0.0, 1.0));
                                float _19273 = SceneLights_1.gObjectLights.data[_16879].spot.y / max(abs(_19175 - SceneLights_1.gObjectLights.data[_16879].spot.x), SceneLights_1.gObjectLights.data[_16879].spot.y);
                                float _19177 = _19105;
                                _19105 = max(0.0, SceneLights_1.gObjectLights.data[_16879].direction.w);
                                _19106 = _19143 * (((((1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16879].shape.x, SceneLights_1.gObjectLights.data[_16879].beam.x, abs(_19173))) * (1.0 - smoothstep(_19256 - SceneLights_1.gObjectLights.data[_16879].spot.w, _19256 + SceneLights_1.gObjectLights.data[_16879].spot.w, _19175))) * (1.0 - smoothstep(SceneLights_1.gObjectLights.data[_16879].shape.y, SceneLights_1.gObjectLights.data[_16879].beam.z, -_19175))) * mix(SceneLights_1.gObjectLights.data[_16879].shape.w, 1.0, _19273 * _19273)) * _19177);
                            }
                            else
                            {
                                _19105 = 0.0;
                                _19106 = _19143;
                            }
                        }
                        _19107 = _19125;
                    }
                    float _19211 = _19106 * _16880;
                    float _19213 = dot(_5348, _19107);
                    float _19218 = (_19213 + _19105) / (1.0 + _19105);
                    if (_19218 <= 0.0)
                    {
                        break;
                    }
                    _16876 += ((SceneLights_1.gObjectLights.data[_16879].color.xyz * _19218) * _19211);
                    if (_19213 <= 0.0)
                    {
                        break;
                    }
                    _16877 += ((SceneLights_1.gObjectLights.data[_16879].color.xyz * pow(max(dot(_5348, normalize(_19107 + _16925)), 0.0), _16929)) * _19211);
                    break;
                } while(false);
                _16879++;
                continue;
            }
            if ((SceneObject_1.gObjectFlags.x & 4) != 0)
            {
                _16880 = clamp(SceneMaterial_1.gMatSpecular.x, 0.0, 1.0);
            }
            else
            {
                _16880 = 0.0;
            }
            if ((SceneObject_1.gObjectFlags.x & 32) != 0)
            {
                _16874 = max(_17277 - (_17232 * ((1.0 - _16878) * SceneLights_1.gLateParams.y)), vec3(0.0));
                _16875 = _20190 * (1.0 - ((1.0 - _16878) * SceneLights_1.gLateParams.y));
            }
            else
            {
                _16874 = _17277;
                _16875 = _20190;
            }
            _16874 = (_16874 + (max(_17187 - _17232, vec3(0.0)) * min(_16876, vec3(1.0)))) + min(_16877 * _16880, vec3(1.0));
        }
        else
        {
            _16875 = _20190;
            _16874 = _17187;
        }
        vec3 _19285 = abs(SceneEnvironment_1.gFogColor.xyz);
        vec3 _19287 = _19285 * vec3(0.077399380505084991455078125);
        vec3 _19292 = pow((_19285 + vec3(0.054999999701976776123046875)) * vec3(0.947867333889007568359375), vec3(2.400000095367431640625));
        float _19280;
        if (_19285.x <= 0.040449999272823333740234375)
        {
            _19280 = _19287.x;
        }
        else
        {
            _19280 = _19292.x;
        }
        float _19281;
        if (_19285.y <= 0.040449999272823333740234375)
        {
            _19281 = _19287.y;
        }
        else
        {
            _19281 = _19292.y;
        }
        float _19282;
        if (_19285.z <= 0.040449999272823333740234375)
        {
            _19282 = _19287.z;
        }
        else
        {
            _19282 = _19292.z;
        }
        _16873 = vec4(mix(vec3(ivec3(sign(SceneEnvironment_1.gFogColor.xyz))) * vec3(_19280, _19281, _19282), _16874 + _16875, vec3(_17033)), _20187.w);
        break;
    } while(false);
    rhi_FragColor = _16873;
}

